// SPDX-License-Identifier: GPL-3.0-or-later
// the cover line and its info sheet: the line as tall as 0.6.3's in every
// language with each state, and both pixel for pixel in a few
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/cover_traffic.dart' show CoverWhy;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/screens/settings_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/cover_info_sheet.dart';

import 'narrow_settings.dart' show loadAppFonts;

Widget _card(Widget line) => Container(
  margin: const EdgeInsets.fromLTRB(20, 8, 20, 16),
  padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
  decoration: BoxDecoration(
    color: HaloColors.surface2,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: HaloColors.line, width: 0.5),
  ),
  child: line,
);

// as 0.6.3 drew it in the same state: off, on, or paused
Widget _old(CoverWhy? why) => ProtectionLine(
  l10n.settingsCoverTraffic,
  why != null,
  switch (why) {
    null => l10n.settingsOff,
    CoverWhy.on => l10n.settingsOn,
    _ => l10n.settingsPaused,
  },
  note: l10n.settingsCoverTrafficLine,
  toggle: true,
  onTap: () {},
);

// as the settings page draws it now, [why] null for off
Widget _now(CoverWhy? why) => ProtectionLine(
  l10n.settingsCoverTraffic,
  why != null,
  coverPill(why),
  note: coverNote(why),
  noteRoom: l10n.settingsCoverTrafficLine,
  onInfo: () {},
  infoLabel: l10n.coverInfoLabel,
  toggle: true,
  onTap: () {},
);

Widget _app(Locale locale, double scale, Widget body) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: buildHaloTheme(),
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(
      ctx,
    ).copyWith(disableAnimations: true, textScaler: TextScaler.linear(scale)),
    child: child!,
  ),
  home: Scaffold(backgroundColor: HaloColors.surface, body: body),
);

// the icons too, so the marks read as on a phone
Future<void> _fonts() async {
  await loadAppFonts();
  final f = File(
    '${Platform.environment['HOME']}/flutter/bin/cache/artifacts/'
    'material_fonts/MaterialIcons-Regular.otf',
  );
  if (!f.existsSync()) return;
  final l = FontLoader('MaterialIcons')
    ..addFont(f.readAsBytes().then((b) => ByteData.sublistView(b)));
  await l.load();
}

void main() {
  setUpAll(_fonts);
  tearDown(() {
    setL10nLocale(const Locale('en'));
    HaloColors.setLight(false);
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('no state is taller than in 0.6.3, every language, text '
        'at $scale', (t) async {
      t.view.physicalSize = const Size(360, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final grew = <String>[];
      for (final locale in AppLocalizations.supportedLocales) {
        setL10nLocale(locale);
        final whys = <CoverWhy?>[null, ...CoverWhy.values];
        await t.pumpWidget(
          _app(
            locale,
            scale,
            SingleChildScrollView(
              child: Column(
                children: [
                  for (final w in whys) ...[_card(_old(w)), _card(_now(w))],
                ],
              ),
            ),
          ),
        );
        await t.pump(const Duration(milliseconds: 400));
        expect(t.takeException(), isNull, reason: '$locale');
        final hs = [
          for (final e in find.byType(ProtectionLine).evaluate())
            (e.renderObject! as RenderBox).size.height,
        ];
        for (var i = 0; i < whys.length; i++) {
          final d = hs[2 * i + 1] - hs[2 * i];
          if (d > 0) grew.add('$locale ${whys[i]} +$d');
        }
      }
      // ignore: avoid_print
      if (grew.isNotEmpty) print('$scale changed:\n${grew.join('\n')}');
      // spanish fills its label's one line: off, the mark takes a line
      if (scale == 1.0) expect(grew, ['es null +19.0']);
    });
  }

  for (final (name, light, locale, scale) in [
    ('dark', false, const Locale('en'), 1.0),
    ('light', true, const Locale('en'), 1.0),
    ('rtl', false, const Locale('ar'), 1.0),
    ('large', false, const Locale('en'), 2.0),
  ]) {
    testWidgets('the cover line\'s states, $name', (t) async {
      t.view.physicalSize = Size(390, scale > 1 ? 2000 : 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      HaloColors.setLight(light);
      setL10nLocale(locale);
      await t.pumpWidget(
        _app(
          locale,
          scale,
          SingleChildScrollView(
            child: Column(
              children: [
                for (final w in [
                  CoverWhy.on,
                  CoverWhy.fast,
                  CoverWhy.starting,
                  null,
                ])
                  _card(_now(w)),
              ],
            ),
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 400));
      expect(t.takeException(), isNull);
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/cover_line_$name.png'),
      );
    });

    testWidgets('the cover info sheet, $name', (t) async {
      t.view.physicalSize = Size(390, scale > 1 ? 1500 : 844);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      HaloColors.setLight(light);
      setL10nLocale(locale);
      await t.pumpWidget(
        _app(
          locale,
          scale,
          Align(
            alignment: Alignment.bottomCenter,
            child: Material(
              color: HaloColors.surface2,
              child: const CoverInfo(
                private: false,
                saverOff: true,
                beyond: CoverWhy.push,
              ),
            ),
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 400));
      expect(t.takeException(), isNull);
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/cover_info_$name.png'),
      );
    });
  }
}
