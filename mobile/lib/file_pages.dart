// SPDX-License-Identifier: GPL-3.0-or-later
// how many pages a pdf has, for its card, without a pdf reader: the bytes
// are looked at, never parsed or drawn. a linearized file says it in its
// first dictionary (/N); any other says it in its page tree's root, the
// /Pages dictionary with the largest /Count. one whose tree is packed in
// a compressed stream says nothing here, and its card shows no pages
import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'file_kind.dart' show FileFacts, zipDirOf;

/// the most of a file the count looks through
const kPagesScanMost = 48 << 20;

/// a count past this is not believed
const kPagesMost = 100000;

/// how far around a /Count the dictionary holding it is looked for
const _reach = 1024;

final LinkedHashMap<String, int?> _known = LinkedHashMap();

/// the count already read for [path], if any
int? filePagesNow(String path) => _known[path];

/// forgets every count read, as the lock goes up
void forgetFilePages() {
  _known.clear();
  _parts.clear();
}

// ---- a workbook's sheets and a deck's slides, by name alone

final LinkedHashMap<String, ({int? sheets, int? slides})?> _parts =
    LinkedHashMap();

final _sheetName = RegExp(r'^xl/worksheets/[^/]+\.xml$');
final _slideName = RegExp(r'^ppt/slides/slide\d+\.xml$');

/// the sheets of an xlsx and the slides of a pptx, counted from the names
/// in its zip directory: nothing inside is unpacked or read. null for
/// anything else
@visibleForTesting
({int? sheets, int? slides})? officePartsOf(
  String ext,
  Iterable<String> names,
) {
  if (ext == 'xlsx' || ext == 'xlsm') {
    final n = names.where(_sheetName.hasMatch).length;
    return n > 0 && n <= kPagesMost ? (sheets: n, slides: null) : null;
  }
  if (ext == 'pptx') {
    final n = names.where(_slideName.hasMatch).length;
    return n > 0 && n <= kPagesMost ? (sheets: null, slides: n) : null;
  }
  return null;
}

/// what was counted for [path], if anything
({int? sheets, int? slides})? officePartsNow(String path) => _parts[path];

Future<({int? sheets, int? slides})?> officeParts(
  String path,
  FileFacts facts,
) async {
  if (_parts.containsKey(path)) return _parts[path];
  ({int? sheets, int? slides})? r;
  if (const {'xlsx', 'xlsm', 'pptx'}.contains(facts.ext)) {
    try {
      final dir = await zipDirOf(path);
      final names = dir.names;
      r = names == null ? null : officePartsOf(facts.ext, names);
    } catch (_) {
      r = null;
    }
  }
  _parts[path] = r;
  while (_parts.length > 400) {
    _parts.remove(_parts.keys.first);
  }
  return r;
}

/// the pages of the pdf at [path]; null when its bytes do not say
Future<int?> pdfPageCount(String path) async {
  if (_known.containsKey(path)) return _known[path];
  int? n;
  try {
    n = await _scan(File(path));
  } catch (_) {
    n = null;
  }
  _known[path] = n;
  while (_known.length > 400) {
    _known.remove(_known.keys.first);
  }
  return n;
}

Future<int?> _scan(File f) async {
  final size = await f.length();
  if (size < 8) return null;
  final most = size < kPagesScanMost ? size : kPagesScanMost;
  final scan = PdfCountScan();
  // read as the app reads it, through the seal where there is one
  await for (final c in f.openRead(0, most)) {
    scan.add(c is Uint8List ? c : Uint8List.fromList(c));
  }
  return scan.result;
}

/// the page count, fed in pieces. kept apart for tests
class PdfCountScan {
  // the end of the last piece, so a dictionary cut in two is still seen
  Uint8List _tail = Uint8List(0);
  // where in the file the tail starts, and up to where /Count was looked at
  int _tailAt = 0;
  int _done = 0;
  bool _first = true;
  int? _linear;
  int _best = 0;

  void add(Uint8List piece) => _look(piece, last: false);

  void _look(Uint8List piece, {required bool last}) {
    final b = Uint8List(_tail.length + piece.length)
      ..setAll(0, _tail)
      ..setAll(_tail.length, piece);
    final at = _tailAt;
    if (_first && (b.length >= 2048 || last)) {
      _first = false;
      _linear = linearPages(b);
    }
    // a /Count near the end waits for what comes after it
    final upTo = last ? b.length : b.length - _reach;
    for (
      var i = _indexOf(b, _count, _done - at < 0 ? 0 : _done - at);
      i >= 0 && i < upTo;
      i = _indexOf(b, _count, i + 1)
    ) {
      final n = pagesCountAt(b, i);
      if (n != null && n > _best) _best = n;
    }
    if (upTo > _done - at) _done = at + upTo;
    final keep = b.length < _reach * 2 ? b.length : _reach * 2;
    _tail = Uint8List.sublistView(b, b.length - keep);
    _tailAt = at + b.length - keep;
  }

  int? get result {
    _look(Uint8List(0), last: true);
    final l = _linear;
    if (l != null && l > 0 && l <= kPagesMost) return l;
    return _best > 0 && _best <= kPagesMost ? _best : null;
  }
}

final _count = Uint8List.fromList('/Count'.codeUnits);
final _type = Uint8List.fromList('/Type'.codeUnits);
final _pages = Uint8List.fromList('/Pages'.codeUnits);
final _linearized = Uint8List.fromList('/Linearized'.codeUnits);
final _n = Uint8List.fromList('/N'.codeUnits);

int _indexOf(Uint8List b, Uint8List w, int from) {
  final last = b.length - w.length;
  outer:
  for (var i = from; i <= last; i++) {
    if (b[i] != w[0]) continue;
    for (var j = 1; j < w.length; j++) {
      if (b[i + j] != w[j]) continue outer;
    }
    return i;
  }
  return -1;
}

bool _delim(int c) =>
    c == 0x20 ||
    c == 0x0A ||
    c == 0x0D ||
    c == 0x09 ||
    c == 0x0C ||
    c == 0x00 ||
    c == 0x2F || // /
    c == 0x3C || // <
    c == 0x3E || // >
    c == 0x5B || // [
    c == 0x5D || // ]
    c == 0x28 || // (
    c == 0x29; // )

bool _space(int c) =>
    c == 0x20 || c == 0x0A || c == 0x0D || c == 0x09 || c == 0x0C || c == 0;

// a whole name at [i]: the next byte ends it
bool _nameAt(Uint8List b, int i, Uint8List w) {
  if (i < 0 || i + w.length > b.length) return false;
  for (var j = 0; j < w.length; j++) {
    if (b[i + j] != w[j]) return false;
  }
  return i + w.length == b.length || _delim(b[i + w.length]);
}

// the plain whole number after [i], or null
int? _numberAfter(Uint8List b, int i) {
  var k = i;
  while (k < b.length && _space(b[k])) {
    k++;
  }
  var n = 0;
  var digits = 0;
  while (k < b.length && b[k] >= 0x30 && b[k] <= 0x39) {
    n = n * 10 + (b[k] - 0x30);
    if (++digits > 7) return null;
    k++;
  }
  if (digits == 0) return null;
  // 12.5 or 12 0 R is not a count
  if (k < b.length && b[k] == 0x2E) return null;
  var r = k;
  while (r < b.length && _space(b[r])) {
    r++;
  }
  if (r < b.length && b[r] >= 0x30 && b[r] <= 0x39) return null;
  return n;
}

/// the pages a linearized pdf says in its first dictionary, or null
@visibleForTesting
int? linearPages(Uint8List b) {
  final top = b.length < 2048 ? b.length : 2048;
  final head = Uint8List.sublistView(b, 0, top);
  final at = _indexOf(head, _linearized, 0);
  if (at < 0) return null;
  final end = _dictEnd(head, at);
  if (end < 0) return null;
  for (
    var i = _indexOf(head, _n, at);
    i >= 0 && i < end;
    i = _indexOf(head, _n, i + 1)
  ) {
    if (!_nameAt(head, i, _n)) continue;
    return _numberAfter(head, i + _n.length);
  }
  return null;
}

// the end of the dictionary [at] is in: its closing >>, or -1
int _dictEnd(Uint8List b, int at) {
  var depth = 0;
  final stop = at + _reach < b.length ? at + _reach : b.length;
  for (var i = at; i < stop - 1; i++) {
    if (b[i] == 0x3C && b[i + 1] == 0x3C) {
      depth++;
      i++;
    } else if (b[i] == 0x3E && b[i + 1] == 0x3E) {
      if (depth == 0) return i;
      depth--;
      i++;
    }
  }
  return -1;
}

// the start of the dictionary [at] is in: its opening <<, or -1
int _dictStart(Uint8List b, int at) {
  var depth = 0;
  final stop = at - _reach > 0 ? at - _reach : 0;
  for (var i = at - 1; i > stop; i--) {
    if (b[i] == 0x3C && b[i - 1] == 0x3C) {
      if (depth == 0) return i - 1;
      depth--;
      i--;
    } else if (b[i] == 0x3E && b[i - 1] == 0x3E) {
      depth++;
      i--;
    }
  }
  return -1;
}

/// the /Count at [i] when it sits in a /Type /Pages dictionary of its own
/// level, else null
@visibleForTesting
int? pagesCountAt(Uint8List b, int i) {
  if (!_nameAt(b, i, _count)) return null;
  final n = _numberAfter(b, i + _count.length);
  if (n == null) return null;
  final s = _dictStart(b, i);
  if (s < 0) return null;
  final e = _dictEnd(b, s + 2);
  if (e < 0 || e < i) return null;
  // /Type /Pages at the dictionary's own level, not in one inside it
  var depth = 0;
  for (var k = s + 2; k < e; k++) {
    if (b[k] == 0x3C && b[k + 1] == 0x3C) {
      depth++;
      k++;
      continue;
    }
    if (b[k] == 0x3E && b[k + 1] == 0x3E) {
      depth--;
      k++;
      continue;
    }
    if (depth != 0 || !_nameAt(b, k, _type)) continue;
    var v = k + _type.length;
    while (v < e && _space(b[v])) {
      v++;
    }
    if (_nameAt(b, v, _pages)) return n;
  }
  return null;
}
