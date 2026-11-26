// SPDX-License-Identifier: GPL-3.0-or-later
// finding words in a file the viewers read as text or as a table: what is
// typed is looked for as it is, in any case, never as a pattern. the bar
// sits under the viewer's head, with the hit in view of all hits and the
// way up and down
import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../theme.dart';
import 'file_viewer_parts.dart' show ViewerIconButton;

/// the most hits one search keeps: past it the count says so
const kFindMost = 10000;

/// how long typing rests before the search runs
const kFindRest = Duration(milliseconds: 180);

/// one hit: in which line (or cell), and where in it
typedef FindHit = ({int at, int start, int end});

/// where [words] are in [texts], in order, at most [most]. a search with
/// nothing in it finds nothing
List<FindHit> findIn(List<String> texts, String words, {int most = kFindMost}) {
  final w = words.trim();
  if (w.isEmpty) return const [];
  // the words as they are typed, never a pattern
  final re = RegExp(RegExp.escape(w), caseSensitive: false, unicode: true);
  final hits = <FindHit>[];
  for (var i = 0; i < texts.length; i++) {
    final t = texts[i];
    if (t.length < w.length) continue;
    for (final m in re.allMatches(t)) {
      if (m.end == m.start) continue;
      hits.add((at: i, start: m.start, end: m.end));
      if (hits.length >= most) return hits;
    }
  }
  return hits;
}

/// "3 / 17", or "1 / 10,000+" when the search stopped at its most
String findCountLine(int hit, int count) => l10n.filePageOf(
  whole(hit + 1),
  count >= kFindMost ? '${whole(kFindMost)}+' : whole(count),
);

/// the search's own row: words, where the hit is, up and down
class FileFindBar extends StatefulWidget {
  final ValueChanged<String> onWords;
  // null: nothing looked for yet
  final int? count;
  final int hit;
  final VoidCallback onUp;
  final VoidCallback onDown;
  const FileFindBar({
    super.key,
    required this.onWords,
    required this.count,
    required this.hit,
    required this.onUp,
    required this.onDown,
  });

  @override
  State<FileFindBar> createState() => _FileFindBarState();
}

class _FileFindBarState extends State<FileFindBar> {
  final _words = TextEditingController();
  Timer? _rest;

  @override
  void dispose() {
    _rest?.cancel();
    _words.dispose();
    super.dispose();
  }

  void _typed(String w) {
    _rest?.cancel();
    _rest = Timer(kFindRest, () => widget.onWords(w));
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.count;
    final line = n == null
        ? null
        : n == 0
        ? l10n.chatNoMatches
        : findCountLine(widget.hit, n);
    final more = (n ?? 0) > 1;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 8, 6),
      decoration: BoxDecoration(
        color: HaloColors.surface,
        border: Border(bottom: BorderSide(color: HaloColors.line)),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 19, color: HaloColors.amber),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _words,
              enableIMEPersonalizedLearning: false,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: _typed,
              // enter goes on to the next hit, as a computer's find does
              onSubmitted: (w) {
                _rest?.cancel();
                if (widget.count == null) {
                  widget.onWords(w);
                } else {
                  widget.onDown();
                }
              },
              style: HaloType.sans(size: 14.5, color: HaloColors.text),
              cursorColor: HaloColors.amber,
              decoration: InputDecoration(
                isDense: true,
                hintText: l10n.fileFindHint,
                hintStyle: HaloType.sans(size: 14.5, color: HaloColors.text2),
                border: InputBorder.none,
              ),
            ),
          ),
          if (line != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 6, end: 4),
              child: Text(
                line,
                style: HaloType.mono(size: 11, color: HaloColors.text),
              ),
            ),
          ViewerIconButton(
            icon: Icons.keyboard_arrow_up_rounded,
            label: l10n.chatPreviousMatch,
            onTap: more ? widget.onUp : null,
          ),
          const SizedBox(width: 4),
          ViewerIconButton(
            icon: Icons.keyboard_arrow_down_rounded,
            label: l10n.chatNextMatch,
            onTap: more ? widget.onDown : null,
          ),
        ],
      ),
    );
  }
}

/// [text] with the hits in it marked: the one in view in the accent, the
/// rest in its soft wash
TextSpan markedSpan(
  String text,
  TextStyle style,
  List<(int, int, bool)> marks,
) {
  if (marks.isEmpty) return TextSpan(text: text, style: style);
  final spans = <TextSpan>[];
  var at = 0;
  for (final (s, e, now) in marks) {
    final start = s.clamp(at, text.length);
    final end = e.clamp(start, text.length);
    if (start > at) spans.add(TextSpan(text: text.substring(at, start)));
    if (end > start) {
      spans.add(
        TextSpan(
          text: text.substring(start, end),
          style: now
              ? TextStyle(
                  color: HaloColors.onAmber,
                  backgroundColor: HaloColors.amber,
                )
              : TextStyle(backgroundColor: HaloColors.amberSoft),
        ),
      );
    }
    at = end;
  }
  if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
  return TextSpan(style: style, children: spans);
}
