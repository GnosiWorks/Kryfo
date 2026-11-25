// SPDX-License-Identifier: GPL-3.0-or-later
// the me tab's "share kryfo offline" row: there once this phone has a file
// it may hand out, never in the decoy, and a tap opens share kryfo
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/screens/profile_screen.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_pick_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'share_offline_fakes.dart';

void main() {
  final row = find.text('Share Kryfo offline');

  Future<void> open(
    WidgetTester t, {
    required bool ready,
    HaloContainer container = HaloContainer.everyday,
  }) async {
    SharedPreferences.setMockInitialValues({});
    lockState.openForTest();
    setL10nLocale(const Locale('en'));
    sharePlatform = FakeSharePlatform();
    shareServer = FakeShareServer();
    resetSharePack(anyPlatform: ready);
    shareReady.value = false;
    await t.runAsync(() => devWorld(container: container));
    await devOpen(
      t,
      const ProfileScreen(),
      size: const Size(780, 1688),
      still: true,
    );
    await t.runAsync(() => Future.delayed(const Duration(milliseconds: 50)));
    await t.pump(const Duration(seconds: 2));
  }

  testWidgets('no file to give: no row', (t) async {
    await open(t, ready: false);
    expect(row, findsNothing);
    await devClose(t);
  });

  testWidgets('a file to give: the row, its hint, and pick how', (t) async {
    await open(t, ready: true);
    expect(shareReady.value, isTrue);
    await t.scrollUntilVisible(row, 200);
    expect(row, findsOneWidget);
    expect(find.text('No internet needed'), findsOneWidget);
    await t.ensureVisible(row);
    await t.pump();
    await t.tap(row);
    for (var i = 0; i < 5; i++) {
      await t.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
      await t.pump(const Duration(milliseconds: 300));
    }
    expect(find.byType(SharePickScreen), findsOneWidget);
    await devClose(t);
  });

  testWidgets('the decoy hands nothing out', (t) async {
    await open(t, ready: true, container: HaloContainer.decoy);
    expect(row, findsNothing);
    await devClose(t);
  });
}
