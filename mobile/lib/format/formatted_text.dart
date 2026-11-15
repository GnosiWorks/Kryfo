// SPDX-License-Identifier: GPL-3.0-or-later
// a message's words with their formatting. bold, italic, underline and
// strike as styles; code in the mono font on a 12% wash of the bubble's text
// colour; a spoiler as a field of drifting dots that a tap opens from the
// finger outwards in 320 ms and the lock closes again; a quote with a 3 px
// bar and a soft wash, amber in theirs, ink in ours; a list with its
// bullets hanging; a code block with a Code label and a Copy button that
// says Copied for 1.6 s. a link whose words hide its address asks first
// (link_sheet.dart). a message with no formatting is drawn as before
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';

import '../cjk_locale.dart' show withHan;
import '../l10n/l10n.dart';
import '../lock_guard.dart' show LockGuard;
import '../lock_state.dart' show lockState;
import '../theme.dart';
import '../widgets/motion.dart';
import 'format_spans.dart';
import 'format_store.dart';
import 'link_sheet.dart';

/// a bubble's words: formatted when the cache holds ranges for them, else
/// [plain], as the bubble drew them before
class FormattedBody extends StatelessWidget {
  // whose ranges: the message's uid, chat and sender (format_lane's
  // bubbleFormatKey)
  final FormatKey? fkey;
  final String text;
  final TextStyle style;
  final bool onAmber;
  final Color linkColor;
  final Widget plain;
  const FormattedBody({
    super.key,
    required this.fkey,
    required this.text,
    required this.style,
    required this.onAmber,
    required this.linkColor,
    required this.plain,
  });

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: formatCache,
    builder: (context, _) {
      final k = fkey;
      // until its ranges are read no spoiler is known: the words keep their
      // place but are not drawn or read out, so none shows for a frame
      if (!formatCache.known(k, text)) {
        return IgnorePointer(
          child: ExcludeSemantics(child: Opacity(opacity: 0, child: plain)),
        );
      }
      final spans = formatCache.of(k, text);
      if (spans.isEmpty) return plain;
      return FormattedText(
        text: text,
        spans: spans,
        style: style,
        onAmber: onAmber,
        linkColor: linkColor,
        revealKey: k == null ? null : '${k.uid}|${k.chat}|${k.from}',
      );
    },
  );
}

// spoilers opened, by message and place: all closed again at the lock
final _opened = <String>{};
bool _watchingLock = false;
void _watchLock() {
  if (_watchingLock) return;
  _watchingLock = true;
  lockState.addListener(() {
    if (lockState.locked) _opened.clear();
  });
}

@visibleForTesting
void closeAllSpoilers() => _opened.clear();

/// a guard over a link's tap in place of the app's lock
@visibleForTesting
LockGuard? linkGuardForTest;

enum _Block { text, quote, list, code }

/// past this many code units, or lines, a message's formatting is not drawn
const kFormatDrawMost = 8000;
const kFormatLinesMost = 200;

/// the dots one bubble's spoilers draw in a frame, all of them together
const kSpoilerDotsMost = 1500;

/// lines with a spoiler one bubble draws with dots; past it, plain and masked
const kSpoilerRunsMost = 8;

class FormattedText extends StatelessWidget {
  final String text;
  final List<FormatSpan> spans;
  final TextStyle style;
  final bool onAmber;
  final Color linkColor;
  // what an opened spoiler is remembered by
  final String? revealKey;
  const FormattedText({
    super.key,
    required this.text,
    required this.spans,
    required this.style,
    required this.onAmber,
    required this.linkColor,
    this.revealKey,
  });

  @override
  Widget build(BuildContext context) {
    // a very long one is drawn plain, its spoilers masked: what it costs to
    // draw stays bounded whatever a contact sends
    if (text.length > kFormatDrawMost ||
        '\n'.allMatches(text).length >= kFormatLinesMost) {
      return _plainMasked();
    }
    // whole lines, each with the block it is in
    final lines = <(int, int, _Block, FormatSpan?)>[];
    var l = 0;
    while (l <= text.length) {
      var e = text.indexOf('\n', l);
      if (e < 0) e = text.length;
      FormatSpan? code;
      var kind = _Block.text;
      for (final s in spans) {
        if (!s.isBlock) continue;
        final touches = s.start <= e && s.end >= l && (s.end > l || e == l);
        if (!touches || (s.start == e && e > l)) continue;
        if (s.type == Fmt.codeBlock) {
          kind = _Block.code;
          code = s;
          break;
        }
        if (s.type == Fmt.quote) kind = _Block.quote;
        if (s.type == Fmt.list && kind != _Block.quote) kind = _Block.list;
      }
      lines.add((l, e, kind, code));
      l = e + 1;
    }
    // runs of lines of one kind (one code block each). list lines stand
    // alone, each with its own bullet
    final runs = <(int, int, _Block, FormatSpan?)>[];
    for (final ln in lines) {
      if (runs.isNotEmpty) {
        final last = runs.last;
        if (last.$3 == ln.$3 &&
            ln.$3 != _Block.list &&
            identical(last.$4, ln.$4)) {
          runs[runs.length - 1] = (last.$1, ln.$2, last.$3, last.$4);
          continue;
        }
      }
      runs.add(ln);
    }
    // lines that hold a spoiler share the bubble's dots: past a few, each
    // with its own drift, the bubble draws plain with its spoilers masked
    final dusted = [
      for (final r in runs)
        if (r.$3 != _Block.code &&
            spans.any(
              (x) => x.type == Fmt.spoiler && x.start < r.$2 && x.end > r.$1,
            ))
          r,
    ].length;
    if (dusted > kSpoilerRunsMost) return _plainMasked();
    final budget = kSpoilerDotsMost ~/ math.max(1, dusted);
    final kids = <Widget>[];
    for (final r in runs) {
      kids.add(_run(context, r.$1, r.$2, r.$3, budget));
    }
    if (kids.length == 1) return kids.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: kids,
    );
  }

  Widget _plainMasked() {
    final shown = maskSpoilers(text, spans);
    return Text(
      shown,
      style: withHan(style, shown),
      textDirection: writtenDir(shown),
    );
  }

  Widget _inline(int a, int b, int budget) => InlineFormatted(
    text: text,
    from: a,
    to: b,
    spans: spans,
    style: style,
    onAmber: onAmber,
    linkColor: linkColor,
    revealKey: revealKey,
    dotBudget: budget,
  );

  Widget _run(BuildContext context, int a, int b, _Block kind, int budget) {
    switch (kind) {
      case _Block.text:
        return _inline(a, b, budget);
      case _Block.quote:
        final bar = onAmber ? HaloColors.onAmber : HaloColors.amber;
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsetsDirectional.fromSTEB(9, 3, 8, 3),
          decoration: BoxDecoration(
            color: onAmber
                ? HaloColors.onAmber.withValues(alpha: 0.10)
                : HaloColors.amberSoft,
            borderRadius: const BorderRadiusDirectional.only(
              topStart: Radius.circular(3),
              bottomStart: Radius.circular(3),
              topEnd: Radius.circular(8),
              bottomEnd: Radius.circular(8),
            ).resolve(Directionality.of(context)),
            border: BorderDirectional(start: BorderSide(color: bar, width: 3)),
          ),
          child: _inline(a, b, budget),
        );
      case _Block.list:
        // the bullet the words carry hangs in the margin
        final hasMark = text.startsWith(kListMark, a);
        final from = hasMark ? a + kListMark.length : a;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 1),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 20,
                child: Text('•', style: style, textAlign: TextAlign.center),
              ),
              Flexible(child: _inline(from, b, budget)),
            ],
          ),
        );
      case _Block.code:
        return CodeBlock(
          code: text.substring(a, b),
          onAmber: onAmber,
          ink: style.color ?? HaloColors.text,
        );
    }
  }
}

/// words [from] to [to] of [text] with the inline ranges over them
class InlineFormatted extends StatefulWidget {
  final String text;
  final int from;
  final int to;
  final List<FormatSpan> spans;
  final TextStyle style;
  final bool onAmber;
  final Color linkColor;
  final String? revealKey;
  // the dots these words' spoilers may draw in a frame
  final int dotBudget;
  const InlineFormatted({
    super.key,
    required this.text,
    required this.from,
    required this.to,
    required this.spans,
    required this.style,
    required this.onAmber,
    required this.linkColor,
    this.revealKey,
    this.dotBudget = kSpoilerDotsMost,
  });

  @override
  State<InlineFormatted> createState() => _InlineFormattedState();
}

class _InlineFormattedState extends State<InlineFormatted>
    with TickerProviderStateMixin {
  final _textKey = GlobalKey();
  final List<GestureRecognizer> _taps = [];
  // the dots' drift, made only for words with a spoiler
  AnimationController? _driftC;
  AnimationController get _drift => _driftC ??= AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  // where the closed words sit, worked out once per layout
  final _boxes = SpoilerBoxes();
  // spoilers opening: start offset to (controller, where the finger was)
  final Map<int, (AnimationController, Offset?)> _opening = {};

  @override
  void initState() {
    super.initState();
    _watchLock();
    lockState.addListener(_lockChanged);
  }

  void _lockChanged() {
    if (lockState.locked && mounted) setState(() {});
  }

  @override
  void dispose() {
    lockState.removeListener(_lockChanged);
    _drop();
    _driftC?.dispose();
    for (final o in _opening.values) {
      o.$1.dispose();
    }
    super.dispose();
  }

  void _drop() {
    for (final t in _taps) {
      t.dispose();
    }
    _taps.clear();
  }

  String _key(int start) =>
      '${widget.revealKey ?? identityHashCode(widget)}:$start';

  bool _isOpen(int start) => _opened.contains(_key(start));

  void _open(int start, Offset? at) {
    if (_isOpen(start)) return;
    HapticFeedback.selectionClick();
    _opened.add(_key(start));
    final still = motionStill(context);
    final c = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: still ? 120 : 320),
    );
    _opening[start]?.$1.dispose();
    _opening[start] = (c, at);
    c.forward().whenComplete(() {
      if (!mounted) return;
      setState(() {
        _opening.remove(start)?.$1.dispose();
      });
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    _drop();
    final w = widget;
    final t = w.text;
    final a = w.from, b = w.to;
    final inside = [
      for (final s in w.spans)
        if (!s.isBlock && s.end > a && s.start < b) s,
    ];
    final cuts = <int>{a, b};
    for (final s in inside) {
      cuts
        ..add(math.max(a, s.start))
        ..add(math.min(b, s.end));
    }
    final at = cuts.toList()..sort();
    final ink = w.style.color ?? HaloColors.text;
    final hidden = <(int, int, int)>[]; // (from, to, spoiler start)
    final kids = <InlineSpan>[];
    for (var i = 0; i + 1 < at.length; i++) {
      final x = at[i], y = at[i + 1];
      if (y <= x) continue;
      final on = [
        for (final s in inside)
          if (s.start <= x && s.end >= y) s,
      ];
      final types = {for (final s in on) s.type};
      final spoiler = on.where((s) => s.type == Fmt.spoiler).firstOrNull;
      final link = on.where((s) => s.type == Fmt.link).firstOrNull;
      final closed = spoiler != null && !_isOpen(spoiler.start);
      final opening = spoiler == null ? null : _opening[spoiler.start];
      if (spoiler != null && (closed || opening != null)) {
        hidden.add((x - a, y - a, spoiler.start));
      }
      GestureRecognizer? tap;
      if (spoiler != null && closed) {
        final start = spoiler.start;
        tap = TapGestureRecognizer()
          ..onTap = () {}
          ..onTapUp = (d) {
            _open(start, d.localPosition);
          };
      } else if (link != null) {
        final words = t.substring(link.start, link.end);
        final url = link.url!;
        tap = TapGestureRecognizer()
          ..onTap = () =>
              openFormattedLink(context, words, url, guard: linkGuardForTest);
      }
      if (tap != null) _taps.add(tap);
      final textAlpha = opening != null
          ? opening.$1.value
          : closed
          ? 0.0
          : 1.0;
      kids.add(
        TextSpan(
          text: t.substring(x, y),
          recognizer: tap,
          semanticsLabel: closed ? l10n.fmtSpoilerHidden : null,
          style: _style(types, ink, textAlpha, link != null),
        ),
      );
    }
    final rich = Text.rich(
      key: _textKey,
      TextSpan(style: w.style, children: kids),
      textDirection: writtenDir(t.substring(a, b)),
    );
    if (hidden.isEmpty) {
      if (_driftC?.isAnimating ?? false) _driftC!.stop();
      return rich;
    }
    final still = motionStill(context);
    if (!still && !_drift.isAnimating) _drift.repeat();
    if (still && _drift.isAnimating) _drift.stop();
    return CustomPaint(
      foregroundPainter: SpoilerDots(
        textKey: _textKey,
        boxes: _boxes,
        budget: w.dotBudget,
        ranges: hidden,
        drift: _drift,
        opening: {
          for (final e in _opening.entries)
            e.key: (e.value.$1.value, e.value.$2),
        },
        dot: w.onAmber ? HaloColors.onAmber : HaloColors.text,
        ground: w.onAmber
            ? Color.alphaBlend(
                HaloColors.onAmber.withValues(alpha: 0.16),
                HaloColors.amber,
              )
            : Color.alphaBlend(
                HaloColors.text.withValues(alpha: 0.14),
                HaloColors.bubbleIn,
              ),
        repaint: Listenable.merge([
          _drift,
          for (final o in _opening.values) o.$1,
        ]),
      ),
      child: rich,
    );
  }

  TextStyle _style(Set<String> on, Color ink, double alpha, bool link) {
    final deco = <TextDecoration>[
      if (on.contains(Fmt.underline) || link) TextDecoration.underline,
      if (on.contains(Fmt.strike)) TextDecoration.lineThrough,
    ];
    final code = on.contains(Fmt.code);
    final colour = link ? widget.linkColor : ink;
    return TextStyle(
      fontWeight: on.contains(Fmt.bold)
          ? FontWeight.w700
          : link
          ? FontWeight.w600
          : null,
      fontStyle: on.contains(Fmt.italic) ? FontStyle.italic : null,
      decoration: deco.isEmpty ? null : TextDecoration.combine(deco),
      decorationColor: colour.withValues(alpha: alpha),
      color: colour.withValues(alpha: alpha * colour.a),
      fontFamily: code ? HaloType.monoFamily : null,
      fontFamilyFallback: code ? HaloType.monoFallbackNow : null,
      fontSize: code ? (widget.style.fontSize ?? 15) * 0.88 : null,
      backgroundColor: code ? ink.withValues(alpha: 0.12 * alpha) : null,
    );
  }
}

/// the dots over closed spoilers: a soft ground and two drifting grids of
/// dots. one opening clears from the finger outwards
/// the boxes of a paragraph's closed words, kept while its layout and the
/// ranges stay the same: a frame of drift never asks the paragraph again
class SpoilerBoxes {
  Size? _size;
  List<(int, int, int)>? _ranges;
  List<List<TextBox>> _boxes = const [];
  // the dots each box draws, out of the bubble's kSpoilerDotsMost
  List<List<int>> _dots = const [];

  int _budget = kSpoilerDotsMost;

  void _update(RenderParagraph para, List<(int, int, int)> ranges, int most) {
    if (_size == para.size &&
        _budget == most &&
        _ranges != null &&
        _ranges!.length == ranges.length &&
        Iterable.generate(
          ranges.length,
        ).every((i) => _ranges![i] == ranges[i])) {
      return;
    }
    _size = para.size;
    _ranges = ranges;
    _budget = most;
    _boxes = [
      for (final (from, to, _) in ranges)
        para.getBoxesForSelection(
          TextSelection(baseOffset: from, extentOffset: to),
        ),
    ];
    final want = [
      for (final bs in _boxes)
        [
          for (final b in bs)
            (b.toRect().inflate(1.5).size.width *
                    b.toRect().inflate(1.5).size.height /
                    14)
                .round()
                .clamp(4, 400),
        ],
    ];
    final total = want.fold<int>(0, (n, l) => n + l.fold(0, (m, x) => m + x));
    final scale = total <= most ? 1.0 : most / total;
    _dots = [
      for (final l in want) [for (final n in l) (n * scale).floor()],
    ];
  }

  /// the dots drawn in the last frame, for tests
  @visibleForTesting
  int get dots => _dots.fold(0, (n, l) => n + l.fold(0, (m, x) => m + x));
}

class SpoilerDots extends CustomPainter {
  final GlobalKey textKey;
  final SpoilerBoxes boxes;
  final int budget;
  final List<(int, int, int)> ranges;
  final Animation<double> drift;
  // spoiler start to (how far open, where the finger was)
  final Map<int, (double, Offset?)> opening;
  final Color dot;
  final Color ground;
  SpoilerDots({
    required this.textKey,
    required this.boxes,
    this.budget = kSpoilerDotsMost,
    required this.ranges,
    required this.drift,
    required this.opening,
    required this.dot,
    required this.ground,
    super.repaint,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final ro = textKey.currentContext?.findRenderObject();
    if (ro is! RenderParagraph || !ro.hasSize) return;
    final para = ro;
    final phase = drift.value * 2 * math.pi;
    boxes._update(para, ranges, budget);
    for (final (ri, (_, _, start)) in ranges.indexed) {
      final boxes = this.boxes._boxes[ri];
      final dots = this.boxes._dots[ri];
      final open = opening[start];
      final p = open?.$1 ?? 0;
      Offset? finger = open?.$2;
      var far = 1.0;
      if (open != null) {
        finger ??= boxes.isEmpty ? Offset.zero : boxes.first.toRect().center;
        for (final bx in boxes) {
          final r = bx.toRect();
          for (final c in [
            r.topLeft,
            r.topRight,
            r.bottomLeft,
            r.bottomRight,
          ]) {
            far = math.max(far, (c - finger).distance);
          }
        }
      }
      final reach = p * (far + 14);
      for (var i = 0; i < boxes.length; i++) {
        final r = boxes[i].toRect().inflate(1.5);
        if (open == null) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(r, const Radius.circular(5)),
            Paint()..color = ground,
          );
        } else {
          canvas.drawRRect(
            RRect.fromRectAndRadius(r, const Radius.circular(5)),
            Paint()..color = ground.withValues(alpha: ground.a * (1 - p)),
          );
        }
        final rnd = math.Random(start * 31 + i);
        final n = dots[i];
        final paint = Paint();
        for (var k = 0; k < n; k++) {
          final bx = r.left + rnd.nextDouble() * r.width;
          final by = r.top + rnd.nextDouble() * r.height;
          final ph = rnd.nextDouble() * 2 * math.pi;
          final amp = 0.6 + rnd.nextDouble() * 1.2;
          var x = bx + math.cos(phase + ph) * amp;
          var y = by + math.sin(phase * 1.3 + ph) * amp;
          var alpha = 0.5 + 0.5 * math.sin(phase + ph * 2).abs();
          if (open != null) {
            final d = (Offset(bx, by) - finger!).distance;
            if (d < reach) {
              // swept out from the finger, fading
              final k2 = ((reach - d) / 14).clamp(0.0, 1.0);
              final away = Offset(bx, by) - finger;
              final dir = away.distance == 0
                  ? Offset.zero
                  : away / away.distance;
              x += dir.dx * 10 * k2;
              y += dir.dy * 10 * k2;
              alpha *= 1 - k2;
            }
          }
          if (alpha <= 0.02) continue;
          if (x < r.left || x > r.right || y < r.top || y > r.bottom) continue;
          paint.color = dot.withValues(alpha: alpha * 0.9);
          canvas.drawCircle(Offset(x, y), k.isEven ? 0.9 : 0.7, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(SpoilerDots old) => true;
}

/// a code block: a Code label, a Copy button that says Copied for 1.6 s
class CodeBlock extends StatefulWidget {
  final String code;
  final bool onAmber;
  final Color ink;
  const CodeBlock({
    super.key,
    required this.code,
    required this.onAmber,
    required this.ink,
  });

  @override
  State<CodeBlock> createState() => _CodeBlockState();
}

class _CodeBlockState extends State<CodeBlock>
    with SingleTickerProviderStateMixin {
  Timer? _back;
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  );

  @override
  void dispose() {
    _back?.cancel();
    _pop.dispose();
    super.dispose();
  }

  void _copy() {
    if (_back != null) return;
    Clipboard.setData(ClipboardData(text: widget.code));
    HapticFeedback.selectionClick();
    _pop.forward(from: 0);
    setState(() {
      _back = Timer(const Duration(milliseconds: 1600), () {
        if (mounted) setState(() => _back = null);
      });
    });
  }

  static final _popScale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.08), weight: 50),
    TweenSequenceItem(tween: Tween(begin: 1.08, end: 1.0), weight: 50),
  ]);

  @override
  Widget build(BuildContext context) {
    final ink = widget.ink;
    final done = _back != null;
    final still = motionStill(context);
    final label = HaloType.mono(
      size: 10.5,
      color: ink,
      weight: FontWeight.w500,
    );
    final copy = Semantics(
      button: true,
      label: done ? l10n.fmtCopied : l10n.fmtCopyCode,
      excludeSemantics: true,
      onTap: _copy,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _copy,
        child: AnimatedBuilder(
          animation: _pop,
          builder: (_, child) => Transform.scale(
            scale: still || !_pop.isAnimating
                ? 1
                : _popScale.transform(Curves.easeOut.transform(_pop.value)),
            child: child,
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 160),
            child: Padding(
              key: ValueKey(done),
              padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 10, 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    done ? Icons.check_rounded : Icons.copy_rounded,
                    size: 13,
                    color: ink,
                  ),
                  const SizedBox(width: 4),
                  Text(done ? l10n.fmtCopied : l10n.fmtCopy, style: label),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 5, 0, 3),
      constraints: const BoxConstraints(minWidth: 190),
      decoration: BoxDecoration(
        color: ink.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(10, 28, 10, 9),
            child: Text(
              widget.code,
              textDirection: TextDirection.ltr,
              style: HaloType.mono(
                size: 12.5,
                color: ink,
              ).copyWith(height: 1.5),
            ),
          ),
          PositionedDirectional(
            start: 10,
            top: 7,
            child: Text(l10n.fmtCodeLabel, style: label),
          ),
          PositionedDirectional(end: 0, top: 0, child: copy),
        ],
      ),
    );
  }
}
