// SPDX-License-Identifier: GPL-3.0-or-later
// what a document cleaner hands back: the clean file as pieces, each new
// bytes or a range of the file it was given. nothing is written by the
// cleaner itself, so it needs no path and can run anywhere bytes can be
// handed to it (an isolate today, the parse helper later)
import 'dart:io';
import 'dart:typed_data';

import '../meta/byte_source.dart';

class DocOut {
  final List<Object> _parts = []; // Uint8List or (int, int)
  int _length = 0;

  int get length => _length;

  void add(List<int> bytes) {
    if (bytes.isEmpty) return;
    _parts.add(bytes is Uint8List ? bytes : Uint8List.fromList(bytes));
    _length += bytes.length;
  }

  /// [from, to) of the source, copied as it is
  void copy(int from, int to) {
    if (to < from || from < 0) throw RangeError('copy $from..$to');
    if (to == from) return;
    _parts.add((from, to));
    _length += to - from;
  }

  /// the pieces, in order: new bytes or source ranges
  List<Object> get parts => List.unmodifiable(_parts);

  Uint8List toBytes(ByteSource src) {
    final b = BytesBuilder(copy: false);
    for (final p in _parts) {
      if (p is Uint8List) {
        b.add(p);
      } else {
        final (from, to) = p as (int, int);
        b.add(src.read(from, to - from));
      }
    }
    return b.takeBytes();
  }

  void writeTo(ByteSource src, RandomAccessFile out) {
    const chunk = 1 << 20;
    for (final p in _parts) {
      if (p is Uint8List) {
        out.writeFromSync(p);
        continue;
      }
      var (from, to) = p as (int, int);
      while (from < to) {
        final n = to - from < chunk ? to - from : chunk;
        out.writeFromSync(src.read(from, n));
        from += n;
      }
    }
  }
}

/// a byte writer for the small new parts (headers, xml, pdf objects)
class Bw {
  final BytesBuilder _b = BytesBuilder();
  int get length => _b.length;
  void bytes(List<int> v) => _b.add(v);
  void u8(int v) => _b.addByte(v & 0xff);
  void u16le(int v) => _b.add([v & 0xff, (v >> 8) & 0xff]);
  void u32le(int v) => _b.add([
    v & 0xff,
    (v >> 8) & 0xff,
    (v >> 16) & 0xff,
    (v >> 24) & 0xff,
  ]);
  void u32be(int v) => _b.add([
    (v >> 24) & 0xff,
    (v >> 16) & 0xff,
    (v >> 8) & 0xff,
    v & 0xff,
  ]);
  void ascii(String s) => _b.add(s.codeUnits);
  Uint8List take() => _b.takeBytes();
}

int u16le(Uint8List b, int i) => b[i] | b[i + 1] << 8;
int u32le(Uint8List b, int i) => u16le(b, i) | u16le(b, i + 2) << 16;
int u32be(Uint8List b, int i) =>
    (b[i] << 24) | (b[i + 1] << 16) | (b[i + 2] << 8) | b[i + 3];
