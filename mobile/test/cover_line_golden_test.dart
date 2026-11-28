// SPDX-License-Identifier: GPL-3.0-or-later
// the cover line with each reason in its state: whole in every language
// at both text sizes, and pixel for pixel in a few
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/cover_traffic.dart' show CoverWhy;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/screens/settings_screen.dart';
import 'package:kryfo/theme.dart';

import 'narrow_settings.dart' show loadAppFonts;

Widget _card(String state) => Container(
  margin: const EdgeInsets.fromLTRB(20, 8, 20, 16),
  padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
  decoration: BoxDecoration(
    color: HaloColors.surface2,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: HaloColors.line, width: 0.5),
  ),
  child: ProtectionLine(
    l10n.settingsCoverTraffic,
    true,
    state,
    note: l10n.settingsCoverTrafficLine,
    toggle: true,
    key: const ValueKey('coverLine'),
    onTap: () {},
  ),
);

Future<void> _pump(
  WidgetTester t,
  Locale locale,
  double scale,
  List<String> states,
) async {
  setL10nLocale(locale);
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
          child: Column(children: [for (final s in states) _card(s)]),
        ),
      ),
    ),
  );
  await t.pump(const Duration(milliseconds: 400));
}

void main() {
  setUpAll(loadAppFonts);
  tearDown(() => setL10nLocale(const Locale('en')));

  // a reason may wrap in its pill and make the line taller than with
  // paused, never break it. what grew is printed for the notes
  for (final scale in [1.0, 2.0]) {
    testWidgets('every reason fits the line, every language, text at '
        '$scale', (t) async {
      t.view.physicalSize = const Size(360, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final grew = <String>[];
      for (final locale in AppLocalizations.supportedLocales) {
        setL10nLocale(locale);
        final states = [
          l10n.settingsPaused,
          for (final w in CoverWhy.values) coverWhyText(w),
        ];
        await _pump(t, locale, scale, states);
        expect(t.takeException(), isNull, reason: '$locale');
        final hs = [
          for (final e in find.byType(ProtectionLine).evaluate())
            (e.renderObject! as RenderBox).size.height,
        ];
        expect(hs.length, states.length);
        for (var i = 1; i < hs.length; i++) {
          if (hs[i] > hs[0]) {
            grew.add('$locale +${hs[i] - hs[0]} "${states[i]}"');
          }
        }
      }
      // ignore: avoid_print
      print('$scale grew: ${grew.length}\n${grew.join('\n')}');
    });
  }

  for (final (name, locale, scale) in [
    ('dark', const Locale('en'), 1.0),
    ('rtl', const Locale('ar'), 1.0),
    ('large', const Locale('en'), 2.0),
  ]) {
    testWidgets('the cover line\'s reasons, $name', (t) async {
      t.view.physicalSize = Size(390, scale > 1 ? 2200 : 1300);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      setL10nLocale(locale);
      await _pump(t, locale, scale, [
        l10n.settingsOn,
        l10n.settingsCoverFast,
        l10n.settingsCoverSaver,
        l10n.settingsCoverPush,
        l10n.settingsCoverStarting,
      ]);
      expect(t.takeException(), isNull);
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/cover_line_$name.png'),
      );
    });
  }
}
