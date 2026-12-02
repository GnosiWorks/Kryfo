// SPDX-License-Identifier: GPL-3.0-or-later
// the composer's text with its formatting beside it. the words stay plain,
// so everything that reads the composer's text reads what is sent; the
// ranges move with every edit. markdown typed into it turns into formatting
// as the closing mark goes in: **bold**, __italic__ or _italic_, ~~strike~~,
// `code`, ```code block```, ||spoiler||, [text](https://…), and "> " or
// "- " at the start of a line
import 'package:flutter/material.dart';

import '../theme.dart';
import 'format_spans.dart';

class FormatController extends TextEditingController {
  FormatController({super.text});

  List<FormatSpan> _spans = const [];
  List<FormatSpan> get spans => _spans;

  // markdown turns into formatting as it is typed
  bool shortcuts = true;

  @override
  set value(TextEditingValue v) {
    final before = super.value.text;
    if (v.text == before) {
      super.value = v;
      return;
    }
    _spans = v.text.isEmpty ? const [] : spansAfterEdit(_spans, before, v.text);
    // the first words on a line made a quote while empty join it
    final q = _quoteAt;
    _quoteAt = null;
    if (q != null && q < v.text.length && v.text.codeUnitAt(q) != 0x0A) {
      final (a, b) = lineBounds(v.text, q, q);
      if (a == q && b > a) _spans = [..._spans, FormatSpan(Fmt.quote, a, b)];
    }
    final shaped = shortcuts ? _shape(before, v) : null;
    final out = shaped ?? v;
    _spans = widenBlocks(_spans, out.text);
    super.value = out;
  }

  /// the words and their ranges as a send takes them: trimmed
  ({String text, List<FormatSpan> spans}) forSend() =>
      spansForSend(text, _spans);

  /// puts [text] in with its ranges, the caret at its end
  void setFormatted(String text, List<FormatSpan> spans) {
    super.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _spans = normalizeSpans(spans, text.length);
    notifyListeners();
  }

  // ---- the toolbar ----

  TextSelection get _sel {
    final s = selection;
    if (!s.isValid) return TextSelection.collapsed(offset: text.length);
    return TextSelection(
      baseOffset: s.start.clamp(0, text.length),
      extentOffset: s.end.clamp(0, text.length),
    );
  }

  /// whether [type] covers all of the selection, or the caret
  bool isOn(String type) {
    final s = _sel;
    if (type == Fmt.list) {
      final (a, b) = lineBounds(text, s.start, s.end);
      return _linesAll(a, b, (l) => text.startsWith(kListMark, l));
    }
    if (Fmt.block.contains(type)) {
      final (a, b) = lineBounds(text, s.start, s.end);
      return _spans.any((x) => x.type == type && x.start <= a && x.end >= b);
    }
    if (s.isCollapsed) {
      return _spans.any(
        (x) => x.type == type && x.start < s.start && x.end >= s.start,
      );
    }
    return _covered(type, s.start, s.end);
  }

  /// the address of the link the selection is in, if any
  String? linkAt() {
    final s = _sel;
    for (final x in _spans) {
      if (x.type == Fmt.link && x.start <= s.start && x.end >= s.end) {
        return x.url;
      }
    }
    return null;
  }

  bool _covered(String type, int a, int b) {
    // the ranges of this type over [a, b), in order, leave no gap
    var at = a;
    for (final x in _spans) {
      if (x.type != type || x.end <= at || x.start > at) continue;
      at = x.end;
      if (at >= b) return true;
    }
    return at >= b;
  }

  bool _linesAll(int a, int b, bool Function(int lineStart) test) {
    var l = a;
    while (true) {
      if (!test(l)) return false;
      final n = text.indexOf('\n', l);
      if (n < 0 || n >= b) return true;
      l = n + 1;
    }
  }

  /// [type] on over the selection, or off where it already is. a link
  /// takes [url]; none takes it off. code over several lines is a block
  void toggle(String type, {String? url}) {
    final s = _sel;
    if (type == Fmt.list) return _toggleList(s);
    if (type == Fmt.code && text.substring(s.start, s.end).contains('\n')) {
      type = Fmt.codeBlock;
    }
    if (Fmt.block.contains(type)) {
      final (a, b) = lineBounds(text, s.start, s.end);
      if (b <= a) return;
      final on = _spans.any(
        (x) => x.type == type && x.start <= a && x.end >= b,
      );
      _spans = on ? _cut(type, a, b) : [..._spans, FormatSpan(type, a, b)];
    } else if (type == Fmt.link) {
      if (s.isCollapsed) return;
      final cut = _cut(Fmt.link, s.start, s.end);
      _spans = url == null
          ? cut
          : [...cut, FormatSpan(Fmt.link, s.start, s.end, url: url)];
    } else {
      if (s.isCollapsed) return;
      final on = _covered(type, s.start, s.end);
      _spans = on
          ? _cut(type, s.start, s.end)
          : [..._spans, FormatSpan(type, s.start, s.end)];
    }
    _spans = normalizeSpans(_spans, text.length);
    notifyListeners();
  }

  // the ranges with [type] taken out of [a, b)
  List<FormatSpan> _cut(String type, int a, int b) => [
    for (final x in _spans)
      if (x.type != type || x.end <= a || x.start >= b)
        x
      else ...[
        if (x.start < a) x.moved(x.start, a),
        if (x.end > b) x.moved(b, x.end),
      ],
  ];

  // a list is its bullets in the words: an older kryfo shows them as they
  // are. on puts one at each line's start, off takes them away
  void _toggleList(TextSelection s) {
    final (a, b) = lineBounds(text, s.start, s.end);
    final starts = <int>[a];
    for (
      var i = text.indexOf('\n', a);
      i >= 0 && i < b;
      i = text.indexOf('\n', i + 1)
    ) {
      starts.add(i + 1);
    }
    final on = starts.every((l) => text.startsWith(kListMark, l));
    var t = text;
    var spans = _spans;
    var shift = 0;
    var selA = s.start, selB = s.end;
    for (final l0 in starts) {
      final l = l0 + shift;
      final String next;
      if (on) {
        next = t.replaceRange(l, l + kListMark.length, '');
      } else if (t.startsWith(kListMark, l)) {
        continue;
      } else {
        next = t.replaceRange(l, l, kListMark);
      }
      spans = spansAfterEdit(spans, t, next);
      final d = next.length - t.length;
      if (selA >= l) selA = (selA + d).clamp(l, next.length);
      if (selB >= l) selB = (selB + d).clamp(l, next.length);
      t = next;
      shift += d;
    }
    super.value = TextEditingValue(
      text: t,
      selection: TextSelection(baseOffset: selA, extentOffset: selB),
    );
    _spans = _listSpans(t, spans);
  }

  // every line that starts with a bullet is a list line, and only those
  static List<FormatSpan> _listSpans(String t, List<FormatSpan> spans) {
    final out = [
      for (final x in spans)
        if (x.type != Fmt.list) x,
    ];
    var l = 0;
    while (l <= t.length) {
      var e = t.indexOf('\n', l);
      if (e < 0) e = t.length;
      if (t.startsWith(kListMark, l) && e > l) {
        out.add(FormatSpan(Fmt.list, l, e));
      }
      l = e + 1;
    }
    return normalizeSpans(out, t.length);
  }

  // ---- markdown as it is typed ----

  // the marks typed inline, each with the mark that closes it. a pattern
  // only runs when the words end with its mark, and only over the line's
  // last kInlineWindow units: a keystroke costs the same on a long text
  static final _inline = <(String, RegExp, String)>[
    ('**', RegExp(r'\*\*([^*\n]+)\*\*$'), Fmt.bold),
    ('__', RegExp(r'__([^_\n]+)__$'), Fmt.italic),
    ('_', RegExp(r'(?:^|(?<=\s))_([^_\n]+)_$'), Fmt.italic),
    ('~~', RegExp(r'~~([^~\n]+)~~$'), Fmt.strike),
    ('`', RegExp(r'(?<!`)`([^`\n]+)`$'), Fmt.code),
    ('||', RegExp(r'\|\|([^|\n]+)\|\|$'), Fmt.spoiler),
  ];

  /// how far back a closing mark looks for its opening one
  static const kInlineWindow = 4096;

  // the marks [head] ends with: where they start, the words inside, the
  // type and a link's address as typed. null when none close here
  static (int, String, String, String?)? _closing(String head) {
    final n = head.length;
    // a code block: the nearest opening fence, words between
    if (head.endsWith('```')) {
      final o = n < 6 ? -1 : head.lastIndexOf('```', n - 6);
      if (o >= 0 && n - o <= kInlineWindow) {
        final inner = head.substring(o + 3, n - 3);
        if (inner.trim().isNotEmpty) return (o, inner, Fmt.codeBlock, null);
      }
    }
    final line = head.lastIndexOf('\n') + 1;
    final from = n - line > kInlineWindow ? n - kInlineWindow : line;
    for (final (mark, re, type) in _inline) {
      if (!head.endsWith(mark)) continue;
      final m = re.firstMatch(head.substring(from));
      if (m != null) return (from + m.start, m.group(1)!, type, null);
    }
    // [words](address): the nearest "](", the words back to the line's
    // start or a "]", the address with no spaces
    if (head.endsWith(')')) {
      final p = n < 2 ? -1 : head.lastIndexOf('](', n - 2);
      if (p > from) {
        final url = head.substring(p + 2, n - 1);
        if (url.isNotEmpty && !url.contains(RegExp(r'\s'))) {
          var a = p - 1;
          while (a >= from &&
              head.codeUnitAt(a) != 0x5D &&
              head.codeUnitAt(a) != 0x0A) {
            a--;
          }
          final open = head.indexOf('[', a + 1);
          if (open >= 0 && open < p - 1) {
            return (open, head.substring(open + 1, p), Fmt.link, url);
          }
        }
      }
    }
    return null;
  }

  TextEditingValue? _shape(String before, TextEditingValue v) {
    final t = v.text;
    final sel = v.selection;
    if (!sel.isValid || !sel.isCollapsed) return null;
    // an input method still composing a word is left alone
    if (v.composing.isValid && !v.composing.isCollapsed) return null;
    // only a few characters typed, not a paste
    final added = t.length - before.length;
    if (added < 1 || added > 2) return null;
    final caret = sel.baseOffset;
    // a new line in a list carries the bullet on, or ends the list
    if (t.length > before.length &&
        caret > 0 &&
        t.codeUnitAt(caret - 1) == 0x0A) {
      final line = caret < 2 ? 0 : t.lastIndexOf('\n', caret - 2) + 1;
      if (t.startsWith(kListMark, line)) {
        final lineEnd = caret - 1;
        if (lineEnd - line == kListMark.length) {
          // an empty bullet: the list ends there
          return _apply(t, line, caret, '', caret: line);
        }
        return _apply(
          t,
          caret,
          caret,
          kListMark,
          caret: caret + kListMark.length,
          list: true,
        );
      }
      return null;
    }
    // "> " or "- " at a line's start
    if (caret >= 2 && t.substring(caret - 2, caret) == '> ' ||
        caret >= 2 && t.substring(caret - 2, caret) == '- ') {
      final line = t.lastIndexOf('\n', caret - 1) + 1;
      if (line == caret - 2) {
        if (t.codeUnitAt(caret - 2) == 0x2D) {
          return _apply(
            t,
            line,
            caret,
            kListMark,
            caret: line + kListMark.length,
            list: true,
          );
        }
        final out = _apply(t, line, caret, '', caret: line);
        final (a, b) = lineBounds(out.text, line, line);
        if (b > a) {
          _spans = [..._spans, FormatSpan(Fmt.quote, a, b)];
        } else {
          _quoteAt = a;
        }
        return out;
      }
    }
    // a closing mark: right at the caret, or before a space just typed
    for (final at in [
      caret,
      if (caret > 0 && t.codeUnitAt(caret - 1) == 0x20) caret - 1,
    ]) {
      final head = t.substring(0, at);
      final c = _closing(head);
      if (c == null) continue;
      final (start, inner, type, typed) = c;
      String? url;
      if (type == Fmt.link) {
        url = linkUrlOk(typed!);
        if (url == null) continue;
      }
      // the opening mark's length: the words start right after it
      final open = switch (type) {
        Fmt.codeBlock => 3,
        Fmt.link || Fmt.code => 1,
        Fmt.italic when head.startsWith('__', start) => 2,
        Fmt.italic => 1,
        _ => 2,
      };
      return _wrapMarks(t, start, at, open, inner, type, url, caret);
    }
    return null;
  }

  // an empty quote line waits for its first word: the range starts there
  int? _quoteAt;

  // [start, end) held the marks around [inner], which starts [open] in.
  // the marks go, the words keep the style
  TextEditingValue _wrapMarks(
    String t,
    int start,
    int end,
    int open,
    String inner,
    String type,
    String? url,
    int caret,
  ) {
    final next = t.replaceRange(start, end, inner);
    // the ranges in the marks' place: as if the marks were deleted
    var spans = spansAfterEdit(
      _spans,
      t,
      t.replaceRange(start, start + open, ''),
    );
    final mid = t.replaceRange(start, start + open, '');
    spans = spansAfterEdit(spans, mid, next);
    var a = start, b = start + inner.length;
    if (type == Fmt.codeBlock) (a, b) = lineBounds(next, a, b);
    _spans = normalizeSpans([
      ...spans,
      FormatSpan(type, a, b, url: url),
    ], next.length);
    final moved = caret - (end - start - inner.length);
    return TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: moved.clamp(0, next.length)),
    );
  }

  TextEditingValue _apply(
    String t,
    int a,
    int b,
    String put, {
    required int caret,
    bool list = false,
  }) {
    final next = t.replaceRange(a, b, put);
    _spans = spansAfterEdit(_spans, t, next);
    if (list) _spans = _listSpans(next, _spans);
    return TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: caret.clamp(0, next.length)),
    );
  }

  // ---- drawing ----

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    if (_spans.isEmpty) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    final t = text;
    final cuts = <int>{0, t.length};
    for (final s in _spans) {
      cuts
        ..add(s.start)
        ..add(s.end);
    }
    final comp = withComposing && value.isComposingRangeValid
        ? value.composing
        : null;
    if (comp != null) {
      cuts
        ..add(comp.start)
        ..add(comp.end);
    }
    final at = cuts.where((c) => c >= 0 && c <= t.length).toList()..sort();
    final ink = style?.color ?? HaloColors.text;
    final kids = <InlineSpan>[];
    for (var i = 0; i + 1 < at.length; i++) {
      final a = at[i], b = at[i + 1];
      if (b <= a) continue;
      final on = {
        for (final s in _spans)
          if (s.start <= a && s.end >= b) s.type,
      };
      final inComp = comp != null && comp.start <= a && comp.end >= b;
      kids.add(
        TextSpan(
          text: t.substring(a, b),
          style: composerStyle(on, ink, composing: inComp),
        ),
      );
    }
    return TextSpan(style: style, children: kids);
  }
}

/// how a run of the composer looks with [on] over it
TextStyle? composerStyle(Set<String> on, Color ink, {bool composing = false}) {
  if (on.isEmpty && !composing) return null;
  final deco = <TextDecoration>[
    if (on.contains(Fmt.underline) || on.contains(Fmt.link) || composing)
      TextDecoration.underline,
    if (on.contains(Fmt.strike)) TextDecoration.lineThrough,
  ];
  final mono = on.contains(Fmt.code) || on.contains(Fmt.codeBlock);
  final wash = mono
      ? ink.withValues(alpha: 0.12)
      : on.contains(Fmt.spoiler)
      ? ink.withValues(alpha: 0.22)
      : on.contains(Fmt.quote)
      ? HaloColors.amber.withValues(alpha: 0.14)
      : null;
  return TextStyle(
    fontWeight: on.contains(Fmt.bold) ? FontWeight.w700 : null,
    fontStyle: on.contains(Fmt.italic) ? FontStyle.italic : null,
    decoration: deco.isEmpty ? null : TextDecoration.combine(deco),
    decorationColor: on.contains(Fmt.link) ? HaloColors.amber : null,
    color: on.contains(Fmt.link) ? HaloColors.amber : null,
    fontFamily: mono ? HaloType.monoFamily : null,
    fontFamilyFallback: mono ? HaloType.monoFallbackNow : null,
    backgroundColor: wash,
  );
}
