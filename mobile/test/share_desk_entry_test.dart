// SPDX-License-Identifier: GPL-3.0-or-later
// the computer's "share kryfo offline" row on me: always there on a
// computer, the only row of share & connect on a linked one, never in the
// decoy, and a tap opens pick how in the pane
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/desktop/desktop_mode.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart' show linkedRoleForTest;
import 'package:kryfo/screens/profile_screen.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart';
import 'package:kryfo/share_offline/desk/desk_screens.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_pick_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'share_desk_fakes.dart';
import 'share_offline_fakes.dart';

void main() {
  final row = find.text('Share Kryfo offline');

  tearDown(() {
    onDesktop = false;
    linkedRoleForTest = false;
  });

  Future<void> open(
    WidgetTester t, {
    bool linked = false,
    HaloContainer container = HaloContainer.everyday,
  }) async {
    SharedPreferences.setMockInitialValues({});
    lockState.openForTest();
    setL10nLocale(const Locale('en'));
    sharePlatform = FakeSharePlatform();
    shareServer = FakeShareServer();
    deskShare = FakeDeskShare();
    resetDeskPack();
    resetDeskWay();
    resetSharePack(anyPlatform: false);
    shareReady.value = false;
    await t.runAsync(() => devWorld(container: container));
    onDesktop = true;
    linkedRoleForTest = linked;
    await devOpen(
      t,
      const ProfileScreen(),
      size: const Size(780, 1688),
      still: true,
    );
    await t.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
    await t.pump(const Duration(seconds: 2));
  }

  testWidgets('a computer: the row with its hint, then pick how', (t) async {
    await open(t);
    await t.scrollUntilVisible(row, 200);
    expect(row, findsOneWidget);
    expect(find.text('No internet needed'), findsOneWidget);
    expect(find.text('My Kryfo code'), findsOneWidget);
    await t.ensureVisible(row);
    await t.pump();
    await t.tap(row);
    for (var i = 0; i < 6; i++) {
      await t.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await t.pump(const Duration(milliseconds: 300));
    }
    expect(find.byType(DeskPickScreen), findsOneWidget);
    await devClose(t);
  });

  testWidgets('a linked computer keeps only this row', (t) async {
    await open(t, linked: true);
    await t.scrollUntilVisible(row, 200);
    expect(row, findsOneWidget);
    expect(find.text('My Kryfo code'), findsNothing);
    expect(find.text('Add contact'), findsNothing);
    await devClose(t);
  });

  testWidgets('the decoy hands nothing out', (t) async {
    await open(t, container: HaloContainer.decoy);
    expect(row, findsNothing);
    await devClose(t);
  });
}
