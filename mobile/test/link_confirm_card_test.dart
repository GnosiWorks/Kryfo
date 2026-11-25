// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer its phone has not confirmed yet says what to do: a card
// on its home with a retry, once the check could not tell. confirmed, or on
// a phone, nothing shows. and note to self says it is synced while another
// device of mine is there
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/devices/device_state.dart' show linkedDevicesForTest;
import 'package:kryfo/devices/link_check.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        AppStateRefresh,
        AppStateRoute,
        appState,
        linkedRoleForTest,
        notesSynced,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/once_told.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mem_db.dart';
import 'say_hi_fakes.dart';
import 'sticker_test_util.dart';

Widget _app() => MaterialApp(
  locale: const Locale('en'),
  theme: buildHaloTheme(),
  debugShowCheckedModeBanner: false,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: ListenableBuilder(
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
  ),
);

Future<void> _open(WidgetTester t) async {
  SharedPreferences.setMockInitialValues({
    'battery_opt_prompt_seen': true,
    'miui_autostart_prompt_seen': true,
  });
  FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
  appState.sendModeForTest = 'balanced';
  useEngineForTest(SayHiRelay());
  lockState.openForTest();
  OnceTold.forgetForTest();
  final docs = Directory.systemTemp.createTempSync('link_confirm');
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
  });
  t.view.physicalSize = const Size(412, 915) * 2;
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  final bin = t.binding.defaultBinaryMessenger;
  bin.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(
    () => bin.setMockMethodCallHandler(SystemChannels.platform, null),
  );
  setL10nLocale(const Locale('en'));
  await t.pumpWidget(_app());
  for (var i = 0; i < 6; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 300));
  }
}

// KRYFO_SHOTS=<dir>: the whole screen as a picture
Future<void> _keep(WidgetTester t, String name) async {
  final shots = Platform.environment['KRYFO_SHOTS'];
  if (shots == null) return;
  final layer = t.binding.renderViews.first.debugLayer! as OffsetLayer;
  final size = t.view.physicalSize;
  final ratio = 1 / t.view.devicePixelRatio;
  await t.runAsync(() async {
    final img = await layer.toImage(Offset.zero & size, pixelRatio: ratio);
    final png = await img.toByteData(format: ui.ImageByteFormat.png);
    Directory(shots).createSync(recursive: true);
    File('$shots/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
  });
}

// the app's latin fonts and its icons, so a shot reads as the app does
Future<void> _fonts(WidgetTester t) => t.runAsync(() async {
  if (Platform.environment['KRYFO_SHOTS'] == null) return;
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

Future<void> _frames(WidgetTester t) async {
  for (var i = 0; i < 8; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  tearDown(() {
    linkCheck.value = null;
    linkedRoleForTest = false;
    linkedDevicesForTest = false;
    notesSynced.value = false;
  });

  testWidgets('a linked computer the check could not confirm: the card and '
      'its retry, gone once confirmed', (t) async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    linkCheck.value = LinkCheckStage.checking;
    await _fonts(t);
    await _open(t);
    // the first seconds: only the pill says it checks
    expect(find.text(l10n.linkConfirmTitle), findsNothing);
    linkCheck.value = LinkCheckStage.retrying;
    await _frames(t);
    expect(find.text(l10n.linkConfirmTitle), findsOneWidget);
    expect(find.text(l10n.linkConfirmLine), findsOneWidget);
    expect(find.text(l10n.commonTryAgain), findsOneWidget);
    await _keep(t, 'confirm-card-dark');
    await t.tap(find.text(l10n.commonTryAgain));
    await _frames(t);
    linkCheck.value = null;
    await _frames(t);
    expect(find.text(l10n.linkConfirmTitle), findsNothing);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });

  testWidgets('a phone never shows it', (t) async {
    linkedDevicesForTest = true;
    linkCheck.value = LinkCheckStage.retrying;
    await _open(t);
    expect(find.text(l10n.linkConfirmTitle), findsNothing);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });

  testWidgets('note to self says synced while another device of mine is '
      'there, and only here when none is', (t) async {
    await _open(t);
    expect(find.text(l10n.homeOnlyOnThisPhone), findsOneWidget);
    notesSynced.value = true;
    await _frames(t);
    await _keep(t, 'notes-synced-tile');
    expect(find.text(l10n.notesSyncedWithDevices), findsOneWidget);
    expect(find.text(l10n.homeOnlyOnThisPhone), findsNothing);
    notesSynced.value = false;
    await _frames(t);
    expect(find.text(l10n.homeOnlyOnThisPhone), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });
}
