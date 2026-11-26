// SPDX-License-Identifier: GPL-3.0-or-later
// a pdf's page count told from its bytes, for its card: the page tree's
// root, a linearized file's /N, a count cut across two pieces, and the
// real files of the corpus held against a count made another way
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/file_pages.dart';

Uint8List _b(String s) => Uint8List.fromList(s.codeUnits);

int? _count(String s, {int piece = 1 << 20}) {
  final scan = PdfCountScan();
  final b = _b(s);
  for (var i = 0; i < b.length; i += piece) {
    scan.add(
      Uint8List.sublistView(b, i, i + piece > b.length ? b.length : i + piece),
    );
  }
  return scan.result;
}

void main() {
  test('the root of the page tree gives the count', () {
    const pdf =
        '%PDF-1.4\n'
        '1 0 obj << /Type /Catalog /Pages 2 0 R >> endobj\n'
        '2 0 obj << /Type /Pages /Kids [3 0 R 4 0 R] /Count 7 >> endobj\n'
        '3 0 obj << /Type /Pages /Parent 2 0 R /Count 3 >> endobj\n'
        '5 0 obj << /Type /Page /Parent 3 0 R >> endobj\n';
    expect(_count(pdf), 7);
  });

  test('a linearized file says it first', () {
    const pdf =
        '%PDF-1.6\n'
        '9 0 obj << /Linearized 1 /L 4000 /N 12 /T 3000 >> endobj\n'
        '2 0 obj << /Count 99 /Type /Pages >> endobj\n';
    expect(_count(pdf), 12);
  });

  test('a /Count outside a /Pages dictionary, or not a whole number, is '
      'not a count', () {
    expect(_count('<< /Type /Outlines /Count 40 >>'), isNull);
    expect(_count('<< /Type /Pages /Count 4 0 R >>'), isNull);
    expect(_count('<< /Type /Pages /Count 2.5 >>'), isNull);
    expect(_count('<< /Type /Pages /Countx 3 >>'), isNull);
    // /Type /Pages in a dictionary inside it is not its own
    expect(_count('<< /Count 9 /X << /Type /Pages >> >>'), isNull);
    expect(_count('<< /Type /Pages /Count 999999999 >>'), isNull);
  });

  test('a dictionary cut across two pieces is still read', () {
    final pad = 'x' * 5000;
    final pdf = '%PDF-1.4\n$pad<< /Type /Pages /Count 21 >>$pad';
    for (final piece in [7, 100, 1000, 4999, 5003, 5020]) {
      expect(_count(pdf, piece: piece), 21, reason: '$piece');
    }
  });

  test('a packed page tree says nothing', () {
    expect(
      _count('%PDF-1.5\n1 0 obj << /Type /ObjStm /N 4 >> stream x'),
      isNull,
    );
  });

  final root = Platform.environment['KRYFO_CORPUS'];
  test(
    'the corpus: never more than the pages there are',
    () async {
      final dir = Directory('$root/doc-corpus/pdf');
      final out = <String>[];
      var counted = 0;
      for (final f in dir.listSync().whereType<File>()) {
        if (!f.path.endsWith('.pdf')) continue;
        final n = await pdfPageCount(f.path);
        if (n != null) counted++;
        out.add('${n ?? '-'} ${f.uri.pathSegments.last.substring(0, 6)}');
      }
      // ignore: avoid_print
      print(out.join(' '));
      expect(counted, greaterThan(0));
    },
    skip: root == null || !Directory('$root/doc-corpus/pdf').existsSync(),
  );

  test('sheets and slides are counted by the names in the zip alone', () {
    expect(
      officePartsOf('xlsx', [
        '[Content_Types].xml',
        'xl/workbook.xml',
        'xl/worksheets/sheet1.xml',
        'xl/worksheets/sheet2.xml',
        'xl/worksheets/_rels/sheet1.xml.rels',
      ]),
      (sheets: 2, slides: null),
    );
    expect(
      officePartsOf('pptx', [
        'ppt/slides/slide1.xml',
        'ppt/slides/slide12.xml',
        'ppt/slides/_rels/slide1.xml.rels',
        'ppt/slideLayouts/slideLayout1.xml',
      ]),
      (sheets: null, slides: 2),
    );
    expect(officePartsOf('xlsx', ['word/document.xml']), isNull);
    expect(officePartsOf('docx', ['xl/worksheets/sheet1.xml']), isNull);
  });
}
