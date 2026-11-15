// SPDX-License-Identifier: GPL-3.0-or-later
// a home with two real chats, at any screen size, for the tablet's tests
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        AppStateRefresh,
        AppStateRoute,
        appState,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/screens/chat_door.dart';
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mem_db.dart';
import 'say_hi_fakes.dart';
import 'sticker_test_util.dart';

const tabA = 'amber-new-river';
const tabB = 'calm-grey-heron';

Widget tabletHome() => ListenableBuilder(
  listenable: appState,
  builder: (context, _) => HomeScreen(
    haloId: 'neon-tiger-saturn',
    contacts: appState.contacts,
    onAddContact: () {},
    onNewGroup: () {},
    onNewRoom: () {},
    onOpenDev: () {},
    onOpenSettingsDirect: () {},
    onOpenChat: (id) => openChatAt(context, peer: id),
    onOpenGroup: (_) {},
  ),
);

Widget tabletApp(Widget home, {bool still = true}) => MaterialApp(
  locale: const Locale('en'),
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: still),
    child: child!,
  ),
  home: home,
);

Future<void> tabletSettle(WidgetTester t) async {
  for (var i = 0; i < 8; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 200));
  }
  await t.pump(const Duration(seconds: 1));
}

// [size] in dp; [bars] the status and navigation bars, in dp
Future<void> tabletWorld(
  WidgetTester t,
  Size size, {
  EdgeInsets bars = EdgeInsets.zero,
}) async {
  SharedPreferences.setMockInitialValues({
    'battery_opt_prompt_seen': true,
    'miui_autostart_prompt_seen': true,
  });
  FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
  appState.sendModeForTest = 'balanced';
  useEngineForTest(SayHiRelay());
  lockState.openForTest();
  final docs = Directory.systemTemp.createTempSync('tablet');
  addTearDown(() => docs.deleteSync(recursive: true));
  mockChannel('plugins.flutter.io/path_provider', (_) async => docs.path);
  addTearDown(() => mockChannel('plugins.flutter.io/path_provider', null));
  mockChannel('com.llfbandit.record/messages', (_) async => null);
  useLibrary();
  await t.runAsync(() async {
    final m = MemDb();
    await devChatTables(m, now: 1);
    for (final (id, seen) in [(tabA, 5), (tabB, 3)]) {
      await m.insert('contacts', {
        'halo_id': id,
        'onion': '',
        'xpub': 'ab' * 32,
        'first_seen': 1,
        'last_seen': seen,
        'accepted': 1,
        'back_paired': 1,
      });
      await m.insert('messages', {
        'peer_id': id,
        'direction': 'in',
        'plaintext': 'hello from $id',
        'msg_uid': 'u-$id',
        'sent_at': seen * 1000,
      });
    }
    final db = SayHiDb(m, HaloContainer.everyday);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
  });
  t.view.physicalSize = size * 2;
  t.view.devicePixelRatio = 2;
  t.view.padding = FakeViewPadding(
    left: bars.left * 2,
    top: bars.top * 2,
    right: bars.right * 2,
    bottom: bars.bottom * 2,
  );
  t.view.viewPadding = t.view.padding;
  addTearDown(t.view.reset);
  final bin = t.binding.defaultBinaryMessenger;
  bin.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(
    () => bin.setMockMethodCallHandler(SystemChannels.platform, null),
  );
  setL10nLocale(const Locale('en'));
  // the list's head says the day: one fixed day, so a picture of it holds
  homeClock = () => DateTime(2026, 10, 29, 12);
  addTearDown(() => homeClock = DateTime.now);
}

Future<void> tabletClose(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 2));
}
