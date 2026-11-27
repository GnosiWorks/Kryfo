// SPDX-License-Identifier: GPL-3.0-or-later
// a csv or tsv file read inside kryfo as a table: its column names held at
// the top, the rows under them scrolling both ways, numbers set right, a
// tap on a row showing all of it. only the rows in view are laid out, so
// a file of a hundred thousand rows scrolls as one of ten. its words are
// words: no formula is worked out, nothing is linked. read through the
// seal, dropped as the lock goes up and read again once it lifts
import 'dart:async';

import 'package:flutter/foundation.dart' show compute, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../csv_read.dart';
import '../file_kind.dart';
import '../file_peek.dart' show visibleText;
import '../file_save.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../picture_lock.dart' show picturesShut;
import '../theme.dart';
import 'ease_size.dart';
import 'file_actions.dart';
import 'file_find.dart';
import 'file_viewer_parts.dart';
import 'halo_sheet.dart';
import 'media_bubbles.dart' show humanFileSize;
import 'motion.dart' show motionStill;
import 'press_scale.dart';
import 'sheet_handle.dart';
import 'text_viewer.dart';

/// the extensions the table viewer opens
const kTableViewExts = {'csv', 'tsv'};

Future<void> openTableFile(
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
  (_) => TableViewer(
    path: path,
    name: name,
    facts: facts,
    kept: kept,
    from: from,
    heroTag: heroTag,
  ),
);

CsvTable _readApart(({String text, String? sep, bool cut}) a) {
  final t = readCsv(a.text, sep: a.sep, cut: a.cut);
  // no mark that turns words around, no control character: a cell reads
  // as what it is, as the text viewer's lines do
  for (final r in [if (t.head != null) t.head!, ...t.rows]) {
    for (var c = 0; c < r.length; c++) {
      r[c] = visibleText(r[c]);
    }
  }
  return t;
}

/// [text] read as a table off the ui isolate. tests put their own in
@visibleForTesting
Future<CsvTable> Function(String text, String ext, bool cut) readTableText =
    (text, ext, cut) => compute(_readApart, (
      text: text,
      sep: ext == 'tsv' ? '\t' : null,
      cut: cut,
    ));

class TableViewer extends StatefulWidget {
  final String path;
  final String? name;
  final FileFacts facts;
  final bool kept;
  final String? from;
  final Object? heroTag;
  const TableViewer({
    super.key,
    required this.path,
    required this.name,
    required this.facts,
    this.kept = false,
    this.from,
    this.heroTag,
  });

  @override
  State<TableViewer> createState() => TableViewerState();
}

class TableViewerState extends State<TableViewer> {
  List<String>? _lines;
  CsvTable? _table;
  bool _cut = false;
  bool _binary = false;
  int? _size;
  // its words as they are, line by line, in place of the table
  bool _asText = false;
  bool _finding = false;
  List<FindHit>? _hits;
  int _hit = 0;
  final _grid = GlobalKey<_GridState>();
  final _text = GlobalKey<TextLinesViewState>();

  @visibleForTesting
  CsvTable? get table => _table;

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
          _table = null;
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
    final lines = r.lines;
    if (lines == null) {
      setState(() {
        _binary = true;
        _size = r.size;
      });
      return;
    }
    CsvTable? t;
    try {
      t = await readTableText(
        r.raw ?? lines.join('\n'),
        widget.facts.ext,
        r.cut,
      );
    } catch (_) {
      // not a table after all: its words are still shown
      t = null;
    }
    if (!mounted || picturesShut.value) return;
    setState(() {
      _lines = lines;
      _table = t;
      _asText = t == null;
      _cut = r.cut;
      _size = r.size;
    });
  }

  // the table's cells one after another, row by row, for the search
  List<String> _cells(CsvTable t) => [for (final r in t.rows) ...r];

  void _find(String words) {
    final t = _table;
    final lines = _lines;
    if (lines == null) return;
    final hits = words.trim().isEmpty
        ? null
        : _asText || t == null
        ? findIn(lines, words)
        : findIn(_cells(t), words);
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

  void _show(FindHit h) {
    if (_asText) {
      _text.currentState?.showHit(h);
    } else {
      _grid.currentState?.showCell(h.at);
    }
  }

  void _flip() {
    HapticFeedback.selectionClick();
    setState(() {
      _asText = !_asText;
      _hits = null;
      _hit = 0;
      _finding = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final facts = widget.facts;
    final shown = safeFileName(widget.name, facts: facts);
    final size = _size;
    final t = _table;
    final sub = [
      if (widget.from != null) l10n.fileFrom(widget.from!),
      // the columns are in view: the rows are what the head counts
      if (t != null && !_asText)
        l10n.fileTableRows(t.rows.length, whole(t.rows.length))
      else if (_lines != null)
        l10n.fileLines(_lines!.length, whole(_lines!.length)),
      if (size != null) humanFileSize(size),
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
                  if (_lines != null) ...[
                    ViewerIconButton(
                      icon: Icons.search_rounded,
                      label: l10n.fileSearchIn,
                      on: _finding,
                      onTap: () => setState(() {
                        _finding = !_finding;
                        if (!_finding) _hits = null;
                      }),
                    ),
                    if (t != null) ...[
                      const SizedBox(width: 6),
                      ViewerIconButton(
                        icon: _asText
                            ? Icons.table_chart_outlined
                            : Icons.notes_rounded,
                        label: _asText ? l10n.fileShowTable : l10n.fileShowText,
                        onTap: _flip,
                      ),
                    ],
                  ],
                ],
              ),
            ),
            EaseSize(
              duration: const Duration(milliseconds: 220),
              child: _finding
                  ? FileFindBar(
                      key: ValueKey(_asText),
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
    final t = _table;
    final still = motionStill(context);
    final h = _hits;
    final Widget child;
    if (lines == null) {
      child = const SizedBox.expand(key: ValueKey('none'));
    } else if (_asText || t == null) {
      child = TextLinesView(
        key: _text,
        lines: lines,
        cut: _cut,
        prose: true,
        hits: h ?? const [],
        hit: h == null || h.isEmpty ? null : _hit,
      );
    } else {
      child = _Grid(
        key: _grid,
        table: t,
        cut: _cut,
        hits: h ?? const [],
        hit: h == null || h.isEmpty ? null : _hit,
        kept: widget.kept,
      );
    }
    return AnimatedSwitcher(
      duration: still ? Duration.zero : const Duration(milliseconds: 200),
      child: child,
    );
  }
}

/// the row's height, before the text size
const _rowH = 38.0;

/// a column's width in characters: at least, at most
const _colLeast = 4;
const _colMost = 26;

class _Grid extends StatefulWidget {
  final CsvTable table;
  final bool cut;
  final List<FindHit> hits;
  final int? hit;
  final bool kept;
  const _Grid({
    super.key,
    required this.table,
    required this.cut,
    required this.hits,
    required this.hit,
    required this.kept,
  });

  @override
  State<_Grid> createState() => _GridState();
}

class _GridState extends State<_Grid> {
  final _down = ScrollController();
  final _across = ScrollController();
  // the columns' widths, from the rows a screen's worth into the file
  List<double>? _widths;
  double _numW = 0;
  double _scale = 1;

  @override
  void didUpdateWidget(_Grid old) {
    super.didUpdateWidget(old);
    if (old.table != widget.table) _widths = null;
  }

  @override
  void dispose() {
    _down.dispose();
    _across.dispose();
    super.dispose();
  }

  TextStyle get _cell => HaloType.sans(size: 13, color: HaloColors.text);
  TextStyle get _num => HaloType.mono(size: 12.5, color: HaloColors.text);
  TextStyle get _head => HaloType.sans(
    size: 12.5,
    color: HaloColors.text,
    weight: FontWeight.w700,
  );

  void _measure(TextScaler scaler) {
    final t = widget.table;
    final tp = TextPainter(
      text: TextSpan(text: '0000000000', style: _num),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();
    final adv = tp.width / 10;
    tp.dispose();
    final sample = t.rows.length < 300 ? t.rows.length : 300;
    _widths = [
      for (var c = 0; c < t.cols; c++)
        () {
          var most = (t.head?[c] ?? columnLetters(c)).length;
          for (var r = 0; r < sample; r++) {
            final n = t.rows[r][c].length;
            if (n > most) most = n;
          }
          return adv * most.clamp(_colLeast, _colMost) + 28;
        }(),
    ];
    _numW = adv * whole(t.rows.length).length + 24;
    _scale = scaler.scale(10) / 10;
  }

  double get _rowHeight => _rowH * (_scale < 1 ? 1 : _scale);

  /// brings cell [at] (counted row by row) into view
  void showCell(int at) {
    final t = widget.table;
    final row = at ~/ t.cols;
    final col = at % t.cols;
    final still = motionStill(context);
    final d = still ? Duration.zero : const Duration(milliseconds: 240);
    if (_down.hasClients) {
      final p = _down.position;
      final y = row * _rowHeight;
      if (y < p.pixels || y + _rowHeight > p.pixels + p.viewportDimension) {
        final to = (y - p.viewportDimension * 0.3).clamp(
          0.0,
          p.maxScrollExtent,
        );
        still
            ? _down.jumpTo(to)
            : _down.animateTo(to, duration: d, curve: Curves.easeOutCubic);
      }
    }
    final w = _widths;
    if (_across.hasClients && w != null) {
      final p = _across.position;
      var x = _numW;
      for (var c = 0; c < col; c++) {
        x += w[c];
      }
      final right = x + w[col];
      if (x < p.pixels + _numW || right > p.pixels + p.viewportDimension) {
        final to = (x - _numW - 24).clamp(0.0, p.maxScrollExtent);
        still
            ? _across.jumpTo(to)
            : _across.animateTo(to, duration: d, curve: Curves.easeOutCubic);
      }
    }
  }

  void _openRow(int r) {
    final t = widget.table;
    HapticFeedback.selectionClick();
    showHaloSheet<void>(
      context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 12),
              Text(
                l10n.fileTableRow(whole(r + 1)),
                style: HaloType.sans(
                  size: 17,
                  weight: FontWeight.w700,
                  color: HaloColors.text,
                ),
              ),
              const SizedBox(height: 10),
              for (var c = 0; c < t.cols; c++)
                _RowField(
                  name: t.head?[c] ?? columnLetters(c),
                  value: t.rows[r][c],
                  numeric: t.numeric[c],
                  copyable: !widget.kept,
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.table;
    final scaler = MediaQuery.textScalerOf(context);
    if (_widths == null || scaler.scale(10) / 10 != _scale) _measure(scaler);
    final widths = _widths!;
    final total = _numW + widths.fold<double>(0, (a, b) => a + b);
    final rowH = _rowHeight;
    // each cell's hits, the one in view told apart
    final marks = <int, List<(int, int, bool)>>{};
    final hits = widget.hits;
    for (var i = 0; i < hits.length; i++) {
      final h = hits[i];
      (marks[h.at] ??= []).add((h.start, h.end, i == widget.hit));
    }
    final notes = [
      if (t.long) l10n.fileTableShowsRows(whole(t.rows.length)),
      if (widget.cut) l10n.fileShowsFirst(humanFileSize(kTextViewMost)),
      if (t.wide) l10n.fileTableShowsColumns(whole(kCsvColsMost)),
    ];
    final grid = LayoutBuilder(
      builder: (context, box) {
        final width = total < box.maxWidth ? box.maxWidth : total;
        return Directionality(
          // a table reads from its first column, in every language
          textDirection: TextDirection.ltr,
          child: Scrollbar(
            controller: _across,
            child: SingleChildScrollView(
              controller: _across,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: width,
                child: Column(
                  children: [
                    _headRow(t, widths, rowH),
                    Expanded(
                      child: Scrollbar(
                        controller: _down,
                        interactive: true,
                        child: ListView.builder(
                          controller: _down,
                          padding: const EdgeInsets.only(bottom: 24),
                          itemCount: t.rows.length,
                          itemExtent: rowH,
                          itemBuilder: (_, r) =>
                              _row(t, r, widths, rowH, marks),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
    if (notes.isEmpty) return grid;
    return Column(
      children: [
        Expanded(child: grid),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          decoration: BoxDecoration(
            color: HaloColors.surface,
            border: Border(top: BorderSide(color: HaloColors.line)),
          ),
          child: Text(
            notes.join('\n'),
            style: HaloType.sans(
              size: 12.5,
              color: HaloColors.text,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }

  Widget _headRow(CsvTable t, List<double> widths, double rowH) => Container(
    height: rowH,
    decoration: BoxDecoration(
      color: HaloColors.surface,
      border: Border(bottom: BorderSide(color: HaloColors.line2)),
    ),
    child: Row(
      children: [
        SizedBox(width: _numW),
        for (var c = 0; c < t.cols; c++)
          _box(
            widths[c],
            Text(
              t.head?[c] ?? columnLetters(c),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: t.numeric[c] ? TextAlign.right : TextAlign.left,
              style: _head,
            ),
          ),
      ],
    ),
  );

  Widget _box(double w, Widget child) => Container(
    width: w,
    alignment: Alignment.centerLeft,
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      border: Border(right: BorderSide(color: HaloColors.line)),
    ),
    child: SizedBox(width: double.infinity, child: child),
  );

  Widget _row(
    CsvTable t,
    int r,
    List<double> widths,
    double rowH,
    Map<int, List<(int, int, bool)>> marks,
  ) {
    final cells = t.rows[r];
    return Semantics(
      button: true,
      label: [
        for (var c = 0; c < t.cols; c++)
          if (cells[c].isNotEmpty)
            '${t.head?[c] ?? columnLetters(c)}: ${cells[c]}',
      ].join(', '),
      excludeSemantics: true,
      child: PressScale(
        scale: 1,
        onTap: () => _openRow(r),
        child: Container(
          height: rowH,
          decoration: BoxDecoration(
            color: r.isOdd ? HaloColors.surface.withValues(alpha: 0.45) : null,
            border: Border(bottom: BorderSide(color: HaloColors.line)),
          ),
          child: Row(
            children: [
              SizedBox(
                width: _numW,
                child: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Text(
                    whole(r + 1),
                    textAlign: TextAlign.right,
                    style: HaloType.mono(size: 11, color: HaloColors.text),
                  ),
                ),
              ),
              for (var c = 0; c < t.cols; c++)
                _box(
                  widths[c],
                  Text.rich(
                    markedSpan(
                      // a line break in a cell shows as a space in its row
                      cells[c].replaceAll(RegExp(r'[\r\n]+'), ' '),
                      t.numeric[c] ? _num : _cell,
                      marks[r * t.cols + c] ?? const [],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: t.numeric[c] ? TextAlign.right : TextAlign.left,
                    textDirection: writtenDir(cells[c]) ?? TextDirection.ltr,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// one column of a row in its sheet: the column's name over its whole value
class _RowField extends StatelessWidget {
  final String name;
  final String value;
  final bool numeric;
  final bool copyable;
  const _RowField({
    required this.name,
    required this.value,
    required this.numeric,
    required this.copyable,
  });

  @override
  Widget build(BuildContext context) {
    final style = numeric
        ? HaloType.mono(size: 14, color: HaloColors.text)
        : HaloType.sans(size: 14.5, color: HaloColors.text, height: 1.4);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: HaloColors.line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: HaloType.sans(
              size: 12,
              weight: FontWeight.w700,
              color: HaloColors.amberText,
            ),
          ),
          const SizedBox(height: 3),
          if (value.isEmpty)
            const SizedBox(height: 18)
          else if (copyable)
            SelectableText(value, style: style)
          else
            Text(value, style: style),
        ],
      ),
    );
  }
}
