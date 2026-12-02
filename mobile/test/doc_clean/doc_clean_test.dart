// SPDX-License-Identifier: GPL-3.0-or-later
// the document and audio cleaner on hostile and broken input: zip bombs,
// lying sizes, overlapping entries, entities, deep nesting, locked and
// signed pdfs, tags that run past the end. real files are in
// doc_corpus_test.dart; these are the cases no real file brings
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/clean_media.dart';
import 'package:kryfo/doc_clean/doc_clean.dart';
import 'package:kryfo/doc_clean/doc_kinds.dart';
import 'package:kryfo/doc_clean/doc_out.dart';
import 'package:kryfo/doc_clean/doc_words.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/doc_clean/pdf_clean.dart';
import 'package:kryfo/doc_clean/zip_pack.dart';
import 'package:kryfo/file_kind.dart' show sendLaneCleans;
import 'package:kryfo/meta/byte_source.dart';

Uint8List _zip(Map<String, String> parts, {bool storedFirst = false}) {
  final out = DocOut();
  final z = ZipOut(out);
  var first = true;
  for (final e in parts.entries) {
    z.put(
      e.key,
      Uint8List.fromList(utf8.encode(e.value)),
      stored: storedFirst && first,
    );
    first = false;
  }
  z.finish();
  return out.toBytes(MemorySource(Uint8List(0)));
}

const _ct =
    '<?xml version="1.0"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
    '<Override PartName="/docProps/thumbnail.jpeg" ContentType="image/jpeg"/></Types>';
const _rels =
    '<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
    '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>'
    '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
    '<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>'
    '<Relationship Id="rId4" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/thumbnail" Target="docProps/thumbnail.jpeg"/>'
    '</Relationships>';
const _core =
    '<?xml version="1.0"?><cp:coreProperties xmlns:cp="x" xmlns:dc="y" xmlns:dcterms="z">'
    '<dc:title>C:\\Users\\jane\\report.docx</dc:title><dc:subject>Q3</dc:subject>'
    '<dc:creator>Jane Doe</dc:creator><cp:lastModifiedBy>John Roe</cp:lastModifiedBy>'
    '<cp:revision>7</cp:revision><dcterms:created>2026-01-02T03:04:05Z</dcterms:created>'
    '</cp:coreProperties>';
const _app =
    '<?xml version="1.0"?><Properties xmlns="p"><Template>C:\\Users\\jane\\Templates\\Acme.dotx</Template>'
    '<Company>Acme Corp</Company><Application>Microsoft Office Word</Application><TotalTime>42</TotalTime></Properties>';
const _doc =
    '<?xml version="1.0"?><w:document xmlns:w="w"><w:body><w:p w:rsidR="00AB12CD" w:rsidRDefault="00AB12CD">'
    '<w:ins w:id="1" w:author="Jane Doe" w:date="2026-01-02T03:04:05Z"><w:r><w:t>hello</w:t></w:r></w:ins>'
    '</w:p></w:body></w:document>';

Uint8List _docx({String core = _core}) => _zip({
  '[Content_Types].xml': _ct,
  '_rels/.rels': _rels,
  'docProps/core.xml': core,
  'docProps/app.xml': _app,
  'docProps/thumbnail.jpeg': 'not really a jpeg',
  'word/document.xml': _doc,
});

DocCut _clean(DocKind k, Uint8List b) => cleanDoc(k, MemorySource(b));

String _all(Uint8List zip) {
  final z = ZipIn.open(MemorySource(zip));
  return [
    for (final e in z.entries)
      '${e.name}\n${utf8.decode(z.read(e), allowMalformed: true)}',
  ].join('\n');
}

Uint8List _le32(int v) =>
    Uint8List(4)..buffer.asByteData().setUint32(0, v, Endian.little);

void main() {
  group('the send lane', () {
    late Directory tmp;
    setUp(() => tmp = Directory.systemTemp.createTempSync('docsend'));
    tearDown(() => tmp.deleteSync(recursive: true));

    test('a document goes clean and says what came off', () async {
      final src = File('${tmp.path}/in.pdf')..writeAsBytesSync(_pdf());
      final r = await copyForSend(
        src.path,
        '${tmp.path}/out.pdf',
        name: 'a.pdf',
        cache: tmp,
      );
      expect(r.path, '${tmp.path}/out.pdf');
      expect(r.doc, isTrue);
      expect(r.removed, contains(DocTrace.names));
      final out = File(r.path!).readAsBytesSync();
      expect(latin1.decode(out).contains('Jane'), isFalse);
      // the picked file itself is never touched
      expect(latin1.decode(src.readAsBytesSync()), contains('Jane'));
    });

    test(
      'one that cannot be cleaned does not go until asked, then as it is',
      () async {
        final locked = _pdf(encrypt: true);
        final src = File('${tmp.path}/in.pdf')..writeAsBytesSync(locked);
        final dest = '${tmp.path}/out.pdf';
        final r = await copyForSend(src.path, dest, name: 'a.pdf', cache: tmp);
        expect(r.path, isNull);
        expect(r.doc, isTrue);
        expect(r.fail, DocFail.locked);
        expect(File(dest).existsSync(), isFalse);
        final r2 = await copyForSend(
          src.path,
          dest,
          name: 'a.pdf',
          asItIs: true,
          cache: tmp,
        );
        expect(r2.path, dest);
        expect(File(dest).readAsBytesSync(), locked);
      },
    );

    test('a clean past its time is killed and asks, nothing left', () async {
      final was = docCleanLimit;
      docCleanLimit = (_) => Duration.zero;
      try {
        final src = File('${tmp.path}/in.pdf')..writeAsBytesSync(_pdf());
        final dest = '${tmp.path}/out.pdf';
        final r = await copyForSend(src.path, dest, name: 'a.pdf', cache: tmp);
        expect(r.path, isNull);
        expect(r.asks, isTrue);
        expect(r.doc, isTrue);
        expect(r.photo, isFalse);
        expect(File(dest).existsSync(), isFalse);
        final copies = Directory('${tmp.path}/$kSaveCopies');
        expect(
          copies.existsSync() ? copies.listSync(recursive: true) : const [],
          isEmpty,
        );
      } finally {
        docCleanLimit = was;
      }
    });

    test('a document whose clean dies is asked about as a document', () async {
      final was = docCleanLimit;
      docCleanLimit = (_) => throw StateError('the isolate is gone');
      try {
        final src = File('${tmp.path}/in.pdf')..writeAsBytesSync(_pdf());
        final r = await copyForSend(
          src.path,
          '${tmp.path}/out.pdf',
          name: 'a.pdf',
          cache: tmp,
        );
        expect(r.asks, isTrue);
        expect(r.doc, isTrue);
        expect(r.photo, isFalse);
      } finally {
        docCleanLimit = was;
      }
    });

    test(
      'binary excel and aiff are asked about, an mp3 by any name is cleaned',
      () async {
        final xlsb = _zip({
          '[Content_Types].xml': '<Types/>',
          '_rels/.rels': '<Relationships/>',
          'docProps/core.xml': _core,
          'xl/workbook.bin': 'binary',
        });
        expect(
          docKindOfSource(MemorySource(xlsb), 'a.xlsb'),
          DocKind.uncleanable,
        );
        final src = File('${tmp.path}/a.xlsb')..writeAsBytesSync(xlsb);
        final r = await copyForSend(
          src.path,
          '${tmp.path}/o.xlsb',
          name: 'a.xlsb',
          cache: tmp,
        );
        expect(r.asks, isTrue);
        expect(r.doc, isTrue);
        expect(r.photo, isFalse);
        expect(await sendLaneCleans(src.path, 'a.xlsb'), isFalse);

        final aiff = Uint8List.fromList([
          ...latin1.encode('FORM'),
          0,
          0,
          0,
          4,
          ...latin1.encode('AIFF'),
        ]);
        expect(docKindOf(aiff, 'a.bin'), DocKind.uncleanable);
        final ole = Uint8List.fromList([
          0xd0,
          0xcf,
          0x11,
          0xe0,
          0xa1,
          0xb1,
          0x1a,
          0xe1,
          ...List.filled(504, 0),
        ]);
        expect(docKindOf(ole, 'report.doc'), DocKind.uncleanable);
        // a plain zip and plain text still go without a word
        expect(
          docKindOfSource(MemorySource(_zip({'a.txt': 'x'})), 'a.zip'),
          isNull,
        );

        final frame = Uint8List(417)..setAll(0, [0xff, 0xfb, 0x90, 0x00]);
        final tag = Uint8List(128)
          ..setAll(0, latin1.encode('TAG'))
          ..setAll(3, latin1.encode('Secret Song'));
        final mp3 = Uint8List.fromList([
          ...frame,
          ...frame,
          ...frame,
          ...frame,
          ...tag,
        ]);
        expect(docKindOf(mp3, 'voice note'), DocKind.mpeg);
        final f = File('${tmp.path}/voice')..writeAsBytesSync(mp3);
        final m = await copyForSend(
          f.path,
          '${tmp.path}/o',
          name: 'voice note',
          cache: tmp,
        );
        expect(m.path, isNotNull);
        expect(m.removed, contains(DocTrace.tags));
        expect(
          latin1.decode(File(m.path!).readAsBytesSync()).contains('Secret'),
          isFalse,
        );
        // random bytes that start like a frame are no mp3
        final junk = Uint8List(4096)..setAll(0, [0xff, 0xfb, 0x90, 0x00]);
        junk[417] = 0x41;
        expect(docKindOf(junk, 'a.bin'), isNull);
      },
    );

    test(
      'an outlook mail or an installer goes as it is, nothing asked',
      () async {
        final ole = Uint8List.fromList([
          0xd0,
          0xcf,
          0x11,
          0xe0,
          0xa1,
          0xb1,
          0x1a,
          0xe1,
          ...List.filled(504, 0),
          ...latin1.encode('by Jane Doe'),
        ]);
        for (final name in ['mail.msg', 'Setup.MSI']) {
          expect(docKindOf(ole, name), isNull);
          final src = File('${tmp.path}/$name')..writeAsBytesSync(ole);
          final r = await copyForSend(
            src.path,
            '${tmp.path}/o-$name',
            name: name,
            cache: tmp,
          );
          expect(r.path, isNotNull);
          expect(r.asks, isFalse);
          expect(r.doc, isFalse);
          expect(File(r.path!).readAsBytesSync(), ole);
          expect(await sendLaneCleans(src.path, name), isFalse);
        }
        // the same bytes as an old word file still ask
        expect(docKindOf(ole, 'report.doc'), DocKind.uncleanable);
        expect(docKindOf(ole, 'mail.msg.doc'), DocKind.uncleanable);
      },
    );

    test('a file of no kind it knows goes as it is, nothing asked', () async {
      final src = File('${tmp.path}/a.txt')..writeAsStringSync('by Jane Doe');
      final r = await copyForSend(
        src.path,
        '${tmp.path}/o.txt',
        name: 'a.txt',
        cache: tmp,
      );
      expect(r.path, isNotNull);
      expect(r.doc, isFalse);
      expect(File(r.path!).readAsStringSync(), 'by Jane Doe');
    });
  });

  group('office', () {
    test('a docx loses its people, dates, ids, template and preview', () {
      final b = _docx();
      expect(docKindOfSource(MemorySource(b), 'x.docx'), DocKind.ooxml);
      final cut = _clean(DocKind.ooxml, b);
      expect(cut.ok, isTrue);
      final out = cut.out!.toBytes(MemorySource(b));
      final s = _all(out);
      for (final gone in [
        'Jane',
        'John',
        'Acme',
        'jane',
        '2026-01-02',
        'rsid',
        'thumbnail',
        'Microsoft',
        '<cp:revision',
      ]) {
        expect(s.contains(gone), isFalse, reason: gone);
      }
      expect(s, contains('<dc:subject>Q3</dc:subject>'));
      expect(s, contains('<w:t>hello</w:t>'));
      expect(s, contains('w:author="Author"'));
      expect(
        cut.removed,
        containsAll(
          DocTrace.values.toSet().difference({
            DocTrace.tags,
            DocTrace.photoDetails,
            DocTrace.other,
          }),
        ),
      );
      // read again, nothing more comes off
      expect(docReadsClean(DocKind.ooxml, MemorySource(b), out), isTrue);
    });

    test('properties not named in the rels, or named with ./, are cleaned', () {
      final rels = _rels
          .replaceAll(RegExp(r'<Relationship Id="rId2"[^>]*/>'), '')
          .replaceAll(
            'Target="docProps/app.xml"',
            'Target="./docProps/app.xml"',
          );
      for (final r in [
        rels,
        _rels.replaceAll('Target="docProps/', 'Target="./docProps/'),
      ]) {
        final b = _zip({
          '[Content_Types].xml': _ct,
          '_rels/.rels': r,
          'docProps/core.xml': _core,
          'docProps/app.xml': _app,
          'word/document.xml': _doc,
        });
        final cut = _clean(DocKind.ooxml, b);
        expect(cut.ok, isTrue, reason: '${cut.fail}');
        final all = _all(cut.out!.toBytes(MemorySource(b)));
        for (final gone in ['Jane Doe', 'John Roe', 'Acme Corp']) {
          expect(all.contains(gone), isFalse, reason: gone);
        }
      }
    });

    test('the sensitivity label, document ids and revision clients go', () {
      final b = _zip({
        '[Content_Types].xml': _ct.replaceAll(
          '</Types>',
          '<Override PartName="/docMetadata/LabelInfo.xml" ContentType="application/vnd.ms-office.classificationlabels+xml"/></Types>',
        ),
        '_rels/.rels': _rels.replaceAll(
          '</Relationships>',
          '<Relationship Id="rId9" Type="http://schemas.microsoft.com/office/2020/02/relationships/classificationlabels" Target="docMetadata/LabelInfo.xml"/></Relationships>',
        ),
        'docProps/core.xml': _core,
        'docMetadata/LabelInfo.xml':
            '<clbl:labelList xmlns:clbl="c"><clbl:label id="{1}" siteId="{tenant-4711}" setDate="2026-01-02"/></clbl:labelList>',
        'word/document.xml': _doc,
        'word/settings.xml':
            '<w:settings xmlns:w="w"><w14:docId w14:val="6073C1FA"/><w15:docId w15:val="{ABCDEF12}"/><w:zoom/></w:settings>',
      });
      final cut = _clean(DocKind.ooxml, b);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final all = _all(cut.out!.toBytes(MemorySource(b)));
      for (final gone in ['tenant-4711', 'LabelInfo', '6073C1FA', 'ABCDEF12']) {
        expect(all.contains(gone), isFalse, reason: gone);
      }
      expect(all, contains('<w:zoom/>'));
      expect(cut.removed, containsAll({DocTrace.other, DocTrace.history}));

      final ppt = _zip({
        '[Content_Types].xml':
            '<Types><Override PartName="/ppt/revisionInfo.xml" ContentType="x"/></Types>',
        '_rels/.rels':
            '<Relationships><Relationship Id="rId1" Type="t/officeDocument" Target="ppt/presentation.xml"/></Relationships>',
        'ppt/presentation.xml': '<p:presentation xmlns:p="p"/>',
        'ppt/_rels/presentation.xml.rels':
            '<Relationships><Relationship Id="rId7" Type="t/revisionInfo" Target="revisionInfo.xml"/></Relationships>',
        'ppt/revisionInfo.xml':
            '<p1510:revInfo><p1510:client id="{CLIENT-99}" v="1"/></p1510:revInfo>',
      });
      final pc = _clean(DocKind.ooxml, ppt);
      expect(pc.ok, isTrue, reason: '${pc.fail}');
      final pall = _all(pc.out!.toBytes(MemorySource(ppt)));
      expect(pall.contains('CLIENT-99'), isFalse);
      expect(pall.contains('revisionInfo'), isFalse);
    });

    test('a tiff inside a document is asked about', () {
      final b = _zip({
        '[Content_Types].xml': _ct,
        '_rels/.rels': _rels,
        'word/document.xml': _doc,
        'word/media/image1.tif': 'II*\x00 camera and gps',
      });
      expect(_clean(DocKind.ooxml, b).fail, DocFail.unreadable);
    });

    test('a picture described by its path on the computer loses it', () {
      final doc = _doc.replaceAll(
        '</w:p>',
        '<w:drawing><wp:docPr id="1" name="Picture 1" descr="C:\\Users\\janedoe\\Pictures\\IMG_0042.JPG"/>'
            '<pic:cNvPr id="2" name="Logo" descr="Our logo, 2024/2025"/></w:drawing></w:p>',
      );
      final b = _zip({
        '[Content_Types].xml': _ct,
        '_rels/.rels': _rels,
        'word/document.xml': doc,
      });
      final cut = _clean(DocKind.ooxml, b);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final all = _all(cut.out!.toBytes(MemorySource(b)));
      expect(all.contains('janedoe'), isFalse);
      expect(all, contains('descr="Our logo, 2024/2025"'));
      expect(cut.removed, contains(DocTrace.paths));
    });

    test('a part with a doctype is refused, entities could hide a name', () {
      final b = _docx(
        core:
            '<?xml version="1.0"?><!DOCTYPE x [<!ENTITY a "Jane">]><cp:coreProperties><dc:creator>&a;</dc:creator></cp:coreProperties>',
      );
      expect(_clean(DocKind.ooxml, b).fail, DocFail.unreadable);
    });

    test('a zip bomb stops at the part limit, whatever its header says', () {
      // 60 mb of zeros packed to about 60 kb, its header honest
      final big = Uint8List(60 << 20);
      final packed = deflate(big);
      final b = _rawZip([
        ('[Content_Types].xml', utf8.encode(_ct), null, null),
        ('_rels/.rels', utf8.encode(_rels), null, null),
        ('docProps/core.xml', packed, big.length, crc32(big)),
        ('word/document.xml', utf8.encode(_doc), null, null),
      ]);
      expect(_clean(DocKind.ooxml, b).fail, DocFail.tooBig);
      // the same with a header that says 1 kb: unpacking stops right past it
      final lying = _rawZip([
        ('[Content_Types].xml', utf8.encode(_ct), null, null),
        ('_rels/.rels', utf8.encode(_rels), null, null),
        ('docProps/core.xml', packed, 1024, 0),
        ('word/document.xml', utf8.encode(_doc), null, null),
      ]);
      expect(_clean(DocKind.ooxml, lying).ok, isFalse);
    });

    test(
      'entries that share bytes, twice-named entries, locked entries are refused',
      () {
        final ok = _rawZip([
          ('[Content_Types].xml', utf8.encode(_ct), null, null),
          ('_rels/.rels', utf8.encode(_rels), null, null),
        ]);
        expect(ZipIn.open(MemorySource(ok)).entries, hasLength(2));
        final twice = _rawZip([
          ('_rels/.rels', utf8.encode(_rels), null, null),
          ('_rels/.rels', utf8.encode(_rels), null, null),
        ]);
        expect(
          () => ZipIn.open(MemorySource(twice)),
          throwsA(isA<DocRefused>()),
        );
        final shared = _rawZip([
          ('a.xml', utf8.encode('<a/>'), null, null),
          ('b.xml', utf8.encode('<b/>'), null, null),
        ], pointAllAtFirst: true);
        expect(
          () => ZipIn.open(MemorySource(shared)),
          throwsA(isA<DocRefused>()),
        );
        final locked = _rawZip([
          ('a.xml', utf8.encode('<a/>'), null, null),
        ], flags: 1);
        expect(
          () => ZipIn.open(MemorySource(locked)),
          throwsA(
            isA<DocRefused>().having((e) => e.why, 'why', DocFail.locked),
          ),
        );
      },
    );

    test('a truncated or garbage zip is refused, never thrown', () {
      final b = _docx();
      for (final cut in [b.length - 1, b.length ~/ 2, 30, 4]) {
        final r = _clean(DocKind.ooxml, Uint8List.sublistView(b, 0, cut));
        expect(r.ok, isFalse, reason: '$cut');
      }
      final noise = Uint8List.fromList(
        List.generate(5000, (i) => (i * 131) & 0xff),
      );
      noise.setAll(0, 'PK\x03\x04'.codeUnits);
      expect(_clean(DocKind.ooxml, noise).ok, isFalse);
    });

    test('an app is never taken for a document', () {
      final apk = _zip({
        'AndroidManifest.xml': 'x',
        '[Content_Types].xml': _ct,
        'word/document.xml': _doc,
      });
      expect(docKindOfSource(MemorySource(apk), 'x.docx'), isNull);
    });

    test('odf: meta goes, mimetype stays first and stored, signed is refused', () {
      final b = _zip({
        'mimetype': 'application/vnd.oasis.opendocument.text',
        'content.xml':
            '<office:document-content><office:annotation><dc:creator>Jane Doe</dc:creator>'
            '<dc:date>2026-01-02T03:04:05</dc:date><text:p>note</text:p></office:annotation></office:document-content>',
        'meta.xml':
            '<?xml version="1.0"?><office:document-meta xmlns:office="o" office:version="1.3"><office:meta>'
            '<meta:initial-creator>Jane Doe</meta:initial-creator><dc:title>Plan</dc:title>'
            '<meta:generator>LibreOffice/24.2</meta:generator><meta:editing-duration>PT2H</meta:editing-duration>'
            '</office:meta></office:document-meta>',
        'settings.xml':
            '<config:config-item config:name="PrinterName" config:type="string">Jane office printer</config:config-item>',
        'Thumbnails/thumbnail.png': 'png',
        'META-INF/manifest.xml':
            '<manifest:manifest><manifest:file-entry manifest:full-path="Thumbnails/thumbnail.png"/></manifest:manifest>',
      }, storedFirst: true);
      expect(docKindOfSource(MemorySource(b), 'x.odt'), DocKind.odf);
      final cut = _clean(DocKind.odf, b);
      expect(cut.ok, isTrue);
      final out = cut.out!.toBytes(MemorySource(b));
      final z = ZipIn.open(MemorySource(out));
      expect(z.entries.first.name, 'mimetype');
      expect(z.entries.first.method, 0);
      final s = _all(out);
      expect(s.contains('Jane'), isFalse);
      expect(s.contains('LibreOffice'), isFalse);
      expect(s.contains('thumbnail'), isFalse);
      expect(s, contains('<dc:title>Plan</dc:title>'));
      expect(s, contains('<text:p>note</text:p>'));

      final signed = _zip({
        'mimetype': 'application/vnd.oasis.opendocument.text',
        'content.xml': '<x/>',
        'META-INF/documentsignatures.xml': '<x/>',
      }, storedFirst: true);
      expect(_clean(DocKind.odf, signed).fail, DocFail.signed);
    });
  });

  group('pdf', () {
    test('info, xmp, old versions, comment authors go; pages stay', () {
      final b = _pdf();
      expect(docKindOfSource(MemorySource(b), 'a.pdf'), DocKind.pdf);
      expect(pdfPageCount(b), 1);
      final cut = _clean(DocKind.pdf, b);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final out = cut.out!.toBytes(MemorySource(b));
      final s = latin1.decode(out);
      for (final gone in [
        'Jane',
        'Writer',
        'D:2026',
        'xmpmeta',
        '/Info',
        'old secret',
      ]) {
        expect(s.contains(gone), isFalse, reason: gone);
      }
      expect(s, contains('BT /F1 12 Tf (Hello) Tj ET'));
      expect(pdfPageCount(out), 1);
      expect(pdfHasMeta(out), isFalse);
      expect(
        cut.removed,
        containsAll({
          DocTrace.names,
          DocTrace.app,
          DocTrace.dates,
          DocTrace.history,
        }),
      );
      expect(docReadsClean(DocKind.pdf, MemorySource(b), out), isTrue);
    });

    test('a page thumbnail goes, the page stays', () {
      final b = _pdf(thumb: true);
      expect(latin1.decode(b), contains('before the redaction'));
      final cut = _clean(DocKind.pdf, b);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final s = latin1.decode(cut.out!.toBytes(MemorySource(b)));
      expect(s.contains('before the redaction'), isFalse);
      expect(s.contains('/Thumb'), isFalse);
      expect(s, contains('BT /F1 12 Tf (Hello) Tj ET'));
      expect(cut.removed, contains(DocTrace.preview));
    });

    test('an attachment keeps its name, not its path or dates', () {
      final b = _pdf(attach: true);
      final cut = _clean(DocKind.pdf, b);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final s = latin1.decode(cut.out!.toBytes(MemorySource(b)));
      expect(s.contains('janedoe-home'), isFalse);
      expect(s.contains('D:20250607'), isFalse);
      expect(s, contains(_hex('plan.xlsx')));
      expect(s, contains('/Size 3'));
      expect(cut.removed, containsAll({DocTrace.paths, DocTrace.dates}));
    });

    test('a jpeg packed again is unpacked and stripped, or asked about', () {
      List<int> seg(int marker, List<int> body) => [
        0xFF,
        marker,
        (body.length + 2) >> 8,
        (body.length + 2) & 0xFF,
        ...body,
      ];
      final jpeg = [
        0xFF, 0xD8, //
        ...seg(0xE1, 'Exif\x00\x00GPSLatitude=52.52'.codeUnits),
        ...seg(0xDB, List.filled(65, 3)),
        ...seg(0xDA, [1, 1, 0, 0, 63, 0]),
        0x12, 0x34, 0xFF, 0xD9, //
      ];
      final hex = '${_hexOf(jpeg)}>';
      String wrap(String filters, String data) => latin1
          .decode(_pdf())
          .replaceFirst(
            '<< /Length 26 >>\nstream\nBT /F1 12 Tf (Hello) Tj ET',
            '<< /Length ${data.length} /Filter [$filters] >>\nstream\n$data',
          );
      final hb = Uint8List.fromList(
        latin1.encode(wrap('/ASCIIHexDecode /DCTDecode', hex)),
      );
      expect(latin1.decode(hb), contains('/ASCIIHexDecode /DCTDecode'));
      final cut = _clean(DocKind.pdf, hb);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final out = latin1.decode(cut.out!.toBytes(MemorySource(hb)));
      expect(out.contains('GPSLatitude'), isFalse);
      expect(out.contains('ASCIIHexDecode'), isFalse);
      expect(out, contains('/Filter /DCTDecode'));
      expect(cut.removed, contains(DocTrace.photoDetails));
      // a packing it cannot undo
      final lzw = Uint8List.fromList(
        latin1.encode(wrap('/LZWDecode /DCTDecode', hex)),
      );
      expect(_clean(DocKind.pdf, lzw).fail, DocFail.unreadable);
    });

    test('a locked pdf is refused as locked, a signed one as signed', () {
      expect(_clean(DocKind.pdf, _pdf(encrypt: true)).fail, DocFail.locked);
      expect(_clean(DocKind.pdf, _pdf(signed: true)).fail, DocFail.signed);
    });

    test('a wrong xref is found by a walk over the file', () {
      final b = _pdf(badXref: true);
      final cut = _clean(DocKind.pdf, b);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      expect(pdfPageCount(cut.out!.toBytes(MemorySource(b))), 1);
    });

    test('deep nesting, huge counts and garbage are refused, never crash', () {
      final deep = utf8.encode(
        '%PDF-1.4\n1 0 obj\n${'[' * 100000}\nendobj\ntrailer\n<< /Root 1 0 R >>\n%%EOF\n',
      );
      expect(_clean(DocKind.pdf, Uint8List.fromList(deep)).ok, isFalse);
      final huge = utf8.encode(
        '%PDF-1.4\nxref\n0 999999999\ntrailer\n<< /Root 1 0 R >>\nstartxref\n9\n%%EOF\n',
      );
      expect(_clean(DocKind.pdf, Uint8List.fromList(huge)).ok, isFalse);
      final b = _pdf();
      for (final n in [20, 9]) {
        expect(
          _clean(DocKind.pdf, Uint8List.sublistView(b, 0, n)).ok,
          isFalse,
          reason: '$n',
        );
      }
      // cut after its pages: rebuilt from what is there, as a reader does,
      // and still clean
      for (final n in [b.length ~/ 3, b.length ~/ 2, b.length - 30]) {
        final part = Uint8List.sublistView(b, 0, n);
        final cut = _clean(DocKind.pdf, part);
        if (!cut.ok) continue;
        final out = cut.out!.toBytes(MemorySource(part));
        expect(latin1.decode(out).contains('Jane'), isFalse, reason: '$n');
        expect(pdfHasMeta(out), isFalse, reason: '$n');
      }
    });
  });

  group('audio', () {
    Uint8List mpegFrames() {
      // three silent mpeg-1 layer 3 frames, 128 kbit/s, 44.1 khz: 417 bytes each
      final f = Uint8List(417)..setAll(0, [0xff, 0xfb, 0x90, 0x64]);
      return Uint8List.fromList([...f, ...f, ...f]);
    }

    Uint8List id3v2(String text) {
      final frame = [
        ...'TPE1'.codeUnits,
        ..._be(text.length + 1),
        0,
        0,
        0,
        ...latin1.encode(text),
      ];
      final n = frame.length;
      return Uint8List.fromList([
        ...'ID3'.codeUnits,
        3,
        0,
        0,
        (n >> 21) & 0x7f,
        (n >> 14) & 0x7f,
        (n >> 7) & 0x7f,
        n & 0x7f,
        ...frame,
      ]);
    }

    test(
      'mp3: id3v2 in front, ape and id3v1 behind go, frames stay byte for byte',
      () {
        final frames = mpegFrames();
        final ape = Uint8List(32 + 20)..setAll(0, 'APETAGEX'.codeUnits);
        final footer = Uint8List(32)
          ..setAll(0, 'APETAGEX'.codeUnits)
          ..setAll(8, _le32(2000))
          ..setAll(12, _le32(32 + 20));
        final apeAll = Uint8List.fromList([...ape.sublist(0, 20), ...footer]);
        final v1 = Uint8List(128)..setAll(0, 'TAGJane Doe'.codeUnits);
        final b = Uint8List.fromList([
          ...id3v2('Jane Doe'),
          ...frames,
          ...apeAll,
          ...v1,
        ]);
        expect(docKindOfSource(MemorySource(b), 'a.mp3'), DocKind.mpeg);
        final cut = _clean(DocKind.mpeg, b);
        expect(cut.ok, isTrue, reason: '${cut.fail}');
        expect(cut.out!.toBytes(MemorySource(b)), frames);
        expect(cut.removed, {DocTrace.tags});
      },
    );

    test('an id3 tag that claims more than the file is refused', () {
      final b = Uint8List.fromList([
        ...'ID3'.codeUnits,
        3,
        0,
        0,
        0x7f,
        0x7f,
        0x7f,
        0x7f,
        1,
        2,
        3,
      ]);
      expect(_clean(DocKind.mpeg, b).ok, isFalse);
    });

    test('flac: comments, pictures and app blocks go, stream info stays', () {
      final info = Uint8List(34)..[0] = 0x10;
      final comment = [
        ..._le32(5),
        ...'hello'.codeUnits,
        ..._le32(1),
        ..._le32(13),
        ...'ARTIST=Jane D'.codeUnits,
      ];
      Uint8List block(int type, List<int> body, {bool last = false}) =>
          Uint8List.fromList([
            (last ? 0x80 : 0) | type,
            body.length >> 16,
            body.length >> 8 & 0xff,
            body.length & 0xff,
            ...body,
          ]);
      final audio = Uint8List.fromList(List.generate(200, (i) => i & 0xff));
      final b = Uint8List.fromList([
        ...'fLaC'.codeUnits,
        ...block(0, info),
        ...block(4, comment),
        ...block(6, List.filled(40, 7)),
        ...block(1, List.filled(100, 0), last: true),
        ...audio,
      ]);
      final cut = _clean(DocKind.flac, b);
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final out = cut.out!.toBytes(MemorySource(b));
      expect(latin1.decode(out).contains('Jane'), isFalse);
      expect(out.sublist(out.length - audio.length), audio);
      expect(docReadsClean(DocKind.flac, MemorySource(b), out), isTrue);
      // a block that runs past the end
      final broken = Uint8List.fromList([
        ...'fLaC'.codeUnits,
        0x80,
        0x7f,
        0xff,
        0xff,
        1,
        2,
      ]);
      expect(_clean(DocKind.flac, broken).ok, isFalse);
    });

    test(
      'ogg: the repo voice note has nothing to take and goes byte for byte',
      () {
        final f = File('test/fixtures/voice/note.ogg');
        final b = f.readAsBytesSync();
        expect(docKindOfSource(MemorySource(b), 'note.ogg'), DocKind.ogg);
        final plain = _clean(DocKind.ogg, b);
        expect(plain.ok, isTrue, reason: '${plain.fail}');
        // nothing to take: the same bytes
        expect(plain.out!.toBytes(MemorySource(b)), b);
      },
    );

    test('wav: list info and bext go, format and samples stay', () {
      Uint8List chunk(String id, List<int> body) => Uint8List.fromList([
        ...id.codeUnits,
        ..._le32(body.length),
        ...body,
        if (body.length.isOdd) 0,
      ]);
      final fmt = chunk('fmt ', [
        1,
        0,
        1,
        0,
        0x44,
        0xac,
        0,
        0,
        0x88,
        0x58,
        1,
        0,
        2,
        0,
        16,
        0,
      ]);
      final data = chunk('data', List.filled(400, 3));
      final list = chunk('LIST', [
        ...'INFO'.codeUnits,
        ...chunk('IART', 'Jane Doe'.codeUnits),
      ]);
      final bext = chunk('bext', [
        ...'Zoom H5 recorder'.codeUnits,
        ...List.filled(300, 0),
      ]);
      final body = [...'WAVE'.codeUnits, ...fmt, ...list, ...bext, ...data];
      final b = Uint8List.fromList([
        ...'RIFF'.codeUnits,
        ..._le32(body.length),
        ...body,
      ]);
      final cut = _clean(DocKind.wav, b);
      expect(cut.ok, isTrue);
      final out = cut.out!.toBytes(MemorySource(b));
      final s = latin1.decode(out);
      expect(s.contains('Jane'), isFalse);
      expect(s.contains('Zoom'), isFalse);
      expect(out.length, 12 + fmt.length + data.length);
      expect(cut.removed, {DocTrace.tags, DocTrace.app});
    });
  });

  group('hostile time', () {
    // each of these took minutes to hours before the walks were linear
    Duration took(void Function() f) {
      final sw = Stopwatch()..start();
      f();
      return sw.elapsed;
    }

    const quick = Duration(seconds: 5);

    test('a long run of spaces in a part cleans in time', () {
      final b = _zip({
        '[Content_Types].xml': _ct,
        '_rels/.rels': _rels,
        'word/document.xml':
            '<w:document xmlns:w="w"><w:body><w:p><w:r><w:t>a${' ' * 400000}b</w:t></w:r></w:p></w:body></w:document>',
      });
      late DocCut cut;
      expect(took(() => cut = _clean(DocKind.ooxml, b)), lessThan(quick));
      expect(cut.ok, isTrue, reason: '${cut.fail}');
    });

    test('openings that never close end fast, cleaned or refused', () {
      final rels = _zip({
        '[Content_Types].xml': _ct,
        '_rels/.rels': '<Relationships>${'<Relationship ' * 100000}',
        'word/document.xml': _doc,
      });
      late DocCut cut;
      expect(took(() => cut = _clean(DocKind.ooxml, rels)), lessThan(quick));
      expect(cut.fail, DocFail.unreadable);
      final rsids = _zip({
        '[Content_Types].xml': _ct,
        '_rels/.rels': _rels,
        'word/document.xml': _doc,
        'word/settings.xml': '<w:settings>${'<w:rsids>' * 100000}',
      });
      expect(took(() => cut = _clean(DocKind.ooxml, rsids)), lessThan(quick));
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      final props = _zip({
        '[Content_Types].xml': _ct,
        '_rels/.rels': _rels,
        'docProps/core.xml': '<cp:coreProperties>${'<dc:title>' * 100000}',
        'word/document.xml': _doc,
      });
      expect(took(() => cut = _clean(DocKind.ooxml, props)), lessThan(quick));
    });

    test('streams with wrong lengths find their end in one walk', () {
      const n = 20000;
      final b = StringBuffer('%PDF-1.4\n');
      b.write('1 0 obj\n<< /Type /Catalog /Pages 2 0 R /Foo [');
      for (var i = 0; i < n; i++) {
        b.write('${i + 4} 0 R ');
      }
      b.write('] >>\nendobj\n');
      b.write('2 0 obj\n<< /Type /Pages /Kids [3 0 R] /Count 1 >>\nendobj\n');
      b.write('3 0 obj\n<< /Type /Page /Parent 2 0 R >>\nendobj\n');
      for (var i = 0; i < n; i++) {
        b.write('${i + 4} 0 obj\n<< /Length 999999999 >>\nstream\nab\n');
      }
      b.write('endstream\nendobj\ntrailer\n<< /Root 1 0 R >>\n%%EOF\n');
      final pdf = Uint8List.fromList(latin1.encode(b.toString()));
      late DocCut cut;
      expect(took(() => cut = _clean(DocKind.pdf, pdf)), lessThan(quick));
      // and no gigabytes out: every stream runs to the one shared end
      expect(cut.ok, isFalse);
    });

    test('an object stream with many entries is looked up by number', () {
      const n = 100000;
      final pdf = _objStmPdf(n);
      late DocCut cut;
      expect(took(() => cut = _clean(DocKind.pdf, pdf)), lessThan(quick));
      expect(cut.ok, isTrue, reason: '${cut.fail}');
      expect(pdfPageCount(cut.out!.toBytes(MemorySource(pdf))), 1);
    });

    test('a long word of digits is no number, and no wait', () {
      final pdf = Uint8List.fromList(
        latin1.encode(
          '%PDF-1.4\n1 0 obj\n${'1' * 300000}x\nendobj\ntrailer\n<< /Root 1 0 R >>\n%%EOF\n',
        ),
      );
      late DocCut cut;
      expect(took(() => cut = _clean(DocKind.pdf, pdf)), lessThan(quick));
      expect(cut.ok, isFalse);
    });
  });

  test('the ask names a photo as a photo, and the toast lists each once', () {
    expect(docCantCleanLine(null, photo: true), l10n.docCantCleanPhoto);
    expect(
      docCantCleanLine(DocFail.locked, photo: true),
      l10n.docCantCleanPhoto,
    );
    expect(docCantCleanLine(DocFail.locked), l10n.docCantCleanLocked);
    expect(docCantCleanLine(null), l10n.docCantCleanLine);
    // a set: what came off each, gathered, said once in the fixed order
    final set = <DocTrace>{}
      ..addAll({DocTrace.dates})
      ..addAll({DocTrace.names, DocTrace.dates});
    expect(
      docCleanedLine(set),
      l10n.docCleanedLine(
        [l10n.docTraceNames, l10n.docTraceDates].join(l10n.docListSep),
      ),
    );
    expect(docCleanedLine({}), isNull);
  });
  test('an object stream that holds itself cleans or is refused, never a '
      'throw', () {
    expect(cleanPdf(MemorySource(_objStmPdf(3))).ok, isTrue);
    final src = MemorySource(_objStmPdf(3, selfStream: true));
    expect(() => cleanPdf(src), returnsNormally);
    final cut = cleanPdf(src);
    // what it held is nothing: the pages around it still clean
    if (cut.ok) {
      expect(docReadsClean(DocKind.pdf, src, cut.out!.toBytes(src)), isTrue);
    }
  });
  test('a pdf whose numbers are not numbers is refused, never a throw', () {
    String pdf(String count) {
      final objs = [
        '1 0 obj <</Type/Catalog/Pages 2 0 R>> endobj\n',
        '2 0 obj <</Type/Pages/Count $count/Kids[3 0 R]>> endobj\n',
        '3 0 obj <</Type/Page/Parent 2 0 R/MediaBox[0 0 9 9]>> endobj\n',
      ];
      final b = StringBuffer('%PDF-1.4\n');
      final at = <int>[];
      for (final o in objs) {
        at.add(b.length);
        b.write(o);
      }
      final x = b.length;
      b.write('xref\n0 4\n0000000000 65535 f \n');
      for (final a in at) {
        b.write('${a.toString().padLeft(10, '0')} 00000 n \n');
      }
      b.write('trailer <</Size 4/Root 1 0 R>>\nstartxref\n$x\n%%EOF\n');
      return b.toString();
    }
    expect(cleanPdf(MemorySource(Uint8List.fromList(latin1.encode(pdf('1'))))).ok,
        isTrue);
    for (final count in ['null', '(one)', '/One', '[1]']) {
      final src = MemorySource(Uint8List.fromList(latin1.encode(pdf(count))));
      expect(() => cleanPdf(src), returnsNormally, reason: count);
      expect(pdfPageCount(src.bytes), isNull, reason: count);
    }
  });
}

List<int> _be(int v) => [
  v >> 24 & 0xff,
  v >> 16 & 0xff,
  v >> 8 & 0xff,
  v & 0xff,
];

/// a zip put together by hand: (name, packed bytes, unpacked size or null
/// for stored, crc or null to work it out)
Uint8List _rawZip(
  List<(String, List<int>, int?, int?)> parts, {
  bool pointAllAtFirst = false,
  int flags = 0,
}) {
  final b = BytesBuilder();
  final dir = BytesBuilder();
  int? firstAt;
  for (final (name, data, size, crc) in parts) {
    final n = utf8.encode(name);
    final method = size == null ? 0 : 8;
    final c = crc ?? crc32(data);
    final at = b.length;
    firstAt ??= at;
    final h = Bw()
      ..u32le(0x04034b50)
      ..u16le(20)
      ..u16le(flags)
      ..u16le(method)
      ..u16le(0)
      ..u16le(0x21)
      ..u32le(c)
      ..u32le(data.length)
      ..u32le(size ?? data.length)
      ..u16le(n.length)
      ..u16le(0)
      ..bytes(n);
    b.add(h.take());
    b.add(data);
    final d = Bw()
      ..u32le(0x02014b50)
      ..u16le(20)
      ..u16le(20)
      ..u16le(flags)
      ..u16le(method)
      ..u16le(0)
      ..u16le(0x21)
      ..u32le(c)
      ..u32le(data.length)
      ..u32le(size ?? data.length)
      ..u16le(n.length)
      ..u16le(0)
      ..u16le(0)
      ..u16le(0)
      ..u16le(0)
      ..u32le(0)
      ..u32le(pointAllAtFirst ? firstAt : at)
      ..bytes(n);
    dir.add(d.take());
  }
  final dirAt = b.length;
  final d = dir.takeBytes();
  b.add(d);
  b.add(
    (Bw()
          ..u32le(0x06054b50)
          ..u16le(0)
          ..u16le(0)
          ..u16le(parts.length)
          ..u16le(parts.length)
          ..u32le(d.length)
          ..u32le(dirAt)
          ..u16le(0))
        .take(),
  );
  return b.takeBytes();
}

/// a small pdf with an info dictionary, xmp, an annotation by a named
/// author, and an incremental update that left an old object behind
Uint8List _pdf({
  bool encrypt = false,
  bool signed = false,
  bool badXref = false,
  bool thumb = false,
  bool attach = false,
}) {
  final objs = <String>[
    '<< /Type /Catalog /Pages 2 0 R /Metadata 6 0 R${signed ? ' /AcroForm << /Fields [8 0 R] /SigFlags 3 >>' : ''} >>',
    '<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 200 200] /Contents 4 0 R /Annots [7 0 R${attach ? ' 8 0 R' : ''} << /Type /Annot /Subtype /Highlight /Rect [1 1 2 2] /T (Jane Inline) /M (D:20260103) >>] '
        '/Resources << /Font << /F1 << /Type /Font /Subtype /Type1 /BaseFont /Helvetica >> >> >> /LastModified (D:20260102)${thumb ? ' /Thumb 8 0 R' : ''} >>',
    'STREAM:BT /F1 12 Tf (Hello) Tj ET',
    '<< /Author (Jane Doe) /Creator (Writer) /Producer (LibreOffice) /CreationDate (D:20260102030405) >>',
    'STREAM:<?xpacket begin=""?><x:xmpmeta xmlns:x="adobe:ns:meta/"><dc:creator>Jane Doe</dc:creator></x:xmpmeta><?xpacket end="w"?>',
    '<< /Type /Annot /Subtype /Text /Rect [10 10 20 20] /T (Jane Doe) /M (D:20260102) /Contents (fix this) >>',
    if (thumb) 'STREAM:the page before the redaction',
    if (attach)
      '<< /Type /Annot /Subtype /FileAttachment /Rect [1 1 2 2] /FS << /Type /Filespec /F (/Users/janedoe-home/plan.xlsx) /UF (/Users/janedoe-home/plan.xlsx) /EF << /F 9 0 R >> >> >>',
    if (attach) 'STREAM:abc',
    if (signed)
      '<< /FT /Sig /T (sig) /V << /Type /Sig /ByteRange [0 1 2 3] /Contents <00> /Name (Jane Doe) >> >>',
  ];
  final b = BytesBuilder();
  void put(String s) => b.add(latin1.encode(s));
  put('%PDF-1.7\n');
  final offs = <int>[];
  // an old version of the info, replaced below
  final old = b.length;
  put('5 0 obj\n<< /Author (old secret) >>\nendobj\n');
  for (var i = 0; i < objs.length; i++) {
    offs.add(b.length);
    final o = objs[i];
    if (o.startsWith('STREAM:')) {
      final data = o.substring(7);
      put(
        '${i + 1} 0 obj\n<< /Length ${data.length}${i == 5 ? ' /Type /Metadata /Subtype /XML' : ''}${attach && i == 8 ? ' /Type /EmbeddedFile /Params << /Size 3 /CreationDate (D:20250607) >>' : ''} >>\nstream\n$data\nendstream\nendobj\n',
      );
    } else {
      put('${i + 1} 0 obj\n$o\nendobj\n');
    }
  }
  final xrefAt = b.length;
  put('xref\n0 ${objs.length + 1}\n0000000000 65535 f\r\n');
  for (final o in offs) {
    put('${(badXref ? o + 3 : o).toString().padLeft(10, '0')} 00000 n\r\n');
  }
  put(
    'trailer\n<< /Size ${objs.length + 1} /Root 1 0 R /Info 5 0 R /ID [<0011> <0011>]'
    '${encrypt ? ' /Encrypt << /Filter /Standard /V 1 /R 2 >>' : ''} >>\nstartxref\n$xrefAt\n%%EOF\n',
  );
  expect(old, greaterThan(0));
  return b.takeBytes();
}

/// a pdf whose objects 10.. sit in one object stream of [n] entries, all
/// reached from the catalog, with an xref stream
Uint8List _objStmPdf(int n, {bool selfStream = false}) {
  final b = BytesBuilder();
  void put(String s) => b.add(latin1.encode(s));
  final offs = <int, int>{};
  put('%PDF-1.5\n');
  final refs = StringBuffer();
  for (var i = 0; i < n; i++) {
    refs.write('${i + 10} 0 R ');
  }
  offs[1] = b.length;
  put('1 0 obj\n<< /Type /Catalog /Pages 2 0 R /Foo [$refs] >>\nendobj\n');
  offs[2] = b.length;
  put('2 0 obj\n<< /Type /Pages /Kids [3 0 R] /Count 1 >>\nendobj\n');
  offs[3] = b.length;
  put('3 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 9 9] >>\nendobj\n');
  final head = StringBuffer();
  for (var i = 0; i < n; i++) {
    head.write('${i + 10} ${i * 2} ');
  }
  final body = '1 ' * n;
  final data = '$head$body';
  offs[5] = b.length;
  put(
    '5 0 obj\n<< /Type /ObjStm /N $n /First ${head.length} /Length ${data.length} >>\nstream\n$data\nendstream\nendobj\n',
  );
  final x = BytesBuilder();
  void row(int t, int a, int c) => x.add([
    t,
    a >> 24 & 0xff,
    a >> 16 & 0xff,
    a >> 8 & 0xff,
    a & 0xff,
    c >> 8 & 0xff,
    c & 0xff,
  ]);
  final xrefAt = b.length;
  for (var k = 0; k < 7; k++) {
    if (k == 6) {
      row(1, xrefAt, 0);
    } else if (k == 5 && selfStream) {
      // the object stream said to live inside itself
      row(2, 5, 0);
    } else if (offs[k] != null) {
      row(1, offs[k]!, 0);
    } else {
      row(0, 0, 0);
    }
  }
  for (var i = 0; i < n; i++) {
    row(2, 5, i);
  }
  final xs = x.takeBytes();
  put(
    '6 0 obj\n<< /Type /XRef /Size ${n + 10} /W [1 4 2] /Index [0 7 10 $n] /Root 1 0 R /Length ${xs.length} >>\nstream\n',
  );
  b.add(xs);
  put('\nendstream\nendobj\nstartxref\n$xrefAt\n%%EOF\n');
  return b.takeBytes();
}

String _hex(String t) =>
    t.codeUnits.map((c) => c.toRadixString(16).padLeft(2, '0')).join();

String _hexOf(List<int> b) =>
    b.map((c) => c.toRadixString(16).padLeft(2, '0')).join();
