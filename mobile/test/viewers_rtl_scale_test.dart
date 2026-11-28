// SPDX-License-Identifier: GPL-3.0-or-later
// the 0.6.4 viewers and the can't-stop screen in arabic at twice the text
// size on a 360 x 760 phone: nothing throws, nothing overflows
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/file_actions.dart' show fileFactsOrName;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/screens/cant_stop_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/table_viewer.dart';
import 'package:kryfo/widgets/text_viewer.dart';

void main() {
  late Directory dir;
  setUpAll(() {
    dir = Directory.systemTemp.createTempSync('kryfo-rtl-');
    Directory('${dir.path}/media').createSync();
  });
  tearDownAll(() => dir.deleteSync(recursive: true));
  tearDown(() => setL10nLocale(const Locale('en')));

  File put(String name, String body) =>
      File('${dir.path}/media/$name')..writeAsStringSync(body);

  Future<void> show(WidgetTester t, Widget page, String lang) async {
    t.view.physicalSize = const Size(720, 1520);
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
            textScaler: const TextScaler.linear(2),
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

  for (final lang in ['ar', 'fa', 'de']) {
    testWidgets('$lang: a table at twice the size', (t) async {
      final f = put(
        'in_t.csv',
        'تاريخ,بند,مبلغ,ملاحظة طويلة جدا جدا\n'
            '${List.generate(30, (i) => '2026-11-$i,قهوة مع لينا,${i * 3}.50,ملاحظة ملاحظة ملاحظة').join('\n')}\n',
      );
      await show(
        t,
        TableViewer(
          path: f.path,
          name: 'ميزانية طويلة الاسم جدا 2026.csv',
          facts: fileFactsOrName(f.path, 'ميزانية طويلة الاسم جدا 2026.csv'),
          from: 'لينا',
        ),
        lang,
      );
      expect(t.takeException(), isNull);
      // read and drawn, not a spinner or a failure
      final st = t.state<TableViewerState>(find.byType(TableViewer));
      expect(st.table?.rows.length, 30);
      expect(find.textContaining('قهوة', findRichText: true), findsWidgets);
    });

    testWidgets('$lang: words at twice the size', (t) async {
      final f = put(
        'in_n.txt',
        List.generate(80, (i) => 'سطر $i مع كلمات ${'a' * i}').join('\n'),
      );
      await show(
        t,
        TextViewer(
          path: f.path,
          name: 'ملاحظات.txt',
          facts: fileFactsOrName(f.path, 'ملاحظات.txt'),
        ),
        lang,
      );
      expect(t.takeException(), isNull);
      expect(find.byType(TextLinesView), findsOneWidget);
    });

    testWidgets('$lang: what kryfo can\'t stop at twice the size', (t) async {
      await show(t, const CantStopScreen(blockAssist: true), lang);
      expect(t.takeException(), isNull);
      await t.drag(find.byType(Scrollable).first, const Offset(0, -3000));
      await t.pump(const Duration(milliseconds: 300));
      expect(t.takeException(), isNull);
    });
  }
}
