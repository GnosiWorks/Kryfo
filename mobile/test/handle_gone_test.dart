// SPDX-License-Identifier: GPL-3.0-or-later
// the registry's yes is kept even when the handle page is gone before it
// arrives: a handle let go is forgotten, so the next check does not claim
// it again, and a handle taken is remembered, so it can be let go later.
// a slow registry is said plainly while it is asked, and the app waits on it
// past the engine's own bound.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart' hide Curve;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/handle_repoint.dart' show kHandleClaimedKey;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:kryfo/main.dart'
    show
        HaloEngine,
        appState,
        registryWait,
        useEngineForTest,
        AppStateRoute,
        AppStateProfile;
import 'package:kryfo/screens/handle_screen.dart';
import 'package:kryfo/secure_store.dart';
import 'package:kryfo/signal_session.dart';
import 'signal_kit.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart' show devWorld;
import 'mem_db.dart';

// the registry answers only when the test says so
class _Registry implements HaloEngine {
  final claim = Completer<String>();
  final release = Completer<String>();
  final asked = <String>[];
  @override
  Future<String> handleCheck(String h) async => 'free';
  @override
  Future<String> handleClaim(String h, String invite, String bio) {
    asked.add('claim $h');
    return claim.future;
  }

  @override
  Future<String> handleRelease(String h) {
    asked.add('release $h');
    return release.future;
  }

  // no first-contact address: the invite is the plain one
  @override
  String firstContactPk(int ident, int counter) => '';
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw StateError('the engine was asked for ${i.memberName}');
}

Widget _app() => MaterialApp(
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Builder(
    builder: (ctx) => Center(
      child: TextButton(
        onPressed: () => Navigator.of(
          ctx,
        ).push(MaterialPageRoute<void>(builder: (_) => const HandleScreen())),
        child: const Text('open'),
      ),
    ),
  ),
);

void _phone(WidgetTester t) {
  t.view.physicalSize = const Size(1000, 2400);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
}

Future<void> _rest(WidgetTester t, [int seconds = 2]) async {
  for (var i = 0; i < seconds; i++) {
    await t.pump(const Duration(seconds: 1));
  }
}

void main() {
  late _Registry reg;

  // the invite a claim sends is built from this phone's own keys
  setUpAll(() async {
    final me = testKeyPair();
    await signalSession.bootstrap(
      database: MemDb(),
      xPubBytes: me.publicKey.serialize().sublist(1),
      xPrivBytes: me.privateKey.serialize(),
    );
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    appState.sendModeForTest = 'balanced';
    // the registry is reached over tor: tor carries
    appState.setTorStatusForTest(TorStatus.reachable);
    appState.setRouteOKForTest(true);
    addTearDown(() {
      appState.setTorStatusForTest(TorStatus.off);
      appState.setRouteOKForTest(false);
    });
    // a claim waits for the onion: the registry takes no invite without one
    final was = appState.myOnion;
    appState.myOnion = 'abc.onion';
    addTearDown(() => appState.myOnion = was);
  });

  // made inside the test, so its answers land in the test's own clock
  void registry() => useEngineForTest(reg = _Registry());

  testWidgets('a handle deleted while the page goes back is forgotten', (
    t,
  ) async {
    _phone(t);
    registry();
    await devWorld();
    await appState.setMyHandle('wren', invite: 'halo:old');
    addTearDown(() => appState.setMyHandle(null));
    await t.pumpWidget(_app());
    await t.tap(find.text('open'));
    await _rest(t);
    await t.tap(find.text(l10n.handleDeleteThisHandle));
    await _rest(t);
    // the sheet's answer, over the row of the same words
    await t.tap(find.text(l10n.handleDeleteYes).last);
    await _rest(t);
    expect(reg.asked, ['release wren']);
    // back, before the registry answers
    t.state<NavigatorState>(find.byType(Navigator)).pop();
    await _rest(t);
    expect(find.byType(HandleScreen), findsNothing);
    reg.release.complete('ok');
    await _rest(t);
    expect(appState.myHandle, isNull);
    expect(await secureStore.read(key: 'my_handle'), isNull);
    expect(await secureStore.read(key: kHandleClaimedKey), isNull);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('a 3 letter handle from before the 5 rule shows and lets go', (
    t,
  ) async {
    _phone(t);
    registry();
    await devWorld();
    await appState.setMyHandle('ann', invite: 'halo:old');
    addTearDown(() => appState.setMyHandle(null));
    await t.pumpWidget(_app());
    await t.tap(find.text('open'));
    await _rest(t);
    expect(find.textContaining('ann'), findsWidgets);
    expect(find.text(l10n.handleNameRule), findsNothing);
    await t.tap(find.text(l10n.handleDeleteThisHandle));
    await _rest(t);
    // the sheet's answer, over the row of the same words
    await t.tap(find.text(l10n.handleDeleteYes).last);
    await _rest(t);
    expect(reg.asked, ['release ann']);
    reg.release.complete('ok');
    await _rest(t);
    expect(appState.myHandle, isNull);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('a handle claimed while the page is taken away is kept', (
    t,
  ) async {
    _phone(t);
    registry();
    await devWorld();
    addTearDown(() => appState.setMyHandle(null));
    await t.pumpWidget(_app());
    await t.tap(find.text('open'));
    await _rest(t);
    await t.enterText(find.byType(TextField).first, 'wrens');
    await t.pump();
    await _rest(t);
    await t.enterText(find.byType(TextField).at(1), 'hello');
    await t.pump();
    await t.ensureVisible(find.text(l10n.handleClaimThisHandle));
    await t.tap(find.text(l10n.handleClaimThisHandle));
    await t.pump();
    expect(reg.asked, ['claim wrens']);
    // the lock renews the navigator: the page is gone mid-request
    await t.pumpWidget(const SizedBox());
    reg.claim.complete('ok');
    await _rest(t);
    expect(appState.myHandle, 'wrens');
    expect(await secureStore.read(key: 'my_handle'), 'wrens');
    expect(await secureStore.read(key: 'my_handle_bio'), 'hello');
    expect(await secureStore.read(key: kHandleClaimedKey), isNotNull);
  });

  for (final mode in ['private', 'balanced']) {
    final onTor = mode == 'private';
    testWidgets(
      onTor
          ? 'a slow claim says the registry is still being reached, and '
                'the line goes with the answer'
          : 'a slow claim on $mode says nothing of tor, as the registry is '
                'asked straight',
      (t) async {
        appState.sendModeForTest = mode;
        _phone(t);
        registry();
        await devWorld();
        addTearDown(() => appState.setMyHandle(null));
        await t.pumpWidget(_app());
        await t.tap(find.text('open'));
        await _rest(t);
        await t.enterText(find.byType(TextField).first, 'wrens');
        await t.pump();
        await _rest(t);
        await t.ensureVisible(find.text(l10n.handleClaimThisHandle));
        await t.tap(find.text(l10n.handleClaimThisHandle));
        await _rest(t, 5);
        expect(find.text(l10n.handleStillReaching), findsNothing);
        await _rest(t, 6);
        expect(
          find.text(l10n.handleStillReaching),
          onTor ? findsOneWidget : findsNothing,
        );
        reg.claim.complete('ok');
        await _rest(t);
        expect(find.text(l10n.handleStillReaching), findsNothing);
        expect(appState.myHandle, 'wrens');
        await t.pumpWidget(const SizedBox());
        await _rest(t);
      },
    );
  }

  for (final mode in ['private', 'balanced']) {
    testWidgets('a slow check on $mode', (t) async {
      appState.sendModeForTest = mode;
      await t.pumpWidget(
        MaterialApp(
          theme: buildHaloTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: HandleAvailability(state: 'checking', slow: true),
          ),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(
        find.text(
          mode == 'private' ? l10n.handleStillReaching : l10n.handleChecking,
        ),
        findsOneWidget,
      );
    });
  }

  test('the app waits on the registry past the engine\'s own bound', () {
    final go = File('../engine/handle.go').readAsStringSync();
    final m = RegExp(r'var handleWait = (\d+) \* time\.Second').firstMatch(go);
    expect(m, isNotNull);
    expect(registryWait, greaterThan(Duration(seconds: int.parse(m![1]!))));
    final src = File('lib/app/engine.dart').readAsStringSync();
    for (final call in [
      'HaloHandleCheck',
      'HaloHandleClaim',
      'HaloHandleRelease',
      'HaloHandleListing',
    ]) {
      final at = src.indexOf("_ffiOnIsolate('$call'");
      expect(at, isNonNegative, reason: call);
      final end = src.indexOf(';', at);
      expect(src.substring(at, end), contains('wait: registryWait'));
    }
  });
}
