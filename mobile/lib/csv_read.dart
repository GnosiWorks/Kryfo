// SPDX-License-Identifier: GPL-3.0-or-later
// a csv or tsv file read as a table for kryfo's own viewer: quoted cells,
// quotes inside them, line breaks inside them, and the separator told by
// the file itself. nothing in a cell is a formula or a link: it is words.
// caps on rows, columns and a cell's length keep a huge file from holding
// up the screen; past them the viewer says so
library;

/// the most rows the table keeps
const kCsvRowsMost = 100000;

/// the most columns it shows
const kCsvColsMost = 60;

/// the most of one cell it keeps
const kCsvCellMost = 2000;

/// the most cells, all rows together: a wide file keeps fewer rows
const kCsvCellsMost = 2000000;

class CsvTable {
  // the first row, when it reads as names for the columns
  final List<String>? head;
  final List<List<String>> rows;
  final int cols;
  // columns past [kCsvColsMost] were left out
  final bool wide;
  // rows past [kCsvRowsMost] were left out
  final bool long;
  // the columns that hold numbers, set right as numbers are
  final List<bool> numeric;
  const CsvTable({
    required this.head,
    required this.rows,
    required this.cols,
    required this.wide,
    required this.long,
    required this.numeric,
  });
}

const _seps = [',', ';', '\t', '|'];

/// the separator [text] uses: of comma, semicolon, tab and bar, the one
/// its first lines hold the same number of, most often
String csvSeparatorOf(String text) {
  final counts = {for (final s in _seps) s: <int>[]};
  var quoted = false;
  var line = {for (final s in _seps) s: 0};
  var lines = 0;
  for (var i = 0; i < text.length && lines < 30; i++) {
    final c = text[i];
    if (c == '"') {
      quoted = !quoted;
    } else if (!quoted && (c == '\n' || c == '\r')) {
      if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
      for (final s in _seps) {
        counts[s]!.add(line[s]!);
      }
      line = {for (final s in _seps) s: 0};
      lines++;
    } else if (!quoted && line.containsKey(c)) {
      line[c] = line[c]! + 1;
    }
  }
  if (lines < 30 && line.values.any((v) => v > 0)) {
    for (final s in _seps) {
      counts[s]!.add(line[s]!);
    }
  }
  var best = ',';
  var bestScore = 0.0;
  for (final s in _seps) {
    final c = counts[s]!;
    if (c.isEmpty || c.first == 0) continue;
    // lines that agree with the first, weighed by how many there are
    final same = c.where((v) => v == c.first).length;
    final score = same / c.length * 1000 + c.first;
    if (score > bestScore) {
      bestScore = score;
      best = s;
    }
  }
  return best;
}

/// [text] as a table. [sep]: the separator when the name tells it (tsv).
/// [cut]: the text stops short of the file's end, so its last row, which
/// may be cut, is left out
CsvTable readCsv(String text, {String? sep, bool cut = false}) {
  final s = sep ?? csvSeparatorOf(text);
  final rows = <List<String>>[];
  var row = <String>[];
  final cell = StringBuffer();
  var cellLen = 0;
  var quoted = false;
  var wide = false;
  var long = false;
  var widest = 0;
  var i = 0;
  // the start of a cell: a quote there opens a quoted cell
  var fresh = true;

  void endCell() {
    if (row.length < kCsvColsMost) {
      row.add(cell.toString());
    } else {
      wide = true;
    }
    cell.clear();
    cellLen = 0;
    fresh = true;
  }

  void endRow() {
    endCell();
    // a line with nothing on it is no row
    if (!(row.length == 1 && row.first.isEmpty)) {
      if (rows.length < kCsvRowsMost + 1) {
        rows.add(row);
        if (row.length > widest) widest = row.length;
      } else {
        long = true;
      }
    }
    row = <String>[];
  }

  void put(int c) {
    if (cellLen < kCsvCellMost) cell.writeCharCode(c);
    cellLen++;
    fresh = false;
  }

  const quote = 0x22, cr = 0x0D, lf = 0x0A;
  final sc = s.codeUnitAt(0);
  final n = text.length;
  while (i < n) {
    final c = text.codeUnitAt(i);
    if (quoted) {
      if (c == quote) {
        if (i + 1 < n && text.codeUnitAt(i + 1) == quote) {
          put(quote);
          i += 2;
          continue;
        }
        quoted = false;
        i++;
        continue;
      }
      put(c);
      i++;
      continue;
    }
    if (c == quote && fresh) {
      quoted = true;
      fresh = false;
      i++;
      continue;
    }
    if (c == sc) {
      endCell();
      i++;
      continue;
    }
    if (c == cr || c == lf) {
      endRow();
      if (c == cr && i + 1 < n && text.codeUnitAt(i + 1) == lf) i++;
      i++;
      if (long) break;
      continue;
    }
    put(c);
    i++;
  }
  // what is left: a last line without its break, or a quote never closed
  if (!long && (cell.isNotEmpty || row.isNotEmpty || !fresh)) {
    if (cut) {
      row = <String>[];
    } else {
      endRow();
    }
  }
  if (rows.length > kCsvRowsMost) {
    rows.removeRange(kCsvRowsMost, rows.length);
    long = true;
  }
  final cols = widest == 0 ? 1 : widest;
  final most = kCsvCellsMost ~/ cols;
  if (rows.length > most) {
    rows.removeRange(most, rows.length);
    long = true;
  }
  for (final r in rows) {
    while (r.length < cols) {
      r.add('');
    }
  }
  final head = rows.length > 1 && _readsAsHead(rows.first) ? rows.first : null;
  final body = head == null ? rows : rows.sublist(1);
  return CsvTable(
    head: head,
    rows: body,
    cols: cols,
    wide: wide,
    long: long,
    numeric: _numericCols(body, cols),
  );
}

// one run of digits, gaps, dots and commas with a digit in it: two checks,
// as one pattern backtracks on every cell of long digits that ends in a word
final _numberShape = RegExp(r'^[-+]?[\d\s.,]+%?$');
final _digit = RegExp(r'\d');

bool _isNumber(String v) {
  final t = v.trim();
  return _numberShape.hasMatch(t) && _digit.hasMatch(t);
}

// a first row of names: something in it, and no number
bool _readsAsHead(List<String> first) {
  var named = 0;
  for (final v in first) {
    final t = v.trim();
    if (t.isEmpty) continue;
    if (_isNumber(t)) return false;
    named++;
  }
  return named > 0;
}

List<bool> _numericCols(List<List<String>> rows, int cols) {
  final sample = rows.length < 200 ? rows.length : 200;
  return [
    for (var c = 0; c < cols; c++)
      () {
        var nums = 0, filled = 0;
        for (var r = 0; r < sample; r++) {
          final v = rows[r][c].trim();
          if (v.isEmpty) continue;
          filled++;
          if (_isNumber(v)) nums++;
        }
        return filled > 0 && nums >= filled * 0.8;
      }(),
  ];
}

/// a column's name where the file gives none: A, B, … Z, AA, AB
String columnLetters(int i) {
  var n = i + 1;
  final b = StringBuffer();
  final out = <String>[];
  while (n > 0) {
    final r = (n - 1) % 26;
    out.add(String.fromCharCode(0x41 + r));
    n = (n - 1) ~/ 26;
  }
  for (final c in out.reversed) {
    b.write(c);
  }
  return b.toString();
}
