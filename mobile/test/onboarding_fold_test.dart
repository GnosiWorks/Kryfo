// SPDX-License-Identifier: GPL-3.0-or-later
// the welcome's three points are all in view on a small phone (360 x 640)
// before anything is scrolled, at the normal text size and at 200%, in
// the app's own fonts
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show HaloDb, HaloEngine, appState, useDatabasesForTest, useEngineForTest;
import 'package:kryfo/screens/onboarding_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'narrow_settings.dart' show loadAppFonts;

class _Db implements HaloDb {
  @override
  HaloContainer get container => HaloContainer.everyday;
  @override
  Future<void> saveIdentity(String id, String edPriv, String xPriv) async {}
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Engine implements HaloEngine {
  @override
  String generateIdentity() => 'cedar-moss-harbor-y';
  @override
  String myEdPrivkey() => '00';
  @override
  String myXPrivkey() => '00';
  @override
  String myXPubkey() => '00';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

// the first words of a line, as a finder for its paragraph
Finder _line(String marked) {
  final words = marked.replaceAll('*', '').split('\n').first;
  return find.byWidgetPredicate(
    (w) => w is RichText && w.text.toPlainText().startsWith(words),
  );
}

void main() {
  setUpAll(loadAppFonts);
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    final db = _Db();
    useDatabasesForTest(db, Session(db));
    useEngineForTest(_Engine());
    appState.myId = 'amber-river-lantern-x';
  });

  for (final scale in [1.0, 2.0]) {
    for (final (lang, size) in [
      ('en', const Size(360, 640)),
      ('de', const Size(360, 640)),
      ('en', const Size(360, 780)),
    ]) {
      testWidgets('$lang ${size.height.toInt()} at ${scale}x: the third point '
          'is in view', (t) async {
        t.view.physicalSize = size * 3;
        t.view.devicePixelRatio = 3;
        addTearDown(t.view.reset);
        final m = t.binding.defaultBinaryMessenger;
        m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
        addTearDown(
          () => m.setMockMethodCallHandler(SystemChannels.platform, null),
        );
        setL10nLocale(Locale(lang));
        addTearDown(() => setL10nLocale(const Locale('en')));
        await t.pumpWidget(
          MaterialApp(
            locale: Locale(lang),
            theme: buildHaloTheme(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (ctx, child) => MediaQuery(
              data: MediaQuery.of(ctx).copyWith(
                disableAnimations: true,
                textScaler: TextScaler.linear(scale),
              ),
              child: child!,
            ),
            home: OnboardingScreen(appState: appState, onComplete: () {}),
          ),
        );
        await t.pump(const Duration(seconds: 2));
        expect(t.takeException(), isNull);
        final third = _line(l10n.onboardingTheFirstConnectionTakes);
        expect(third, findsOneWidget);
        final box = t.renderObject<RenderBox>(third);
        final top = box.localToGlobal(Offset.zero).dy;
        final bottom = box.localToGlobal(Offset(0, box.size.height)).dy;
        expect(top, greaterThanOrEqualTo(0));
        expect(bottom, lessThanOrEqualTo(size.height + 0.5));
        // in the part that scrolls: inside what shows of it, unscrolled
        final scroll = find.ancestor(
          of: third,
          matching: find.byType(Scrollable),
        );
        if (scroll.evaluate().isNotEmpty) {
          final view = t.renderObject<RenderBox>(scroll.first);
          final end = view.localToGlobal(Offset(0, view.size.height)).dy;
          expect(bottom, lessThanOrEqualTo(end + 0.5));
          expect(t.state<ScrollableState>(scroll.first).position.pixels, 0);
        }
        await t.pumpWidget(const SizedBox());
      });
    }
  }
}
