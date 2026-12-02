// SPDX-License-Identifier: GPL-3.0-or-later
// the welcome's three points on a small phone, in the app's own fonts: at
// the normal text size all in view before anything is scrolled; at 200%
// the third is whole and the page scrolls to it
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

  Future<void> pumpAt(
    WidgetTester t,
    String lang,
    Size size,
    double scale,
  ) async {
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
  }

  // at 200% on a short phone the third point is whole, in the part that
  // scrolls, and scrolling brings all of it into view above the buttons
  for (final (lang, size) in [
    ('en', const Size(360, 640)),
    ('de', const Size(360, 640)),
    ('en', const Size(360, 700)),
    ('de', const Size(360, 700)),
  ]) {
    testWidgets('$lang ${size.height.toInt()} at 2.0x: the third point is '
        'whole and the page scrolls to it', (t) async {
      await pumpAt(t, lang, size, 2);
      expect(t.takeException(), isNull);
      final marked = l10n.onboardingTheFirstConnectionTakes;
      final third = _line(marked);
      expect(third, findsOneWidget);
      final text = t.widget<RichText>(third).text.toPlainText();
      expect(text, marked.replaceAll('*', ''));
      final scroll = find.ancestor(
        of: third,
        matching: find.byType(Scrollable),
      );
      expect(scroll, findsWidgets);
      await t.ensureVisible(third);
      await t.pump(const Duration(seconds: 1));
      final pos = t.state<ScrollableState>(scroll.first).position;
      expect(pos.maxScrollExtent, greaterThan(0));
      expect(pos.pixels, greaterThan(0));
      final view = t.renderObject<RenderBox>(scroll.first);
      final vTop = view.localToGlobal(Offset.zero).dy;
      final vEnd = view.localToGlobal(Offset(0, view.size.height)).dy;
      final box = t.renderObject<RenderBox>(third);
      final top = box.localToGlobal(Offset.zero).dy;
      final bottom = box.localToGlobal(Offset(0, box.size.height)).dy;
      expect(top, greaterThanOrEqualTo(vTop - 0.5));
      expect(bottom, lessThanOrEqualTo(vEnd + 0.5));
      // the scrolling part keeps room to read in
      expect(vEnd - vTop, greaterThan(size.height * 0.4));
      await t.pumpWidget(const SizedBox());
    });
  }

  for (final (lang, size) in [
    ('en', const Size(360, 640)),
    ('de', const Size(360, 640)),
  ]) {
    testWidgets('$lang ${size.height.toInt()} at 1.0x: the third point is in '
        'view', (t) async {
      await pumpAt(t, lang, size, 1);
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
