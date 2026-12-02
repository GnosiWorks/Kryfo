// SPDX-License-Identifier: GPL-3.0-or-later
// the connection page. the status line says every state in plain words, a
// decoy hears only connected, connecting or offline. a card picked applies
// at once, with no save, and quick taps reach the engine once. the tor
// project is asked only after a yes, and the one-time sheet only comes on
// a new install. a friend's lines are judged by the engine. 0.5.0's keys
// move over once. right to left, reduced motion and a small phone at a
// large text size hold. the engine is a stand-in

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/bridge_mode.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/l10n/numbers.dart' show whole;
import 'package:kryfo/lock_guard.dart' show lockGuard;
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloEngine,
        appState,
        bridgeWriteTap,
        useEngineForTest,
        AppStateRoute,
        AppStateBridges;
import 'package:kryfo/open_outside.dart';
import 'package:kryfo/screens/bridge_private_hint.dart';
import 'package:kryfo/screens/bridge_share_sheet.dart';
import 'package:kryfo/screens/bridge_sheets.dart';
import 'package:kryfo/screens/bridges_screen.dart';
import 'package:kryfo/theme.dart' show HaloColors;
import 'package:kryfo/widgets/halo_buttons.dart';
import 'package:kryfo/widgets/halo_switch.dart';
import 'package:kryfo/widgets/motion.dart' show BreathDot, kHouseCurve;
import 'package:kryfo/widgets/press_scale.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart' show devApp;

class _Engine implements HaloEngine {
  final calls = <String>[];
  String answer = 'ok';
  String checks = '[]';
  int retries = 0;
  int moat = 0;

  @override
  String setBridgeMode(String mode, String opts) {
    calls.add('$mode $opts');
    return answer;
  }

  // what the boot restore was handed, and its answer
  final restores = <String>[];
  String restoreAnswer = 'ok';
  @override
  String restoreBridgeMode(String mode, String opts) {
    restores.add('$mode $opts');
    return restoreAnswer;
  }

  // what automatic learnt, as handed over; a decoy's engine refuses it
  final memories = <String>[];
  @override
  String setAutoMemory(String json) {
    if (lockState.inDecoy) return '{"error":"decoy"}';
    memories.add(json);
    return 'ok';
  }

  @override
  String setBridgeCache(String json) =>
      lockState.inDecoy ? '{"error":"decoy"}' : 'ok';

  @override
  String bridgeLineChecks() => checks;
  @override
  List<String> builtinBridges(String transport) => [
    'obfs4 192.0.2.1:443 AAAA cert=x iat-mode=0',
  ];
  @override
  void bridgeRetry() => retries++;
  @override
  Future<String> moatSettings(String country, {bool overTor = false}) async {
    moat++;
    return '{"ok":true,"settings":[],"country":"ir","guessed":true}';
  }

  // the route as the relay button moves it
  final modes = <String>[];
  @override
  String setTransportMode(String mode) {
    modes.add(mode);
    return mode;
  }

  @override
  String nostrInit(String relaysCSV) => 'ok';

  @override
  String autoMemory() => memories.isEmpty ? '{}' : memories.last;
  @override
  String bridgeCache() => '{}';
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

const _through = BridgeStatus(
  mode: 'auto',
  phase: 'connected',
  method: 'direct',
  canSend: true,
);

const _another = BridgeStatus(
  mode: 'auto',
  phase: 'trying',
  method: 'snowflake',
  source: 'builtin',
  blocked: true,
  attempt: 2,
  attempts: 3,
  progress: 40,
  snowflake: 'broker',
);

late _Engine _eng;

const _langs = [
  'en',
  'ar',
  'de',
  'es',
  'fa',
  'fr',
  'id',
  'it',
  'pt',
  'ru',
  'tr',
  'uk',
  'vi',
  'zh',
  'zh_Hant',
];

Locale _loc(String lang) {
  final p = lang.split('_');
  return Locale.fromSubtags(
    languageCode: p[0],
    scriptCode: p.length > 1 ? p[1] : null,
  );
}

Future<void> _open(
  WidgetTester t, {
  BridgeSetup setup = const BridgeSetup(),
  BridgeStatus status = _through,
  bool still = false,
  Locale locale = const Locale('en'),
  double scale = 1,
  Size size = const Size(400, 900),
}) async {
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  setL10nLocale(locale);
  appState.bridgeSetupForTest = setup;
  appState.setBridgeStatusForTest(status);
  await t.pumpWidget(
    devApp(const BridgesScreen(), still: still, locale: locale, scale: scale),
  );
  await _in(t);
}

// a frame to start what a tap opened, and a second for it to come in
Future<void> _in(WidgetTester t) async {
  await t.pump();
  await t.pump(const Duration(seconds: 1));
}

Future<void> _done(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 2));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    _eng = _Engine();
    useEngineForTest(_eng);
    appState.sendModeForTest = 'private';
    // a lock read and open: the sheets close under a lock that is up
    lockState.openForTest();
  });

  tearDown(() {
    setL10nLocale(const Locale('en'));
    appState.bridgeSetupForTest = const BridgeSetup();
    appState.setBridgeStatusForTest(BridgeStatus.none);
    if (lockState.inDecoy) lockState.inDecoy = false;
  });

  group('the status line', () {
    BridgeLine line(BridgeStatus s, {bool decoy = false, String c = 'no'}) =>
        bridgeStatusLine(s, decoy: decoy, consent: c);

    test('connected, straight or through a bridge, rests green', () {
      final d = line(_through);
      expect(d.head, l10n.bridgesConnected);
      expect(d.detail, l10n.bridgesStraightToTor);
      expect(d.tone, BridgeTone.green);
      expect(d.moving, isFalse);
      final b = line(
        const BridgeStatus(
          mode: 'auto',
          phase: 'connected',
          method: 'obfs4',
          canSend: true,
        ),
      );
      expect(b.detail, l10n.bridgesThroughABridge);
      // nothing names the transport outside "more"
      expect(b.detail, isNot(contains('obfs4')));
    });

    test('connected and asking for a fresh bridge says so, still green', () {
      final l = line(
        BridgeStatus.parse(
          '{"mode":"auto","phase":"connected","method":"snowflake",'
          '"can_send":true,"refreshing":true}',
        ),
      );
      expect(l.head, l10n.bridgesConnected);
      expect(l.detail, l10n.bridgesAskingForAFreshBridge);
      expect(l.detailKind, 'fresh');
      expect(l.tone, BridgeTone.green);
      expect(l.moving, isFalse);
    });

    test('tor through but nothing sent yet is almost there', () {
      final l = line(
        const BridgeStatus(mode: 'auto', phase: 'connected', method: 'direct'),
      );
      expect(l.head, l10n.bridgesConnectingDots);
      expect(l.detail, l10n.bridgesAlmostThere);
      expect(l.tone, BridgeTone.amber);
    });

    test('no way in yet, as after a wake: connecting, in amber', () {
      for (final phase in ['trying', 'connected']) {
        final l = line(
          BridgeStatus(mode: 'auto', phase: phase, errorCode: 'auto_wait'),
        );
        expect(l.head, l10n.bridgesConnectingDots, reason: phase);
        expect(l.detail, l10n.bridgesFindingAWayIn, reason: phase);
        expect(l.detailKind, 'wait');
        expect(l.tone, BridgeTone.amber);
        expect(l.moving, isTrue);
      }
      // a pass past the usual way says what it tries instead
      final a = line(
        const BridgeStatus(
          mode: 'auto',
          phase: 'trying',
          attempt: 2,
          attempts: 3,
          errorCode: 'auto_wait',
        ),
      );
      expect(a.detailKind, 'another');
      // a picked bridge never says it
      final p = line(
        const BridgeStatus(
          mode: 'own',
          phase: 'trying',
          method: 'obfs4',
          errorCode: 'auto_wait',
        ),
      );
      expect(p.detail, isNot(l10n.bridgesFindingAWayIn));
      // and the engine's json carries it through
      final app = AppState()..bridgeSetupForTest = const BridgeSetup();
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"connected","error_code":"auto_wait"}',
      );
      expect(app.bridgeLine.detailKind, 'wait');
    });

    test('the usual way, with the percent tor knows', () {
      final l = line(
        const BridgeStatus(mode: 'auto', phase: 'trying', progress: 40),
      );
      expect(l.head, l10n.bridgesConnectingDots);
      expect(l.detail, '40%');
      expect(l.progress, 0.4);
      expect(l.moving, isTrue);
    });

    test('the clock shows from the first read, and stays current', () {
      final app = AppState()..bridgeSetupForTest = const BridgeSetup();
      app.takeBridgeStatus('{"mode":"auto","phase":"trying","since_ms":400}');
      app.takeBridgeStatus('{"mode":"auto","phase":"trying","since_ms":5400}');
      expect(app.bridgeLine.clockMs, 5400);
      var told = 0;
      app.addListener(() => told++);
      app.takeBridgeStatus('{"mode":"auto","phase":"trying","since_ms":95000}');
      expect(app.bridgeLine.clockMs, 95000);
      // the seconds alone wake nobody
      expect(told, 0);
    });

    test('no percent yet: the clock moves instead, in the view', () {
      final l = line(
        const BridgeStatus(mode: 'auto', phase: 'trying', sinceMs: 42000),
      );
      expect(l.clockMs, 42000);
      expect(l.detail, isNull);
      expect(l.progress, isNull);
      expect(bridgeClock(42000), '0:42');
      // the seconds alone are no news: nothing rebuilds for them
      expect(
        const BridgeStatus(mode: 'auto', phase: 'trying', sinceMs: 1000),
        const BridgeStatus(mode: 'auto', phase: 'trying', sinceMs: 9000),
      );
    });

    test('blocked: another way, its step, a volunteer and the percent', () {
      final l = line(_another);
      expect(l.head, l10n.bridgesTorSeemsBlocked);
      expect(l.detail, contains(l10n.bridgesTryingAnotherWayOf('2', '3')));
      expect(l.detail, contains(l10n.bridgesFoundAVolunteer));
      expect(l.detail, contains('40%'));
      expect(l.detail, isNot(contains('nowflake')));
      final looking = line(
        const BridgeStatus(
          mode: 'auto',
          phase: 'trying',
          blocked: true,
          attempt: 3,
          attempts: 3,
          snowflake: 'offer',
        ),
      );
      expect(looking.detail, contains(l10n.bridgesLookingForAVolunteer));
    });

    test('a limited network and the tor project being asked', () {
      final lim = line(
        const BridgeStatus(
          mode: 'auto',
          phase: 'trying',
          limited: true,
          attempt: 2,
          attempts: 4,
        ),
      );
      expect(lim.head, l10n.bridgesYourNetworkMayBe);
      final ask = line(
        const BridgeStatus(mode: 'auto', phase: 'asking', blocked: true),
      );
      expect(ask.head, l10n.bridgesTorSeemsBlocked);
      expect(ask.detail, l10n.bridgesAskingTheTorProject);
      final gone = line(
        const BridgeStatus(
          mode: 'auto',
          phase: 'trying',
          blocked: true,
          attempt: 3,
          attempts: 3,
          errorCode: 'moat_unreachable',
        ),
      );
      expect(gone.detail, contains(l10n.bridgesCouldNotReachTheTor));
    });

    test('a bridge picked by hand connects through it', () {
      final l = line(
        const BridgeStatus(mode: 'own', phase: 'trying', method: 'webtunnel'),
      );
      expect(l.head, l10n.bridgesConnectingThroughYourBridge);
      expect(l.detail, isNull);
    });

    test('nothing got through: the bridge way, fast last with its cost', () {
      const s = BridgeStatus(mode: 'auto', phase: 'exhausted');
      expect(line(s).head, l10n.bridgesNothingGotThrough);
      expect(line(s).tone, BridgeTone.rose);
      expect(line(s).offerRelay, isTrue);
      expect(line(s).detail, l10n.bridgesRelayThisNetworkSees);
      // the bridge way first, fast after it
      expect(line(s).action, BridgeAction.getBridge);
      expect(line(s, c: 'yes').action, BridgeAction.tryAgain);
      expect(line(s, c: 'yes').offerRelay, isTrue);
      expect(line(s, c: 'yes').detail, l10n.bridgesRelayThisNetworkSees);
      // a decoy is offered nothing
      expect(line(s, decoy: true).offerRelay, isFalse);
      // still trying: no fast yet
      expect(line(_another).offerRelay, isFalse);
    });

    test('relay or fast mode: no bridge is in use', () {
      const s = BridgeStatus(
        mode: 'auto',
        phase: 'not_tor_mode',
        method: 'snowflake',
        source: 'builtin',
      );
      expect(bridgeMethodWords(s), l10n.bridgesNoneUntilOnion);
      expect(
        bridgeMethodWords(
          const BridgeStatus(mode: 'snowflake', phase: 'not_tor_mode'),
          choice: BridgeChoice.snowflake,
        ),
        l10n.bridgesNoneUntilOnion,
      );
      // on onion the way in use is named
      expect(
        bridgeMethodWords(
          const BridgeStatus(
            mode: 'auto',
            phase: 'connected',
            method: 'snowflake',
            source: 'builtin',
          ),
        ),
        isNot(l10n.bridgesNoneUntilOnion),
      );
    });

    test('a wi-fi that wants a sign-in says so, in amber', () {
      final l = line(const BridgeStatus(mode: 'auto', phase: 'captive'));
      expect(l.head, l10n.bridgesSignInToThisWifi);
      expect(l.tone, BridgeTone.amber);
      expect(l.moving, isFalse);
      expect(
        line(const BridgeStatus(phase: 'captive'), decoy: true).head,
        l10n.bridgesOffline,
      );
    });

    test('a picked bridge that could not start waits, with a retry', () {
      const s = BridgeStatus(
        mode: 'own',
        phase: 'trying',
        method: 'obfs4',
        errorCode: 'pt_failed',
      );
      final l = line(s);
      expect(l.head, l10n.bridgesYourBridgeCouldNot);
      expect(l.tone, BridgeTone.rose);
      expect(l.action, BridgeAction.tryAgain);
      expect(l.moving, isFalse);
      // a decoy hears connecting, nothing more
      expect(line(s, decoy: true).head, l10n.bridgesConnectingDots);
      expect(line(s, decoy: true).action, isNull);
    });

    test('no internet, asleep, a check-in, and not on tor', () {
      expect(
        line(const BridgeStatus(phase: 'no_internet')).head,
        l10n.bridgesNoInternet,
      );
      expect(
        line(const BridgeStatus(phase: 'paused')).head,
        l10n.bridgesAsleepBetweenCheckIns,
      );
      final c = line(const BridgeStatus(phase: 'checkin'));
      expect(c.head, l10n.bridgesCheckingForMessages);
      expect(c.moving, isTrue);
      final n = line(const BridgeStatus(phase: 'not_tor_mode'));
      expect(n.head, l10n.bridgesNotNeededRightNow);
      expect(n.tone, BridgeTone.quiet);
    });

    test('a decoy hears connected, connecting or offline, nothing more', () {
      for (final s in [
        _another,
        const BridgeStatus(mode: 'auto', phase: 'asking', blocked: true),
        const BridgeStatus(
          mode: 'auto',
          phase: 'trying',
          errorCode: 'moat_unreachable',
          attempt: 2,
          attempts: 3,
        ),
        const BridgeStatus(mode: 'auto', phase: 'exhausted'),
      ]) {
        final l = line(s, decoy: true);
        expect(l.head, l10n.bridgesConnectingDots);
        expect(l.detail, isNull);
        expect(l.action, isNull);
      }
      expect(line(_through, decoy: true).head, l10n.bridgesConnected);
      expect(line(_through, decoy: true).detail, isNull);
      expect(
        line(const BridgeStatus(phase: 'no_internet'), decoy: true).head,
        l10n.bridgesOffline,
      );
      // what the engine itself sends a decoy
      expect(
        line(
          const BridgeStatus(mode: 'auto', phase: 'offline'),
          decoy: true,
        ).head,
        l10n.bridgesOffline,
      );
      expect(
        line(
          const BridgeStatus(mode: 'auto', phase: 'trying'),
          decoy: true,
        ).head,
        l10n.bridgesConnectingDots,
      );
    });

    test('arabic and persian, in their own words and digits', () {
      for (final lang in ['ar', 'fa']) {
        setL10nLocale(Locale(lang));
        final l = line(_another);
        expect(l.head, l10n.bridgesTorSeemsBlocked);
        expect(l.head, isNot('Tor seems blocked on this network'));
        expect(l.detail, contains(l10n.bridgesFoundAVolunteer));
      }
      setL10nLocale(const Locale('fa'));
      expect(line(_another).detail, contains('۲'));
      // a middle dot next to their digits reads as a zero: their comma
      for (final lang in ['ar', 'fa']) {
        setL10nLocale(Locale(lang));
        expect(line(_another).detail, isNot(contains('·')));
        expect(line(_another).detail, contains('، '));
      }
      setL10nLocale(const Locale('de'));
      expect(line(_another).detail, contains(' · '));
      setL10nLocale(const Locale('en'));
    });
  });

  group('the cards', () {
    testWidgets('inside a tor vpn automatic says why it goes to a bridge, in '
        'one line', (t) async {
      const inVpn = BridgeStatus(
        mode: 'auto',
        phase: 'trying',
        method: 'obfs4',
        source: 'builtin',
        attempt: 1,
        attempts: 3,
        torVpn: true,
      );
      expect(BridgeStatus.parse('{"tor_vpn":true}').torVpn, isTrue);
      expect(BridgeStatus.parse('{"vpn":true}').torVpn, isFalse);
      await _open(t, status: inVpn);
      final said = find.text(l10n.bridgesTorVpnLine);
      expect(said, findsOneWidget);
      expect(t.widget<Text>(said).style?.color, HaloColors.text);
      await _done(t);
      // not with another way picked, nor with no tor vpn
      await _open(
        t,
        status: inVpn,
        setup: const BridgeSetup(choice: BridgeChoice.direct),
      );
      expect(find.text(l10n.bridgesTorVpnLine), findsNothing);
      await _done(t);
      await _open(t, status: _another);
      expect(find.text(l10n.bridgesTorVpnLine), findsNothing);
      await _done(t);
    });

    testWidgets('a pick shows at once and reaches the engine, no save', (
      t,
    ) async {
      await _open(t);
      expect(find.text(l10n.commonSave), findsNothing);
      await t.tap(find.text(l10n.bridgesDirect));
      await t.pump();
      expect(appState.bridgeChoice, BridgeChoice.direct);
      expect(_eng.calls, isEmpty);
      await _in(t);
      expect(_eng.calls, ['direct {}']);
      await _done(t);
    });

    testWidgets('quick taps bounce tor once', (t) async {
      await _open(t);
      await t.tap(find.text(l10n.bridgesDirect));
      await t.pump(const Duration(milliseconds: 300));
      await t.tap(find.text(l10n.bridgesAutomatic));
      await t.pump(const Duration(milliseconds: 300));
      await t.tap(find.text(l10n.bridgesDirect));
      await t.pump(const Duration(seconds: 2));
      expect(_eng.calls, ['direct {}']);
      await _done(t);
    });

    testWidgets('a friend\'s card with no line asks for one first', (t) async {
      await _open(t);
      await t.tap(find.text(l10n.bridgesPasteABridge));
      await _in(t);
      expect(find.text(l10n.bridgesPasteTheLineThey), findsOneWidget);
      expect(appState.bridgeChoice, BridgeChoice.auto);
      expect(_eng.calls, isEmpty);
      await _done(t);
    });

    testWidgets('nothing got through: the button asks the tor project', (
      t,
    ) async {
      await _open(
        t,
        status: const BridgeStatus(mode: 'auto', phase: 'exhausted'),
      );
      await t.tap(find.text(l10n.bridgesGetABridge));
      await _in(t);
      expect(find.text(l10n.bridgesWhenYouAskFor), findsOneWidget);
      await _done(t);
    });

    testWidgets('nothing got through: fast in one tap, last', (t) async {
      await _open(
        t,
        status: const BridgeStatus(mode: 'auto', phase: 'exhausted'),
      );
      expect(find.text(l10n.bridgesRelayThisNetworkSees), findsOneWidget);
      // the tor project's way first, fast under it
      final relay = t.getRect(find.text(l10n.homeUseFast));
      final ask = t.getRect(find.text(l10n.bridgesGetABridge));
      expect(ask.top, lessThan(relay.top));
      await t.tap(find.text(l10n.homeUseFast));
      // the switch waits on the store, off the fake clock
      for (
        var i = 0;
        i < 50 && find.text(l10n.homeSwitchedToFastRoute).evaluate().isEmpty;
        i++
      ) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await t.pump(const Duration(milliseconds: 50));
      }
      await t.pump();
      expect(_eng.modes, ['balanced']);
      expect(appState.sendMode, 'balanced');
      expect(find.text(l10n.homeSwitchedToFastRoute), findsOneWidget);
      await _done(t);
    });

    // which button is the filled one
    bool filled(WidgetTester t, String label) => find
        .ancestor(
          of: find.text(label),
          matching: find.byType(HaloPrimaryButton),
        )
        .evaluate()
        .isNotEmpty;

    // connect as usual or blocked or watched: the same order and the cost
    for (final (locale, scale, skip) in [
      (const Locale('en'), 1.0, false),
      (const Locale('en'), 1.0, true),
      (const Locale('fa'), 2.0, true),
    ]) {
      testWidgets('the cost said, the bridge way first '
          '(${locale.languageCode}, x$scale, skip $skip)', (t) async {
        await _open(
          t,
          setup: BridgeSetup(skipDirect: skip),
          status: const BridgeStatus(mode: 'auto', phase: 'exhausted'),
          locale: locale,
          scale: scale,
        );
        expect(t.takeException(), isNull);
        expect(find.text(l10n.bridgesRelayThisNetworkSees), findsOneWidget);
        final ask = t.getRect(find.text(l10n.bridgesGetABridge));
        final relay = t.getRect(find.text(l10n.homeUseFast));
        expect(ask.top, lessThan(relay.top));
        expect(filled(t, l10n.bridgesGetABridge), isTrue);
        expect(filled(t, l10n.homeUseFast), isFalse);
        await _done(t);
      });
    }

    testWidgets('a decoy is never offered relay mode', (t) async {
      lockState.inDecoy = true;
      await _open(
        t,
        status: const BridgeStatus(mode: 'auto', phase: 'exhausted'),
      );
      expect(find.text(l10n.homeUseFast), findsNothing);
      await _done(t);
    });
  });

  group('a friend\'s lines', () {
    Future<void> paste(WidgetTester t, String text) async {
      await _open(t);
      await t.tap(find.text(l10n.bridgesPasteABridge));
      await _in(t);
      await t.enterText(find.byType(TextField), text);
      await t.pump();
    }

    testWidgets('the keyboard gets no say in the line', (t) async {
      await paste(t, '');
      final f = t.widget<TextField>(find.byType(TextField));
      expect(f.autocorrect, isFalse);
      expect(f.enableSuggestions, isFalse);
      expect(f.textDirection, TextDirection.ltr);
      await _done(t);
    });

    testWidgets('lines the engine cannot read stay out', (t) async {
      _eng
        ..answer = 'error: lines_bad'
        ..checks = '[{"i":0,"state":"broken","why":"bad port"}]';
      await paste(t, 'obfs4 1.2.3.4:99999 AAAA cert=x');
      await t.tap(find.text(l10n.bridgesUseThisBridge));
      await _in(t);
      expect(_eng.calls.single, startsWith('own '));
      expect(find.text(l10n.bridgesNoneOfTheseAre), findsOneWidget);
      expect(appState.bridgeChoice, BridgeChoice.auto);
      expect(appState.bridge.friendLines, isEmpty);
      await _done(t);
    });

    testWidgets('lines it takes are used at once, a bad one said', (t) async {
      _eng.checks =
          '[{"i":0,"state":"ok"},{"i":1,"state":"broken","why":"bad port"}]';
      await paste(
        t,
        'Bridge obfs4 192.0.2.1:443 AAAA cert=x\nobfs4 192.0.2.2:99999 BB',
      );
      await t.tap(find.text(l10n.bridgesUseTheseBridges(2)));
      await _in(t);
      // the torrc word goes before the engine sees it
      expect(_eng.calls.single, contains('"obfs4 192.0.2.1:443 AAAA cert=x"'));
      expect(find.text(l10n.bridgesPasteTheLineThey), findsNothing);
      expect(appState.bridgeChoice, BridgeChoice.friend);
      expect(splitBridgeLines(appState.bridge.friendLines), hasLength(2));
      expect(find.text(l10n.bridgesKryfoCouldNotRead(1)), findsOneWidget);
      await t.pump(const Duration(seconds: 5));
      await _done(t);
    });

    test('the tor project\'s qr list and torrc lines', () {
      expect(
        bridgeLinesFrom("['obfs4 1.2.3.4:443 A cert=x', 'obfs4 5.6.7.8:80 B']"),
        ['obfs4 1.2.3.4:443 A cert=x', 'obfs4 5.6.7.8:80 B'],
      );
      expect(bridgeLinesFrom('Bridge webtunnel [2001:db8::1]:443 F url=x'), [
        'webtunnel [2001:db8::1]:443 F url=x',
      ]);
      expect(looksLikeBridges('kryfo://add/abc'), isFalse);
      expect(looksLikeBridges('snowflake 192.0.2.3:80 F url=x'), isTrue);
    });

    test('vanilla lines, with or without the bridge word', () {
      const fp = '0123456789ABCDEF0123456789ABCDEF01234567';
      expect(bridgeLinesFrom('Bridge 198.51.100.7:9001 $fp'), [
        '198.51.100.7:9001 $fp',
      ]);
      expect(looksLikeBridges("['198.51.100.7:9001 $fp']"), isTrue);
      expect(looksLikeBridges('[2001:db8::7]:443 $fp'), isTrue);
      expect(bridgeTransport('198.51.100.7:9001 $fp'), 'vanilla');
      expect(bridgeTransport('198.51.100.7 $fp'), isNull);
      expect(bridgeTransport('[198.51.100.7]:443 $fp'), isNull);
      expect(bridgeTransport('example.org:443 $fp'), isNull);
      expect(bridgeTransport('obfs4 198.51.100.7:9001 $fp cert=x'), 'obfs4');
    });
  });

  group('the tor project', () {
    test('the one-time sheet: a new install, tor blocked, never a decoy', () {
      final app = AppState()..bridgeSetupForTest = const BridgeSetup();
      app.takeBridgeStatus('{"mode":"auto","phase":"trying"}');
      expect(app.bridgeAskDue, isFalse);
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","blocked":true,"ask_consent":true}',
      );
      expect(app.bridgeAskDue, isTrue);
      app.bridgeAskTaken();
      expect(app.bridgeAskDue, isFalse);
      // an upgrade said no already
      final up = AppState()
        ..bridgeSetupForTest = const BridgeSetup(consent: 'no');
      up.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","blocked":true,"ask_consent":true}',
      );
      expect(up.bridgeAskDue, isFalse);
      lockState.inDecoy = true;
      final d = AppState()..bridgeSetupForTest = const BridgeSetup();
      d.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","blocked":true,"ask_consent":true}',
      );
      expect(d.bridgeAskDue, isFalse);
    });

    testWidgets('get a bridge: the yes comes before any ask', (t) async {
      await _open(
        t,
        setup: const BridgeSetup(choice: BridgeChoice.direct),
        status: _another,
      );
      final ctx = t.element(find.byType(BridgesScreen));
      showTorBlockedSheet(ctx, asked: true);
      await _in(t);
      expect(find.text(l10n.bridgesTorIsBlockedOnThis), findsOneWidget);
      expect(find.text(l10n.bridgesWhenYouAskFor), findsOneWidget);
      expect(_eng.calls, isEmpty);
      expect(_eng.moat, 0);
      await t.tap(find.text(l10n.bridgesGetABridge));
      await _in(t);
      expect(_eng.calls.single, startsWith('auto '));
      expect(_eng.calls.single, contains('"consent":"yes"'));
      expect(appState.bridgeChoice, BridgeChoice.auto);
      await _done(t);
    });

    testWidgets('closed without a button, the question stands', (t) async {
      await _open(t);
      showTorBlockedSheet(t.element(find.byType(BridgesScreen)), asked: true);
      await _in(t);
      await t.tapAt(const Offset(10, 10));
      await _in(t);
      expect(find.text(l10n.bridgesTorIsBlockedOnThis), findsNothing);
      expect(appState.bridge.consent, 'ask');
      await _done(t);
    });

    testWidgets('shut by the lock, it is asked again after it', (t) async {
      appState.bridgeSetupForTest = const BridgeSetup();
      appState.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","blocked":true,"ask_consent":true}',
      );
      appState.bridgeAskTaken();
      expect(appState.bridgeAskDue, isFalse);
      await _open(t, status: _another);
      showTorBlockedSheet(t.element(find.byType(BridgesScreen)), asked: true);
      await _in(t);
      lockState.openForTest(enabled: true);
      lockState.lock();
      lockGuard.locking();
      await _in(t);
      expect(find.text(l10n.bridgesTorIsBlockedOnThis), findsNothing);
      expect(appState.bridge.consent, 'ask');
      // the lock opens: the question is due again
      lockState.openForTest();
      expect(appState.bridgeAskDue, isTrue);
      appState.bridgeAskTaken();
      await _done(t);
    });

    test('asked in onboarding, dropped once tor gets in', () {
      final app = AppState()..bridgeSetupForTest = const BridgeSetup();
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","blocked":true,"ask_consent":true}',
      );
      expect(app.bridgeAskDue, isTrue);
      // automatic got through on its own while nobody looked
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"connected","method":"snowflake",'
        '"can_send":true,"blocked":true,"ask_consent":true}',
      );
      expect(app.bridgeAskDue, isFalse);
      // a later status without the ask does not bring it back
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","method":"snowflake","blocked":true}',
      );
      expect(app.bridgeAskDue, isFalse);
      // looked at again when it would show: connected by then, no sheet
      final slow = AppState()..bridgeSetupForTest = const BridgeSetup();
      slow.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","blocked":true,"ask_consent":true}',
      );
      slow.setBridgeStatusForTest(_through);
      expect(slow.bridgeAskDue, isFalse);
      slow.setBridgeStatusForTest(_another);
      expect(slow.bridgeAskDue, isTrue);
    });

    test('never over hidden chats', () {
      final app = AppState()..bridgeSetupForTest = const BridgeSetup();
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"trying","blocked":true,"ask_consent":true}',
      );
      expect(app.bridgeAskDue, isTrue);
      lockState.inVault = true;
      addTearDown(() => lockState.inVault = false);
      expect(app.bridgeAskDue, isFalse);
    });

    testWidgets('not now on the one-time sheet is final', (t) async {
      await _open(t);
      showTorBlockedSheet(t.element(find.byType(BridgesScreen)), asked: true);
      await _in(t);
      await t.tap(find.text(l10n.bridgesNotNow));
      await _in(t);
      expect(appState.bridge.consent, 'no');
      expect(_eng.calls, isEmpty);
      await _done(t);
    });

    testWidgets('the switch under more asks first', (t) async {
      await _open(
        t,
        setup: const BridgeSetup(consent: 'no'),
        size: const Size(400, 1600),
      );
      await t.tap(find.text(l10n.bridgesMore));
      await _in(t);
      // plain advice, no country to pick
      expect(find.text(l10n.bridgesPlainAdvice), findsOneWidget);
      await t.ensureVisible(find.text(l10n.bridgesAskTorProject));
      await t.pump();
      await t.tap(find.text(l10n.bridgesAskTorProject));
      await _in(t);
      expect(find.text(l10n.bridgesWhenYouAskFor), findsOneWidget);
      expect(_eng.calls, isEmpty);
      await t.tap(find.text(l10n.commonAllow));
      await _in(t);
      expect(_eng.calls.single, contains('"consent":"yes"'));
      // no country goes to the engine, and the tor project is not asked
      expect(_eng.calls.single, isNot(contains('country')));
      expect(_eng.moat, 0);
      await _done(t);
    });
  });

  group('a decoy', () {
    testWidgets('automatic and the status line, nothing of how', (t) async {
      lockState.inDecoy = true;
      await _open(
        t,
        setup: const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines: 'obfs4 192.0.2.1:443 AAAA cert=x',
        ),
        status: _another,
      );
      expect(find.text(l10n.bridgesAutomatic), findsOneWidget);
      expect(find.text(l10n.bridgesDirect), findsNothing);
      expect(find.text(l10n.bridgesPasteABridge), findsNothing);
      expect(find.text(l10n.bridgesMore), findsNothing);
      expect(find.text(l10n.bridgesConnectingDots), findsOneWidget);
      expect(find.textContaining('192.0.2.1'), findsNothing);
      expect(find.textContaining('of 3'), findsNothing);
      expect(find.textContaining(l10n.bridgesFoundAVolunteer), findsNothing);
      await t.tap(find.text(l10n.bridgesAutomatic));
      await t.pump(const Duration(seconds: 2));
      expect(_eng.calls, isEmpty);
      await _done(t);
    });
  });

  // a start straight into a decoy: tor keeps the person's pick, handed over
  // by the restore, which a decoy does not refuse. a pick would be
  group('a cold start into a decoy', () {
    Future<void> start(Map<String, String> kept) async {
      FlutterSecureStorage.setMockInitialValues({
        'halo.lock.state': '{"q":true}',
        ...kept,
      });
      lockState.inDecoy = true;
      final app = AppState();
      await app.loadBridgesForTest();
      addTearDown(app.dropBridgeHooks);
    }

    test('bridges on stay on', () async {
      await start({
        'bridge_mode': 'own',
        'bridge_lines': 'obfs4 192.0.2.1:443 AAAA cert=x',
      });
      expect(_eng.restores, [
        'own {"lines":["obfs4 192.0.2.1:443 AAAA cert=x"]}',
      ]);
      expect(_eng.calls, isEmpty);
    });

    test('automatic stays automatic, without tor alone if risky', () async {
      await start({
        'bridge_mode': 'auto',
        'bridge_consent': 'ask',
        'bridge_skip_direct': '1',
      });
      expect(_eng.restores.single, startsWith('auto '));
      expect(_eng.restores.single, contains('"skip_direct":true'));
      expect(_eng.calls, isEmpty);
    });

    test('nothing to use is never direct', () async {
      await start({'bridge_mode': 'own', 'bridge_lines': ''});
      expect(_eng.restores.single, startsWith('auto '));
      expect(_eng.restores.single, contains('"skip_direct":true'));
    });

    test('a kept mode the engine refuses is automatic, never direct', () {
      _eng.restoreAnswer = 'error: lines_bad';
      final app = AppState()
        ..bridgeSetupForTest = const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines: 'obfs4 mangled',
        );
      expect(app.restoreBridgeAtBoot(), 'error: lines_bad');
      expect(app.bridgeChoice, BridgeChoice.auto);
      expect(app.bridge.skipDirect, isTrue);
    });

    test('a restore already asked for is no refusal', () {
      for (final r in ['error: restore used', 'error: mode already set']) {
        _eng.restoreAnswer = r;
        final app = AppState()
          ..bridgeSetupForTest = const BridgeSetup(
            choice: BridgeChoice.friend,
            friendLines: 'obfs4 192.0.2.1:443 A cert=x',
          );
        app.restoreBridgeAtBoot();
        expect(app.bridgeChoice, BridgeChoice.friend, reason: r);
        expect(app.bridge.skipDirect, isFalse, reason: r);
      }
    });

    test('a country picked before goes, and none reaches the engine', () async {
      FlutterSecureStorage.setMockInitialValues({
        'bridge_mode': 'auto',
        'bridge_consent': 'yes',
        'bridge_country': 'ir',
      });
      final b = await AppState().readBridgeSetup(firstStart: false);
      const st = FlutterSecureStorage();
      expect(await st.read(key: 'bridge_country'), isNull);
      expect(b.engineMode()!.$2, isNot(contains('country')));
    });

    test('the fallback is kept at once, the yes with it', () async {
      _eng.restoreAnswer = 'error: lines_bad';
      final app = AppState()
        ..bridgeSetupForTest = const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines: 'obfs4 mangled',
          consent: 'yes',
        );
      app.restoreBridgeAtBoot();
      await Future<void>.delayed(const Duration(milliseconds: 10));
      const st = FlutterSecureStorage();
      expect(await st.read(key: 'bridge_mode'), 'auto');
      expect(await st.read(key: 'bridge_skip_direct'), '1');
      expect(await st.read(key: 'bridge_consent'), 'yes');
      expect(await st.read(key: 'bridge_country'), isNull);
    });

    test('what automatic learnt waits for the decoy to close', () async {
      const kept = '{"v":1,"last":{"wifi":{"m":"obfs4","s":"builtin","d":1}}}';
      FlutterSecureStorage.setMockInitialValues({
        'halo.lock.state': '{"q":true}',
        'bridge_mode': 'auto',
        'bridge_auto_mem': kept,
      });
      lockState.inDecoy = true;
      final app = AppState();
      await app.loadBridgesForTest();
      addTearDown(app.dropBridgeHooks);
      expect(app.bridgeMemoryIn, isFalse);
      expect(_eng.memories, isEmpty);
      // something gets through in the decoy: nothing is written back
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"connected","can_send":true}',
      );
      await Future<void>.delayed(Duration.zero);
      const st = FlutterSecureStorage();
      expect(await st.read(key: 'bridge_auto_mem'), kept);
      // the decoy closes: the memory goes in, and what is written back is
      // what was learnt, never an empty start
      FlutterSecureStorage.setMockInitialValues({'bridge_auto_mem': kept});
      lockState.inDecoy = false;
      expect(_eng.memories, [kept]);
      app.takeBridgeStatus('{"mode":"auto","phase":"trying"}');
      app.takeBridgeStatus(
        '{"mode":"auto","phase":"connected","can_send":true}',
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(await st.read(key: 'bridge_auto_mem'), kept);
    });
  });

  group('0.5.0 moves over', () {
    test('each combination, once', () {
      final moat = migrateBridges(
        upgrade: true,
        on: '1',
        lines: 'obfs4 a',
        source: 'moat',
      );
      expect(moat.choice, BridgeChoice.torProject);
      expect(moat.torProjectLines, 'obfs4 a');
      expect(moat.consent, 'no');
      final paste = migrateBridges(
        upgrade: true,
        on: '1',
        lines: 'obfs4 b',
        source: 'paste',
      );
      expect(paste.choice, BridgeChoice.friend);
      expect(paste.friendLines, 'obfs4 b');
      final off = migrateBridges(upgrade: true, on: '0', lines: 'obfs4 c');
      expect(off.choice, BridgeChoice.direct);
      expect(off.offerAuto, isTrue);
      expect(off.consent, 'no');
      expect(off.friendLines, 'obfs4 c');
      final none = migrateBridges(upgrade: true);
      expect(none.choice, BridgeChoice.direct);
      final fresh = migrateBridges(upgrade: false);
      expect(fresh.choice, BridgeChoice.auto);
      expect(fresh.consent, 'ask');
    });

    for (final decoy in [false, true]) {
      test('from the store${decoy ? ', in a decoy' : ''}', () async {
        if (decoy) lockState.inDecoy = true;
        FlutterSecureStorage.setMockInitialValues({
          'bridges_on': '1',
          'bridge_source': 'moat',
          'bridge_lines': 'obfs4 192.0.2.1:443 A cert=x',
        });
        final app = AppState();
        final b = await app.readBridgeSetup(firstStart: false);
        expect(b.choice, BridgeChoice.torProject);
        expect(b.consent, 'no');
        const st = FlutterSecureStorage();
        expect(await st.read(key: 'bridge_mode'), 'moat');
        expect(
          await st.read(key: 'bridge_moat_lines'),
          'obfs4 192.0.2.1:443 A cert=x',
        );
        expect(await st.read(key: 'bridges_on'), isNull);
        expect(await st.read(key: 'bridge_source'), isNull);
        expect(await st.read(key: 'bridge_lines'), isNull);
        expect(app.firstRunAsk, isFalse);
        // the second start reads what was written
        final again = await AppState().readBridgeSetup(firstStart: false);
        expect(again.choice, BridgeChoice.torProject);
      });
    }

    test('a kill at any write keeps the tor project\'s lines', () async {
      const old = {
        'bridges_on': '1',
        'bridge_source': 'moat',
        'bridge_lines': 'obfs4 192.0.2.1:443 A cert=x',
      };
      addTearDown(() => bridgeWriteTap = null);
      for (var n = 0; ; n++) {
        FlutterSecureStorage.setMockInitialValues(Map.of(old));
        var i = 0;
        bridgeWriteTap = (k) {
          if (i++ == n) throw StateError('killed at $k');
        };
        var whole = true;
        try {
          await AppState().readBridgeSetup(firstStart: false);
        } on StateError {
          whole = false;
        }
        bridgeWriteTap = null;
        final b = await AppState().readBridgeSetup(firstStart: false);
        expect(b.choice, BridgeChoice.torProject, reason: 'kill $n');
        expect(b.torProjectLines, old['bridge_lines'], reason: 'kill $n');
        expect(b.friendLines, isEmpty, reason: 'kill $n');
        if (whole) break;
      }
    });

    test('not now comes back once, a week on', () async {
      FlutterSecureStorage.setMockInitialValues({'bridges_on': '0'});
      final app = AppState();
      app.bridgeSetupForTest = await app.readBridgeSetup(firstStart: false);
      expect(app.bridge.offerAuto, isTrue);
      await app.dismissAutoOffer();
      const st = FlutterSecureStorage();
      final v = await st.read(key: 'bridge_offer_auto');
      expect(v, startsWith('again:'));
      expect(
        (await AppState().readBridgeSetup(firstStart: false)).offerAuto,
        isFalse,
      );
      // a week on
      await st.write(key: 'bridge_offer_auto', value: 'again:1');
      final later = AppState();
      later.bridgeSetupForTest = await later.readBridgeSetup(firstStart: false);
      expect(later.bridge.offerAuto, isTrue);
      await later.dismissAutoOffer();
      expect(await st.read(key: 'bridge_offer_auto'), '0');
    });

    test('bridges off stays on tor alone and offers automatic', () async {
      FlutterSecureStorage.setMockInitialValues({'bridges_on': '0'});
      final b = await AppState().readBridgeSetup(firstStart: false);
      expect(b.choice, BridgeChoice.direct);
      expect(b.offerAuto, isTrue);
      expect(b.engineMode(), ('direct', '{}'));
    });

    test('ready only once it is known whether to ask', () async {
      final app = AppState();
      var askedAtReady = false;
      app.addListener(() {});
      await app.markReady();
      askedAtReady = app.ready && app.firstRunAsk;
      expect(askedAtReady, isTrue);
    });

    test(
      'a new install started with no window is asked when in front',
      () async {
        final b = TestWidgetsFlutterBinding.instance;
        b.handleAppLifecycleStateChanged(AppLifecycleState.paused);
        addTearDown(
          () => b.handleAppLifecycleStateChanged(AppLifecycleState.resumed),
        );
        final app = AppState();
        await app.readBridgeSetup(firstStart: true);
        expect(app.firstRunAsk, isTrue);
        const st = FlutterSecureStorage();
        expect(await st.read(key: 'bridge_mode'), isNull);
        // onboarding done meanwhile: still a new install, never an upgrade
        final next = AppState()..onboardingComplete = true;
        expect(await next.firstRunWanted(), isTrue);
        final n = await next.readBridgeSetup(firstStart: false);
        expect(n.choice, BridgeChoice.auto);
        expect(n.offerAuto, isFalse);
        expect(next.firstRunAsk, isTrue);
        await next.pickFirstRun(risky: false);
        expect(await st.read(key: 'bridge_fresh'), isNull);
        expect(await AppState().firstRunWanted(), isFalse);
      },
    );

    test('a new install starts on automatic and is asked first', () async {
      final app = AppState();
      expect(await app.firstRunWanted(), isTrue);
      final b = await app.readBridgeSetup(firstStart: true);
      expect(b.choice, BridgeChoice.auto);
      expect(b.consent, 'ask');
      expect(app.firstRunAsk, isTrue);
      // nothing kept before the answer: a kill on the question asks again
      const st = FlutterSecureStorage();
      expect(await st.read(key: 'bridge_mode'), isNull);
      expect(await AppState().firstRunWanted(), isTrue);
      await app.pickFirstRun(risky: true);
      expect(await st.read(key: 'bridge_mode'), 'auto');
      expect(await AppState().firstRunWanted(), isFalse);
      expect(app.firstRunAsk, isFalse);
      expect(app.bridge.engineMode()!.$2, contains('"skip_direct":true'));
    });

    test('each choice, as the engine hears it', () {
      const lines =
          'obfs4 192.0.2.1:443 A cert=x\nwebtunnel [2001:db8::1]:443 B';
      expect(
        const BridgeSetup(consent: 'yes', friendLines: lines).engineMode()!.$2,
        allOf(isNot(contains('country')), contains('"webtunnel"')),
      );
      expect(
        const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines: lines,
        ).engineMode()!.$1,
        'own',
      );
      expect(
        const BridgeSetup(choice: BridgeChoice.friend).engineMode(),
        isNull,
      );
      expect(const BridgeSetup(choice: BridgeChoice.snowflake).engineMode(), (
        'snowflake',
        '{}',
      ));
      expect(
        const BridgeSetup(
          choice: BridgeChoice.builtin,
        ).engineMode(builtin: ['obfs4 x'])!.$1,
        'moat',
      );
    });
  });

  group('the page', () {
    testWidgets('a way picked under more says so under the cards', (t) async {
      await _open(
        t,
        setup: const BridgeSetup(choice: BridgeChoice.builtin),
        status: const BridgeStatus(
          mode: 'moat',
          phase: 'connected',
          method: 'obfs4',
          source: 'moat',
          canSend: true,
        ),
        size: const Size(400, 1600),
      );
      expect(find.text(l10n.bridgesUsingBuiltIn), findsOneWidget);
      await t.tap(find.text(l10n.bridgesMore));
      await _in(t);
      // named by the pick, not by how the engine was handed it
      expect(find.textContaining(l10n.bridgesBuiltIn), findsWidgets);
      // the advice names the tor project as a way to a bridge; no line
      // names it as where this one came from
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Text &&
              (w.data ?? '').contains(l10n.bridgesFromTheTorProjectLower) &&
              w.data != l10n.bridgesPlainAdvice &&
              w.data != l10n.bridgesPasteOrScanALineShown,
        ),
        findsNothing,
      );
      await _done(t);
    });

    testWidgets('the undo goes after 5 s', (t) async {
      await _open(
        t,
        setup: const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines:
              'obfs4 192.0.2.1:443 A cert=x\nobfs4 192.0.2.2:443 B cert=y',
        ),
        size: const Size(400, 1600),
      );
      await t.tap(find.text(l10n.bridgesMore));
      await _in(t);
      final x = find.byTooltip(l10n.bridgesRemoveBridgeN('2'));
      await t.ensureVisible(x);
      await t.tap(x);
      await _in(t);
      expect(find.text(l10n.bridgesUndo), findsOneWidget);
      for (var i = 0; i < 10; i++) {
        await t.pump(const Duration(seconds: 1));
      }
      await t.pumpAndSettle();
      expect(find.text(l10n.bridgesUndo), findsNothing);
      await _done(t);
    });

    testWidgets('a saved line shares as a code, said to keep private', (
      t,
    ) async {
      final copied = <String>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('halo/platform'),
        (c) async {
          if (c.method == 'copySensitive') {
            copied.add((c.arguments as Map)['text'] as String);
          }
          return true;
        },
      );
      addTearDown(
        () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          const MethodChannel('halo/platform'),
          null,
        ),
      );
      const line = 'obfs4 192.0.2.2:443 B cert=y';
      await _open(
        t,
        setup: const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines: 'obfs4 192.0.2.1:443 A cert=x\n$line',
        ),
        size: const Size(400, 1600),
      );
      await t.tap(find.text(l10n.bridgesMore));
      await _in(t);
      final share = find.byTooltip(l10n.bridgesShareBridgeN('2'));
      await t.ensureVisible(share);
      await t.tap(share);
      await _in(t);
      expect(find.text(l10n.bridgesShareThisBridge), findsOneWidget);
      expect(find.text(l10n.bridgesShareItPrivately), findsOneWidget);
      expect(find.byType(QrImageView), findsOneWidget);
      // the code carries the one line picked, not the others
      expect(
        t.widget<BridgeShareSheet>(find.byType(BridgeShareSheet)).line,
        line,
      );
      await t.tap(find.text(l10n.bridgesCopyBridge));
      await _in(t);
      expect(copied, [line]);
      expect(find.text(l10n.bridgesBridgeCopied), findsOneWidget);
      // the toast and the tick go by themselves, the copy after a minute
      for (var i = 0; i < 62; i++) {
        await t.pump(const Duration(seconds: 1));
      }
      await _done(t);
    });

    testWidgets('a decoy never opens the share sheet', (t) async {
      lockState.inDecoy = true;
      addTearDown(() => lockState.inDecoy = false);
      await t.pumpWidget(
        devApp(
          Builder(
            builder: (c) => TextButton(
              onPressed: () => showBridgeShareSheet(c, 'obfs4 192.0.2.1:443'),
              child: const Text('go'),
            ),
          ),
        ),
      );
      await t.tap(find.text('go'));
      await _in(t);
      expect(find.byType(BridgeShareSheet), findsNothing);
      await _done(t);
    });

    test(
      'an undo after a change is refused; one not in use stays put',
      () async {
        final app = AppState()
          ..bridgeSetupForTest = const BridgeSetup(
            choice: BridgeChoice.friend,
            friendLines: 'obfs4 192.0.2.1:443 A cert=x',
            torProjectLines:
                'obfs4 192.0.2.5:443 C cert=z\nobfs4 192.0.2.6:443 D cert=w',
          );
        // a tor project line, not the one in use: tor never bounces for it
        final c = (await app.removeBridgeLine(BridgeChoice.torProject, 0))!;
        _eng.calls.clear();
        expect(await app.putBridgeSetupBack(c.$1, c.$2), isTrue);
        expect(splitBridgeLines(app.bridge.torProjectLines), hasLength(2));
        expect(_eng.calls, isEmpty);
        // removed, then something else changed: the undo is refused
        final d = (await app.removeBridgeLine(BridgeChoice.torProject, 0))!;
        await app.setBridgeConsent(true);
        expect(await app.putBridgeSetupBack(d.$1, d.$2), isFalse);
        expect(splitBridgeLines(app.bridge.torProjectLines), hasLength(1));
      },
    );

    testWidgets('a removed line comes back with the undo', (t) async {
      await _open(
        t,
        setup: const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines:
              'obfs4 192.0.2.1:443 A cert=x\nobfs4 192.0.2.2:443 B cert=y',
        ),
        size: const Size(400, 1600),
      );
      await t.tap(find.text(l10n.bridgesMore));
      await _in(t);
      final x = find.byTooltip(l10n.bridgesRemoveBridgeN('2'));
      await t.ensureVisible(x);
      await t.tap(x);
      await _in(t);
      expect(splitBridgeLines(appState.bridge.friendLines), hasLength(1));
      await t.tap(find.text(l10n.bridgesUndo));
      await _in(t);
      expect(splitBridgeLines(appState.bridge.friendLines), hasLength(2));
      await _done(t);
    });

    testWidgets('a pasted line used leaves the clipboard', (t) async {
      String? clip = 'obfs4 192.0.2.1:443 AAAA cert=x';
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (c) async {
          if (c.method == 'Clipboard.getData') return {'text': clip};
          if (c.method == 'Clipboard.setData') {
            clip = (c.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      await _open(t);
      await t.tap(find.text(l10n.bridgesPasteABridge));
      await _in(t);
      await t.tap(find.text(l10n.bridgesPasteFromClipboard));
      await _in(t);
      await t.tap(find.text(l10n.bridgesUseThisBridge));
      await _in(t);
      expect(appState.bridgeChoice, BridgeChoice.friend);
      expect(clip, '');
      await _done(t);
    });

    // tor is not in use: nothing on the page may say it is connected
    testWidgets('relay or fast mode: no card says connected', (t) async {
      for (final mode in ['balanced', 'fast']) {
        appState.sendModeForTest = mode;
        await _open(
          t,
          status: const BridgeStatus(mode: 'auto', phase: 'not_tor_mode'),
        );
        expect(find.text(l10n.bridgesNotNeededRightNow), findsOneWidget);
        expect(find.text(l10n.bridgesConnected), findsNothing);
        expect(find.text(l10n.bridgesConnecting), findsNothing);
        await _done(t);
      }
    });

    // what tor keeps for onion is not in use in relay or fast mode
    testWidgets('relay or fast mode: more says no bridge is in use', (t) async {
      for (final mode in ['balanced', 'fast']) {
        appState.sendModeForTest = mode;
        await _open(
          t,
          status: const BridgeStatus(
            mode: 'auto',
            phase: 'not_tor_mode',
            method: 'snowflake',
            source: 'builtin',
          ),
        );
        await t.tap(find.text(l10n.bridgesMore));
        await _in(t);
        expect(find.text(l10n.bridgesNoneUntilOnion), findsOneWidget);
        expect(find.textContaining('snowflake'), findsNothing);
        await _done(t);
      }
    });

    testWidgets('a wi-fi sign-in: its tag and the way to the wi-fi page', (
      t,
    ) async {
      final opened = <String>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('halo/platform'),
        (c) async {
          opened.add(c.method);
          return true;
        },
      );
      addTearDown(
        () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          const MethodChannel('halo/platform'),
          null,
        ),
      );
      await _open(
        t,
        status: const BridgeStatus(mode: 'auto', phase: 'captive'),
      );
      expect(find.text(l10n.bridgesWaitingForWifiSignIn), findsOneWidget);
      expect(find.text(l10n.bridgesConnecting), findsNothing);
      await t.tap(find.text(l10n.bridgesOpenWifiSettings));
      await _in(t);
      expect(opened, ['openWifiSettings']);
      await _done(t);
      // a decoy: offline, nothing to tap
      lockState.inDecoy = true;
      await _open(
        t,
        status: const BridgeStatus(mode: 'auto', phase: 'offline'),
      );
      expect(find.text(l10n.bridgesOffline), findsOneWidget);
      expect(find.text(l10n.bridgesOpenWifiSettings), findsNothing);
      expect(find.text(l10n.bridgesWaitingForWifiSignIn), findsNothing);
      await _done(t);
    });

    test('a wi-fi sign-in shows on home, whatever the way, onion only', () {
      final app = AppState()..sendModeForTest = 'private';
      const portal = BridgeStatus(
        mode: 'auto',
        phase: 'captive',
        errorCode: 'limited',
      );
      for (final choice in BridgeChoice.values) {
        app.bridgeSetupForTest = BridgeSetup(choice: choice);
        app.setBridgeStatusForTest(portal);
        expect(app.homeBridgeCard, 'auto', reason: '$choice');
        expect(app.bridgeLine.head, l10n.bridgesSignInToThisWifi);
        expect(app.bridgeLine.action, BridgeAction.openWifi);
      }
      app.sendModeForTest = 'balanced';
      expect(app.homeBridgeCard, isNull);
    });

    test('one bridge card on home at a time, in every combination', () {
      final app = AppState()..sendModeForTest = 'private';
      for (final choice in BridgeChoice.values) {
        for (final offer in [false, true]) {
          for (final struggling in [false, true]) {
            for (final vault in [false, true]) {
              app.bridgeSetupForTest = BridgeSetup(
                choice: choice,
                friendLines: 'obfs4 192.0.2.1:443 A cert=x',
                offerAuto: offer,
              );
              app.setBridgeStatusForTest(
                struggling
                    ? const BridgeStatus(mode: 'auto', phase: 'exhausted')
                    : BridgeStatus.none,
              );
              lockState.inVault = vault;
              final shown = [
                for (final c in ['auto', 'offer', 'stuck', 'hint'])
                  if (app.homeBridgeCard == c) c,
              ];
              expect(shown.length, lessThanOrEqualTo(1));
              if (vault) expect(app.homeBridgeCard, isNull);
              if (offer && choice != BridgeChoice.auto && !vault) {
                expect(app.homeBridgeCard, isNotNull);
              }
            }
          }
        }
      }
      lockState.inVault = false;
    });

    testWidgets('the live region holds the head alone, read once', (t) async {
      final h = t.ensureSemantics();
      await _open(
        t,
        status: const BridgeStatus(
          mode: 'auto',
          phase: 'trying',
          sinceMs: 5000,
        ),
      );
      final head = appState.bridgeLine.head;
      final n = t.getSemantics(find.bySemanticsLabel(head));
      expect(n.flagsCollection.isLiveRegion, isTrue);
      expect(n.label, head);
      await t.pump(const Duration(seconds: 2));
      expect(t.getSemantics(find.bySemanticsLabel(head)).label, head);
      appState.setBridgeStatusForTest(_through);
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      expect(find.bySemanticsLabel(head), findsNothing);
      expect(find.bySemanticsLabel(l10n.bridgesConnected), findsOneWidget);
      await _done(t);
      h.dispose();
    });

    testWidgets('the hint reads from the right in arabic', (t) async {
      await _open(t, locale: const Locale('ar'));
      await t.tap(find.text(l10n.bridgesPasteABridge));
      await _in(t);
      final tf = t.widget<TextField>(find.byType(TextField));
      expect(tf.decoration!.hintTextDirection, TextDirection.rtl);
      final hint = t.getRect(find.text(l10n.bridgesPasteABridgeLine));
      final field = t.getRect(find.byType(TextField));
      expect(field.right - hint.right, lessThan(40));
      await _done(t);
    });

    testWidgets('the new words, every language, 360x640 at 1.5', (t) async {
      final errs = <String>[];
      final was = FlutterError.onError;
      FlutterError.onError = (d) => errs.add(
        '${d.exceptionAsString().split('\n').first} '
        '${RegExp(r'The relevant error-causing widget was:\s*\n\s*.*\n\s*(.*)').firstMatch(d.toString())?.group(1)}',
      );
      try {
        for (final lang in _langs) {
          final where = '[$lang]';
          Future<void> at({
            BridgeSetup setup = const BridgeSetup(),
            BridgeStatus status = _through,
            double h = 640,
          }) => _open(
            t,
            locale: _loc(lang),
            scale: 1.5,
            size: Size(360, h),
            setup: setup,
            status: status,
          );
          // the using line and the captive line with its button
          await at(
            setup: const BridgeSetup(
              choice: BridgeChoice.torProject,
              torProjectLines: 'obfs4 192.0.2.1:443 A cert=x',
            ),
            status: const BridgeStatus(mode: 'moat', phase: 'captive'),
          );
          await _done(t);
          // nothing got through, both ways out
          for (final c in ['no', 'yes']) {
            await at(
              setup: BridgeSetup(consent: c),
              status: const BridgeStatus(mode: 'auto', phase: 'exhausted'),
            );
            await _done(t);
          }
          // the one-time sheet and the friend sheet
          await at();
          showTorBlockedSheet(
            t.element(find.byType(BridgesScreen)),
            asked: true,
          );
          await _in(t);
          await _done(t);
          await at();
          await t.tap(find.text(l10n.bridgesPasteABridge));
          await _in(t);
          await _done(t);
          // a removed line and its undo
          await at(
            h: 4000,
            setup: const BridgeSetup(
              choice: BridgeChoice.friend,
              consent: 'yes',
              friendLines:
                  'obfs4 192.0.2.1:443 A cert=x\nobfs4 192.0.2.2:443 B cert=y',
            ),
          );
          await t.tap(find.text(l10n.bridgesMore));
          await _in(t);
          final x = find.byTooltip(l10n.bridgesRemoveBridgeN(whole(2)));
          if (x.evaluate().isEmpty) {
            errs.add('$where no remove 2 tooltip');
          } else {
            await t.tap(x);
            await _in(t);
            if (find.text(l10n.bridgesUndo).evaluate().isEmpty) {
              errs.add('$where no undo');
            }
          }
          await _done(t);
        }
      } finally {
        FlutterError.onError = was;
      }
      expect(errs, isEmpty, reason: errs.toSet().join('\n'));
    });

    test('a pick still waiting goes before the lock', () async {
      final app = AppState()..bridgeSetupForTest = const BridgeSetup();
      FlutterSecureStorage.setMockInitialValues({'bridge_mode': 'auto'});
      await app.loadBridgesForTest();
      addTearDown(app.dropBridgeHooks);
      _eng.calls.clear();
      await app.chooseBridge(BridgeChoice.direct);
      expect(_eng.calls, isEmpty);
      lockState.openForTest(enabled: true);
      lockState.lock();
      addTearDown(lockState.openForTest);
      expect(_eng.calls, ['direct {}']);
    });

    testWidgets('the dot rests after a few pulses, the clock goes on', (
      t,
    ) async {
      await _open(
        t,
        status: const BridgeStatus(
          mode: 'auto',
          phase: 'trying',
          sinceMs: 5000,
        ),
      );
      for (var i = 0; i < 12; i++) {
        await t.pump(const Duration(seconds: 1));
      }
      expect(t.hasRunningAnimations, isFalse);
      expect(find.textContaining('0:1'), findsOneWidget);
      await _done(t);
    });

    testWidgets('right to left: the mark leads from the right', (t) async {
      await _open(t, locale: const Locale('ar'));
      final title = find.text(l10n.bridgesDirect);
      final card = find.ancestor(of: title, matching: find.byType(PressScale));
      final mark = find.descendant(
        of: card.first,
        matching: find.byWidgetPredicate(
          (w) => w is AnimatedScale && w.curve == kHouseCurve,
        ),
      );
      expect(t.getCenter(mark).dx, greaterThan(t.getCenter(title).dx));
      await _done(t);
    });

    testWidgets('reduced motion: nothing moves while tor tries', (t) async {
      await _open(t, status: _another, still: true);
      await t.pump(const Duration(milliseconds: 100));
      expect(find.byType(BreathDot), findsOneWidget);
      expect(t.hasRunningAnimations, isFalse);
      await t.tap(find.text(l10n.bridgesMore));
      await t.pump();
      expect(t.hasRunningAnimations, isFalse);
      await _done(t);
    });

    testWidgets('360 by 640 at a large text size, every language here', (
      t,
    ) async {
      final errs = <String>[];
      final was = FlutterError.onError;
      FlutterError.onError = (d) => errs.add(
        '${d.exceptionAsString().split('\n').first} '
        '${RegExp(r'The relevant error-causing widget was:\s*\n\s*.*\n\s*(.*)').firstMatch(d.toString())?.group(1)}',
      );
      try {
        for (final lang in [
          'en',
          'ar',
          'de',
          'es',
          'fa',
          'fr',
          'id',
          'it',
          'pt',
          'ru',
          'tr',
          'uk',
          'vi',
          'zh',
          'zh_Hant',
        ]) {
          // the phone's own height, and one tall enough to build it all
          for (final h in [640.0, 4000.0]) {
            final p = lang.split('_');
            await _open(
              t,
              locale: Locale.fromSubtags(
                languageCode: p[0],
                scriptCode: p.length > 1 ? p[1] : null,
              ),
              scale: 1.5,
              size: Size(360, h),
              setup: const BridgeSetup(
                choice: BridgeChoice.friend,
                friendLines: 'obfs4 192.0.2.1:443 A cert=x',
                torProjectLines: 'webtunnel [2001:db8::1]:443 B url=x',
                consent: 'yes',
                offerAuto: true,
              ),
              status: const BridgeStatus(mode: 'auto', phase: 'exhausted'),
            );
            if (h > 1000) {
              await t.tap(find.text(l10n.bridgesMore));
              await _in(t);
              expect(find.text(l10n.bridgesSavedLines), findsOneWidget);
              // the small buttons stay a finger high
              final edit = find.ancestor(
                of: find.text(l10n.commonEdit),
                matching: find.byType(PressScale),
              );
              expect(t.getSize(edit.first).height, greaterThanOrEqualTo(48));
            }
            await _done(t);
          }
        }
      } finally {
        FlutterError.onError = was;
      }
      expect(errs, isEmpty, reason: errs.toSet().join('\n'));
    });
  });

  group('vanilla', () {
    testWidgets('a kept vanilla line shows its kind and address', (t) async {
      await _open(
        t,
        size: const Size(400, 1400),
        setup: const BridgeSetup(
          choice: BridgeChoice.friend,
          friendLines:
              '198.51.100.7:9001 0123456789ABCDEF0123456789ABCDEF01234567',
        ),
      );
      await t.tap(find.text(l10n.bridgesMore));
      await _in(t);
      expect(find.text('vanilla  198.51.100.7:9001'), findsOneWidget);
      expect(find.textContaining('0123456789ABCDEF'), findsNothing);
      await _done(t);
    });
  });

  // keeps the haptics channel quiet
  group('my network is watched', () {
    final sw = find.byKey(const ValueKey('watchedSwitch'));

    // what the store holds once the writes are through
    Future<BridgeSetup> kept(WidgetTester t) async {
      late BridgeSetup b;
      await t.runAsync(() async {
        final app = AppState();
        await app.loadBridgesForTest();
        app.dropBridgeHooks();
        b = app.bridge;
      });
      return b;
    }

    testWidgets('on: automatic goes again without the direct step', (t) async {
      await _open(t);
      expect(sw, findsOneWidget);
      expect(find.text(l10n.bridgesWatchedTitle), findsOneWidget);
      expect(find.text(l10n.bridgesWatchedLine), findsOneWidget);
      await t.tap(sw);
      await t.runAsync(() => Future<void>.delayed(Duration.zero));
      await _in(t);
      expect(appState.networkWatched, isTrue);
      expect(_eng.calls, hasLength(1));
      expect(_eng.calls.single, startsWith('auto '));
      expect(_eng.calls.single, contains('"skip_direct":true'));
      expect((await kept(t)).skipDirect, isTrue);
      // off: back to the usual way, the direct step first
      await t.tap(sw);
      await t.runAsync(() => Future<void>.delayed(Duration.zero));
      await _in(t);
      expect(appState.networkWatched, isFalse);
      expect(_eng.calls, hasLength(2));
      expect(_eng.calls.last, startsWith('auto '));
      expect(_eng.calls.last, isNot(contains('skip_direct')));
      expect((await kept(t)).skipDirect, isFalse);
      await _done(t);
    });

    testWidgets('kept before the engine hears of it', (t) async {
      // how many engine calls had gone when the store took the new answer
      int? callsAtWrite;
      bridgeWriteTap = (k) {
        if (k == 'bridge_skip_direct') callsAtWrite ??= _eng.calls.length;
      };
      addTearDown(() => bridgeWriteTap = null);
      await t.runAsync(() => appState.setNetworkWatched(true));
      expect(callsAtWrite, 0);
      expect(_eng.calls, hasLength(1));
      await t.runAsync(() => appState.setNetworkWatched(false));
    });

    testWidgets('kept across a restart, and handed over at boot', (t) async {
      await t.runAsync(() => appState.setNetworkWatched(true));
      final b = await kept(t);
      expect(b.skipDirect, isTrue);
      expect(b.engineMode()!.$2, contains('"skip_direct":true'));
      await t.runAsync(() => appState.setNetworkWatched(false));
      expect((await kept(t)).skipDirect, isFalse);
    });

    testWidgets('another pick keeps it for later, the engine untouched', (
      t,
    ) async {
      await _open(t, setup: const BridgeSetup(choice: BridgeChoice.snowflake));
      await t.tap(sw);
      await t.runAsync(() => Future<void>.delayed(Duration.zero));
      await _in(t);
      expect(appState.networkWatched, isTrue);
      expect(_eng.calls, isEmpty);
      expect((await kept(t)).skipDirect, isTrue);
      await _done(t);
    });

    testWidgets('on with direct picked: automatic takes its place, said', (
      t,
    ) async {
      await _open(t, setup: const BridgeSetup(choice: BridgeChoice.direct));
      expect(find.byKey(const ValueKey('directSeen')), findsNothing);
      await t.tap(sw);
      await t.runAsync(() => Future<void>.delayed(Duration.zero));
      await _in(t);
      expect(appState.networkWatched, isTrue);
      expect(appState.bridgeChoice, BridgeChoice.auto);
      expect(find.text(l10n.bridgesWatchedNowAuto), findsOneWidget);
      expect(_eng.calls, hasLength(1));
      expect(_eng.calls.single, startsWith('auto '));
      expect(_eng.calls.single, contains('"skip_direct":true'));
      final b = await kept(t);
      expect(b.choice, BridgeChoice.auto);
      expect(b.skipDirect, isTrue);
      await _done(t);
    });

    testWidgets('direct picked by hand turns it off, its cost said first', (
      t,
    ) async {
      await _open(t, setup: const BridgeSetup(skipDirect: true));
      final seen = find.byKey(const ValueKey('directSeen'));
      expect(seen, findsOneWidget);
      expect(find.text(l10n.bridgesWatchedDirectCost), findsOneWidget);
      await t.tap(find.text(l10n.bridgesDirect));
      await t.runAsync(() => Future<void>.delayed(Duration.zero));
      await t.pump(const Duration(seconds: 2));
      expect(appState.bridgeChoice, BridgeChoice.direct);
      expect(appState.networkWatched, isFalse);
      expect(
        t
            .widget<HaloSwitch>(
              find.descendant(of: sw, matching: find.byType(HaloSwitch)),
            )
            .value,
        isFalse,
      );
      expect(seen, findsNothing);
      expect(_eng.calls, ['direct {}']);
      final b = await kept(t);
      expect(b.choice, BridgeChoice.direct);
      expect(b.skipDirect, isFalse);
      await _done(t);
    });

    testWidgets('a decoy has no switch and changes nothing', (t) async {
      lockState.inDecoy = true;
      await _open(t);
      expect(sw, findsNothing);
      await appState.setNetworkWatched(true);
      expect(appState.networkWatched, isFalse);
      expect(_eng.calls, isEmpty);
      await _done(t);
    });

    testWidgets('right to left: the switch on the left', (t) async {
      await _open(t, locale: const Locale('ar'));
      final row = t.getRect(sw);
      final title = t.getRect(find.text(l10n.bridgesWatchedTitle));
      expect(row.right - title.right, lessThan(30));
      expect(title.left - row.left, greaterThan(40));
      await _done(t);
    });

    for (final light in [false, true]) {
      testWidgets('every language, 360x640 at 1.5, '
          '${light ? 'light' : 'dark'}', (t) async {
        HaloColors.setLight(light);
        addTearDown(() => HaloColors.setLight(false));
        final errs = <String>[];
        final was = FlutterError.onError;
        FlutterError.onError = (d) => errs.add(
          '${d.exceptionAsString().split('\n').first} '
          '${RegExp(r'The relevant error-causing widget was:\s*\n\s*.*\n\s*(.*)').firstMatch(d.toString())?.group(1)}',
        );
        try {
          for (final lang in [..._langs, 'hi', 'pl']) {
            await _open(
              t,
              setup: const BridgeSetup(skipDirect: true),
              locale: _loc(lang),
              scale: 1.5,
              size: const Size(360, 640),
            );
            await t.scrollUntilVisible(
              sw,
              200,
              scrollable: find.byType(Scrollable).first,
            );
            if (sw.evaluate().isEmpty) errs.add('[$lang] no switch');
            await _done(t);
          }
        } finally {
          FlutterError.onError = was;
        }
        expect(errs, isEmpty, reason: errs.toSet().join('\n'));
      });
    }
  });

  group('a private bridge, once automatic failed', () {
    const failed = BridgeStatus(mode: 'auto', phase: 'exhausted');
    final hint = find.byKey(const ValueKey('privateBridgeHint'));

    Future<void> sheet(
      WidgetTester t, {
      BridgeStatus status = failed,
      Locale locale = const Locale('en'),
      double scale = 1,
      Size size = const Size(400, 900),
      bool still = false,
    }) async {
      await _open(
        t,
        status: status,
        locale: locale,
        scale: scale,
        size: size,
        still: still,
      );
      final card = find.text(l10n.bridgesPasteABridge);
      await t.scrollUntilVisible(
        card,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.ensureVisible(card);
      await t.pump(const Duration(milliseconds: 300));
      await t.tap(card);
      await _in(t);
    }

    testWidgets('over the paste box after automatic failed', (t) async {
      await sheet(t);
      expect(hint, findsOneWidget);
      expect(find.text(l10n.bridgesPrivateHint), findsOneWidget);
      for (final v in [kGetBridgesBot, kBridgesSite, kBridgesMail]) {
        expect(find.text(v), findsOneWidget);
      }
      expect(find.text(l10n.bridgesPrivateEmailFrom), findsOneWidget);
      expect(
        t.getRect(hint).bottom,
        lessThanOrEqualTo(t.getRect(find.byType(TextField)).top),
      );
      await _done(t);
    });

    testWidgets('never while connected, trying, or before automatic', (
      t,
    ) async {
      for (final s in [
        _through,
        _another,
        BridgeStatus.none,
        // another way picked: not automatic's failure
        const BridgeStatus(mode: 'own', phase: 'exhausted'),
        const BridgeStatus(mode: 'auto', phase: 'exhausted', canSend: true),
      ]) {
        await sheet(t, status: s);
        expect(hint, findsNothing, reason: '$s');
        expect(find.text(l10n.bridgesPrivateHint), findsNothing);
        await _done(t);
      }
    });

    testWidgets('goes once tor connects, comes back if it fails again', (
      t,
    ) async {
      await sheet(t);
      expect(hint, findsOneWidget);
      appState.setBridgeStatusForTest(_through);
      await _in(t);
      expect(hint, findsNothing);
      appState.setBridgeStatusForTest(failed);
      await _in(t);
      expect(hint, findsOneWidget);
      await _done(t);
    });

    testWidgets('a page that needs tor opens it with the hint', (t) async {
      for (final decoy in [false, true]) {
        lockState.inDecoy = decoy;
        appState.setBridgeStatusForTest(BridgeStatus.none);
        await t.pumpWidget(
          devApp(
            Builder(
              builder: (c) => Center(
                child: GestureDetector(
                  onTap: () => showFriendLinesSheet(c, hint: true),
                  child: const Text('handles'),
                ),
              ),
            ),
          ),
        );
        await t.tap(find.text('handles'));
        await _in(t);
        // automatic never failed: shown all the same, never to a decoy
        expect(hint, decoy ? findsNothing : findsOneWidget);
        await _done(t);
      }
    });

    testWidgets('a decoy never sees it', (t) async {
      lockState.inDecoy = true;
      await _open(t, status: failed);
      // a decoy has no friend card to open the sheet from
      expect(find.text(l10n.bridgesPasteABridge), findsNothing);
      expect(hint, findsNothing);
      await _done(t);
    });

    testWidgets('each row copies its address', (t) async {
      final copied = <String?>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (c) async {
          if (c.method == 'Clipboard.setData') {
            copied.add((c.arguments as Map)['text'] as String?);
          }
          return null;
        },
      );
      await sheet(t);
      for (final v in [kGetBridgesBot, kBridgesSite, kBridgesMail]) {
        await t.tap(find.byTooltip(l10n.bridgesPrivateCopy(v)));
        await t.pump();
        await t.pump(const Duration(milliseconds: 300));
        expect(copied.last, v);
        expect(find.text(l10n.bridgesPrivateCopied(v)), findsOneWidget);
        await t.pump(const Duration(seconds: 4));
      }
      expect(copied, [kGetBridgesBot, kBridgesSite, kBridgesMail]);
      await _done(t);
    });

    testWidgets('the website opens in the browser', (t) async {
      final opened = <Uri>[];
      openOutsideForTest = (u) async {
        opened.add(u);
        return true;
      };
      addTearDown(() => openOutsideForTest = null);
      await sheet(t);
      await t.tap(find.text(kBridgesSite));
      await t.pump();
      expect(opened, [Uri.parse('https://bridges.torproject.org/')]);
      // the bot and the address are copied, never opened
      await t.tap(find.text(kGetBridgesBot));
      await t.tap(find.text(kBridgesMail));
      await t.pump();
      expect(opened, hasLength(1));
      await _done(t);
    });

    testWidgets('no browser: the website is copied instead', (t) async {
      final copied = <String?>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (c) async {
          if (c.method == 'Clipboard.setData') {
            copied.add((c.arguments as Map)['text'] as String?);
          }
          return null;
        },
      );
      openOutsideForTest = (u) async => false;
      addTearDown(() => openOutsideForTest = null);
      await sheet(t);
      await t.tap(find.text(kBridgesSite));
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(copied, [kBridgesSite]);
      expect(
        find.text(l10n.bridgesPrivateCopied(kBridgesSite)),
        findsOneWidget,
      );
      await t.pump(const Duration(seconds: 4));
      await _done(t);
    });

    testWidgets('right to left: the words lead from the right, the '
        'addresses stay left to right', (t) async {
      await sheet(t, locale: const Locale('ar'));
      final box = t.getRect(hint);
      final words = t.getRect(find.text(l10n.bridgesPrivateHint));
      expect(box.right - words.right, lessThan(24));
      final site = t.widget<Text>(find.text(kBridgesSite));
      expect(site.textDirection, TextDirection.ltr);
      // the copy button sits at the end, on the left
      final copy = t.getRect(
        find.byTooltip(l10n.bridgesPrivateCopy(kBridgesSite)),
      );
      expect(copy.left - box.left, lessThan(24));
      await _done(t);
    });

    testWidgets('reduced motion: there at once', (t) async {
      await sheet(t, still: true);
      expect(hint, findsOneWidget);
      appState.setBridgeStatusForTest(_through);
      await t.pump();
      expect(hint, findsNothing);
      await _done(t);
    });

    for (final light in [false, true]) {
      testWidgets('every language, 360x640 at 1.5, '
          '${light ? 'light' : 'dark'}', (t) async {
        HaloColors.setLight(light);
        addTearDown(() => HaloColors.setLight(false));
        final errs = <String>[];
        final was = FlutterError.onError;
        FlutterError.onError = (d) => errs.add(
          '${d.exceptionAsString().split('\n').first} '
          '${RegExp(r'The relevant error-causing widget was:\s*\n\s*.*\n\s*(.*)').firstMatch(d.toString())?.group(1)}',
        );
        try {
          for (final lang in [..._langs, 'hi', 'pl']) {
            await sheet(
              t,
              locale: _loc(lang),
              scale: 1.5,
              size: const Size(360, 640),
            );
            if (hint.evaluate().isEmpty) errs.add('[$lang] no hint');
            await _done(t);
          }
        } finally {
          FlutterError.onError = was;
        }
        expect(errs, isEmpty, reason: errs.toSet().join('\n'));
      });
    }
  });

  setUpAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  });
}
