// SPDX-License-Identifier: GPL-3.0-or-later
// the 0.6.4 viewers on real files: a pdf's pages on its card, find in a text
// file, a csv as a table (its row sheet, its search, a giant one), an svg
// drawn by kryfo's own reader (a hostile one too), and a heic drawn apart
// or calmly not. KRYFO_MOCKS=1 writes the pictures to test/mock/ (dark,
// english, 360 dp)
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/csv_read.dart';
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
  _Apart({this.fail = false});
  @override
  Future<({int w, int h, Uint8List rgba})?> draw(String path, int edge) async =>
      fail ? null : _dusk(edge < 900 ? edge : 900);
}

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
    final xlsx = _put('in_Q3 numbers.xlsx', List.filled(48213, 7));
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
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            bubble(pdf, 'Tracemonkey paper.pdf'),
            bubble(svg, 'Kryfo ring.svg'),
            bubble(xlsx, 'Q3 numbers.xlsx'),
            bubble(heic, 'IMG_2041.heic'),
            bubble(notes, 'notes.md', out: true),
            bubble(csv, 'Budget 2026.csv'),
          ],
        ),
      ),
    );
    await settle(t);
    if (pdfSrc.existsSync()) {
      expect(find.textContaining('14 pages · '), findsOneWidget);
    }
    expect(find.byType(SvgGlance), findsOneWidget);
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
    final f = _put('in_IMG_2041.heic', [0, 0, 0, 24, ...'ftypheic'.codeUnits]);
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
}
