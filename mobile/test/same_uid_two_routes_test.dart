// SPDX-License-Identifier: GPL-3.0-or-later
// one 1:1 message that comes twice, sealed anew each time (a retry, the
// onion and a relay copy side by side): one row, whichever route takes it
// first, at once or later, and after a restart. the app's receive path on
// its own schema, in the host's sqlite
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        HaloEngine,
        searchTables,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateReceive;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'sqlite_ffi.dart';

class _Rows extends HaloDb {
  _Rows(this.s);
  final SqliteMem s;
  @override
  Future<Database> open() async => s;
}

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;
  late Directory docs;
  late SqliteMem s;
  late _Rows db;
  late ArrivalIo io;
  late AppState app;
  var n = 0;

  // a phone just started: nothing held in memory
  Future<AppState> start() async {
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useDatabasesForTest(db, Session(db));
    return AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
  }

  setUp(() async {
    if (skip != null) return;
    docs = Directory.systemTemp.createTempSync('same_uid_two_routes');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    useEngineForTest(_Engine());
    s = SqliteMem.open(path: p.join(docs.path, 'halo.db'))!;
    await appSchemaOn(s);
    await searchTables(s, fresh: true);
    await s.insert('contacts', {
      'halo_id': 'bob',
      'onion': '',
      'xpub': 'x-bob',
      'first_seen': 1,
      'last_seen': 1,
      'accepted': 1,
      'back_paired': 1,
    });
    db = _Rows(s);
    io = ArrivalIo();
    app = await start();
  });

  tearDown(() async {
    if (skip != null) return;
    await s.close();
    docs.deleteSync(recursive: true);
  });

  // each copy is sealed anew: its own cipher, the same words and uid
  String sealed(String wire) {
    final c = 'copy-${n++}';
    io.opens[c] = ('bob', wire);
    return c;
  }

  Future<void> viaOnion(String wire) => app.receiveOnion([sealed(wire)]);

  Future<void> viaRelay(String wire) =>
      app.receiveRelay([(peer: 'bob', cipher: sealed(wire))]);

  Future<int> rows(String uid) async => (await s.rawQuery(
    'SELECT 1 FROM messages WHERE msg_uid = ?',
    [uid],
  )).length;

  Future<String> said(String uid) =>
      wrapMessage('yo', msgUid: uid, sender: asSender('bob'));

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 50));

  test('the onion first, then a relay copy: one row', () async {
    final w = await said('u-1');
    await viaOnion(w);
    await viaRelay(w);
    await settle();
    expect(await rows('u-1'), 1);
  }, skip: skip);

  test('a relay copy first, then the onion: one row', () async {
    final w = await said('u-2');
    await viaRelay(w);
    await viaOnion(w);
    await settle();
    expect(await rows('u-2'), 1);
  }, skip: skip);

  test('both routes at once: one row', () async {
    final w = await said('u-3');
    await Future.wait([viaOnion(w), viaRelay(w)]);
    await settle();
    expect(await rows('u-3'), 1);
  }, skip: skip);

  test('the same route twice at once: one row', () async {
    final w = await said('u-4');
    await Future.wait([viaRelay(w), viaRelay(w), viaOnion(w), viaOnion(w)]);
    await settle();
    expect(await rows('u-4'), 1);
  }, skip: skip);

  test('a copy after a restart: still one row', () async {
    final w = await said('u-5');
    await viaOnion(w);
    await settle();
    app = await start();
    await Future.wait([viaRelay(w), viaOnion(w)]);
    await settle();
    expect(await rows('u-5'), 1);
  }, skip: skip);
}
