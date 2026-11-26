// SPDX-License-Identifier: GPL-3.0-or-later
// the settings pages of this pass: a handle's answer rising in as it is
// typed and its field lighting, a pin's state rising in when it changes,
// a backup's error easing in, a bridge card picked. each rests, and with
// reduced motion each change shows at once.
import 'package:flutter/material.dart' hide LockState;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/bridge_mode.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:kryfo/main.dart'
    show
        HaloDb,
        HaloEngine,
        appState,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateBridges;
import 'package:kryfo/screens/backup_screen.dart';
import 'package:kryfo/screens/bridges_screen.dart';
import 'package:kryfo/quiet_wait.dart';
import 'package:kryfo/screens/handle_screen.dart';
import 'package:kryfo/screens/pins_screen.dart';
import 'package:kryfo/screens/restore_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/motion.dart' show kHouseCurve;
import 'package:shared_preferences/shared_preferences.dart';

import 'pin_flow_fakes.dart' show FakeHost, appOnly, makeLock, wipePin;

// a quiet session: the handle page checks on the decoy's own lane
class _QuietDb implements HaloDb {
  @override
  HaloContainer get container => HaloContainer.decoy;
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the stand-in was asked for ${i.memberName}');
}

final _theme = buildHaloTheme();

// the everyday session, where the bridges page shows every card
class _LiveDb implements HaloDb {
  @override
  HaloContainer get container => HaloContainer.everyday;
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the stand-in was asked for ${i.memberName}');
}

// the decoy's check on its own lane, answering as an unreachable registry
class _DecoyEngine implements HaloEngine {
  @override
  Future<String> decoyHandleCheck(String h) =>
      unreachedLater('error: bad answer from the registry');
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

// the engine takes any mode
class _ModeEngine implements HaloEngine {
  @override
  String setBridgeMode(String mode, String opts) => 'ok';
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

Widget framed(
  Widget home, {
  bool still = false,
  Locale locale = const Locale('en'),
}) => MaterialApp(
  locale: locale,
  theme: _theme,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: still),
    child: child!,
  ),
  home: home,
);

void phone(WidgetTester t) {
  t.view.physicalSize = const Size(1000, 1800);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
}

// a second at a time, so a ticker started late still gets its frames
Future<void> rest(WidgetTester t, [int seconds = 2]) async {
  for (var i = 0; i < seconds; i++) {
    await t.pump(const Duration(seconds: 1));
  }
}

Future<void> drain(WidgetTester t) async {
  await t.pump(const Duration(seconds: 4));
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 1));
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    appState.sendModeForTest = 'balanced';
  });

  group('the handle page', () {
    setUp(() {
      final db = _QuietDb();
      useDatabasesForTest(db, Session(db));
      quietWait = () => Duration.zero;
      useEngineForTest(_DecoyEngine());
      // the registry is reached over tor: tor carries
      appState.setTorStatusForTest(TorStatus.reachable);
      appState.setRouteOKForTest(true);
      addTearDown(() {
        appState.setTorStatusForTest(TorStatus.off);
        appState.setRouteOKForTest(false);
      });
    });

    testWidgets('a decoy\'s check that finds the registry out of reach '
        'answers as one does', (t) async {
      quietWait = () => const Duration(seconds: 4);
      phone(t);
      await t.pumpWidget(framed(const HandleScreen()));
      await rest(t);
      await t.enterText(find.byType(TextField).first, 'wrens');
      await t.pump();
      await t.pump(const Duration(seconds: 2));
      expect(find.text(l10n.handleChecking), findsOneWidget);
      expect(find.text(l10n.handleRegistryFailed), findsNothing);
      await t.pump(const Duration(seconds: 3));
      await rest(t);
      expect(find.text(l10n.handleRegistryFailed), findsOneWidget);
      await drain(t);
    });

    testWidgets('each answer rises in over the last, then rests', (t) async {
      phone(t);
      await t.pumpWidget(framed(const HandleScreen()));
      await rest(t);
      await t.enterText(find.byType(TextField).first, 'wrens');
      await t.pump();
      await t.pump(const Duration(milliseconds: 60));
      expect(find.text(l10n.handleChecking), findsOneWidget);
      await t.pump(const Duration(milliseconds: 500));
      await t.pump(const Duration(milliseconds: 60));
      // the quiet session answers as an unreachable registry does, in the
      // app's own fixed line, and the new words cross the old ones
      expect(find.text(l10n.handleChecking), findsOneWidget);
      expect(find.text(l10n.handleRegistryFailed), findsOneWidget);
      expect(find.text('bad answer from the registry'), findsNothing);
      await rest(t);
      expect(find.text(l10n.handleChecking), findsNothing);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });

    testWidgets('the field lights while it is typed in', (t) async {
      phone(t);
      await t.pumpWidget(framed(const HandleScreen()));
      await rest(t);
      Border edge() =>
          (t
                          .widget<AnimatedContainer>(
                            find
                                .ancestor(
                                  of: find.byType(TextField).first,
                                  matching: find.byType(AnimatedContainer),
                                )
                                .first,
                          )
                          .decoration
                      as BoxDecoration)
                  .border!
              as Border;
      expect(edge().top.color, HaloColors.line);
      await t.tap(find.byType(TextField).first);
      await t.pump();
      await t.pump(const Duration(milliseconds: 250));
      expect(edge().top.color, isNot(HaloColors.line));
      await rest(t);
      await drain(t);
    });

    testWidgets('reduced motion: the answer shows at once', (t) async {
      phone(t);
      await t.pumpWidget(framed(const HandleScreen(), still: true));
      await t.pump();
      await t.enterText(find.byType(TextField).first, 'wrens');
      await t.pump();
      await t.pump(const Duration(milliseconds: 600));
      await t.pump();
      expect(find.text(l10n.handleChecking), findsNothing);
      expect(find.text(l10n.handleRegistryFailed), findsOneWidget);
      await t.pump(const Duration(milliseconds: 200));
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });

    testWidgets('a name that cannot be a handle shows the rule, unasked', (
      t,
    ) async {
      phone(t);
      await t.pumpWidget(framed(const HandleScreen()));
      await rest(t);
      await t.enterText(find.byType(TextField).first, 'a!');
      await t.pump();
      await t.pump(const Duration(milliseconds: 600));
      expect(find.text(l10n.handleNameRule), findsOneWidget);
      expect(find.text(l10n.handleChecking), findsNothing);
      expect(find.text(l10n.handleRegistryFailed), findsNothing);
      await rest(t);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });
  });

  group('app lock', () {
    Future<void> open(WidgetTester t, {bool still = false}) async {
      phone(t);
      final lock = await makeLock(appOnly);
      await t.pumpWidget(
        framed(
          PinsScreen(
            lock: lock.state,
            host: FakeHost(lock: lock.state),
          ),
          still: still,
        ),
      );
      await rest(t);
      await t.tap(find.text(l10n.pinsAdvanced));
      await rest(t);
      expect(find.text(l10n.pinsWipePin), findsOneWidget);
      expect(find.text(l10n.commonOff), findsNWidgets(2));
      // the wipe pin set from elsewhere: the row's state changes here
      await lock.state.setupPanicPin(wipePin);
      await t.pump();
    }

    testWidgets('a pin set rises in on its row, then rests', (t) async {
      await open(t);
      await t.pump(const Duration(milliseconds: 60));
      expect(find.text(l10n.pinsSet), findsOneWidget);
      expect(find.text(l10n.commonOff), findsNWidgets(2));
      await rest(t);
      expect(find.text(l10n.commonOff), findsOneWidget);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });

    testWidgets('reduced motion: no animation', (t) async {
      await open(t, still: true);
      await t.pump();
      expect(find.text(l10n.pinsSet), findsOneWidget);
      expect(find.text(l10n.commonOff), findsOneWidget);
      expect(find.byType(AnimatedSize), findsNothing);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });
  });

  group('backup', () {
    testWidgets('an error eases in and rests', (t) async {
      phone(t);
      await t.pumpWidget(framed(const BackupScreen()));
      await rest(t);
      await t.tap(find.text(l10n.backupCreateBackup));
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      expect(find.text(l10n.backupPassphraseMustBeAt), findsOneWidget);
      expect(t.hasRunningAnimations, isTrue);
      await rest(t);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });

    testWidgets('reduced motion: the error shows at once', (t) async {
      phone(t);
      await t.pumpWidget(framed(const BackupScreen(), still: true));
      await t.pump();
      await t.tap(find.text(l10n.backupCreateBackup));
      await t.pump();
      expect(find.text(l10n.backupPassphraseMustBeAt), findsOneWidget);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });
  });

  group('bridges', () {
    setUp(() {
      final db = _LiveDb();
      useDatabasesForTest(db, Session(db));
    });

    // tor through, so nothing on the page pulses while it rests
    void through(WidgetTester t) {
      phone(t);
      t.view.physicalSize = const Size(1000, 3600);
      useEngineForTest(_ModeEngine());
      appState.bridgeSetupForTest = const BridgeSetup();
      appState.setBridgeStatusForTest(
        const BridgeStatus(
          mode: 'auto',
          phase: 'connected',
          method: 'direct',
          canSend: true,
        ),
      );
      addTearDown(() {
        appState.bridgeSetupForTest = const BridgeSetup();
        appState.setBridgeStatusForTest(BridgeStatus.none);
      });
    }

    testWidgets('a card picked springs its mark in, and it rests', (t) async {
      through(t);
      await t.pumpWidget(framed(const BridgesScreen()));
      await rest(t);
      expect(t.hasRunningAnimations, isFalse);
      await t.tap(find.text(l10n.bridgesDirect));
      await t.pump();
      await t.pump(const Duration(milliseconds: 60));
      expect(t.hasRunningAnimations, isTrue);
      await rest(t);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });

    testWidgets('reduced motion: the pick shows at once', (t) async {
      through(t);
      await t.pumpWidget(framed(const BridgesScreen(), still: true));
      await t.pump();
      await t.tap(find.text(l10n.bridgesDirect));
      await t.pump();
      expect(t.hasRunningAnimations, isFalse);
      // the picked card's mark, whole at once
      final scales = t.widgetList<AnimatedScale>(find.byType(AnimatedScale));
      expect(scales.every((s) => s.duration == Duration.zero), isTrue);
      expect(
        scales.where((s) => s.curve == kHouseCurve && s.scale == 1),
        hasLength(1),
      );
      await t.pump(const Duration(seconds: 1));
      await drain(t);
    });
  });
  group('restore', () {
    testWidgets('the page comes in and rests, its steps numbered', (t) async {
      phone(t);
      await t.pumpWidget(framed(const RestoreScreen()));
      await rest(t);
      expect(find.text('01'), findsOneWidget);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });

    testWidgets('reduced motion: nothing grows or moves', (t) async {
      phone(t);
      await t.pumpWidget(framed(const RestoreScreen(), still: true));
      await t.pump();
      expect(find.byType(AnimatedSize), findsNothing);
      expect(t.hasRunningAnimations, isFalse);
      await drain(t);
    });
  });
}
