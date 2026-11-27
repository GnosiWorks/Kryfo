// SPDX-License-Identifier: GPL-3.0-or-later
// the table and text viewers on a small 320 x 568 phone at twice the text
// size: nothing overflows, the lines still get room, and on a 360 x 760
// phone at the normal size the head is as it was
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/file_actions.dart' show fileFactsOrName;
import 'package:kryfo/widgets/file_viewer_parts.dart';
import 'package:kryfo/widgets/table_viewer.dart';
import 'package:kryfo/widgets/text_viewer.dart';

void main() {
  late Directory dir;
  setUpAll(() {
    dir = Directory.systemTemp.createTempSync('kryfo-small-');
    Directory('${dir.path}/media').createSync();
  });
  tearDownAll(() => dir.deleteSync(recursive: true));
  tearDown(() => setL10nLocale(const Locale('en')));

  File put(String name, String body) =>
      File('${dir.path}/media/$name')..writeAsStringSync(body);

  Future<void> show(
    WidgetTester t,
    Widget page,
    String lang, {
    Size dp = const Size(320, 568),
    double scale = 2,
  }) async {
    t.view.physicalSize = dp * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    HaloColors.setLight(false);
    setL10nLocale(Locale(lang));
    await t.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildHaloTheme(),
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (ctx, child) => MediaQuery(
          data: MediaQuery.of(ctx).copyWith(
            disableAnimations: true,
            textScaler: TextScaler.linear(scale),
          ),
          child: child!,
        ),
        home: Scaffold(backgroundColor: HaloColors.ink, body: page),
      ),
    );
    for (var i = 0; i < 8; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 60)),
      );
      await t.pump(const Duration(milliseconds: 200));
    }
  }

  const names = {
    'en': 'household budget for the whole long year 2026.csv',
    'ar': 'ميزانية طويلة الاسم جدا 2026.csv',
    'de': 'Haushaltsbuch fuer das ganze lange Jahr 2026.csv',
  };

  Widget table(String lang) {
    final f = put(
      't_$lang.csv',
      'date,item,amount,a rather long note\n'
          '${List.generate(30, (i) => '2026-11-$i,coffee with a friend,${i * 3}.50,note note note').join('\n')}\n',
    );
    return TableViewer(
      path: f.path,
      name: names[lang]!,
      facts: fileFactsOrName(f.path, names[lang]!),
      from: 'Lina',
    );
  }

  Widget text(String lang) {
    final name = names[lang]!.replaceAll('.csv', '.txt');
    final f = put(
      'n_$lang.txt',
      List.generate(80, (i) => 'line $i with words ${'a' * i}').join('\n'),
    );
    return TextViewer(
      path: f.path,
      name: name,
      facts: fileFactsOrName(f.path, name),
    );
  }

  for (final lang in names.keys) {
    testWidgets('$lang: a table on a small phone at twice the size', (t) async {
      await show(t, table(lang), lang);
      expect(t.takeException(), isNull);
      final st = t.state<TableViewerState>(find.byType(TableViewer));
      expect(st.table?.rows.length, 30);
      // the rows still have room to be read
      final grid = t.getSize(find.byType(TableViewer));
      final head = t.getSize(find.byType(FileViewerHead));
      expect(grid.height - head.height, greaterThan(200));
    });

    testWidgets('$lang: words on a small phone at twice the size', (t) async {
      await show(t, text(lang), lang);
      expect(t.takeException(), isNull);
      expect(find.byType(TextLinesView), findsOneWidget);
      expect(t.getSize(find.byType(TextLinesView)).height, greaterThan(120));
    });
  }

  testWidgets('a normal phone at the normal size keeps the head as it was', (
    t,
  ) async {
    await show(t, table('en'), 'en', dp: const Size(360, 760), scale: 1);
    expect(t.takeException(), isNull);
    expect(find.byType(Scrollable), findsWidgets);
    // the head and the bar are laid out as they were: no scroller round
    // them, and the head is one name line and one line under it
    expect(
      find.descendant(
        of: find.byType(ViewerShortFit),
        matching: find.byType(SingleChildScrollView),
      ),
      findsNothing,
    );
    expect(t.getSize(find.byType(FileViewerHead)).height, lessThan(80));
  });
}
