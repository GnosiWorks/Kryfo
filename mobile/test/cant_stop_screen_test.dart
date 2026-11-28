// SPDX-License-Identifier: GPL-3.0-or-later
// what Kryfo can't stop: the protections card's last line opens it in the
// app, it reads with no network, the site's version is its last line, and
// every language has all of it
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/app_locale.dart' show setAppLocale;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/open_outside.dart' show openOutsideForTest;
import 'package:kryfo/screens/cant_stop_screen.dart';
import 'package:kryfo/screens/settings_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/update_check.dart' show downloadPageFor, threatPageFor;
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart' show devApp, devClose, devWorld;

// any http client made while the screen is up
class _NoNet extends HttpOverrides {
  final asked = <String>[];
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    asked.add('client');
    throw const SocketException('no network in this test');
  }
}

const _keys = [
  'settingsCantStop',
  'cantStopLede',
  'cantStopShotsHead',
  'cantStopShotsA11y',
  'cantStopShotsMod',
  'cantStopShotsDesk',
  'cantStopAssistHead',
  'cantStopAssistA11y',
  'cantStopAssistGemini',
  'cantStopAssistKeyboard',
  'cantStopAssistDesk',
  'cantStopIconHead',
  'cantStopIconApps',
  'cantStopIconAndroid',
  'cantStopDeviceHead',
  'cantStopDeviceKept',
  'cantStopCleanHead',
  'cantStopCleanMarks',
  'cantStopCleanShown',
  'cantStopPassHead',
  'cantStopPassGuess',
  'cantStopOnSite',
];

// translated here, not taken from the site
const _ours = ['am', 'bn', 'ja', 'ko', 'my', 'ur'];

Map<String, dynamic> _arb(String l) =>
    jsonDecode(File('lib/l10n/app_$l.arb').readAsStringSync())
        as Map<String, dynamic>;

List<String> get _langs {
  final out = <String>[];
  for (final f in Directory('lib/l10n').listSync()) {
    final m = RegExp(r'app_(\w+)\.arb$').firstMatch(f.path);
    if (m != null) out.add(m[1]!);
  }
  return out..sort();
}

Future<void> _world(WidgetTester t, {Size size = const Size(720, 1560)}) async {
  SharedPreferences.setMockInitialValues({
    'battery_opt_prompt_seen': true,
    'miui_autostart_prompt_seen': true,
  });
  FlutterSecureStorage.setMockInitialValues({});
  await t.runAsync(() => devWorld());
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  m.setMockMethodCallHandler(
    const MethodChannel('halo/platform'),
    (_) async => null,
  );
  addTearDown(() {
    m.setMockMethodCallHandler(SystemChannels.platform, null);
    m.setMockMethodCallHandler(const MethodChannel('halo/platform'), null);
  });
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
}

Future<void> _settle(WidgetTester t) async {
  for (var i = 0; i < 4; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 500));
  }
}

Future<void> _lang(WidgetTester t, String l) async {
  final parts = l.split('_');
  final locale = parts.length > 1
      ? Locale.fromSubtags(languageCode: parts[0], scriptCode: parts[1])
      : Locale(l);
  setL10nLocale(locale);
  t.platformDispatcher.localesTestValue = [locale];
  addTearDown(() {
    setL10nLocale(const Locale('en'));
    t.platformDispatcher.clearLocalesTestValue();
  });
}

Future<void> _toEnd(WidgetTester t) async {
  await t.scrollUntilVisible(
    find.byKey(const ValueKey('cantStopSiteLine')),
    300,
    scrollable: find.descendant(
      of: find.byKey(const ValueKey('cantStopList')),
      matching: find.byType(Scrollable),
    ),
  );
  await t.pump(const Duration(milliseconds: 500));
}

void main() {
  group('every language', () {
    test('has the whole section, and the english is the site\'s', () {
      final langs = _langs;
      expect(langs.length, 23);
      final en = _arb('en');
      for (final l in langs) {
        final a = _arb(l);
        for (final k in _keys) {
          expect(a[k], isA<String>(), reason: '$l $k');
          expect((a[k] as String).trim(), isNotEmpty, reason: '$l $k');
          expect(a[k], isNot(contains('**')), reason: '$l $k');
          if (l != 'en' && k != 'cantStopOnSite') {
            expect(a[k], isNot(en[k]), reason: '$l $k reads as english');
          }
          // capital K, whatever the language
          expect(a[k], isNot(contains('kryfo ')), reason: '$l $k');
        }
      }
      // the screen-photo line is the site's alone
      expect(en.containsKey('cantStopShotsCamera'), isFalse);
      expect(
        en['cantStopAssistHead'],
        en['settingsBlockAssist'] ?? 'Block AI and screenshots',
      );
    });

    test('the ones translated here say so', () {
      for (final l in _ours) {
        final a = _arb(l);
        for (final k in _keys.where((k) => k != 'settingsCantStop')) {
          expect(
            (a['@$k'] as Map?)?['description'],
            'needs-native-check',
            reason: '$l $k',
          );
        }
      }
      // the site's languages: only the new link line is ours
      expect(
        (_arb('de')['@cantStopOnSite'] as Map)['description'],
        'needs-native-check',
      );
      expect(_arb('de')['@cantStopLede'], isNull);
    });
  });

  group('the site link', () {
    test('the threat page in the site\'s 16 languages', () {
      expect(threatPageFor('en'), 'https://kryfo.app/threat');
      expect(threatPageFor('de'), 'https://kryfo.app/de/threat');
      expect(threatPageFor('hi'), 'https://kryfo.app/hi/threat');
      expect(threatPageFor('pl'), 'https://kryfo.app/pl/threat');
      expect(threatPageFor('zh_Hant'), 'https://kryfo.app/zh-hant/threat');
      // not on the site: english
      expect(threatPageFor('ja'), 'https://kryfo.app/threat');
      // the download page is as it was
      expect(downloadPageFor('de'), 'https://kryfo.app/de/download');
      expect(downloadPageFor('hi'), 'https://kryfo.app/download');
    });
  });

  group('the screen', () {
    testWidgets('the card\'s last line opens it in the app, with no network', (
      t,
    ) async {
      await _world(t, size: const Size(1000, 4000));
      await _lang(t, 'en');
      final net = _NoNet();
      final opened = <Uri>[];
      openOutsideForTest = (u) async {
        opened.add(u);
        return true;
      };
      addTearDown(() => openOutsideForTest = null);
      await HttpOverrides.runWithHttpOverrides(() async {
        await t.pumpWidget(devApp(const SettingsScreen(), still: true));
        await _settle(t);
        final line = find.byKey(const ValueKey('cantStopLine'));
        await t.scrollUntilVisible(
          line,
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await _settle(t);
        expect(line, findsOneWidget);
        // in about, right after the honest list
        final seen = find.text(l10n.settingsWhatWeCanSee);
        expect(seen, findsOneWidget);
        expect(t.getTopLeft(line).dy, greaterThan(t.getTopLeft(seen).dy));
        final asked = net.asked.length;
        await t.tap(line);
        await _settle(t);
        expect(find.byType(CantStopScreen), findsOneWidget);
        expect(find.text(l10n.cantStopLede), findsOneWidget);
        expect(find.text(l10n.cantStopShotsHead), findsOneWidget);
        // opening and reading it asks nothing of the network
        expect(net.asked.length, asked);
        expect(opened, isEmpty);
      }, net);
      await devClose(t);
    });

    testWidgets('everything is in it, and the site last', (t) async {
      await _world(t, size: const Size(1000, 6000));
      await _lang(t, 'en');
      final opened = <Uri>[];
      openOutsideForTest = (u) async {
        opened.add(u);
        return true;
      };
      addTearDown(() => openOutsideForTest = null);
      await t.pumpWidget(devApp(const CantStopScreen(), still: true));
      await _settle(t);
      await _toEnd(t);
      for (final s in [
        l10n.cantStopAssistHead,
        l10n.cantStopIconHead,
        l10n.cantStopDeviceHead,
        l10n.cantStopCleanHead,
        l10n.cantStopPassHead,
        l10n.cantStopPassGuess,
      ]) {
        expect(find.text(s, skipOffstage: false), findsOneWidget, reason: s);
      }
      // nothing below the site line
      final site = t.getRect(find.byKey(const ValueKey('cantStopSiteLine')));
      final pass = t.getRect(find.text(l10n.cantStopPassGuess));
      expect(site.top, greaterThan(pass.bottom));
      final list = t.widget<ListView>(
        find.byKey(const ValueKey('cantStopList')),
      );
      final kids = (list.childrenDelegate as SliverChildListDelegate).children;
      expect(
        find.descendant(
          of: find.byWidget(kids.last),
          matching: find.byKey(const ValueKey('cantStopSiteLine')),
        ),
        findsOneWidget,
      );
      await t.tap(find.text(l10n.cantStopOnSite));
      await t.pump();
      expect(opened, [Uri.parse('https://kryfo.app/threat#cant-stop')]);
      await devClose(t);
    });

    testWidgets('the link in the app\'s language, copied when no browser', (
      t,
    ) async {
      await _world(t);
      await _lang(t, 'de');
      // the language picked in the app, as the link reads it
      await t.runAsync(() => setAppLocale('de'));
      addTearDown(() => t.runAsync(() => setAppLocale('system')));
      final copied = <String>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (c) async {
          if (c.method == 'Clipboard.setData') {
            copied.add((c.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      openOutsideForTest = (u) async => false;
      addTearDown(() => openOutsideForTest = null);
      await t.pumpWidget(
        devApp(const CantStopScreen(), still: true, locale: const Locale('de')),
      );
      await _settle(t);
      await _toEnd(t);
      await t.tap(find.text(l10n.cantStopOnSite));
      await _settle(t);
      expect(copied, ['https://kryfo.app/de/threat#cant-stop']);
      expect(find.text(l10n.settingsLinkCopied), findsOneWidget);
      await devClose(t);
    });

    testWidgets('without the assist block switch, no assist block part', (t) async {
      await _world(t, size: const Size(1000, 4000));
      await _lang(t, 'en');
      await t.pumpWidget(
        devApp(const CantStopScreen(blockAssist: false), still: true),
      );
      await _settle(t);
      expect(find.text(l10n.cantStopAssistHead), findsNothing);
      expect(find.text(l10n.cantStopAssistGemini), findsNothing);
      expect(find.text(l10n.cantStopShotsHead), findsOneWidget);
      expect(find.text(l10n.cantStopPassHead), findsOneWidget);
      await devClose(t);
    });

    // every language, light and dark, at 100% and 200%: no overflow, and
    // the site line reachable at the end
    for (final light in [false, true]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets(
          'all languages fit, ${light ? 'light' : 'dark'} ${(scale * 100).toInt()}%',
          (t) async {
            await _world(t);
            HaloColors.setLight(light);
            addTearDown(() => HaloColors.setLight(false));
            for (final l in _langs) {
              await _lang(t, l);
              final parts = l.split('_');
              final locale = parts.length > 1
                  ? Locale.fromSubtags(
                      languageCode: parts[0],
                      scriptCode: parts[1],
                    )
                  : Locale(l);
              await t.pumpWidget(
                devApp(
                  const CantStopScreen(),
                  still: true,
                  locale: locale,
                  scale: scale,
                ),
              );
              await _settle(t);
              await _toEnd(t);
              expect(t.takeException(), isNull, reason: l);
              expect(
                find.byKey(const ValueKey('cantStopSiteLine')),
                findsOneWidget,
                reason: l,
              );
              await devClose(t);
            }
          },
        );
      }
    }
  });
}
