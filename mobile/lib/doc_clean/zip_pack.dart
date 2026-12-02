// SPDX-License-Identifier: GPL-3.0-or-later
// a zip read from its central directory with every size checked, and
// written again with only what a reader needs: no dates, no owner ids, no
// extra fields, no comments. parts nobody changes are copied as they were
// packed and never unpacked. a part that is unpacked stops at a set size
// whatever its header claims, so a zip bomb cannot fill the phone. zip64,
// locked entries, overlapping or twice-named entries are refused
import 'dart:convert';
import 'dart:io' show ZLibDecoder, ZLibEncoder;
import 'dart:typed_data';

import '../meta/byte_source.dart';
import 'doc_kinds.dart';
import 'doc_out.dart';

class ZipEntry {
  final String name;
  final int flags;
  final int method;
  final int crc;
  final int packed;
  final int size;
  final int dataAt;
  const ZipEntry(
    this.name,
    this.flags,
    this.method,
    this.crc,
    this.packed,
    this.size,
    this.dataAt,
  );
}

class ZipIn {
  final ByteSource src;
  final List<ZipEntry> entries;
  int _unpacked = 0;
  ZipIn._(this.src, this.entries);

  ZipEntry? find(String name) {
    for (final e in entries) {
      if (e.name == name) return e;
    }
    return null;
  }

  /// the entry unpacked, within the part and total limits, its crc checked
  Uint8List read(ZipEntry e) {
    if (e.size > kZipMostPart || _unpacked + e.size > kZipMostTotal) {
      throw const DocRefused(DocFail.tooBig);
    }
    final packed = src.read(e.dataAt, e.packed);
    final Uint8List out;
    if (e.method == 0) {
      if (e.packed != e.size) throw const DocRefused();
      out = Uint8List.fromList(packed);
    } else {
      out = inflateBounded(packed, e.size);
    }
    if (out.length != e.size || crc32(out) != e.crc) {
      throw const DocRefused();
    }
    _unpacked += out.length;
    return out;
  }

  static ZipIn open(ByteSource src) {
    final len = src.length;
    if (len < 22) throw const DocRefused();
    final tailLen = len < 22 + 0xffff ? len : 22 + 0xffff;
    final tail = src.read(len - tailLen, tailLen);
    var e = -1;
    for (var i = tail.length - 22; i >= 0; i--) {
      if (u32le(tail, i) == 0x06054b50 &&
          len - tailLen + i + 22 + u16le(tail, i + 20) == len) {
        e = i;
        break;
      }
    }
    if (e < 0) throw const DocRefused();
    final count = u16le(tail, e + 10);
    final dirSize = u32le(tail, e + 12);
    final dirAt = u32le(tail, e + 16);
    final endAt = len - tailLen + e;
    if (u16le(tail, e + 4) != 0 || u16le(tail, e + 6) != 0) {
      throw const DocRefused(); // spanned
    }
    if (count == 0xffff || dirSize == 0xffffffff || dirAt == 0xffffffff) {
      throw const DocRefused(); // zip64: no office file needs it
    }
    if (count > kZipMostEntries || dirAt + dirSize != endAt) {
      throw const DocRefused();
    }
    final d = src.read(dirAt, dirSize);
    final entries = <ZipEntry>[];
    final names = <String>{};
    var p = 0;
    for (var k = 0; k < count; k++) {
      if (p + 46 > d.length || u32le(d, p) != 0x02014b50) {
        throw const DocRefused();
      }
      final flags = u16le(d, p + 8);
      final method = u16le(d, p + 10);
      final crc = u32le(d, p + 16);
      final packed = u32le(d, p + 20);
      final size = u32le(d, p + 24);
      final n = u16le(d, p + 28);
      final x = u16le(d, p + 30);
      final c = u16le(d, p + 32);
      final local = u32le(d, p + 42);
      if (p + 46 + n + x + c > d.length) throw const DocRefused();
      final raw = d.sublist(p + 46, p + 46 + n);
      p += 46 + n + x + c;
      if (flags & 1 != 0) throw const DocRefused(DocFail.locked);
      if (method != 0 && method != 8) throw const DocRefused();
      final name = utf8.decode(raw, allowMalformed: false);
      if (!names.add(name)) throw const DocRefused();
      if (local + 30 > dirAt) throw const DocRefused();
      final lh = src.read(local, 30);
      if (u32le(lh, 0) != 0x04034b50) throw const DocRefused();
      final ln = u16le(lh, 26);
      final lx = u16le(lh, 28);
      final at = local + 30 + ln + lx;
      if (ln != n || at + packed > dirAt) throw const DocRefused();
      final lname = src.read(local + 30, ln);
      for (var i = 0; i < n; i++) {
        if (lname[i] != raw[i]) throw const DocRefused();
      }
      entries.add(ZipEntry(name, flags, method, crc, packed, size, at));
    }
    // no two entries share bytes: the old trick that turns a small zip
    // into terabytes
    final byAt = [...entries]..sort((a, b) => a.dataAt.compareTo(b.dataAt));
    for (var i = 1; i < byAt.length; i++) {
      final prev = byAt[i - 1];
      if (prev.dataAt + prev.packed > byAt[i].dataAt - 30) {
        throw const DocRefused();
      }
    }
    return ZipIn._(src, entries);
  }
}

/// [packed] inflated, never past [want] bytes
Uint8List inflateBounded(Uint8List packed, int want) {
  final out = BytesBuilder(copy: false);
  var got = 0;
  final sink = ChunkedConversionSink<List<int>>.withCallback((chunks) {});
  final conv = ZLibDecoder(raw: true).startChunkedConversion(
    _Counting(sink, (b) {
      got += b.length;
      if (got > want) throw const DocRefused(DocFail.tooBig);
      out.add(b);
    }),
  );
  const step = 4096; // at most about 4 mb out of each step
  try {
    for (var i = 0; i < packed.length; i += step) {
      final end = i + step < packed.length ? i + step : packed.length;
      conv.add(Uint8List.sublistView(packed, i, end));
    }
    conv.close();
  } on DocRefused {
    rethrow;
  } catch (_) {
    throw const DocRefused();
  }
  return out.takeBytes();
}

class _Counting implements Sink<List<int>> {
  final Sink<List<int>> inner;
  final void Function(List<int>) onData;
  _Counting(this.inner, this.onData);
  @override
  void add(List<int> data) => onData(data);
  @override
  void close() => inner.close();
}

Uint8List deflate(List<int> data) =>
    Uint8List.fromList(ZLibEncoder(raw: true, level: 6).convert(data));

class ZipOut {
  final DocOut out;
  final Bw _dir = Bw();
  int _count = 0;
  ZipOut(this.out);

  // 1980-01-01 00:00, the zip epoch: no save time rides along
  static const _time = 0;
  static const _date = 0x21;

  void _local(String name, int method, int crc, int packed, int size) {
    final n = utf8.encode(name);
    final utf = n.any((c) => c > 0x7f) ? 0x800 : 0;
    final at = out.length;
    final h = Bw()
      ..u32le(0x04034b50)
      ..u16le(20)
      ..u16le(utf)
      ..u16le(method)
      ..u16le(_time)
      ..u16le(_date)
      ..u32le(crc)
      ..u32le(packed)
      ..u32le(size)
      ..u16le(n.length)
      ..u16le(0)
      ..bytes(n);
    out.add(h.take());
    _dir
      ..u32le(0x02014b50)
      ..u16le(20)
      ..u16le(20)
      ..u16le(utf)
      ..u16le(method)
      ..u16le(_time)
      ..u16le(_date)
      ..u32le(crc)
      ..u32le(packed)
      ..u32le(size)
      ..u16le(n.length)
      ..u16le(0)
      ..u16le(0)
      ..u16le(0)
      ..u16le(0)
      ..u32le(0)
      ..u32le(at)
      ..bytes(n);
    _count++;
  }

  /// [e] as it was packed, its bytes not unpacked
  void copy(ZipEntry e) {
    _local(e.name, e.method, e.crc, e.packed, e.size);
    out.copy(e.dataAt, e.dataAt + e.packed);
  }

  /// new bytes for [name]; [stored] keeps them unpacked (odf's mimetype)
  void put(String name, Uint8List data, {bool stored = false}) {
    final crc = crc32(data);
    if (stored) {
      _local(name, 0, crc, data.length, data.length);
      out.add(data);
      return;
    }
    final z = deflate(data);
    _local(name, 8, crc, z.length, data.length);
    out.add(z);
  }

  void finish() {
    final dirAt = out.length;
    final d = _dir.take();
    out.add(d);
    out.add(
      (Bw()
            ..u32le(0x06054b50)
            ..u16le(0)
            ..u16le(0)
            ..u16le(_count)
            ..u16le(_count)
            ..u32le(d.length)
            ..u32le(dirAt)
            ..u16le(0))
          .take(),
    );
  }
}

final Uint32List _crcTable = () {
  final t = Uint32List(256);
  for (var n = 0; n < 256; n++) {
    var c = n;
    for (var k = 0; k < 8; k++) {
      c = (c & 1) != 0 ? 0xedb88320 ^ (c >> 1) : c >> 1;
    }
    t[n] = c;
  }
  return t;
}();

int crc32(List<int> data) {
  var c = 0xffffffff;
  for (final b in data) {
    c = _crcTable[(c ^ b) & 0xff] ^ (c >> 8);
  }
  return c ^ 0xffffffff;
}
