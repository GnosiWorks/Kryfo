// SPDX-License-Identifier: GPL-3.0-or-later
// a word document's glance is read for anyone whose file is here, so the
// reader meets files made to hurt it: cut short, damaged, unpacking to
// gigabytes, lying about their sizes, or with xml built to make a parser
// crawl. each ends as nothing or as a bounded read, in bounded time
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/doc_read.dart';

const _head =
    '<?xml version="1.0"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>';
const _foot = '</w:body></w:document>';
const _para =
    '<w:p><w:r><w:rPr><w:b/></w:rPr><w:t>word &amp; word</w:t></w:r></w:p>';
const _table =
    '<w:tbl><w:tr><w:tc><w:p><w:r><w:t>a</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>b</w:t></w:r></w:p></w:tc></w:tr></w:tbl>';

Uint8List _docx(String xml, {bool store = false}) {
  final bytes = utf8.encode(xml);
  final a = Archive()
    ..addFile(ArchiveFile.string('[Content_Types].xml', '<Types/>'))
    ..addFile(
      store
          ? ArchiveFile.noCompress('word/document.xml', bytes.length, bytes)
          : ArchiveFile.string('word/document.xml', xml),
    );
  return Uint8List.fromList(ZipEncoder().encode(a));
}

// whatever came back can be shown: not more blocks than the reader's own
// limit, and no cell or run longer than the part it came from
void _bounded(DocRead? r, int from) {
  if (r == null) return;
  expect(r.blocks.length, lessThanOrEqualTo(kDocBlocksMost));
  var chars = 0;
  for (final b in r.blocks) {
    if (b is DocPara) {
      for (final run in b.runs) {
        chars += run.text.length;
      }
    } else if (b is DocTable) {
      for (final row in b.rows) {
        for (final c in row) {
          chars += c.length;
        }
      }
    }
  }
  expect(chars, lessThanOrEqualTo(from));
}

// [run] within [ms], whatever the machine: a crawl is seconds, not this
T _timed<T>(int ms, T Function() run) {
  final w = Stopwatch()..start();
  final r = run();
  expect(w.elapsedMilliseconds, lessThan(ms));
  return r;
}

int _eocd(Uint8List b) {
  final d = ByteData.sublistView(b);
  for (var i = b.length - 22; i >= 0; i--) {
    if (d.getUint32(i, Endian.little) == 0x06054b50) return i;
  }
  throw StateError('no end record');
}

// where the directory's entry for word/document.xml starts
int _entry(Uint8List b) {
  final d = ByteData.sublistView(b);
  var at = d.getUint32(_eocd(b) + 16, Endian.little);
  while (true) {
    final n = d.getUint16(at + 28, Endian.little);
    if (utf8.decode(b.sublist(at + 46, at + 46 + n)) == 'word/document.xml') {
      return at;
    }
    at +=
        46 +
        n +
        d.getUint16(at + 30, Endian.little) +
        d.getUint16(at + 32, Endian.little);
  }
}

void main() {
  final whole = _docx('$_head${_para * 40}$_table${_para * 3}$_foot');

  test('the document these are made from reads', () {
    final r = readDocx(whole)!;
    expect(r.blocks.length, 44);
    expect(r.cut, isFalse);
  });

  test('cut anywhere: nothing or a bounded read, never a throw', () {
    for (var n = 0; n < whole.length; n += 2) {
      _bounded(readDocx(Uint8List.sublistView(whole, 0, n)), 1 << 16);
      _bounded(readDocx(Uint8List.sublistView(whole, n)), 1 << 16);
    }
    expect(readDocx(Uint8List(0)), isNull);
    expect(readDocx(utf8.encode('PK\u0003\u0004 not a document')), isNull);
  });

  test('random damage never throws and stays bounded', () {
    final r = math.Random(11);
    // packed and stored: damage to the deflate stream, and to the xml itself
    for (final src in [
      whole,
      _docx('$_head${_para * 12}$_table$_foot', store: true),
    ]) {
      for (var i = 0; i < 1000; i++) {
        final m = Uint8List.fromList(src);
        for (var k = 0; k < 1 + r.nextInt(8); k++) {
          m[r.nextInt(m.length)] = r.nextInt(256);
        }
        _bounded(readDocx(m), 1 << 20);
      }
    }
  });

  test('a small file that unpacks past the limit is given up on', () {
    // 64 mb of paragraphs in a few hundred kb
    final bomb = _docx(
      '$_head${_para * (64 * 1024 * 1024 ~/ _para.length)}$_foot',
    );
    expect(bomb.length, lessThan(2 * 1024 * 1024));
    expect(_timed(8000, () => readDocx(bomb)), isNull);
    // the same with a directory that says it is small
    final liar = Uint8List.fromList(bomb);
    ByteData.sublistView(liar).setUint32(_entry(liar) + 24, 500, Endian.little);
    expect(_timed(8000, () => readDocx(liar)), isNull);
  });

  test('a stored part is as long as it is packed, whatever it says', () {
    final big = _docx('$_head${'x' * (kDocXmlMost + 1024)}$_foot', store: true);
    expect(readDocx(big), isNull);
    final liar = Uint8List.fromList(big);
    ByteData.sublistView(liar).setUint32(_entry(liar) + 24, 500, Endian.little);
    expect(readDocx(liar), isNull);
    // and a part that says it is longer than the file holds
    final short = Uint8List.fromList(whole);
    ByteData.sublistView(
      short,
    ).setUint32(_entry(short) + 20, whole.length + 9, Endian.little);
    expect(readDocx(short), isNull);
  });

  test('a file past the size limit is not opened at all', () {
    final w = Stopwatch()..start();
    expect(readDocx(Uint8List(kDocMostBytes + 1)), isNull);
    expect(w.elapsedMilliseconds, lessThan(500));
  });

  test('more blocks than it shows are cut, and it says so', () {
    final r = _timed(
      8000,
      () => readDocx(_docx('$_head${_para * 9000}$_foot')),
    )!;
    expect(r.blocks.length, kDocBlocksMost);
    expect(r.cut, isTrue);
  });

  test(
    'xml built to make the reader crawl is read in bounded time',
    () {
      const mb = 1024 * 1024;
      final cases = <String, String>{
        // tags that open and never close, at every depth
        'never closed': '$_head${'<w:p><w:r><w:tbl><w:tr><w:tc>' * (mb ~/ 8)}',
        'only closes':
            '$_head${'</w:tc></w:tr></w:tbl></w:r></w:p>' * (mb ~/ 8)}$_foot',
        // one tag that never ends, and many that almost do
        'endless tag': '$_head<w:p ${'a="b" ' * mb}',
        'almost tags': '$_head${'<w:t x ' * mb}$_foot',
        'one long attribute': '$_head<w:p w:val="${'v' * (4 * mb)}"/>$_foot',
        'brackets': '$_head${'<' * (2 * mb)}${'>' * (2 * mb)}$_foot',
        // entities, real and broken
        'entities':
            '$_head<w:p><w:r><w:t>${'&amp;&#x202E;&#99999999999;&bogus;&' * (mb ~/ 8)}</w:t></w:r></w:p>$_foot',
        // tables in tables
        'nested tables':
            '$_head${'<w:tbl><w:tr><w:tc>' * 50000}x${'</w:tc></w:tr></w:tbl>' * 50000}$_foot',
        'one huge cell':
            '$_head<w:tbl><w:tr><w:tc><w:p><w:r><w:t>${'word ' * (2 * mb)}</w:t></w:r></w:p></w:tc></w:tr></w:tbl>$_foot',
        'nulls': '$_head${'\u0000' * mb}$_foot',
      };
      for (final e in cases.entries) {
        final r = _timed(8000, () => readDocx(_docx(e.value)));
        _bounded(r, kDocXmlMost);
        // and the same as a stored part
        _bounded(
          _timed(8000, () => readDocx(_docx(e.value, store: true))),
          kDocXmlMost,
        );
      }
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  test('the reader is off the ui isolate where a chat shows it', () {
    final viewer = File('lib/widgets/doc_viewer.dart').readAsStringSync();
    expect(viewer, contains('compute('));
  });
}
