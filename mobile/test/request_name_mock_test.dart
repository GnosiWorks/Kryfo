// SPDX-License-Identifier: GPL-3.0-or-later
// a picture of the requests screen with a checked @name and the words small
// under it, beside a request with words alone. english, dark, 360 dp.
// renders only with KRYFO_MOCKS=1 and --update-goldens, into test/mock/,
// which is never committed
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart' show HaloDb, useDatabasesForTest;
import 'package:kryfo/screens/requests_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'narrow_settings.dart' show loadAppFonts;

class _Db implements HaloDb {
  final requests = <Map<String, Object?>>[];
  @override
  HaloContainer get container => HaloContainer.everyday;
  @override
  Future<List<Map<String, Object?>>> requestsInbox() async => [...requests];
  @override
  Future<List<Map<String, Object?>>> pendingRequests() async => [...requests];
  @override
  Future<int> pendingRequestCount() async => requests.length;
  @override
  Future<Map<String, Object?>?> shieldFor(String haloId) async => null;
  @override
  Future<List<Map<String, Object?>>> vouchesFor(String haloId) async => [];
  @override
  Future<List<Map<String, Object?>>> messagesFor(String peerId) async => [
    {'plaintext': 'Hi, we met at the workshop on Tuesday'},
  ];
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the stand-in was asked for ${i.memberName}');
}

void main() {
  final on = Platform.environment['KRYFO_MOCKS'] == '1';
  setUpAll(() async {
    if (on) await loadAppFonts();
  });

  testWidgets('requests with an @name', skip: !on, (t) async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    HaloColors.setLight(false);
    setL10nLocale(const Locale('en'));
    t.view.physicalSize = const Size(720, 1560);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    final db = _Db()
      ..requests.addAll([
        {'halo_id': 'amber-still-river', 'handle': 'wren_k', 'last_seen': 0},
        {'halo_id': 'slow-kite-moss', 'last_seen': 0},
      ]);
    useDatabasesForTest(db, Session(db));
    await t.pumpWidget(
      MaterialApp(
        theme: buildHaloTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const RequestsScreen(),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await t.pump(const Duration(milliseconds: 500));
    }
    await expectLater(
      find.byType(RequestsScreen),
      matchesGoldenFile('mock/request_name_1.png'),
    );
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });
}
