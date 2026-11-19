// SPDX-License-Identifier: GPL-3.0-or-later
// the pair code's two tabs at the biggest text on a small phone, in a long
// language: the second goes under the first, nothing runs off the screen
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/screens/pair_code_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart' show devApp, devClose, devWorld;
import 'narrow_settings.dart' show loadAppFonts;

void main() {
  setUpAll(loadAppFonts);

  for (final (lang, scale) in [('de', 2.0), ('en', 1.0)]) {
    testWidgets('$lang at ${scale}x: both tabs whole and on screen', (t) async {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({});
      await devWorld();
      t.view.physicalSize = const Size(720, 1560);
      t.view.devicePixelRatio = 2;
      addTearDown(t.view.reset);
      final m = t.binding.defaultBinaryMessenger;
      m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
      addTearDown(
        () => m.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      setL10nLocale(Locale(lang));
      addTearDown(() => setL10nLocale(const Locale('en')));
      await t.pumpWidget(
        devApp(
          const PairCodeScreen(),
          still: true,
          locale: Locale(lang),
          scale: scale,
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(t.takeException(), isNull);
      final show = t.getRect(find.text(l10n.pairCodeShowACode));
      final enter = t.getRect(find.text(l10n.pairCodeEnterOne));
      for (final r in [show, enter]) {
        expect(r.left, greaterThanOrEqualTo(0));
        expect(r.right, lessThanOrEqualTo(360));
      }
      // at the normal size they share a line, as before
      if (scale == 1.0) expect(enter.top, show.top);
      await devClose(t);
    });
  }
}
