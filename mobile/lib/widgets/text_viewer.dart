// SPDX-License-Identifier: GPL-3.0-or-later
// a text or code file read inside kryfo: its words in a monospace face,
// line by line, never run, drawn or linked. read through the seal into
// memory, dropped as the lock goes up and read again once it lifts
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data' show BytesBuilder;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show SchedulerBinding;

import '../file_kind.dart';
import '../file_peek.dart' show looksLikeText, visibleText;
import '../file_save.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../picture_lock.dart' show picturesShut;
import '../theme.dart';
import 'ease_size.dart';
import 'file_actions.dart';
import 'file_find.dart';
import 'file_viewer_parts.dart';
import 'media_bubbles.dart' show humanFileSize;
import 'motion.dart' show motionStill;

/// the most of a file the reader takes in. a longer one says where it stops
const kTextViewMost = 2 << 20;

/// the extensions read as prose, each line in the way its own letters run;
/// everything else is code, left to right
const _proseExts = {'txt', 'md', 'srt', 'vtt', 'log', 'csv', 'tsv'};

Future<void> openTextFile(
  BuildContext context, {
  required String path,
  required String? name,
  required FileFacts facts,
  bool kept = false,
  String? from,
  Object? heroTag,
}) => openFileViewer(
  context,
  secure: kept,
  (_) => TextViewer(
    path: path,
    name: name,
    facts: facts,
    kept: kept,
    from: from,
    heroTag: heroTag,
  ),
);

/// the lines of [bytes] as the reader shows them, and whether some were
/// left out at the end
@visibleForTesting
({List<String> lines, bool cut}) textLinesOf(List<int> bytes, {int? whole}) {
  final cut = whole != null && whole > bytes.length;
  final text = utf8.decode(bytes, allowMalformed: true);
  final lines = const LineSplitter().convert(text).map(visibleText).toList();
  return (lines: lines, cut: cut);
}

/// the longest piece of a line one row draws: a minified file is one line
/// of megabytes, and one text of it would be laid out whole
const kTextRowMost = 4000;

/// one row the reader draws: its line's number on its first row, its
/// words, and where those words start in their line
typedef TextRow = ({int? n, String text, int line, int from});

/// [lines] as the reader's rows: a long line goes on in rows of its own
/// with no number of their own
@visibleForTesting
List<(int?, String)> textRowsOf(
  List<String> lines, {
  int most = kTextRowMost,
}) => [for (final r in textRowsAt(lines, most: most)) (r.n, r.text)];

/// the same, with each row's place in its line, for the search's marks
List<TextRow> textRowsAt(List<String> lines, {int most = kTextRowMost}) {
  final rows = <TextRow>[];
  for (var i = 0; i < lines.length; i++) {
    final l = lines[i];
    if (l.length <= most) {
      rows.add((n: i + 1, text: l, line: i, from: 0));
      continue;
    }
    for (var at = 0; at < l.length; at += most) {
      var end = at + most < l.length ? at + most : l.length;
      // never between the two halves of a surrogate pair
      if (end < l.length && (l.codeUnitAt(end) & 0xFC00) == 0xDC00) end--;
      rows.add((
        n: at == 0 ? i + 1 : null,
        text: l.substring(at, end),
        line: i,
        from: at,
      ));
      at = end - most;
    }
  }
  return rows;
}

/// the row each line starts on
List<int> firstRowsOf(List<TextRow> rows, int lines) {
  final first = List<int>.filled(lines, 0);
  for (var r = rows.length - 1; r >= 0; r--) {
    first[rows[r].line] = r;
  }
  return first;
}

/// the row a hit at [start] of [line] is drawn in
int rowOfHit(List<TextRow> rows, List<int> first, int line, int start) {
  var r = first[line];
  while (r + 1 < rows.length &&
      rows[r + 1].line == line &&
      rows[r + 1].from <= start) {
    r++;
  }
  return r;
}

class TextViewer extends StatefulWidget {
  final String path;
  final String? name;
  final FileFacts facts;
  final bool kept;
  final String? from;
  final Object? heroTag;
  const TextViewer({
    super.key,
    required this.path,
    required this.name,
    required this.facts,
    this.kept = false,
    this.from,
    this.heroTag,
  });

  @override
  State<TextViewer> createState() => _TextViewerState();
}

class _TextViewerState extends State<TextViewer> {
  List<String>? _lines;
  bool _cut = false;
  bool _binary = false;
  int? _size;
  bool _finding = false;
  final _view = GlobalKey<TextLinesViewState>();
  List<FindHit>? _hits;
  int _hit = 0;

  @override
  void initState() {
    super.initState();
    picturesShut.addListener(_lock);
    _read();
  }

  @override
  void dispose() {
    picturesShut.removeListener(_lock);
    super.dispose();
  }

  void _lock() {
    if (picturesShut.value) {
      if (mounted) {
        setState(() {
          _lines = null;
          _hits = null;
        });
      }
    } else {
      _read();
    }
  }

  Future<void> _read() async {
    final r = await readTextFile(widget.path);
    if (!mounted || picturesShut.value) return;
    setState(() {
      _binary = r.lines == null;
      _lines = r.lines;
      _cut = r.cut;
      _size = r.size;
    });
  }

  void _find(String words) {
    final lines = _lines;
    if (lines == null) return;
    final hits = words.trim().isEmpty ? null : findIn(lines, words);
    setState(() {
      _hits = hits;
      _hit = 0;
    });
    if (hits != null && hits.isNotEmpty) _show(hits.first);
  }

  void _step(int by) {
    final h = _hits;
    if (h == null || h.isEmpty) return;
    setState(() => _hit = (_hit + by) % h.length);
    _show(h[_hit]);
  }

  void _show(FindHit h) => _view.currentState?.showHit(h);

  @override
  Widget build(BuildContext context) {
    final facts = widget.facts;
    final shown = safeFileName(widget.name, facts: facts);
    final size = _size;
    final sub = [
      if (widget.from != null) l10n.fileFrom(widget.from!),
      if (size != null) humanFileSize(size),
      if (_lines != null) l10n.fileLines(_lines!.length, whole(_lines!.length)),
    ].join(' · ');
    final kept = widget.kept;
    return ColoredBox(
      color: HaloColors.ink,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ViewerShortFit(
              share: 0.24,
              child: FileViewerHead(
                shown: shown,
                facts: facts,
                sub: sub,
                heroTag: widget.heroTag,
                actions: [
                  if (_lines != null)
                    ViewerIconButton(
                      icon: Icons.search_rounded,
                      label: l10n.fileSearchIn,
                      on: _finding,
                      onTap: () => setState(() {
                        _finding = !_finding;
                        if (!_finding) _hits = null;
                      }),
                    ),
                ],
              ),
            ),
            EaseSize(
              duration: const Duration(milliseconds: 220),
              child: _finding
                  ? FileFindBar(
                      onWords: _find,
                      count: _hits?.length,
                      hit: _hit,
                      onUp: () => _step(-1),
                      onDown: () => _step(1),
                    )
                  : const SizedBox(width: double.infinity),
            ),
            Expanded(child: _body(context)),
            ViewerShortFit(
              share: 0.3,
              child: FileViewerBar(
                onForward: canForwardFile(widget.path, widget.name, kept: kept)
                    ? () => forwardFile(context, widget.path, widget.name)
                    : null,
                onSave: kept
                    ? null
                    : () => saveReceivedFile(context, widget.path, widget.name),
                onOpenWith: openWithTap(
                  context,
                  widget.path,
                  widget.name,
                  kept: kept,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    if (_binary) return FileCalmLine(l10n.fileNotWords);
    final lines = _lines;
    final still = motionStill(context);
    final h = _hits;
    return AnimatedSwitcher(
      duration: still ? Duration.zero : const Duration(milliseconds: 200),
      child: lines == null
          ? const SizedBox.expand(key: ValueKey('none'))
          : TextLinesView(
              key: _view,
              lines: lines,
              cut: _cut,
              prose: _proseExts.contains(widget.facts.ext),
              hits: h ?? const [],
              hit: h == null || h.isEmpty ? null : _hit,
            ),
    );
  }
}

/// what a text file reads as: its lines, whether some were left out at
/// its end, and its size. no lines: its bytes are not words
typedef TextRead = ({List<String>? lines, String? raw, bool cut, int? size});

/// the first [kTextViewMost] of [path] as lines, read as the app reads it
Future<TextRead> readTextFile(String path) async {
  final b = BytesBuilder(copy: false);
  int? size;
  try {
    size = await File(path).length();
    await for (final c in File(path).openRead(0, kTextViewMost)) {
      b.add(c);
    }
  } catch (_) {
    // gone: the page says it cannot be read
  }
  final bytes = b.takeBytes();
  try {
    if (!looksLikeText(bytes.take(8192).toList())) {
      return (lines: null, raw: null, cut: false, size: size);
    }
    final r = textLinesOf(bytes, whole: size);
    // the words as they are, tabs and all, for a table's own reader
    final raw = utf8.decode(bytes, allowMalformed: true);
    return (lines: r.lines, raw: raw, cut: r.cut, size: size);
  } finally {
    bytes.fillRange(0, bytes.length, 0);
  }
}

/// a calm line where a viewer has nothing to show
class FileCalmLine extends StatelessWidget {
  final String text;
  final IconData icon;
  const FileCalmLine(
    this.text, {
    super.key,
    this.icon = Icons.description_outlined,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 34, color: HaloColors.amber),
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: HaloType.sans(size: 14, color: HaloColors.text, height: 1.4),
          ),
        ],
      ),
    ),
  );
}

/// a text file's lines, numbered, wrapped, with the search's hits marked.
/// only the rows in view are laid out, so a long file scrolls as a short one
class TextLinesView extends StatefulWidget {
  final List<String> lines;
  final bool cut;
  final bool prose;
  final List<FindHit> hits;
  final int? hit;
  const TextLinesView({
    super.key,
    required this.lines,
    required this.cut,
    required this.prose,
    this.hits = const [],
    this.hit,
  });

  @override
  State<TextLinesView> createState() => TextLinesViewState();
}

class TextLinesViewState extends State<TextLinesView> {
  late var _rows = textRowsAt(widget.lines);
  late var _first = firstRowsOf(_rows, widget.lines.length);
  final _scroll = ScrollController();
  // the row a jump is bound for, keyed so it can be brought into view
  int? _target;
  final _targetKey = GlobalKey();
  // the rows' heights as last guessed, for jumps far off
  List<double>? _tops;
  double _width = 0;
  // the rows built in the last frame, to steer by when the guess was off
  int _lo = 0, _hi = -1;
  Duration? _stamp;

  /// whether the hit in view is laid out inside the screen
  @visibleForTesting
  bool get hitInView {
    final box = _targetKey.currentContext?.findRenderObject() as RenderBox?;
    final view = context.findRenderObject() as RenderBox?;
    if (box == null || view == null || !box.attached) return false;
    final top = box.localToGlobal(Offset.zero, ancestor: view).dy;
    return top >= 0 && top + box.size.height <= view.size.height + 1;
  }

  @override
  void didUpdateWidget(TextLinesView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lines != widget.lines) {
      _rows = textRowsAt(widget.lines);
      _first = firstRowsOf(_rows, widget.lines.length);
      _tops = null;
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  TextStyle get _style => HaloType.mono(
    size: 12.5,
    color: HaloColors.text,
    weight: FontWeight.w400,
  ).copyWith(height: 1.5);

  /// brings [h] into view: a guess at its place first, then exactly once
  /// its row is laid out
  void showHit(FindHit h) {
    final row = rowOfHit(_rows, _first, h.at, h.start);
    setState(() => _target = row);
    if (!_scroll.hasClients) return;
    final ctx = _targetKey.currentContext;
    if (ctx == null) {
      final tops = _tops ??= _guessTops();
      final view = _scroll.position.viewportDimension;
      final to = (tops[row] - view * 0.3).clamp(
        0.0,
        _scroll.position.maxScrollExtent,
      );
      _scroll.jumpTo(to);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _settle(row, 0));
  }

  void _settle(int row, int tries) {
    if (!mounted || _target != row) return;
    final ctx = _targetKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        alignment: 0.3,
        duration: motionStill(context)
            ? Duration.zero
            : const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    // the guess was off: steer by the rows that were built, at their own
    // height, until it is there
    if (tries > 40 || !_scroll.hasClients) return;
    final p = _scroll.position;
    final lo = _lo, hi = _hi;
    if (hi < lo) return;
    final each = p.viewportDimension / (hi - lo + 1).clamp(1, 1 << 20);
    final by = row < lo ? -(lo - row + 2) * each : (row - hi + 2) * each;
    final to = (p.pixels + by).clamp(0.0, p.maxScrollExtent);
    if (to == p.pixels) return;
    _scroll.jumpTo(to);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _settle(row, tries + 1),
    );
  }

  // where each row starts, guessed from its length: the face is monospace
  List<double> _guessTops() {
    final scaler = MediaQuery.textScalerOf(context);
    final line = scaler.scale(12.5) * 1.5;
    final tp = TextPainter(
      text: TextSpan(text: '0000000000', style: _style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();
    final adv = tp.width / 10;
    tp.dispose();
    final per = adv <= 0 ? 80 : (_width / adv).floor().clamp(8, 4000);
    final tops = List<double>.filled(_rows.length + 1, 0);
    var y = 10.0;
    for (var i = 0; i < _rows.length; i++) {
      tops[i] = y;
      final n = _rows[i].text.length;
      y += line * (n == 0 ? 1 : (n + per - 1) ~/ per);
    }
    tops[_rows.length] = y;
    return tops;
  }

  @override
  Widget build(BuildContext context) {
    final style = _style;
    final gutter = HaloType.mono(
      size: 11,
      color: HaloColors.text,
      weight: FontWeight.w400,
    ).copyWith(height: 1.65);
    final lines = widget.lines;
    final rows = _rows;
    final cut = widget.cut;
    final prose = widget.prose;
    final digits = whole(lines.length).length;
    final scaler = MediaQuery.textScalerOf(context);
    final gutterW = scaler.scale(11) * 0.62 * digits + 16;
    // each row's hits, the one in view told apart
    final marks = <int, List<(int, int, bool)>>{};
    final hits = widget.hits;
    for (var i = 0; i < hits.length; i++) {
      final h = hits[i];
      final r = rowOfHit(rows, _first, h.at, h.start);
      final from = rows[r].from;
      (marks[r] ??= []).add((h.start - from, h.end - from, i == widget.hit));
    }
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth - gutterW - 14;
        if (w != _width) {
          _width = w;
          _tops = null;
        }
        return Scrollbar(
          controller: _scroll,
          interactive: true,
          child: ListView.builder(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(0, 10, 14, 24),
            itemCount: rows.length + (cut ? 1 : 0),
            itemBuilder: (_, i) {
              final now = SchedulerBinding.instance.currentSystemFrameTimeStamp;
              if (now != _stamp) {
                _stamp = now;
                _lo = i;
                _hi = i;
              } else {
                if (i < _lo) _lo = i;
                if (i > _hi) _hi = i;
              }
              if (i == rows.length) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Text(
                    l10n.fileShowsFirst(humanFileSize(kTextViewMost)),
                    style: HaloType.sans(size: 12.5, color: HaloColors.text),
                  ),
                );
              }
              final r = rows[i];
              final l = r.text;
              return Directionality(
                key: i == _target ? _targetKey : null,
                // code runs left to right in every language
                textDirection: TextDirection.ltr,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExcludeSemantics(
                      child: SizedBox(
                        width: gutterW,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Text(
                            r.n == null ? '' : whole(r.n!),
                            textAlign: TextAlign.right,
                            style: gutter,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text.rich(
                        markedSpan(
                          l.isEmpty ? ' ' : l,
                          style,
                          marks[i] ?? const [],
                        ),
                        textDirection: prose
                            ? (writtenDir(l) ?? TextDirection.ltr)
                            : TextDirection.ltr,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
