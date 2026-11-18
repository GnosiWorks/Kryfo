// SPDX-License-Identifier: GPL-3.0-or-later
// a delivery receipt is queued before it goes and dropped once a route took
// it, so one that found no route (a check-in's tor going back to sleep, a
// bridge dropping) goes again from the queue. the database methods are the
// real ones over rows kept in maps; the wire and signal are stand-ins
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        kFrameReceipt,
        kFrameTries,
        useDatabasesForTest,
        AppStateOutbox,
        AppStateRoute,
        AppStateReceive;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'mem_db.dart';

const _bob = 'bob-who-writes';

class _Rows extends HaloDb {
  _Rows(this.mem);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
  @override
  Future<List<Map<String, Object?>>> unsentOutbox({
    Set<String> skip = const {},
  }) async => const [];
}

Future<void> _person(MemDb mem, String id) => mem.insert('contacts', {
  'halo_id': id,
  'onion': 'o-$id',
  'xpub': 'x-$id',
  'first_seen': 1,
  'last_seen': 1,
  'accepted': 1,
  'back_paired': 1,
  'blocked': 0,
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;
  late MemDb mem;
  late _Rows db;
  late ArrivalIo io;
  late AppState app;

  setUp(() async {
    docs = Directory.systemTemp.createTempSync('receipt_queue');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    mem = MemDb();
    db = _Rows(mem);
    io = ArrivalIo();
    await _person(mem, _bob);
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    app = AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
    useDatabasesForTest(db, Session(db));
  });

  tearDown(() => docs.deleteSync(recursive: true));

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 50));

  List<Map<String, Object?>> receipts() => [
    for (final r in mem.rows('frames_out'))
      if (r['kind'] == kFrameReceipt) r,
  ];

  Future<void> arrive(
    String cipher,
    String wrapped, {
    String from = _bob,
  }) async {
    io.opens[cipher] = (from, wrapped);
    await app.receiveRelay([(peer: 'x-$from', cipher: cipher)]);
    await settle();
  }

  test('a receipt that goes at once leaves nothing queued', () async {
    await app.receiptForTest(_bob, 'm1');
    await settle();
    expect(io.ticksFor('m1'), hasLength(1));
    expect(receipts(), isEmpty);
  });

  test('a receipt that found no route waits queued, and goes once the '
      'route is back', () async {
    io.down = true;
    await app.receiptForTest(_bob, 'm1');
    await settle();
    expect(io.ticksFor('m1'), isEmpty);
    final row = receipts().single;
    expect((row['msg_uid'], row['peer_id']), ('m1', _bob));

    io.down = false;
    await app.drainOutbox();
    await settle();
    expect(io.ticksFor('m1'), hasLength(1));
    expect(receipts(), isEmpty);
    // and only once
    await app.drainOutbox();
    await settle();
    expect(io.ticksFor('m1'), hasLength(1));
  });

  test('a message stored while the route was down still gets its receipt '
      'once it is back', () async {
    io.down = true;
    final hi = await wrapMessage(
      'hello there',
      msgUid: 'in1',
      sender: asSender(_bob),
    );
    await arrive('c1', hi);
    expect(
      [
        for (final r in mem.rows('messages'))
          if (r['direction'] == 'in') r['plaintext'],
      ],
      ['hello there'],
    );
    expect(io.ticksFor('in1'), isEmpty);
    expect(receipts().single['msg_uid'], 'in1');

    io.down = false;
    await app.drainOutbox();
    await settle();
    expect(io.ticksFor('in1'), [contains(_bob)]);
    expect(receipts(), isEmpty);
  });

  test('a receipt past its tries is let go', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final (uid, tries) in [('r1', kFrameTries), ('r2', kFrameTries - 1)]) {
      await mem.insert('frames_out', {
        'msg_uid': uid,
        'kind': kFrameReceipt,
        'peer_id': _bob,
        'body': '',
        'at': now,
        'tries': tries,
        'next_at': 0,
      });
    }
    await db.unsentFrames(now: now);
    expect([for (final r in receipts()) r['msg_uid']], ['r2']);
  });
}
