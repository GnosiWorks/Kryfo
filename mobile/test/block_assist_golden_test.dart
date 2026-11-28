// SPDX-License-Identifier: GPL-3.0-or-later
// the block line pixel for pixel, off and on, under the backup line as the
// card draws it. dark, light, right to left and twice the text size
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/screens/settings_screen.dart';
import 'package:kryfo/theme.dart';

import 'narrow_settings.dart' show loadAppFonts;

void main() {
  setUpAll(loadAppFonts);

  for (final (name, light, locale, scale) in [
    ('dark', false, const Locale('en'), 1.0),
    ('light', true, const Locale('en'), 1.0),
    ('rtl', false, const Locale('ar'), 1.0),
    ('large', false, const Locale('en'), 2.0),
  ]) {
    testWidgets('the block line off and on, $name', (t) async {
      t.view.physicalSize = Size(390, scale > 1 ? 900 : 560);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      HaloColors.setLight(light);
      setL10nLocale(locale);
      addTearDown(() => setL10nLocale(const Locale('en')));
      addTearDown(() => HaloColors.setLight(false));
      Widget card(bool on) => Container(
        margin: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: HaloColors.line, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProtectionLine(
              l10n.settingsProtectBackup,
              true,
              l10n.settingsBackupDaysAgo(2),
              onTap: () {},
            ),
            ProtectionLine(
              l10n.settingsBlockAssist,
              on,
              on ? l10n.settingsOn : l10n.settingsOff,
              note: l10n.settingsBlockAssistLine,
              toggle: true,
              onTap: () {},
            ),
          ],
        ),
      );
      await t.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: buildHaloTheme(),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (ctx, child) => MediaQuery(
            data: MediaQuery.of(ctx).copyWith(
              disableAnimations: true,
              textScaler: TextScaler.linear(scale),
            ),
            child: child!,
          ),
          home: Scaffold(
            backgroundColor: HaloColors.surface,
            body: SingleChildScrollView(
              child: Column(children: [card(false), card(true)]),
            ),
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 400));
      expect(t.takeException(), isNull);
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/block_assist_line_$name.png'),
      );
    });
  }
}
