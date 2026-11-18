// SPDX-License-Identifier: GPL-3.0-or-later
// a delivery receipt is queued before it goes and dropped once a route took
// it, so one that found no route (a check-in's tor going back to sleep, a
// bridge dropping) goes again from the queue. on the sender's side a reply
// or a reaction to a message of ours ticks it delivered too, whether or not
// its receipt came. the database methods are the real ones over rows kept
// in maps; the wire and signal are stand-ins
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
        HaloEngine,
        searchTables,
        useEngineForTest,
        AppStateOutbox,
        AppStateRoute,
        AppStateReceive;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'mem_db.dart';
import 'sqlite_ffi.dart';

const _bob = 'bob-who-writes';
const _carol = 'carol-elsewhere';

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

class _Sql extends HaloDb {
  _Sql(this.s);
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

// a message of ours that went and has no receipt yet
Future<void> _sent(MemDb mem, String uid, String peer) =>
    mem.insert('messages', {
      'peer_id': peer,
      'direction': 'out',
      'plaintext': 'text $uid',
      'sent_at': 1,
      'msg_uid': uid,
      'sent': 1,
      'delivered': 0,
    });

// a message of ours in group g1, where bob and carol are members
Future<void> _sentInGroup(MemDb mem, String uid) => mem.insert('messages', {
  'peer_id': 'me',
  'group_id': 'g1',
  'direction': 'out',
  'plaintext': 'text $uid',
  'sent_at': 1,
  'msg_uid': uid,
  'sent': 1,
  'delivered': 0,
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
    await _person(mem, _carol);
    await mem.insert('groups', {
      'group_id': 'g1',
      'name': 'Friends',
      'created_at': 1,
      'is_admin': 0,
      'admin_id': 'someone-else',
    });
    for (final (i, m) in ['me', _bob, _carol].indexed) {
      await mem.insert('group_members', {
        'group_id': 'g1',
        'halo_id': m,
        'joined_at': i,
      });
    }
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

  int delivered(String uid) =>
      (mem.rows('messages').singleWhere((r) => r['msg_uid'] == uid)['delivered']
          as int?) ??
      0;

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

  test('a reply to a message of ours ticks it delivered', () async {
    await _sent(mem, 'o1', _bob);
    final re = await wrapMessage(
      'got your photo',
      msgUid: 'in2',
      replyTo: 'o1',
      sender: asSender(_bob),
    );
    await arrive('c2', re);
    expect(delivered('o1'), 1);
  });

  test('a reaction to a message of ours ticks it delivered', () async {
    await _sent(mem, 'o2', _bob);
    final like = await wrapMessage(
      '',
      reaction: const ReactionFrame(targetUid: 'o2', emoji: '👍'),
      sender: asSender(_bob),
    );
    await arrive('c3', like);
    expect(delivered('o2'), 1);
  });

  test('a reply naming a message that went to someone else ticks '
      'nothing', () async {
    await _sent(mem, 'o3', _carol);
    final re = await wrapMessage(
      'not yours',
      msgUid: 'in3',
      replyTo: 'o3',
      sender: asSender(_bob),
    );
    await arrive('c4', re);
    expect(delivered('o3'), 0);
  });

  test('a 1:1 reply naming a group message of ours ticks nothing', () async {
    await _sentInGroup(mem, 'g-o1');
    final re = await wrapMessage(
      'about the group',
      msgUid: 'in4',
      replyTo: 'g-o1',
      sender: asSender(_bob),
    );
    await arrive('c5', re);
    expect(delivered('g-o1'), 0);
  });

  test('a reaction to a group message of ours ticks nothing', () async {
    await _sentInGroup(mem, 'g-o2');
    final like = await wrapMessage(
      '',
      reaction: const ReactionFrame(targetUid: 'g-o2', emoji: '👍'),
      groupId: 'g1',
      sender: asSender(_bob),
    );
    await arrive('c7', like);
    // it landed, and still no tick
    expect(mem.rows('reactions'), isNotEmpty);
    expect(delivered('g-o2'), 0);
  });

  test('a reaction from someone else to our message to bob ticks '
      'nothing', () async {
    await _sent(mem, 'o5', _bob);
    final like = await wrapMessage(
      '',
      reaction: const ReactionFrame(targetUid: 'o5', emoji: '👍'),
      sender: asSender(_carol),
    );
    await arrive('c8', like, from: _carol);
    expect(delivered('o5'), 0);
  });

  test('a reply naming their own message changes nothing', () async {
    final hi = await wrapMessage(
      'first',
      msgUid: 'in6',
      sender: asSender(_bob),
    );
    await arrive('c9', hi);
    final before = {
      ...mem.rows('messages').singleWhere((r) => r['msg_uid'] == 'in6'),
    };
    final re = await wrapMessage(
      'and second',
      msgUid: 'in7',
      replyTo: 'in6',
      sender: asSender(_bob),
    );
    await arrive('c10', re);
    expect(
      mem.rows('messages').singleWhere((r) => r['msg_uid'] == 'in6'),
      before,
    );
  });

  // a group message is filed only on sqlite: the map rows lack its queries
  group('on sqlite', () {
    final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;
    late SqliteMem q;

    setUp(() async {
      if (skip != null) return;
      useEngineForTest(_Engine());
      q = SqliteMem.open(path: p.join(docs.path, 'halo.db'))!;
      await appSchemaOn(q);
      await searchTables(q, fresh: true);
      for (final who in [_bob, _carol]) {
        await q.insert('contacts', {
          'halo_id': who,
          'onion': '',
          'xpub': 'x-$who',
          'first_seen': 1,
          'last_seen': 1,
          'accepted': 1,
          'back_paired': 1,
        });
      }
      await q.insert('groups', {
        'group_id': 'g1',
        'name': 'Friends',
        'created_at': 1,
        'is_admin': 0,
        'admin_id': 'someone-else',
      });
      for (final (i, m) in ['me', _bob, _carol].indexed) {
        await q.insert('group_members', {
          'group_id': 'g1',
          'halo_id': m,
          'joined_at': i,
        });
      }
      final rows = _Sql(q);
      useDatabasesForTest(rows, Session(rows));
      final router = VaultRouter(ArrivalStore(), ArrivalSeal());
      await router.load();
      app = AppState(io: io, router: router)
        ..myId = 'me'
        ..sendModeForTest = 'fast';
    });

    tearDown(() async {
      if (skip != null) return;
      await q.close();
    });

    Future<int> tick(String uid) async =>
        ((await q.rawQuery('SELECT delivered FROM messages WHERE msg_uid = ?', [
              uid,
            ])).single['delivered']
            as int?) ??
        0;

    test('a group reply naming our 1:1 message ticks nothing', () async {
      await q.insert('messages', {
        'peer_id': _bob,
        'direction': 'out',
        'plaintext': 'text o4',
        'sent_at': 1,
        'msg_uid': 'o4',
        'sent': 1,
        'delivered': 0,
      });
      final re = await wrapMessage(
        'in the group',
        msgUid: 'in5',
        groupId: 'g1',
        replyTo: 'o4',
        sender: asSender(_bob),
      );
      io.opens['c6'] = (_bob, re);
      await app.receiveOnion(['c6']);
      await settle();
      // it was filed, so the tick was weighed and turned down
      expect(
        await q.rawQuery('SELECT 1 FROM messages WHERE msg_uid = ?', ['in5']),
        hasLength(1),
      );
      expect(await tick('o4'), 0);
    }, skip: skip);

    test('and a 1:1 reply to it still ticks it', () async {
      await q.insert('messages', {
        'peer_id': _bob,
        'direction': 'out',
        'plaintext': 'text o6',
        'sent_at': 1,
        'msg_uid': 'o6',
        'sent': 1,
        'delivered': 0,
      });
      final re = await wrapMessage(
        'got it',
        msgUid: 'in8',
        replyTo: 'o6',
        sender: asSender(_bob),
      );
      io.opens['c11'] = (_bob, re);
      await app.receiveOnion(['c11']);
      await settle();
      expect(await tick('o6'), 1);
    }, skip: skip);
  });
}
