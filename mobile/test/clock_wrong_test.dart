// SPDX-License-Identifier: GPL-3.0-or-later
// a phone date or time far enough off that nothing connects, in either
// mode: home and the connection page say to fix the clock, and never point
// at bridges or the other mode, which meet the same wall
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/bridge_mode.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloEngine,
        appState,
        useEngineForTest,
        AppStateRoute,
        AppStateBridges;
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart' show devApp, devHome, devWorld;

class _Engine implements HaloEngine {
  List<Object?> relays = const [];
  @override
  List? relayRows() => transportState()['relays'] as List?;
  @override
  Map<String, dynamic> transportState() => {'relays': relays};
  @override
  void networkDetail(String json) {}
  @override
  String setBridgeMode(String mode, String opts) => 'ok';
  @override
  String restoreBridgeMode(String mode, String opts) => 'ok';
  @override
  String bridgeLineChecks() => '[]';
  @override
  List<String> builtinBridges(String transport) => const [];
  @override
  String setAutoMemory(String mem) => 'ok';
  @override
  String setBridgeCache(String cache) => 'ok';
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

const _down = [
  {'url': 'wss://relay.kryfo.app', 'fails': 2, 'benched': true},
  {'url': 'wss://relay2.kryfo.app', 'fails': 1},
];
const _signedIn = '{"on":true,"validated":true,"limited":false,"kind":"wifi"}';

void main() {
  late _Engine eng;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    eng = _Engine();
    useEngineForTest(eng);
  });

  final t0 = DateTime(2026, 11, 14, 12);

  test('the engine\'s word on the clock is read', () {
    expect(BridgeStatus.parse('{"clock_wrong":true}').clockWrong, isTrue);
    expect(BridgeStatus.parse('{}').clockWrong, isFalse);
    expect(
      BridgeStatus.parse('{"clock_wrong":true}'),
      isNot(BridgeStatus.parse('{}')),
    );
    final line = bridgeStatusLine(
      const BridgeStatus(mode: 'auto', phase: 'exhausted', clockWrong: true),
    );
    expect(line.head, l10n.bridgesClockWrong);
    expect(line.detail, l10n.bridgesClockWrongFix);
    expect(line.action, isNull);
    expect(line.offerRelay, isFalse);
    // a decoy says it too: it gives nothing away
    expect(
      bridgeStatusLine(const BridgeStatus(clockWrong: true), decoy: true).head,
      l10n.bridgesClockWrong,
    );
  });

  test('fast: the clock line, never private as the way out', () {
    final app = AppState()..sendModeForTest = 'balanced';
    app.noteOnline(true, now: t0);
    app.netDetailEvent(_signedIn);
    eng.relays = _down;
    app.sampleRelayHealth(now: t0);
    final late = t0.add(const Duration(seconds: 95));
    app.sampleRelayHealth(now: late);
    expect(app.suggestPrivateFallbackAt(late), isTrue);
    app.setBridgeStatusForTest(
      const BridgeStatus(phase: 'not_tor_mode', clockWrong: true),
    );
    expect(app.suggestPrivateFallbackAt(late), isFalse);
    expect(app.homeBridgeCard, 'auto');
    // fixed: the line goes
    app.setBridgeStatusForTest(const BridgeStatus(phase: 'not_tor_mode'));
    expect(app.homeBridgeCard, isNull);
  });

  test('tor alone: the clock line, not the bridges hint', () {
    final app = AppState()..sendModeForTest = 'private';
    app.noteOnline(true, now: t0);
    app.bridgeSetupForTest = const BridgeSetup(choice: BridgeChoice.direct);
    app.setBridgeStatusForTest(
      const BridgeStatus(mode: 'direct', phase: 'trying', clockWrong: true),
    );
    expect(app.suggestBridgesAt(t0.add(const Duration(minutes: 10))), isFalse);
    expect(app.homeBridgeCard, 'auto');
  });

  group('home', () {
    setUp(() async {
      await devWorld();
      lockState.openForTest();
    });

    tearDown(() {
      appState.setBridgeStatusForTest(BridgeStatus.none);
      appState.relayDownSinceForTest = null;
      appState.sendModeForTest = 'private';
    });

    for (final mode in ['balanced', 'private']) {
      testWidgets('$mode: says check the date and time, and nothing of '
          'bridges or the other mode', (t) async {
        t.view.physicalSize = const Size(411, 891);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        final m = t.binding.defaultBinaryMessenger;
        m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
        addTearDown(
          () => m.setMockMethodCallHandler(SystemChannels.platform, null),
        );
        eng.relays = _down;
        appState.sendModeForTest = mode;
        appState.noteOnline(true);
        appState.netDetailEvent(_signedIn);
        appState.relayDownSinceForTest = DateTime.now().subtract(
          const Duration(minutes: 3),
        );
        appState.setBridgeStatusForTest(
          BridgeStatus(
            mode: 'auto',
            phase: mode == 'private' ? 'exhausted' : 'not_tor_mode',
            clockWrong: true,
          ),
        );
        await t.pumpWidget(devApp(devHome()));
        await t.pump(const Duration(seconds: 2));
        expect(find.text(l10n.bridgesClockWrong), findsOneWidget);
        expect(find.text(l10n.bridgesClockWrongFix), findsOneWidget);
        expect(find.text(l10n.homeOursDownTitle), findsNothing);
        expect(find.text(l10n.homeUsePrivate), findsNothing);
        expect(find.text(l10n.homeUseFast), findsNothing);
        expect(find.text(l10n.bridgesTorSeemsBlocked), findsNothing);
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(seconds: 2));
      });
    }
  });
}
