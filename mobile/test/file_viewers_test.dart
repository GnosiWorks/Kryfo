// SPDX-License-Identifier: GPL-3.0-or-later
// the 0.6.4 viewers on real files: a pdf's pages on its card, find in a text
// file, a csv as a table (its row sheet, its search, a giant one), an svg
// drawn by kryfo's own reader (a hostile one too), and a heic drawn apart
// or calmly not. KRYFO_MOCKS=1 writes the pictures to test/mock/ (dark,
// english, 360 dp)
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/csv_read.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/file_kind.dart';
import 'package:kryfo/file_pages.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/picture_apart.dart';
import 'package:kryfo/svg_read.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/apart_viewer.dart';
import 'package:kryfo/widgets/file_actions.dart';
import 'package:kryfo/widgets/file_bubble.dart';
import 'package:kryfo/widgets/file_find.dart' show kFindRest;
import 'package:kryfo/widgets/file_sheet.dart' show showFileSheet;
import 'package:kryfo/widgets/photo_viewer.dart' show openPhoto;
import 'package:kryfo/widgets/svg_view.dart';
import 'package:kryfo/widgets/table_viewer.dart';
import 'package:kryfo/widgets/text_viewer.dart';

import 'narrow_settings.dart' show loadAppFonts;

final _mocks = Platform.environment['KRYFO_MOCKS'] == '1';
final _corpus = Platform.environment['KRYFO_CORPUS'];

late Directory _dir;

File _put(String name, Object body) {
  final f = File('${_dir.path}/$name');
  if (body is String) {
    f.writeAsStringSync(body);
  } else {
    f.writeAsBytesSync(body as List<int>);
  }
  return f;
}

// a budget as people keep one
String _budget(int rows) {
  const items = [
    ('Rent', 'Home', '1240.00'),
    ('Groceries', 'Food', '86.45'),
    ('Train pass', 'Travel', '49.00'),
    ('Electricity', 'Home', '72.18'),
    ('Coffee with Lena', 'Food', '7.80'),
    ('Phone', 'Bills', '19.99'),
    ('Books', 'Fun', '32.50'),
    ('Pharmacy', 'Health', '14.20'),
  ];
  final b = StringBuffer('Date,Item,Category,Amount,Paid by,Note\n');
  for (var i = 0; i < rows; i++) {
    final (item, cat, amount) = items[i % items.length];
    final day = (i % 28) + 1;
    final note = i % 5 == 0 ? '"Split, half each"' : '';
    b.writeln(
      '2026-${((i ~/ 28) % 12 + 1).toString().padLeft(2, '0')}-'
      '${day.toString().padLeft(2, '0')},$item,$cat,$amount,'
      '${i.isEven ? 'Jonas' : 'Lena'},$note',
    );
  }
  return b.toString();
}

const _log = '''2026-11-26 09:14:02 INFO  relay: connected to 2 stores
2026-11-26 09:14:03 INFO  tor: bootstrapped 100% (done)
2026-11-26 09:14:05 WARN  files: slow fetch, 16 KB/s, retrying once
2026-11-26 09:14:09 ERROR files: fetch timed out after 30 s
2026-11-26 09:14:09 INFO  files: asking the second store
2026-11-26 09:14:12 INFO  files: 4.6 MB received in 3.1 s
2026-11-26 09:15:40 INFO  push: woke for 1 message
2026-11-26 09:15:41 INFO  chat: delivered, 3 hops
2026-11-26 09:17:03 WARN  tor: circuit closed by relay, building a new one
2026-11-26 09:17:04 INFO  tor: circuit ready
2026-11-26 09:20:11 ERROR store: write refused, disk full, will try again in 60 s
2026-11-26 09:21:11 INFO  store: write ok
2026-11-26 09:30:00 INFO  backup: 12 chats, 1,204 messages, sealed
''';

// a photo for the heic stand-in: a dusk sky over a field
({int w, int h, Uint8List rgba}) _dusk(int edge) {
  final w = edge, h = (edge * 3 / 4).round();
  final b = Uint8List(w * h * 4);
  for (var y = 0; y < h; y++) {
    final t = y / h;
    for (var x = 0; x < w; x++) {
      final i = (y * w + x) * 4;
      final field = t > 0.68;
      final dx = x - w * 0.7, dy = y - h * 0.6;
      final sun = dx * dx + dy * dy < (w * 0.06) * (w * 0.06);
      b[i] = sun
          ? 255
          : field
          ? 46
          : (43 + (229 - 43) * t).round();
      b[i + 1] = sun
          ? 210
          : field
          ? 59
          : (58 + (138 - 58) * t).round();
      b[i + 2] = sun
          ? 122
          : field
          ? 31
          : (103 + (43 - 103) * t).round();
      b[i + 3] = 255;
    }
  }
  return (w: w, h: h, rgba: b);
}

class _Apart implements PictureApartBackend {
  final bool fail;
  int calls = 0;
  _Apart({this.fail = false});
  @override
  Future<({int w, int h, Uint8List rgba})?> draw(String path, int edge) async {
    calls++;
    return fail ? null : _dusk(edge < 900 ? edge : 900);
  }
}

// a heic's first bytes: an ftyp box with its brands
List<int> _heicHead() => [
  0,
  0,
  0,
  24,
  ...'ftypheic'.codeUnits,
  0,
  0,
  0,
  0,
  ...'mif1heic'.codeUnits,
];

void main() {
  setUpAll(() async {
    await loadAppFonts();
    final icons = File(
      '${Platform.environment['HOME']}/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) {
      await (FontLoader('MaterialIcons')..addFont(
            Future.value(ByteData.sublistView(icons.readAsBytesSync())),
          ))
          .load();
    }
    _dir = Directory.systemTemp.createTempSync('kryfo-files-064-');
    Directory('${_dir.path}/media').createSync();
  });
  tearDownAll(() => _dir.deleteSync(recursive: true));

  setUp(() {
    pictureApartHereForTest = true;
    pdfViewHereForTest = false;
    resetPictureApartForTest();
    resetSvgGlancesForTest();
  });
  tearDown(() {
    pictureApartHereForTest = null;
    pdfViewHereForTest = null;
    pictureApartBackendForTest = null;
  });

  Future<void> show(WidgetTester t, Widget page) async {
    t.view.physicalSize = const Size(720, 1600);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    HaloColors.setLight(false);
    setL10nLocale(const Locale('en'));
    await t.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildHaloTheme(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (ctx, child) => MediaQuery(
          data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: Scaffold(backgroundColor: HaloColors.ink, body: page),
      ),
    );
    // files are read off the test's clock
    for (var i = 0; i < 12; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 80)),
      );
      await t.pump();
    }
  }

  Future<void> settle(WidgetTester t, [int rounds = 4]) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 40)),
      );
      await t.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> shot(WidgetTester t, String name) async {
    if (!_mocks) return;
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('mock/files064_$name.png'),
    );
  }

  FileFacts facts(String path, String name) => fileFactsOrName(path, name);

  testWidgets('cards in a chat: a pdf says its pages, a csv its lines, an '
      'svg its picture, an office file and a heic their card', (t) async {
    final pdfSrc = File('$_corpus/doc-corpus/pdf/pdfjs-tracemonkey.pdf');
    final pdf = pdfSrc.existsSync()
        ? _put('in_Tracemonkey paper.pdf', pdfSrc.readAsBytesSync())
        : _put(
            'in_Tracemonkey paper.pdf',
            '%PDF-1.4\n<< /Type /Pages /Count 14 >>\n',
          );
    final csv = _put('in_Budget 2026.csv', _budget(40));
    final svg = _put(
      'in_Kryfo ring.svg',
      File('assets/icon/kryfo_ring.svg').readAsStringSync(),
    );
    // real office files from the corpus, under names of their own
    File office(String src, String name, int fill) {
      final f = File('$_corpus/doc-corpus/office/$src');
      return _put(
        name,
        f.existsSync() ? f.readAsBytesSync() : List.filled(fill, 7),
      );
    }

    final xlsx = office('SampleSS.xlsx', 'in_Q3 numbers.xlsx', 48213);
    final pptx = office('SampleShow.pptx', 'in_Launch deck.pptx', 90000);
    final docx = office('sample.docx', 'in_Lease draft.docx', 30000);
    final ods = office('SampleSS.ods', 'in_Budget.ods', 9000);
    final odt = office('document_with_two_images.odt', 'in_Minutes.odt', 9000);
    final heic = _put('in_IMG_2041.heic', [
      0,
      0,
      0,
      24,
      ...'ftypheic'.codeUnits,
      0,
      0,
      0,
      0,
      ...'mif1heic'.codeUnits,
      ...List.filled(2400000, 1),
    ]);
    final notes = _put('notes.md', '# Trip\n\n- trains at 9\n- museum pass\n');
    // read before the card is drawn: the card takes it from the start
    final counted = await t.runAsync<int?>(() => pdfPageCount(pdf.path));
    if (pdfSrc.existsSync()) expect(counted, 14);
    final real =
        _corpus != null && Directory('$_corpus/doc-corpus/office').existsSync();
    for (final (f, n) in [
      (xlsx, 'Q3 numbers.xlsx'),
      (pptx, 'Launch deck.pptx'),
    ]) {
      final facts0 = await t.runAsync(() => readFileFacts(f.path, n));
      final parts = await t.runAsync(() => officeParts(f.path, facts0!));
      if (real) expect(parts, isNotNull);
    }
    Widget bubble(File f, String name, {bool out = false}) => Align(
      alignment: out ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 4, 12, 4),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: out ? HaloColors.amber : HaloColors.bubbleIn,
          borderRadius: BorderRadius.circular(18),
        ),
        child: FileCard(path: f.path, name: name, isOut: out, glance: true),
      ),
    );
    await show(
      t,
      SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              bubble(pdf, 'Tracemonkey paper.pdf'),
              bubble(xlsx, 'Q3 numbers.xlsx'),
              bubble(pptx, 'Launch deck.pptx'),
              bubble(ods, 'Budget.ods'),
              bubble(odt, 'Minutes.odt'),
              bubble(heic, 'IMG_2041.heic'),
              bubble(notes, 'notes.md', out: true),
              bubble(docx, 'Lease draft.docx'),
              bubble(svg, 'Kryfo ring.svg'),
            ],
          ),
        ),
      ),
    );
    await settle(t);
    if (pdfSrc.existsSync()) {
      expect(find.textContaining('14 pages · '), findsOneWidget);
    }
    expect(find.byType(SvgGlance), findsOneWidget);
    if (real) {
      expect(find.textContaining('3 sheets · '), findsOneWidget);
      expect(find.textContaining('2 slides · '), findsOneWidget);
      expect(find.text('ODS'), findsOneWidget);
    }
    await shot(t, '1_chat_cards');
    // what a tap opens
    expect(fileViewOf(facts(csv.path, 'Budget 2026.csv')), FileView.table);
    expect(fileViewOf(facts(svg.path, 'Kryfo ring.svg')), FileView.svg);
    expect(
      fileViewAt(heic.path, facts(heic.path, 'IMG_2041.heic')),
      FileView.apart,
    );
    expect(fileViewOf(facts(xlsx.path, 'Q3 numbers.xlsx')), isNull);
    // where nothing draws it apart, a heic of theirs has no viewer
    pictureApartHereForTest = false;
    expect(fileViewAt(heic.path, facts(heic.path, 'IMG_2041.heic')), isNull);
  });

  testWidgets('find in a text file marks every hit and walks them', (t) async {
    final f = _put('in_kryfo.log', _log * 30);
    await show(
      t,
      TextViewer(
        path: f.path,
        name: 'kryfo.log',
        facts: facts(f.path, 'kryfo.log'),
        from: 'Lena',
      ),
    );
    await t.tap(find.byTooltip(l10n.fileSearchIn));
    await t.pump(const Duration(milliseconds: 300));
    await t.enterText(find.byType(TextField), 'error');
    await t.pump(kFindRest);
    await t.pump(const Duration(milliseconds: 300));
    expect(find.text('1 / 60'), findsOneWidget);
    // far down the file, the hit comes into view
    for (var i = 0; i < 40; i++) {
      await t.tap(find.byTooltip(l10n.chatNextMatch));
      await t.pump(const Duration(milliseconds: 50));
    }
    await t.pumpAndSettle();
    expect(find.text('41 / 60'), findsOneWidget);
    expect(find.textContaining('ERROR', findRichText: true), findsWidgets);
    await shot(t, '2_text_find');
  });

  testWidgets('a csv is a table: names held at the top, numbers set right, '
      'a row opens whole, and the search finds cells', (t) async {
    final f = _put('in_Budget 2026.csv', _budget(1204));
    await show(
      t,
      TableViewer(
        path: f.path,
        name: 'Budget 2026.csv',
        facts: facts(f.path, 'Budget 2026.csv'),
        from: 'Lena',
      ),
    );
    await settle(t);
    final s = t.state<TableViewerState>(find.byType(TableViewer));
    expect(s.table!.head, [
      'Date',
      'Item',
      'Category',
      'Amount',
      'Paid by',
      'Note',
    ]);
    expect(s.table!.rows.length, 1204);
    expect(s.table!.numeric[3], isTrue);
    expect(find.textContaining('1,204 rows'), findsOneWidget);
    await shot(t, '3_table');
    await t.tap(find.text('Coffee with Lena', findRichText: true).first);
    await t.pumpAndSettle();
    expect(find.text('Row 5'), findsOneWidget);
    await shot(t, '4_table_row');
    await t.tapAt(const Offset(180, 80));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip(l10n.fileSearchIn));
    await t.pump(const Duration(milliseconds: 300));
    await t.enterText(find.byType(TextField), 'pharmacy');
    await t.pump(kFindRest);
    await t.pumpAndSettle();
    expect(find.text('1 / 150'), findsOneWidget);
    await shot(t, '5_table_find');
    // and back to its lines
    await t.tap(find.byTooltip(l10n.fileShowText));
    await t.pumpAndSettle();
    expect(find.byType(TextLinesView), findsOneWidget);
  });

  testWidgets('a giant csv stays a table and says where it stops', (t) async {
    final b = StringBuffer('id,name,value\n');
    for (var i = 0; b.length < 3 << 20; i++) {
      b.writeln('$i,row $i,${i * 3}');
    }
    final f = _put('in_giant.csv', b.toString());
    final sw = Stopwatch()..start();
    await show(
      t,
      TableViewer(
        path: f.path,
        name: 'giant.csv',
        facts: facts(f.path, 'giant.csv'),
      ),
    );
    await settle(t, 60);
    final s = t.state<TableViewerState>(find.byType(TableViewer));
    expect(s.table, isNotNull);
    expect(s.table!.rows.length, lessThanOrEqualTo(kCsvRowsMost));
    // the read stops at its most and the cut last row is left out
    final last = s.table!.rows.last;
    expect(last[2], (int.parse(last[0]) * 3).toString());
    expect(find.textContaining('This shows the first 2'), findsOneWidget);
    // scrolling far down lays out only what is in view
    await t.fling(find.byType(ListView), const Offset(0, -20000), 8000);
    await t.pumpAndSettle();
    expect(sw.elapsed, lessThan(const Duration(seconds: 20)));
  });

  testWidgets('an svg is drawn on paper, with a word when parts are left out', (
    t,
  ) async {
    final src = File('tool/stickers/fokia/svg/fokia-02-lol.svg');
    final f = _put('in_fokia lol.svg', src.readAsStringSync());
    await show(
      t,
      SvgViewer(
        path: f.path,
        name: 'fokia lol.svg',
        facts: facts(f.path, 'fokia lol.svg'),
      ),
    );
    await settle(t);
    final s = t.state<SvgViewerState>(find.byType(SvgViewer));
    expect(s.art, isNotNull);
    expect(s.art!.blank, isFalse);
    await shot(t, '6_svg');
  });

  testWidgets('a hostile svg is drawn safely or calmly not at all', (t) async {
    const hostile = '''<?xml version="1.0"?>
<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="200" height="200">
  <script>fetch('https://evil.example/x')</script>
  <style>@import url(https://evil.example/a.css); .a{fill:red}</style>
  <foreignObject width="200" height="200"><iframe src="https://evil.example"/></foreignObject>
  <image href="https://evil.example/p.png" width="10" height="10"/>
  <image href="data:image/webp;base64,UklGRg==" width="10" height="10"/>
  <use href="https://evil.example/s.svg#x"/>
  <g id="a"><use href="#a"/><rect class="a" width="50" height="50"/></g>
  <rect width="10" height="10" fill="url(https://evil.example/g)"/>
</svg>''';
    final art = readSvg(hostile);
    expect(art.simple, isTrue);
    expect(art.ops.whereType<SvgDraw>(), isNotEmpty);
    // a doctype never expands
    expect(
      () => readSvg('<!DOCTYPE svg [<!ENTITY a "aaaa">]><svg>&a;</svg>'),
      throwsA(isA<SvgRefused>()),
    );
    // uses that fan out stop at their caps
    final fan = StringBuffer('<svg xmlns="http://www.w3.org/2000/svg"><defs>');
    fan.write('<rect id="l0" width="1" height="1"/>');
    for (var i = 1; i < 12; i++) {
      fan.write(
        '<g id="l$i">${List.filled(10, '<use href="#l${i - 1}"/>').join()}</g>',
      );
    }
    fan.write('</defs><use href="#l11"/></svg>');
    final sw = Stopwatch()..start();
    final big = readSvg(fan.toString());
    expect(
      big.ops.whereType<SvgDraw>().length,
      lessThanOrEqualTo(kSvgDrawsMost),
    );
    expect(sw.elapsed, lessThan(const Duration(seconds: 5)));
    // a path of millions of pieces stops at its cap
    final long =
        '<svg xmlns="http://www.w3.org/2000/svg"><path d="M0 0${' l1 1' * 800000}"/></svg>';
    final cut = readSvg(long);
    expect(cut.simple, isTrue);
    // and the viewer: a file that is not an svg at all says so calmly
    final f = _put('in_broken.svg', '<svg><unclosed');
    await show(
      t,
      SvgViewer(
        path: f.path,
        name: 'broken.svg',
        facts: facts(f.path, 'broken.svg'),
      ),
    );
    await settle(t);
    expect(find.text(l10n.filePictureNotHere), findsOneWidget);
  });

  testWidgets('every real svg in the tree reads and draws', (t) async {
    final files = [
      File('assets/icon/kryfo_ring.svg'),
      ...Directory('tool/stickers/fokia/svg').listSync().whereType<File>(),
    ];
    var drawn = 0;
    for (final f in files) {
      final art = readSvg(f.readAsStringSync());
      expect(art.blank, isFalse, reason: f.path);
      await t.runAsync(() async {
        final img = await drawSvgArt(art, 256);
        expect(img.width, greaterThan(0));
        img.dispose();
      });
      drawn++;
    }
    expect(drawn, greaterThan(20));
  });

  testWidgets('a heic is drawn apart when tapped, or says calmly it cannot', (
    t,
  ) async {
    final f = _put('in_IMG_2041.heic', [..._heicHead(), ...List.filled(64, 3)]);
    pictureApartBackendForTest = _Apart();
    await show(
      t,
      ApartViewer(
        path: f.path,
        name: 'IMG_2041.heic',
        facts: facts(f.path, 'IMG_2041.heic'),
        from: 'Lena',
      ),
    );
    await settle(t);
    expect(
      t.state<ApartViewerState>(find.byType(ApartViewer)).image,
      isNotNull,
    );
    await shot(t, '7_heic');
    pictureApartBackendForTest = _Apart(fail: true);
    await show(
      t,
      ApartViewer(
        key: const ValueKey('again'),
        path: f.path,
        name: 'IMG_2041.heic',
        facts: facts(f.path, 'IMG_2041.heic'),
      ),
    );
    await settle(t);
    expect(find.text(l10n.filePictureNotHere), findsOneWidget);
    expect(find.text(l10n.fileOpenWith), findsOneWidget);
    await shot(t, '8_heic_calm');
  });

  test(
    'the real heic and avif files of the corpus are told apart by their '
    'bytes',
    () async {
      final dir = Directory('$_corpus/cleaner-corpus');
      var seen = 0;
      for (final f in dir.listSync(recursive: true).whereType<File>()) {
        final e = f.path.split('.').last.toLowerCase();
        if (!const {'heic', 'heif', 'avif'}.contains(e)) continue;
        pictureApartHereForTest = true;
        expect(await bytesSayApart(f.path), isTrue, reason: f.path);
        seen++;
      }
      expect(seen, greaterThan(0));
    },
    skip: _corpus == null || !Directory('$_corpus/cleaner-corpus').existsSync(),
  );

  testWidgets('hostile svgs are read and drawn within their caps', (t) async {
    String svg(String body, {String head = ''}) =>
        '<svg xmlns="http://www.w3.org/2000/svg" width="400" height="400" '
        'viewBox="0 0 400 400"$head>$body</svg>';
    final cases = <String, String>{
      'deep nesting':
          '${'<g>' * 60000}<rect width="9" height="9"/>${'</x>' * 250000}',
      'style with no rule': svg(
        '<style>${'a' * 300000}</style><rect width="9" height="9"/>',
      ),
      'unclosed comment': svg(
        '<style>${'/*' * 100000}</style><rect width="9" height="9"/>',
      ),
      'at rules with no end': svg(
        '<style>${'@x' * 100000}</style><rect width="9" height="9"/>',
      ),
      'transform with no end': svg(
        '<rect width="9" height="9" transform="${'rotate(' * 3000}"/>',
      ),
      'nested opacity': svg(
        '${'<g opacity=".5">' * 63}<rect width="400" height="400"/>${'</g>' * 63}',
      ),
      'sibling opacity': svg(
        List.filled(
          50000,
          '<g opacity=".5"><rect width="400" height="400"/></g>',
        ).join(),
      ),
      'gradient fills': svg(
        '<defs><linearGradient id="g"><stop offset="0" stop-color="red"/>'
        '<stop offset="1" stop-color="blue"/></linearGradient>'
        '<rect id="r" width="400" height="400" fill="url(#g)"/></defs>'
        '${'<use href="#r"/>' * 50000}',
      ),
      'clip reused': svg(
        '<defs><clipPath id="c">${'<circle cx="200" cy="200" r="150"/>' * 2000}</clipPath></defs>'
        '${'<rect width="400" height="400" clip-path="url(#c)"/>' * 3000}',
      ),
      'many rules': svg(
        '<style>${List.generate(5000, (i) => '.c$i{fill:red}').join()}</style>'
        '${List.generate(20000, (i) => '<rect class="c$i a b" width="4" height="4"/>').join()}',
      ),
    };
    for (final e in cases.entries) {
      final sw = Stopwatch()..start();
      SvgArt? art;
      try {
        art = readSvg(e.value);
      } on SvgRefused {
        art = null;
      }
      if (art != null && !art.blank) {
        await t.runAsync(() async {
          final img = await drawSvgArt(art!, 2048);
          img.dispose();
        });
      }
      expect(
        sw.elapsed,
        lessThan(const Duration(seconds: 6)),
        reason: '${e.key}: ${sw.elapsedMilliseconds} ms',
      );
    }
  });

  testWidgets('a file named heic with other bytes never goes over', (t) async {
    final f = _put('in_fake.heic', utf8.encode('just words, not a picture'));
    final b = _Apart();
    pictureApartBackendForTest = b;
    await show(
      t,
      ApartViewer(
        path: f.path,
        name: 'fake.heic',
        facts: facts(f.path, 'fake.heic'),
      ),
    );
    await settle(t);
    expect(b.calls, 0);
    expect(find.text(l10n.filePictureNotHere), findsOneWidget);
  });

  testWidgets('a heic photo of theirs tapped in its bubble opens drawn apart', (
    t,
  ) async {
    final f = _put('in_IMG_7.heic', [..._heicHead(), ...List.filled(64, 3)]);
    final b = _Apart();
    pictureApartBackendForTest = b;
    await show(
      t,
      Builder(
        builder: (ctx) => Center(
          child: TextButton(
            onPressed: () => openPhoto(ctx, f.path),
            child: const Text('photo'),
          ),
        ),
      ),
    );
    await t.tap(find.text('photo'));
    for (var i = 0; i < 80 && b.calls == 0; i++) {
      await settle(t, 1);
    }
    await settle(t, 4);
    expect(find.byType(ApartViewer), findsOneWidget);
    expect(b.calls, 1);
    expect(
      t.state<ApartViewerState>(find.byType(ApartViewer)).image,
      isNotNull,
    );
  });

  for (final (what, line) in [
    ('cjk lines', '東京の天気は晴れ、気温は十八度。ファイルの確認が終わりました。'),
    ('long wrapped lines', '${'wrapped words go on and on ' * 40}end'),
  ]) {
    testWidgets('find far down a big file of $what brings the hit into view', (
      t,
    ) async {
      final b = StringBuffer();
      var n = 0;
      while (b.length < 900000) {
        b.writeln(n % 97 == 0 ? '$line needle $n' : line);
        n++;
      }
      final f = _put('in_big.txt', b.toString());
      await show(
        t,
        TextViewer(
          path: f.path,
          name: 'big.txt',
          facts: facts(f.path, 'big.txt'),
        ),
      );
      for (
        var i = 0;
        i < 80 && find.byTooltip(l10n.fileSearchIn).evaluate().isEmpty;
        i++
      ) {
        await settle(t, 1);
      }
      await t.tap(find.byTooltip(l10n.fileSearchIn));
      await t.pump(const Duration(milliseconds: 300));
      await t.enterText(find.byType(TextField), 'needle');
      await t.pump(kFindRest);
      await t.pumpAndSettle();
      final s = t.state<TextLinesViewState>(find.byType(TextLinesView));
      // the last hits, far down, and back up to the first
      await t.tap(find.byTooltip(l10n.chatPreviousMatch));
      await t.pumpAndSettle();
      expect(s.hitInView, isTrue);
      for (var i = 0; i < 5; i++) {
        await t.tap(find.byTooltip(l10n.chatPreviousMatch));
        await t.pumpAndSettle();
      }
      expect(s.hitInView, isTrue);
      await t.tap(find.byTooltip(l10n.chatNextMatch));
      await t.pumpAndSettle();
      for (var i = 0; i < 6; i++) {
        await t.tap(find.byTooltip(l10n.chatNextMatch));
        await t.pumpAndSettle();
      }
      expect(s.hitInView, isTrue);
    });
  }

  testWidgets('a tsv keeps its tabs as columns', (t) async {
    final f = _put(
      'in_people.tsv',
      'Name\tCity\tAge\nLena\tBerlin\t31\nJonas\tPorto, PT\t40\n',
    );
    await show(
      t,
      TableViewer(
        path: f.path,
        name: 'people.tsv',
        facts: facts(f.path, 'people.tsv'),
      ),
    );
    await settle(t);
    final tb = t.state<TableViewerState>(find.byType(TableViewer)).table!;
    expect(tb.head, ['Name', 'City', 'Age']);
    expect(tb.rows[1], ['Jonas', 'Porto, PT', '40']);
    expect(tb.numeric[2], isTrue);
  });

  testWidgets('a csv cell cannot turn its words around', (t) async {
    final f = _put('in_x.csv', 'a,b\n"invoice\u202Efdp.exe",2\n');
    await show(
      t,
      TableViewer(path: f.path, name: 'x.csv', facts: facts(f.path, 'x.csv')),
    );
    await settle(t);
    final tb = t.state<TableViewerState>(find.byType(TableViewer)).table!;
    expect(tb.rows.first.first.contains('\u202E'), isFalse);
  });

  testWidgets('an office file: its card and the way out, nothing read', (
    t,
  ) async {
    final f = _put('in_Q3 numbers.xlsx', List.filled(48213, 7));
    await show(
      t,
      Builder(
        builder: (ctx) => Center(
          child: TextButton(
            onPressed: () => showFileSheet(
              ctx,
              path: f.path,
              name: 'Q3 numbers.xlsx',
              facts: facts(f.path, 'Q3 numbers.xlsx'),
            ),
            child: const Text('file'),
          ),
        ),
      ),
    );
    await t.tap(find.text('file'));
    await settle(t, 6);
    await t.pumpAndSettle();
    expect(find.text(l10n.fileOpenWith), findsOneWidget);
    await shot(t, '9_office_sheet');
  });

  testWidgets('an svg with words in it says it is shown simply', (t) async {
    final f = _put(
      'in_badge.svg',
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 120">'
          '<rect width="200" height="120" rx="18" fill="#2B3A67"/>'
          '<circle cx="60" cy="60" r="34" fill="#E58A2B"/>'
          '<path d="M120 40 h60 M120 60 h48 M120 80 h56" stroke="#F6F3EE" '
          'stroke-width="8" stroke-linecap="round"/>'
          '<text x="20" y="110">Kryfo</text></svg>',
    );
    await show(
      t,
      SvgViewer(
        path: f.path,
        name: 'badge.svg',
        facts: facts(f.path, 'badge.svg'),
      ),
    );
    await settle(t);
    expect(find.text(l10n.fileSvgSimple), findsOneWidget);
    await shot(t, '10_svg_simple');
  });

  group('on a computer', () {
    setUp(() {
      onDesktop = true;
      // the computer's own rules, not a test's
      pictureApartHereForTest = null;
      pdfViewHereForTest = null;
    });
    tearDown(() => onDesktop = false);

    test('every kind goes to its viewer or to its card, never a broken '
        'view', () {
      FileView? v(String n) => fileViewOf(FileFacts(kindOfName(n), extOf(n)));
      expect(v('notes.txt'), FileView.text);
      expect(v('README.md'), FileView.text);
      expect(v('kryfo.log'), FileView.text);
      expect(v('data.json'), FileView.text);
      expect(v('main.py'), FileView.text);
      expect(v('budget.csv'), FileView.table);
      expect(v('people.tsv'), FileView.table);
      expect(v('logo.svg'), FileView.svg);
      expect(v('voice.ogg'), FileView.audio);
      // no pdf renderer, no heic or avif decoder here: their cards
      expect(v('paper.pdf'), isNull);
      expect(v('IMG_1.heic'), isNull);
      expect(v('IMG_1.heif'), isNull);
      expect(v('IMG_1.avif'), isNull);
      expect(v('numbers.xlsx'), isNull);
      expect(v('deck.pptx'), isNull);
      expect(v('minutes.odt'), isNull);
      expect(pictureApartHere, isFalse);
    });

    testWidgets('the text, table and svg viewers draw', (t) async {
      final txt = _put('in_d.log', _log);
      await show(
        t,
        TextViewer(
          path: txt.path,
          name: 'd.log',
          facts: facts(txt.path, 'd.log'),
        ),
      );
      await settle(t);
      expect(find.byType(TextLinesView), findsOneWidget);
      expect(find.byTooltip(l10n.fileSearchIn), findsOneWidget);
      final csv = _put('in_d.csv', _budget(30));
      await show(
        t,
        TableViewer(
          key: const ValueKey('t'),
          path: csv.path,
          name: 'd.csv',
          facts: facts(csv.path, 'd.csv'),
        ),
      );
      await settle(t);
      expect(
        t.state<TableViewerState>(find.byType(TableViewer)).table,
        isNotNull,
      );
      final svg = _put(
        'in_d.svg',
        File('assets/icon/kryfo_ring.svg').readAsStringSync(),
      );
      await show(
        t,
        SvgViewer(
          key: const ValueKey('s'),
          path: svg.path,
          name: 'd.svg',
          facts: facts(svg.path, 'd.svg'),
        ),
      );
      await settle(t);
      expect(t.state<SvgViewerState>(find.byType(SvgViewer)).art, isNotNull);
      expect(find.text(l10n.filePictureNotHere), findsNothing);
    });

    Future<void> sheetOf(WidgetTester t, File f, String name) async {
      final fx = await t.runAsync(() => readFileFacts(f.path, name));
      await t.runAsync(() => pdfPageCount(f.path));
      await t.runAsync(() => officeParts(f.path, fx!));
      await show(
        t,
        Builder(
          builder: (ctx) => Center(
            child: TextButton(
              onPressed: () =>
                  showFileSheet(ctx, path: f.path, name: name, facts: fx!),
              child: const Text('file'),
            ),
          ),
        ),
      );
      await t.tap(find.text('file'));
      for (
        var i = 0;
        i < 40 && find.text(l10n.fileOpenWith).evaluate().isEmpty;
        i++
      ) {
        await settle(t, 1);
      }
      await t.pumpAndSettle();
      expect(find.text(l10n.fileOpenWith), findsOneWidget);
    }

    testWidgets('a pdf: its card with its pages and the way out', (t) async {
      final src = File('$_corpus/doc-corpus/pdf/pdfjs-tracemonkey.pdf');
      final f = _put(
        'media/in_paper.pdf',
        src.existsSync()
            ? src.readAsBytesSync()
            : utf8.encode('%PDF-1.4\n<< /Type /Pages /Count 14 >>\n'),
      );
      await sheetOf(t, f, 'paper.pdf');
      expect(find.textContaining('14 pages'), findsOneWidget);
    });

    testWidgets('an office file: its card, its sheets, the way out', (t) async {
      final src = File('$_corpus/doc-corpus/office/SampleSS.xlsx');
      final f = _put(
        'media/in_numbers.xlsx',
        src.existsSync() ? src.readAsBytesSync() : List.filled(900, 7),
      );
      await sheetOf(t, f, 'numbers.xlsx');
      if (src.existsSync()) {
        expect(find.textContaining('3 sheets'), findsOneWidget);
      }
    });

    testWidgets('a heic: its card says plainly it is not shown here', (
      t,
    ) async {
      final f = _put('media/in_IMG_1.heic', [
        ..._heicHead(),
        ...List.filled(64, 3),
      ]);
      await sheetOf(t, f, 'IMG_1.heic');
      expect(find.text(l10n.filePictureNotHere), findsOneWidget);
      await shot(t, '11_desktop_heic_sheet');
    });
  });
}
