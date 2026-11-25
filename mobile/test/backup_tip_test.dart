// SPDX-License-Identifier: GPL-3.0-or-later
// the backup tip: once, after a fresh start, a soft pill on the phone's
// home says to make a backup now and then; a tap opens the backup page,
// got it lets it go, and it never comes back. a windows computer without a
// passphrase says the same in its one card
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/desktop/desktop_mode.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        AppStateRefresh,
        AppStateRoute,
        appState,
        session,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/screens/backup_screen.dart';
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/once_told.dart';
import 'package:kryfo/widgets/stagger_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mem_db.dart';
import 'say_hi_fakes.dart';
import 'sticker_test_util.dart';

class _Lock extends ChangeNotifier implements ComputerLockView {
  bool due = true;
  int seen = 0;

  @override
  ComputerSeal sealedBy({required bool decoy}) => ComputerSeal.windows;
  @override
  bool passphraseOn({required bool decoy}) => false;
  @override
  Widget page({required bool decoy}) => const Scaffold(body: Text('pass'));
  @override
  bool backupWise({required bool decoy}) => true;
  @override
  bool backupCardDue({required bool decoy}) => due;
  @override
  Future<void> backupCardSeen({required bool decoy}) async {
    seen++;
    due = false;
    notifyListeners();
  }

  @override
  void decoyNoteRead(String? note) {}
}

Widget _home() => ListenableBuilder(
  listenable: appState,
  builder: (context, _) => HomeScreen(
    haloId: 'neon-tiger-saturn',
    contacts: appState.contacts,
    onAddContact: () {},
    onNewGroup: () {},
    onNewRoom: () {},
    onOpenDev: () {},
    onOpenSettingsDirect: () {},
    onOpenChat: (_) {},
    onOpenGroup: (_) {},
  ),
);

Widget _app({bool still = false}) => MaterialApp(
  locale: const Locale('en'),
  theme: buildHaloTheme(),
  debugShowCheckedModeBanner: false,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: still),
    child: child!,
  ),
  home: _home(),
);

// the tip's own setting, where this identity keeps it; null before it had one
String? _tipKey() {
  try {
    return session.container.key('backup_tip_told');
  } catch (_) {
    return null;
  }
}

Future<void> _settle(WidgetTester t) async {
  for (var i = 0; i < 6; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 300));
  }
}

// a fresh start: the identity just made, the tip owed when [owed]
class _Run extends ChangeNotifier implements DesktopRunView {
  final answers = <bool>[];
  @override
  bool startAskDue = true;
  @override
  Future<void> answerStartAsk(bool on) async {
    answers.add(on);
    startAskDue = false;
    notifyListeners();
  }

  @override
  bool get trayOn => true;
  @override
  bool? get trayShown => true;
  @override
  Future<void> setTray(bool on) async {}
  @override
  bool get canStart => true;
  @override
  StartAnswer? get start => StartAnswer.off;
  @override
  bool get startRefused => false;
  @override
  Future<StartAnswer> setStart(bool on) async => StartAnswer.off;
  @override
  Future<void> refresh() async {}
}

Future<void> _open(
  WidgetTester t, {
  bool owed = true,
  bool desk = false,
  bool light = false,
  bool still = false,
  bool wait = true,
}) async {
  SharedPreferences.setMockInitialValues({
    'battery_opt_prompt_seen': true,
    'miui_autostart_prompt_seen': true,
  });
  FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
  appState.sendModeForTest = 'balanced';
  useEngineForTest(SayHiRelay());
  lockState.openForTest();
  OnceTold.forgetForTest();
  final docs = Directory.systemTemp.createTempSync('backup_tip');
  addTearDown(() => docs.deleteSync(recursive: true));
  mockChannel('plugins.flutter.io/path_provider', (_) async => docs.path);
  addTearDown(() => mockChannel('plugins.flutter.io/path_provider', null));
  useLibrary();
  await t.runAsync(() async {
    final m = MemDb();
    await devChatTables(m, now: 1);
    final db = SayHiDb(m, HaloContainer.everyday);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
    final k = _tipKey();
    if (owed && k != null) {
      final p = await SharedPreferences.getInstance();
      await p.setBool(k, false);
    }
  });
  HaloColors.setLight(light);
  addTearDown(() => HaloColors.setLight(false));
  if (desk) {
    onDesktop = true;
    computerLock = _Lock();
    addTearDown(() {
      onDesktop = false;
      computerLock = null;
    });
    t.view.physicalSize = const Size(1280, 800);
    t.view.devicePixelRatio = 1;
  } else {
    t.view.physicalSize = const Size(412, 915) * 2;
    t.view.devicePixelRatio = 2;
  }
  addTearDown(t.view.reset);
  final bin = t.binding.defaultBinaryMessenger;
  bin.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(
    () => bin.setMockMethodCallHandler(SystemChannels.platform, null),
  );
  setL10nLocale(const Locale('en'));
  await t.pumpWidget(_app(still: still));
  if (!wait) {
    // the list read in, the tip's wait not run out
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump();
    return;
  }
  await _settle(t);
  {
    await t.pump(kBackupTipWait);
    await t.pump(const Duration(milliseconds: 400));
  }
}

// an animation runs over frames, not over one long pump
Future<void> _frames(WidgetTester t) async {
  for (var i = 0; i < 8; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _close(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 2));
}

// KRYFO_SHOTS=<dir>: the whole screen as a picture, KRYFO_SHOT_TAG before
// the name
Future<void> _keep(WidgetTester t, String name) async {
  final shots = Platform.environment['KRYFO_SHOTS'];
  if (shots == null) return;
  final tag = Platform.environment['KRYFO_SHOT_TAG'] ?? 'after';
  final layer = t.binding.renderViews.first.debugLayer! as OffsetLayer;
  final size = t.view.physicalSize;
  final ratio = 1 / t.view.devicePixelRatio;
  await t.runAsync(() async {
    final img = await layer.toImage(Offset.zero & size, pixelRatio: ratio);
    final png = await img.toByteData(format: ui.ImageByteFormat.png);
    Directory(shots).createSync(recursive: true);
    File('$shots/$name-$tag.png').writeAsBytesSync(png!.buffer.asUint8List());
  });
}

// the app's latin fonts and its icons, so a shot reads as the app does
Future<void> _fonts(WidgetTester t) => t.runAsync(() async {
  final flutter = '${Platform.environment['HOME']}/flutter';
  final families = {
    'Fraunces': ['assets/fonts/Fraunces.ttf'],
    'Instrument Sans': ['assets/fonts/InstrumentSans.ttf'],
    'JetBrains Mono': ['assets/fonts/JetBrainsMono.ttf'],
    'MaterialIcons': [
      '$flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ],
  };
  for (final e in families.entries) {
    final l = FontLoader(e.key);
    for (final f in e.value) {
      if (!File(f).existsSync()) continue;
      l.addFont(File(f).readAsBytes().then((b) => ByteData.sublistView(b)));
    }
    await l.load();
  }
});

void main() {
  Finder pill() => find.byKey(const ValueKey('backup-tip'));
  Future<bool?> told() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_tipKey()!);
  }

  group('the phone', () {
    testWidgets('a fresh start: the tip comes once, then never', (t) async {
      await _open(t);
      expect(pill(), findsOneWidget);
      expect(find.text(l10n.backupTipPill), findsOneWidget);
      expect(await told(), isTrue);
      // got it lets it go
      await t.tap(find.text(l10n.homeMergedGotIt));
      await _frames(t);
      expect(pill(), findsNothing);
      // the next start says nothing
      await t.pumpWidget(const SizedBox());
      OnceTold.forgetForTest();
      await t.pumpWidget(_app());
      await _settle(t);
      await t.pump(const Duration(seconds: 3));
      expect(pill(), findsNothing);
      await _close(t);
    });

    testWidgets('an update, not a fresh start: no tip', (t) async {
      await _open(t, owed: false);
      await t.pump(const Duration(seconds: 3));
      expect(pill(), findsNothing);
      expect(await told(), isNull);
      await _close(t);
    });

    testWidgets('a tap opens the backup page', (t) async {
      await _open(t);
      await t.tap(find.text(l10n.backupTipPill));
      await t.pump();
      await t.pump(const Duration(milliseconds: 600));
      expect(find.byType(BackupScreen), findsOneWidget);
      await _close(t);
    });

    testWidgets('it goes by itself, and floats: nothing under it moves', (
      t,
    ) async {
      await _open(t, owed: false);
      final head = t.getRect(find.byType(StaggerIn).first);
      await t.pumpWidget(const SizedBox());
      await _open(t);
      expect(pill(), findsOneWidget);
      expect(t.getRect(find.byType(StaggerIn).first), head);
      // over the list's foot, 12 above the nav bar, inside the screen
      final r = t.getRect(pill());
      expect(r.left, greaterThanOrEqualTo(16));
      expect(r.right, lessThanOrEqualTo(412 - 16));
      await t.pump(kBackupTipStay);
      await _frames(t);
      expect(pill(), findsNothing);
      await _close(t);
    });

    testWidgets('it waits while a sheet is over home', (t) async {
      await _open(t, wait: false);
      final nav = t.state<NavigatorState>(find.byType(Navigator));
      nav.push(
        MaterialPageRoute<void>(
          builder: (_) => const Scaffold(body: Text('a sheet')),
        ),
      );
      await t.pump(const Duration(seconds: 3));
      expect(await told(), isFalse);
      nav.pop();
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(milliseconds: 400));
      expect(pill(), findsOneWidget);
      expect(await told(), isTrue);
      await _close(t);
    });

    testWidgets('reduced motion: it only fades in', (t) async {
      await _open(t, still: true, wait: false);
      await t.pump(kBackupTipWait);
      await t.pump(const Duration(milliseconds: 60));
      final move = t.widget<Transform>(
        find.ancestor(of: pill(), matching: find.byType(Transform)).first,
      );
      expect(move.transform.getTranslation().y, 0);
      await _close(t);
    });

    test('owed only after owe, and told after tell', () async {
      SharedPreferences.setMockInitialValues({});
      OnceTold.forgetForTest();
      expect(await OnceTold.owed(kBackupTipTold), isFalse);
      await OnceTold.owe(kBackupTipTold);
      expect(await OnceTold.owed(kBackupTipTold), isTrue);
      OnceTold.tell(kBackupTipTold);
      await Future<void>.delayed(Duration.zero);
      expect(await OnceTold.owed(kBackupTipTold), isFalse);
    });
  });

  group('a windows computer', () {
    testWidgets('no pill; the card says the tip, with its two buttons', (
      t,
    ) async {
      await _open(t, desk: true);
      await t.pump(const Duration(seconds: 3));
      expect(pill(), findsNothing);
      expect(find.text(l10n.desktopBackupCardTitle), findsOneWidget);
      expect(find.text(l10n.desktopBackupCardLine), findsOneWidget);
      expect(find.text(l10n.backupBackUpKryfo), findsOneWidget);
      await t.tap(find.text(l10n.homeMergedGotIt));
      await _frames(t);
      expect(find.text(l10n.desktopBackupCardTitle), findsNothing);
      await _close(t);
    });

    testWidgets('an update asks once to start with the computer', (t) async {
      for (final yes in [true, false]) {
        final run = _Run();
        desktopRun = run;
        addTearDown(() => desktopRun = null);
        await _open(t, desk: true);
        await t.pump(const Duration(seconds: 3));
        final title = Platform.isWindows
            ? l10n.desktopStartRowWindows
            : l10n.desktopStartRow;
        expect(find.text(title), findsOneWidget);
        expect(find.text(l10n.desktopStartHint), findsOneWidget);
        await t.tap(find.text(yes ? l10n.gifAskTurnOn : l10n.homeNotNow));
        await _frames(t);
        expect(run.answers, [yes]);
        expect(find.text(title), findsNothing);
        await _close(t);
      }
    });
  });

  test('every language says the tip in its own words', () {
    for (final loc in AppLocalizations.supportedLocales) {
      if (loc.languageCode == 'en') continue;
      final w = lookupAppLocalizations(loc);
      final en = lookupAppLocalizations(const Locale('en'));
      expect(w.backupTipPill, isNot(en.backupTipPill), reason: '$loc');
      expect(w.desktopBackupCardTitle, isNot(en.desktopBackupCardTitle));
      expect(w.desktopBackupCardLine, isNot(en.desktopBackupCardLine));
    }
  });

  group('shots', () {
    for (final light in [false, true]) {
      final mode = light ? 'light' : 'dark';
      testWidgets('shot: phone home after a fresh start, $mode', (t) async {
        if (Platform.environment['KRYFO_SHOTS'] == null) return;
        await _fonts(t);
        await _open(t, light: light);
        await t.pump(const Duration(seconds: 2));
        await _keep(t, 'phone-$mode');
        await _close(t);
      });

      testWidgets('shot: windows card, $mode', (t) async {
        if (Platform.environment['KRYFO_SHOTS'] == null) return;
        await _fonts(t);
        await _open(t, desk: true, light: light);
        await t.pump(const Duration(seconds: 2));
        await _keep(t, 'windows-$mode');
        await _close(t);
      });
    }
  });
}
