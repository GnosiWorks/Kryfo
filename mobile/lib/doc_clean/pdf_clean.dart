// SPDX-License-Identifier: GPL-3.0-or-later
// a pdf is written again from its catalog: only the objects a reader can
// reach go out, each once, numbered afresh, with a plain xref table. what
// that leaves behind on its own: the info dictionary (author, creator app,
// producer, dates), every xmp packet, older saved versions appended to the
// file, unused objects, the linearization hints, app private data. what is
// changed on the way: comment authors read "Author", comment and page
// dates and page thumbnails go, the document id is new, a jpeg's own exif is stripped. the
// pages, fonts, pictures and forms are copied byte for byte. a locked or
// signed pdf is refused: the clean would need its key, or break the seal
import 'dart:convert';
import 'dart:io' show ZLibDecoder;
import 'dart:math';
import 'dart:typed_data';

import '../image_strip.dart' show PictureKind, pictureKind, stripPictureBytes;
import '../meta/byte_source.dart';
import 'doc_kinds.dart';
import 'doc_out.dart';

const kPdfMostBytes = 160 << 20;
const _mostObjects = 2000000;
const _mostDepth = 200;
const _mostDecoded = 64 << 20;

DocCut cleanPdf(ByteSource src) {
  try {
    final b = readAllOf(src, kPdfMostBytes);
    return _Pdf(b).clean();
  } on DocRefused catch (e) {
    return DocCut.no(e.why);
  } on RangeError {
    return DocCut.no(DocFail.unreadable);
  } on FormatException {
    return DocCut.no(DocFail.unreadable);
  } on StateError {
    return DocCut.no(DocFail.unreadable);
  } on TypeError {
    // an object of another kind where a number or a dictionary goes
    return DocCut.no(DocFail.unreadable);
  }
}

/// how many pages [bytes] has, read the way the cleaner reads; null when it
/// cannot be read. the check after a clean
int? pdfPageCount(Uint8List bytes) {
  try {
    final p = _Pdf(bytes)..load();
    return p.pageCount();
  } catch (_) {
    return null;
  }
}

/// whether [bytes] still carries an info dictionary or any xmp, read as a
/// fresh file
bool pdfHasMeta(Uint8List bytes) {
  final p = _Pdf(bytes)..load();
  return p.hasMeta();
}

// ---- objects

class PName {
  final String v;
  const PName(this.v);
  @override
  bool operator ==(Object other) => other is PName && other.v == v;
  @override
  int get hashCode => v.hashCode;
}

class PStr {
  final Uint8List v;
  const PStr(this.v);
}

class PNum {
  final String raw;
  const PNum(this.raw);
  int? get asInt => int.tryParse(raw);
}

class PRef {
  final int n;
  final int g;
  const PRef(this.n, this.g);
}

class PNull {
  const PNull();
}

class PDict {
  final Map<String, Object> m;
  PDict(this.m);
  Object? operator [](String k) => m[k];
}

class PStream {
  final PDict dict;
  final int at;
  int len;
  Uint8List? data; // replaced data, when changed
  PStream(this.dict, this.at, this.len);
}

class _Entry {
  final int type; // 0 free, 1 at offset, 2 in an object stream
  final int a;
  final int b;
  const _Entry(this.type, this.a, this.b);
}

const _ws = {0, 9, 10, 12, 13, 32};
const _delim = {40, 41, 60, 62, 91, 93, 123, 125, 47, 37};

bool _isWs(int c) => _ws.contains(c);
bool _isRegular(int c) => !_isWs(c) && !_delim.contains(c);

class _Lex {
  final Uint8List b;
  int p;
  _Lex(this.b, this.p);

  void skipWs() {
    while (p < b.length) {
      final c = b[p];
      if (_isWs(c)) {
        p++;
      } else if (c == 37) {
        while (p < b.length && b[p] != 10 && b[p] != 13) {
          p++;
        }
      } else {
        break;
      }
    }
  }

  bool peekWord(String w) {
    skipWs();
    if (p + w.length > b.length) return false;
    for (var i = 0; i < w.length; i++) {
      if (b[p + i] != w.codeUnitAt(i)) return false;
    }
    final e = p + w.length;
    return e >= b.length || !_isRegular(b[e]);
  }

  String word() {
    skipWs();
    final s = p;
    while (p < b.length && _isRegular(b[p])) {
      p++;
    }
    if (s == p) throw const FormatException('word');
    return latin1.decode(b.sublist(s, p));
  }

  Object obj([int depth = 0]) {
    if (depth > _mostDepth) throw const DocRefused();
    skipWs();
    if (p >= b.length) throw const FormatException('end');
    final c = b[p];
    if (c == 47) return _name();
    if (c == 40) return _litStr();
    if (c == 60) {
      if (p + 1 < b.length && b[p + 1] == 60) {
        p += 2;
        final m = <String, Object>{};
        while (true) {
          skipWs();
          if (p + 1 < b.length && b[p] == 62 && b[p + 1] == 62) {
            p += 2;
            break;
          }
          final k = obj(depth + 1);
          if (k is! PName) throw const FormatException('key');
          final v = obj(depth + 1);
          if (v is! PNull) m[k.v] = v;
        }
        return PDict(m);
      }
      return _hexStr();
    }
    if (c == 91) {
      p++;
      final a = <Object>[];
      while (true) {
        skipWs();
        if (p < b.length && b[p] == 93) {
          p++;
          break;
        }
        a.add(obj(depth + 1));
      }
      return a;
    }
    final w = word();
    if (w == 'true') return true;
    if (w == 'false') return false;
    if (w == 'null') return const PNull();
    if (_isNumber(w)) {
      // an integer may be the start of a reference: n g R
      if (_isDigits(w, 0)) {
        final save = p;
        skipWs();
        final s2 = p;
        while (p < b.length && b[p] >= 48 && b[p] <= 57) {
          p++;
        }
        if (p > s2 && p < b.length && _isWs(b[p])) {
          final g = int.parse(latin1.decode(b.sublist(s2, p)));
          skipWs();
          if (p < b.length &&
              b[p] == 82 &&
              (p + 1 >= b.length || !_isRegular(b[p + 1]))) {
            p++;
            return PRef(int.parse(w), g);
          }
        }
        p = save;
      }
      return PNum(w);
    }
    throw FormatException('token $w');
  }

  // [+-]?(\d+\.?\d*|\.\d+) by hand: the regex backtracks quadratically on
  // a long word of digits that is no number
  static bool _isNumber(String w) {
    var i = 0;
    if (i < w.length && (w.codeUnitAt(i) == 43 || w.codeUnitAt(i) == 45)) i++;
    var digits = 0, dots = 0;
    for (; i < w.length; i++) {
      final c = w.codeUnitAt(i);
      if (c >= 48 && c <= 57) {
        digits++;
      } else if (c == 46 && dots == 0) {
        dots++;
      } else {
        return false;
      }
    }
    return digits > 0;
  }

  static bool _isDigits(String w, int from) {
    if (w.length <= from) return false;
    for (var i = from; i < w.length; i++) {
      final c = w.codeUnitAt(i);
      if (c < 48 || c > 57) return false;
    }
    return true;
  }

  PName _name() {
    p++;
    final out = <int>[];
    while (p < b.length && _isRegular(b[p])) {
      final c = b[p];
      if (c == 35 && p + 2 < b.length) {
        final h = int.tryParse(
          latin1.decode(b.sublist(p + 1, p + 3)),
          radix: 16,
        );
        if (h != null) {
          out.add(h);
          p += 3;
          continue;
        }
      }
      out.add(c);
      p++;
    }
    return PName(latin1.decode(out));
  }

  PStr _litStr() {
    p++;
    var depth = 1;
    final out = <int>[];
    while (p < b.length) {
      final c = b[p++];
      if (c == 92) {
        if (p >= b.length) break;
        final e = b[p++];
        switch (e) {
          case 110:
            out.add(10);
          case 114:
            out.add(13);
          case 116:
            out.add(9);
          case 98:
            out.add(8);
          case 102:
            out.add(12);
          case 13:
            if (p < b.length && b[p] == 10) p++;
          case 10:
            break;
          default:
            if (e >= 48 && e <= 55) {
              var v = e - 48;
              for (
                var k = 0;
                k < 2 && p < b.length && b[p] >= 48 && b[p] <= 55;
                k++
              ) {
                v = v * 8 + b[p++] - 48;
              }
              out.add(v & 0xff);
            } else {
              out.add(e);
            }
        }
        continue;
      }
      if (c == 40) depth++;
      if (c == 41) {
        depth--;
        if (depth == 0) return PStr(Uint8List.fromList(out));
      }
      out.add(c);
    }
    throw const FormatException('string');
  }

  PStr _hexStr() {
    p++;
    final out = <int>[];
    int? hi;
    while (p < b.length && b[p] != 62) {
      final c = b[p++];
      if (_isWs(c)) continue;
      final v = int.tryParse(String.fromCharCode(c), radix: 16);
      if (v == null) throw const FormatException('hex');
      if (hi == null) {
        hi = v;
      } else {
        out.add(hi * 16 + v);
        hi = null;
      }
    }
    if (p >= b.length) throw const FormatException('hex end');
    p++;
    if (hi != null) out.add(hi * 16);
    return PStr(Uint8List.fromList(out));
  }
}

// ---- the file

class _Pdf {
  final Uint8List b;
  final Map<int, _Entry> xref = {};
  PDict trailer = PDict({});
  final Map<int, Object> _cache = {};
  final Map<int, Map<int, int>> _objStmIndex = {};
  List<int>? _endstreams;
  final Map<int, Uint8List> _objStmData = {};
  Map<int, int>? _scanned;
  int _decoded = 0;
  final Set<DocTrace> removed = {};
  _Pdf(this.b);

  void load() {
    try {
      _loadXref();
      if (trailer['Root'] is! PRef) throw const FormatException('root');
    } on DocRefused {
      rethrow;
    } catch (_) {
      // a broken table: the objects are found by a walk over the file
      xref.clear();
      trailer = PDict({});
      _rebuild();
    }
    if (trailer['Encrypt'] != null) throw const DocRefused(DocFail.locked);
  }

  int _startxref() {
    final from = b.length > 2048 ? b.length - 2048 : 0;
    final tail = latin1.decode(b.sublist(from));
    final i = tail.lastIndexOf('startxref');
    if (i < 0) throw const FormatException('startxref');
    final m = RegExp(r'startxref\s+(\d+)').matchAsPrefix(tail, i);
    if (m == null) throw const FormatException('startxref');
    return int.parse(m.group(1)!);
  }

  void _loadXref() {
    var at = _startxref();
    final seen = <int>{};
    var first = true;
    while (true) {
      if (!seen.add(at) || seen.length > 1000) break;
      if (at < 0 || at >= b.length) throw const FormatException('xref at');
      final l = _Lex(b, at);
      PDict t;
      if (l.peekWord('xref')) {
        l.word();
        t = _table(l);
        final stm = t['XRefStm'];
        if (stm is PNum && stm.asInt != null) {
          final s = _xrefStream(stm.asInt!);
          _fill(s.$2);
        }
        _fill(_tableEntries);
      } else {
        final s = _xrefStream(at);
        t = s.$1;
        _fill(s.$2);
      }
      if (first) {
        trailer = t;
        first = false;
      } else {
        for (final k in ['Root', 'Encrypt', 'ID', 'Info']) {
          if (trailer[k] == null && t[k] != null) trailer.m[k] = t[k]!;
        }
      }
      final prev = t['Prev'];
      if (prev is! PNum || prev.asInt == null) break;
      at = prev.asInt!;
    }
  }

  Map<int, _Entry> _tableEntries = {};

  void _fill(Map<int, _Entry> e) {
    for (final x in e.entries) {
      xref.putIfAbsent(x.key, () => x.value);
    }
  }

  PDict _table(_Lex l) {
    _tableEntries = {};
    while (true) {
      l.skipWs();
      if (l.peekWord('trailer')) {
        l.word();
        final t = l.obj();
        if (t is! PDict) throw const FormatException('trailer');
        return t;
      }
      final start = int.parse(l.word());
      final count = int.parse(l.word());
      if (count < 0 || start < 0 || start + count > _mostObjects) {
        throw const DocRefused(DocFail.tooBig);
      }
      for (var i = 0; i < count; i++) {
        final off = int.parse(l.word());
        final gen = int.parse(l.word());
        final kind = l.word();
        if (kind == 'n') {
          _tableEntries[start + i] = _Entry(1, off, gen);
        } else if (kind == 'f') {
          _tableEntries[start + i] = const _Entry(0, 0, 0);
        } else {
          throw const FormatException('xref kind');
        }
      }
    }
  }

  (PDict, Map<int, _Entry>) _xrefStream(int at) {
    final (_, o) = _parseAt(at);
    if (o is! PStream) throw const FormatException('xref stream');
    final d = o.dict;
    final w = d['W'];
    if (w is! List || w.length != 3) throw const FormatException('W');
    final ws = [for (final x in w) (x as PNum).asInt!];
    if (ws.any((x) => x < 0 || x > 8)) throw const FormatException('W');
    final size = (d['Size'] as PNum).asInt!;
    if (size > _mostObjects) throw const DocRefused(DocFail.tooBig);
    final idx = d['Index'];
    final ranges = <(int, int)>[];
    if (idx is List) {
      for (var i = 0; i + 1 < idx.length; i += 2) {
        ranges.add(((idx[i] as PNum).asInt!, (idx[i + 1] as PNum).asInt!));
      }
    } else {
      ranges.add((0, size));
    }
    final data = _decode(o);
    final row = ws[0] + ws[1] + ws[2];
    final out = <int, _Entry>{};
    var p = 0;
    int field(int len, int dflt) {
      if (len == 0) return dflt;
      var v = 0;
      for (var i = 0; i < len; i++) {
        v = v * 256 + data[p++];
      }
      return v;
    }

    for (final (start, count) in ranges) {
      if (start < 0 || count < 0 || start + count > _mostObjects) {
        throw const DocRefused(DocFail.tooBig);
      }
      for (var i = 0; i < count; i++) {
        if (p + row > data.length) throw const FormatException('xref row');
        final t = field(ws[0], 1);
        final a = field(ws[1], 0);
        final c = field(ws[2], 0);
        if (t == 0 || t == 1 || t == 2) out[start + i] = _Entry(t, a, c);
      }
    }
    return (d, out);
  }

  /// the object written at [at]: "n g obj ... endobj"
  (int, Object) _parseAt(int at) {
    final l = _Lex(b, at);
    final n = int.parse(l.word());
    l.word(); // generation
    if (l.word() != 'obj') throw const FormatException('obj');
    final o = l.obj();
    if (o is PDict && l.peekWord('stream')) {
      l.word();
      var s = l.p;
      if (s < b.length && b[s] == 13) s++;
      if (s < b.length && b[s] == 10) s++;
      final len = _streamLength(o, s);
      return (n, PStream(o, s, len));
    }
    return (n, o);
  }

  int _streamLength(PDict d, int s) {
    final v = d['Length'];
    int? len;
    if (v is PNum) len = v.asInt;
    if (v is PRef) {
      final r = _resolveSafe(v.n);
      if (r is PNum) len = r.asInt;
    }
    if (len != null &&
        len >= 0 &&
        s + len <= b.length &&
        _endstreamNear(s + len)) {
      return len;
    }
    // a wrong length: the data runs up to the endstream keyword. found in
    // one walk over the file, not once per stream
    final e = _endstreamFrom(s);
    if (e < 0) throw const FormatException('endstream');
    var end = e;
    if (end > s && b[end - 1] == 10) end--;
    if (end > s && b[end - 1] == 13) end--;
    return end - s;
  }

  int _endstreamFrom(int s) {
    final all = _endstreams ??= [
      for (
        var at = _find('endstream', 0);
        at >= 0;
        at = _find('endstream', at + 9)
      )
        at,
    ];
    var lo = 0, hi = all.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (all[mid] < s) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    return lo < all.length ? all[lo] : -1;
  }

  bool _endstreamNear(int at) {
    final l = _Lex(b, at);
    try {
      return l.peekWord('endstream');
    } catch (_) {
      return false;
    }
  }

  int _find(String w, int from) {
    final c = w.codeUnits;
    outer:
    for (var i = from; i + c.length <= b.length; i++) {
      for (var k = 0; k < c.length; k++) {
        if (b[i + k] != c[k]) continue outer;
      }
      return i;
    }
    return -1;
  }

  void _rebuild() {
    final found = <int, int>{};
    final re = RegExp(r'(?:^|[\r\n\s])(\d+)\s+(\d+)\s+obj\b');
    final s = latin1.decode(b);
    PDict? lastTrailer;
    for (final m in re.allMatches(s)) {
      final at = m.start + (m.group(0)!.length - m.group(0)!.trimLeft().length);
      found[int.parse(m.group(1)!)] = at;
      if (found.length > _mostObjects) throw const DocRefused(DocFail.tooBig);
    }
    for (final m in RegExp(r'trailer\s*<<').allMatches(s)) {
      try {
        final o = _Lex(b, m.start + 7).obj();
        if (o is PDict && o['Root'] != null) lastTrailer = o;
      } catch (_) {}
    }
    _scanned = found;
    for (final e in found.entries) {
      xref[e.key] = _Entry(1, e.value, 0);
    }
    if (lastTrailer != null) {
      trailer = lastTrailer;
      return;
    }
    // no trailer: an xref stream's dictionary, or the catalog itself
    for (final e in found.entries) {
      try {
        final (_, o) = _parseAt(e.value);
        final d = o is PStream ? o.dict : o;
        if (d is! PDict) continue;
        if (d['Type'] == const PName('XRef') && d['Root'] != null) {
          trailer = PDict({
            for (final k in ['Root', 'Encrypt', 'ID'])
              if (d[k] != null) k: d[k]!,
          });
          return;
        }
        if (d['Type'] == const PName('Catalog')) {
          trailer = PDict({'Root': PRef(e.key, 0)});
        }
      } catch (_) {}
    }
    if (trailer['Root'] == null) throw const DocRefused();
  }

  Object _resolveSafe(int n) {
    try {
      return resolve(n);
    } catch (_) {
      return const PNull();
    }
  }

  Object resolve(int n) {
    final had = _cache[n];
    if (had != null) return had;
    final e = xref[n];
    // an object met again while it is read, through a stream that holds
    // itself or a ring of them, is nothing
    _cache[n] = const PNull();
    Object o = const PNull();
    try {
      if (e == null || e.type == 0) {
        o = const PNull();
      } else if (e.type == 1) {
        o = _atOffset(n, e.a);
      } else {
        o = _inStream(e.a, e.b, n);
      }
    } catch (_) {
      // read again next time, as before
      _cache.remove(n);
      rethrow;
    }
    _cache[n] = o;
    return o;
  }

  Object _atOffset(int n, int at) {
    try {
      final (m, o) = _parseAt(at);
      if (m == n) return o;
    } catch (_) {}
    // the table points wrong: find the object by a walk, once
    _scanned ??= _scan();
    final at2 = _scanned![n];
    if (at2 == null) return const PNull();
    final (m, o) = _parseAt(at2);
    if (m != n) return const PNull();
    return o;
  }

  Map<int, int> _scan() {
    final found = <int, int>{};
    final s = latin1.decode(b);
    for (final m in RegExp(
      r'(?:^|[\r\n\s])(\d+)\s+(\d+)\s+obj\b',
    ).allMatches(s)) {
      final at = m.start + (m.group(0)!.length - m.group(0)!.trimLeft().length);
      found[int.parse(m.group(1)!)] = at;
    }
    return found;
  }

  Object _inStream(int stm, int index, int n) {
    var idx = _objStmIndex[stm];
    var data = _objStmData[stm];
    if (idx == null || data == null) {
      final s = resolve(stm);
      if (s is! PStream) return const PNull();
      data = _decode(s);
      final count = (s.dict['N'] as PNum).asInt!;
      final first = (s.dict['First'] as PNum).asInt!;
      if (count < 0 ||
          count > _mostObjects ||
          first < 0 ||
          first > data.length) {
        throw const FormatException('objstm');
      }
      final l = _Lex(data, 0);
      // by number, the first one wins as a reader takes it
      idx = <int, int>{};
      for (var i = 0; i < count; i++) {
        final num = int.parse(l.word());
        final off = int.parse(l.word());
        idx.putIfAbsent(num, () => first + off);
      }
      _objStmIndex[stm] = idx;
      _objStmData[stm] = data;
    }
    final off = idx[n];
    if (off == null) return const PNull();
    return _Lex(data, off).obj();
  }

  Uint8List _raw(PStream s) =>
      s.data ?? Uint8List.sublistView(b, s.at, s.at + s.len);

  /// a stream's data with flate and png predictors undone. only what the
  /// cleaner itself reads (xref streams, object streams, xmp) is decoded
  Uint8List _decode(PStream s) {
    var f = s.dict['Filter'];
    if (f is List) {
      if (f.isEmpty) {
        f = null;
      } else if (f.length == 1) {
        f = f.first;
      } else {
        throw const FormatException('filters');
      }
    }
    final raw = _raw(s);
    if (f == null) return raw;
    if (f != const PName('FlateDecode')) throw const FormatException('filter');
    final left = _mostDecoded - _decoded;
    final out = _inflate(raw, left);
    _decoded += out.length;
    var parms = s.dict['DecodeParms'];
    if (parms is List) parms = parms.isEmpty ? null : parms.first;
    if (parms is PDict) {
      final pred = (parms['Predictor'] as PNum?)?.asInt ?? 1;
      if (pred >= 10) {
        final cols = (parms['Columns'] as PNum?)?.asInt ?? 1;
        return _unpredict(out, cols);
      }
    }
    return out;
  }

  Uint8List _inflate(Uint8List raw, int most) {
    final out = BytesBuilder(copy: false);
    var got = 0;
    final sink = _CountSink((d) {
      got += d.length;
      if (got > most) throw const DocRefused(DocFail.tooBig);
      out.add(d);
    });
    final conv = ZLibDecoder().startChunkedConversion(sink);
    try {
      for (var i = 0; i < raw.length; i += 4096) {
        conv.add(Uint8List.sublistView(raw, i, min(i + 4096, raw.length)));
      }
      conv.close();
    } on DocRefused {
      rethrow;
    } catch (_) {
      // a stream cut short still gives what came before
      if (got == 0) throw const FormatException('flate');
    }
    return out.takeBytes();
  }

  Uint8List _unpredict(Uint8List d, int cols) {
    final row = cols + 1;
    final out = BytesBuilder();
    var prev = Uint8List(cols);
    for (var i = 0; i + row <= d.length; i += row) {
      final t = d[i];
      final cur = Uint8List(cols);
      for (var k = 0; k < cols; k++) {
        final x = d[i + 1 + k];
        final up = prev[k];
        final left = k > 0 ? cur[k - 1] : 0;
        final ul = k > 0 ? prev[k - 1] : 0;
        cur[k] = switch (t) {
          0 => x,
          1 => x + left,
          2 => x + up,
          3 => x + ((left + up) >> 1),
          4 => x + _paeth(left, up, ul),
          _ => throw const FormatException('predictor'),
        };
      }
      out.add(cur);
      prev = cur;
    }
    return out.takeBytes();
  }

  int _paeth(int a, int b, int c) {
    final p = a + b - c;
    final pa = (p - a).abs(), pb = (p - b).abs(), pc = (p - c).abs();
    if (pa <= pb && pa <= pc) return a;
    if (pb <= pc) return b;
    return c;
  }

  Object deref(Object? o) {
    var x = o;
    for (var i = 0; i < 32 && x is PRef; i++) {
      x = resolve(x.n);
    }
    return x ?? const PNull();
  }

  int? pageCount() {
    final root = deref(trailer['Root']);
    if (root is! PDict) return null;
    final pages = deref(root['Pages']);
    if (pages is! PDict) return null;
    final count = deref(pages['Count']);
    return count is PNum ? count.asInt : null;
  }

  bool hasMeta() {
    if (trailer['Info'] != null) return true;
    for (final n in xref.keys) {
      final o = _resolveSafe(n);
      final d = o is PStream ? o.dict : o;
      if (d is PDict &&
          (d['Metadata'] != null || d['Type'] == const PName('Metadata'))) {
        return true;
      }
    }
    return false;
  }

  // ---- the clean

  DocCut clean() {
    load();
    _readInfo();
    final root = trailer['Root'];
    if (root is! PRef) throw const DocRefused();
    final pagesBefore = pageCount();
    // object number in the file -> number in the clean file
    final renum = <int, int>{};
    final order = <int>[];
    final todo = <int>[root.n];
    renum[root.n] = 1;
    order.add(root.n);
    final made = <int, Object>{};
    var signed = false;

    void visit(Object o) {
      // refs in [o], queued in the order they are met
      final stack = <Object>[o];
      while (stack.isNotEmpty) {
        final x = stack.removeLast();
        if (x is PRef) {
          if (!renum.containsKey(x.n)) {
            final e = xref[x.n];
            if (e == null || e.type == 0) continue;
            if (renum.length >= _mostObjects) {
              throw const DocRefused(DocFail.tooBig);
            }
            renum[x.n] = renum.length + 1;
            order.add(x.n);
            todo.add(x.n);
          }
        } else if (x is List) {
          stack.addAll(x.reversed.cast<Object>());
        } else if (x is PDict) {
          if (x['ByteRange'] != null) signed = true;
          stack.addAll(x.m.values.toList().reversed);
        } else if (x is PStream) {
          stack.add(x.dict);
        }
      }
    }

    for (var i = 0; i < todo.length; i++) {
      final n = todo[i];
      final o = resolve(n);
      final c = _scrub(o);
      if (c is PDict && c['Type'] == const PName('Sig')) signed = true;
      made[n] = c;
      visit(c);
    }
    if (signed) throw const DocRefused(DocFail.signed);

    final out = DocOut();
    final head = Bw();
    final v = RegExp(
      r'%PDF-(\d\.\d)',
    ).firstMatch(latin1.decode(b.sublist(0, min(1024, b.length))));
    head.ascii('%PDF-${v?.group(1) ?? '1.7'}\n%');
    head.bytes([0xe2, 0xe3, 0xcf, 0xd3]);
    head.ascii('\n');
    out.add(head.take());
    final offsets = <int>[];
    var copied = 0;
    for (final n in order) {
      offsets.add(out.length);
      final o = made[n]!;
      final w = Bw()..ascii('${renum[n]} 0 obj\n');
      if (o is PStream) {
        final data = o.data;
        o.dict.m['Length'] = PNum('${data?.length ?? o.len}');
        _write(w, o.dict, renum);
        w.ascii('\nstream\n');
        out.add(w.take());
        if (data != null) {
          out.add(data);
        } else {
          // streams of a real file never overlap: more than the file means
          // lengths that all run to one shared end, gigabytes written
          copied += o.len;
          if (copied > b.length) throw const DocRefused();
          out.copy(o.at, o.at + o.len);
        }
        out.add(latin1.encode('\nendstream\nendobj\n'));
      } else {
        _write(w, o, renum);
        w.ascii('\nendobj\n');
        out.add(w.take());
      }
    }
    final xrefAt = out.length;
    final x = Bw()
      ..ascii('xref\n0 ${order.length + 1}\n')
      ..ascii('0000000000 65535 f\r\n');
    for (final off in offsets) {
      x.ascii('${off.toString().padLeft(10, '0')} 00000 n\r\n');
    }
    final id = _newId();
    if (trailer['ID'] != null) removed.add(DocTrace.history);
    x.ascii('trailer\n<< /Size ${order.length + 1} /Root 1 0 R /ID [');
    x.ascii('<$id> <$id>] >>\nstartxref\n$xrefAt\n%%EOF\n');
    out.add(x.take());
    // a pdf saved again over itself (incremental) kept its old versions
    if (_revisions() > 1) removed.add(DocTrace.history);
    final cut = DocCut.ok(out, removed);
    if (pagesBefore == null) throw const DocRefused();
    return cut;
  }

  int _revisions() {
    var n = 0;
    for (var at = _find('%%EOF', 0); at >= 0; at = _find('%%EOF', at + 5)) {
      n++;
    }
    return n;
  }

  String _newId() {
    final r = Random.secure();
    return [
      for (var i = 0; i < 16; i++)
        r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
  }

  void _readInfo() {
    final info = deref(trailer['Info']);
    if (info is! PDict) return;
    bool has(String k) {
      final v = deref(info[k]);
      return v is PStr &&
          v.v.any((c) => c != 0 && c != 32 && c != 0xfe && c != 0xff);
    }

    if (has('Author')) removed.add(DocTrace.names);
    if (has('Creator') || has('Producer')) removed.add(DocTrace.app);
    if (has('CreationDate') || has('ModDate')) removed.add(DocTrace.dates);
    if (has('Title')) {
      final t = deref(info['Title']) as PStr;
      if (_pathLike(_pdfText(t.v))) removed.add(DocTrace.paths);
    }
    // anything else an app put there: company, source path, keys of its own
    for (final k in info.m.keys) {
      if (!const {
        'Author',
        'Creator',
        'Producer',
        'CreationDate',
        'ModDate',
        'Title',
        'Subject',
        'Keywords',
        'Trapped',
      }.contains(k)) {
        removed.add(DocTrace.other);
      }
    }
  }

  static const _markup = {
    'Text',
    'FreeText',
    'Line',
    'Square',
    'Circle',
    'Polygon',
    'PolyLine',
    'Highlight',
    'Underline',
    'Squiggly',
    'StrikeOut',
    'Stamp',
    'Caret',
    'Ink',
    'FileAttachment',
    'Sound',
    'Redact',
    'Popup',
  };

  /// [o] with what names or dates the file taken out; a copy, the cache
  /// keeps the object as read
  Object _scrub(Object o) {
    if (o is PStream) {
      final d = _scrubDict(o.dict);
      final s = PStream(d, o.at, o.len)..data = o.data;
      _jpeg(s);
      // a length kept in an object of its own is written in place
      d.m['Length'] = PNum('${s.len}');
      return s;
    }
    if (o is PDict) return _scrubDict(o);
    return o;
  }

  // a dictionary written inside another (an annotation in a page's
  // /Annots, a picture in its resources) is scrubbed the same way
  Object _deep(Object o, int depth) {
    if (depth > _mostDepth) throw const DocRefused();
    if (o is PDict) return _scrubDict(o, depth + 1);
    if (o is List) return [for (final x in o) _deep(x as Object, depth + 1)];
    return o;
  }

  PDict _scrubDict(PDict d, [int depth = 0]) {
    final m = <String, Object>{
      for (final e in d.m.entries) e.key: _deep(e.value, depth),
    };
    final meta = m.remove('Metadata');
    if (meta != null) _readXmp(meta);
    if (m.remove('PieceInfo') != null) removed.add(DocTrace.app);
    if (m.remove('LastModified') != null) removed.add(DocTrace.dates);
    // a page's thumbnail is a picture of the page as it once was: an edit
    // or a redaction saved over the file does not draw it again. readers
    // draw their own
    if (m.remove('Thumb') != null) removed.add(DocTrace.preview);
    // an attached file by the path it had on the sender's computer: its
    // name alone stays. a link to a web address is left as it is
    if ((m['Type'] == const PName('Filespec') || m['EF'] != null) &&
        m['FS'] != const PName('URL')) {
      for (final k in const ['F', 'UF', 'DOS', 'Unix', 'Mac']) {
        final v = m[k];
        if (v is! PStr) continue;
        final t = _pdfText(v.v);
        final cut = t.lastIndexOf(RegExp(r'[\\/:]'));
        if (cut < 0) continue;
        m[k] = _pdfStrOf(t.substring(cut + 1), wide: _isWide(v.v));
        removed.add(DocTrace.paths);
      }
    }
    // an embedded file's own dates
    final params = m['Params'];
    if (params is PDict) {
      final pm = Map.of(params.m);
      final had = pm.length;
      pm.remove('CreationDate');
      pm.remove('ModDate');
      if (pm.length != had) {
        m['Params'] = PDict(pm);
        removed.add(DocTrace.dates);
      }
    }
    final sub = m['Subtype'];
    if (sub is PName && _markup.contains(sub.v)) {
      final t = deref(m['T']);
      if (t is PStr && _pdfText(t.v) != 'Author') {
        m['T'] = PStr(Uint8List.fromList('Author'.codeUnits));
        removed.add(DocTrace.names);
      }
      if (m.remove('M') != null) removed.add(DocTrace.dates);
      if (m.remove('CreationDate') != null) removed.add(DocTrace.dates);
    }
    return PDict(m);
  }

  void _readXmp(Object ref) {
    final o = deref(ref);
    if (o is! PStream) {
      removed.add(DocTrace.app);
      return;
    }
    Uint8List x;
    try {
      x = _decode(o);
    } catch (_) {
      removed.add(DocTrace.app);
      return;
    }
    final s = utf8.decode(x, allowMalformed: true);
    final had = removed.length;
    if (s.contains('dc:creator') ||
        s.contains('xmp:Author') ||
        s.contains('pdf:Author')) {
      removed.add(DocTrace.names);
    }
    if (s.contains('CreatorTool') || s.contains('pdf:Producer')) {
      removed.add(DocTrace.app);
    }
    if (s.contains('CreateDate') ||
        s.contains('ModifyDate') ||
        s.contains('MetadataDate')) {
      removed.add(DocTrace.dates);
    }
    if (s.contains('DocumentID') ||
        s.contains('InstanceID') ||
        s.contains('stEvt:')) {
      removed.add(DocTrace.history);
    }
    if (s.contains('exif:GPS') || s.contains('tiff:Make')) {
      removed.add(DocTrace.photoDetails);
    }
    if (removed.length == had && s.contains('rdf:Description')) {
      removed.add(DocTrace.other);
    }
  }

  // a photo placed as it was taken keeps its exif inside the pdf
  void _jpeg(PStream s) {
    final f = s.dict['Filter'];
    final dct =
        f == const PName('DCTDecode') ||
        (f is List && f.length == 1 && f.first == const PName('DCTDecode'));
    if (!dct) {
      if (f is List && f.contains(const PName('DCTDecode'))) _wrapped(s, f);
      return;
    }
    final raw = _raw(s);
    if (pictureKind(raw) != PictureKind.jpeg) return;
    final c = stripPictureBytes(raw);
    if (c == null) throw const DocRefused();
    if (c.length == raw.length) return;
    s.data = c;
    s.len = c.length;
    removed.add(DocTrace.photoDetails);
  }

  // a jpeg packed again (ascii85, hex or flate over dct) hides its exif
  // from a plain look: unpacked, stripped, and written as a plain jpeg.
  // any other packing is asked about rather than sent as clean
  void _wrapped(PStream s, List f) {
    if (f.last != const PName('DCTDecode')) throw const DocRefused();
    var b = _raw(s);
    for (final x in f.sublist(0, f.length - 1)) {
      if (x == const PName('FlateDecode')) {
        b = _inflate(b, _mostDecoded - _decoded);
      } else if (x == const PName('ASCII85Decode')) {
        b = _a85(b);
      } else if (x == const PName('ASCIIHexDecode')) {
        b = _ahx(b);
      } else {
        throw const DocRefused();
      }
      _decoded += b.length;
      if (_decoded > _mostDecoded) throw const DocRefused(DocFail.tooBig);
    }
    if (pictureKind(b) != PictureKind.jpeg) throw const DocRefused();
    final c = stripPictureBytes(b);
    if (c == null) throw const DocRefused();
    if (c.length == b.length) return;
    final parms = s.dict['DecodeParms'];
    s.dict.m.remove('DecodeParms');
    if (parms is List && parms.isNotEmpty && parms.last is PDict) {
      s.dict.m['DecodeParms'] = parms.last as PDict;
    }
    s.dict.m['Filter'] = const PName('DCTDecode');
    s.data = c;
    s.len = c.length;
    removed.add(DocTrace.photoDetails);
  }

  static Uint8List _a85(Uint8List b) {
    final out = BytesBuilder(copy: false);
    final g = <int>[];
    void flush(int n) {
      var v = 0;
      for (var i = 0; i < 5; i++) {
        v = v * 85 + (i < g.length ? g[i] : 84);
      }
      if (v > 0xffffffff) throw const FormatException('a85');
      final four = [v >> 24 & 0xff, v >> 16 & 0xff, v >> 8 & 0xff, v & 0xff];
      out.add(four.sublist(0, n));
      g.clear();
    }

    var i = 0;
    if (b.length >= 2 && b[0] == 0x3c && b[1] == 0x7e) i = 2;
    for (; i < b.length; i++) {
      final c = b[i];
      if (c == 0x7e) break;
      if (_isWs(c)) continue;
      if (c == 0x7a && g.isEmpty) {
        out.add(const [0, 0, 0, 0]);
        continue;
      }
      if (c < 0x21 || c > 0x75) throw const FormatException('a85');
      g.add(c - 0x21);
      if (g.length == 5) flush(4);
    }
    if (g.length == 1) throw const FormatException('a85');
    if (g.isNotEmpty) flush(g.length - 1);
    return out.takeBytes();
  }

  static Uint8List _ahx(Uint8List b) {
    final out = BytesBuilder(copy: false);
    int? hi;
    for (final c in b) {
      if (c == 0x3e) break;
      if (_isWs(c)) continue;
      final v = c >= 48 && c <= 57
          ? c - 48
          : (c | 0x20) >= 97 && (c | 0x20) <= 102
          ? (c | 0x20) - 87
          : throw const FormatException('hex');
      if (hi == null) {
        hi = v;
      } else {
        out.addByte(hi << 4 | v);
        hi = null;
      }
    }
    if (hi != null) out.addByte(hi << 4);
    return out.takeBytes();
  }

  void _write(Bw w, Object o, Map<int, int> renum, [int depth = 0]) {
    if (depth > _mostDepth) throw const DocRefused();
    if (o is PDict) {
      w.ascii('<<');
      for (final e in o.m.entries) {
        _writeName(w, e.key);
        w.ascii(' ');
        _write(w, e.value, renum, depth + 1);
      }
      w.ascii('>>');
    } else if (o is List) {
      w.ascii('[');
      var first = true;
      for (final x in o) {
        if (!first) w.ascii(' ');
        first = false;
        _write(w, x as Object, renum, depth + 1);
      }
      w.ascii(']');
    } else if (o is PName) {
      _writeName(w, o.v);
    } else if (o is PStr) {
      w.ascii('<');
      for (final c in o.v) {
        w.ascii(c.toRadixString(16).padLeft(2, '0'));
      }
      w.ascii('>');
    } else if (o is PNum) {
      w.ascii(o.raw);
    } else if (o is PRef) {
      final n = renum[o.n];
      w.ascii(n == null ? 'null' : '$n 0 R');
    } else if (o is bool) {
      w.ascii(o ? 'true' : 'false');
    } else {
      w.ascii('null');
    }
  }

  void _writeName(Bw w, String n) {
    w.ascii('/');
    for (final c in latin1.encode(n)) {
      if (c < 33 || c > 126 || c == 35 || _delim.contains(c)) {
        w.ascii('#${c.toRadixString(16).padLeft(2, '0')}');
      } else {
        w.u8(c);
      }
    }
  }
}

class _CountSink implements Sink<List<int>> {
  final void Function(List<int>) on;
  _CountSink(this.on);
  @override
  void add(List<int> data) => on(data);
  @override
  void close() {}
}

String _pdfText(Uint8List v) {
  if (v.length >= 2 && v[0] == 0xfe && v[1] == 0xff) {
    final cu = <int>[];
    for (var i = 2; i + 1 < v.length; i += 2) {
      cu.add(v[i] << 8 | v[i + 1]);
    }
    return String.fromCharCodes(cu);
  }
  return latin1.decode(v);
}

bool _isWide(Uint8List v) => v.length >= 2 && v[0] == 0xfe && v[1] == 0xff;

PStr _pdfStrOf(String t, {required bool wide}) {
  if (!wide && t.codeUnits.every((c) => c < 256)) {
    return PStr(Uint8List.fromList(t.codeUnits));
  }
  final out = <int>[0xfe, 0xff];
  for (final c in t.codeUnits) {
    out
      ..add(c >> 8)
      ..add(c & 0xff);
  }
  return PStr(Uint8List.fromList(out));
}

bool _pathLike(String v) =>
    v.contains('\\') ||
    v.contains('/') ||
    RegExp(
      r'\.(docx?|xlsx?|pptx?|od[tsp]|pdf|rtf|txt|tex|indd)\s*$',
      caseSensitive: false,
    ).hasMatch(v);
