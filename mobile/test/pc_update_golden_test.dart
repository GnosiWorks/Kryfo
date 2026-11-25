// SPDX-License-Identifier: GPL-3.0-or-later
// the computer's "Kryfo X is ready" card pixel for pixel, over the top of
// a chat list 420 wide: light and dark, english, arabic and german (the
// longest buttons). motion is off, so each is its last frame
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/update_card.dart';

import 'narrow_settings.dart' show loadAppFonts;
import 'share_offline_golden_test.dart' show loadIcons;

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await loadIcons();
  });

  for (final lang in ['en', 'ar', 'de']) {
    for (final (theme, light) in [('light', true), ('dark', false)]) {
      for (final busy in [false, true]) {
        if (busy && lang != 'en') continue;
        final name = 'pc_update_${lang}_$theme${busy ? '_busy' : ''}';
        testWidgets(name, (t) async {
          HaloColors.setLight(light);
          setL10nLocale(Locale(lang));
          addTearDown(() {
            HaloColors.setLight(false);
            setL10nLocale(const Locale('en'));
          });
          t.view.physicalSize = const Size(420, 200);
          t.view.devicePixelRatio = 1;
          addTearDown(t.view.reset);
          await t.pumpWidget(
            MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: buildHaloTheme(),
              locale: Locale(lang),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: (ctx, child) => MediaQuery(
                data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
                child: child!,
              ),
              home: Scaffold(
                backgroundColor: HaloColors.ink,
                body: Column(
                  children: [
                    PcUpdateCard(
                      version: '0.6.5',
                      busy: busy,
                      onUpdate: () {},
                      onLater: () {},
                    ),
                  ],
                ),
              ),
            ),
          );
          await t.pumpAndSettle();
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('goldens/$name.png'),
          );
        });
      }
    }
  }
}
