// SPDX-License-Identifier: GPL-3.0-or-later
// the receiver's gate holds a stranger to two however their app is made:
// a sender that skips its own lock and sends five shows two. rows gone from
// here, deleted, unsent or burned, give no slot back, a decline or a deleted
// chat neither: what they send after is dropped, kept nowhere. an accept
// lets the next one in. the arrival and its counts
// on the host's sqlite, the app's own rows
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        HaloEngine,
        useDatabasesForTest,
        useEngineForTest,
        AppStateReceive;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';
import 'sqlite_channel.dart';

const _s = 'stranger-five-times';

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _World {
  _World(this.db);
  final HaloDb db;
  final io = ArrivalIo();
  late AppState app;
  var _n = 0;

  static Future<_World> make([HaloContainer c = HaloContainer.everyday]) async {
    final w = _World(HaloDb(c));
    await w.db.upsertContact(_s, 'o' * 56, 'x-$_s', accepted: 0);
    w.io.sessions = [_s];
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useEngineForTest(_Engine());
    w.app = AppState(io: w.io, router: router)..myId = 'me';
    useDatabasesForTest(w.db, Session(w.db));
    return w;
  }

  Future<String> _cipher(String uid, {String? unsend}) async {
    final c = 'c${_n++}';
    io.opens[c] = (
      _s,
      await wrapMessage(
        unsend == null ? 'words $uid' : '',
        msgUid: uid,
        unsend: unsend,
        sender: asSender(_s),
      ),
    );
    return c;
  }

  Future<void> text(String uid) async {
    await app.receiveOnion([await _cipher(uid)]);
    await Future<void>.delayed(const Duration(milliseconds: 30));
  }

  Future<void> batch(List<String> uids) async {
    await app.receiveOnion([for (final u in uids) await _cipher(u)]);
    await Future<void>.delayed(const Duration(milliseconds: 30));
  }

  // they take one back, as their app does
  Future<void> unsend(String uid) async {
    await app.receiveOnion([await _cipher('un-$uid', unsend: uid)]);
    await Future<void>.delayed(const Duration(milliseconds: 30));
  }

  // its timer ran out here
  Future<void> burn(String uid) async {
    await (await db.open()).update(
      'messages',
      {'burn_at': 1, 'burn_secs': 5},
      where: 'msg_uid = ?',
      whereArgs: [uid],
    );
    await db.purgeExpiredBurns();
  }

  Future<List<String>> shown() async => [
    for (final m in await (await db.open()).query(
      'messages',
      columns: ['msg_uid'],
      where: 'peer_id = ?',
      whereArgs: [_s],
      orderBy: 'id',
    ))
      m['msg_uid'] as String,
  ];

  // every row of every table, to show a dropped one left nothing. but the
  // marks every cipher gets as it is read, before it is opened, which
  // name no one and go by their time
  Future<String> dump() async {
    final d = await db.open();
    final out = StringBuffer();
    for (final t in await d.rawQuery(
      "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name",
    )) {
      final name = t['name'] as String;
      if (name == 'seen_msgs') continue;
      out.writeln('$name: ${await d.rawQuery('SELECT * FROM "$name"')}');
    }
    return out.toString();
  }

  Future<int> held() async => (await (await db.open()).query(
    'held_onion',
    where: 'peer_id = ?',
    whereArgs: [_s],
  )).length;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  late Directory docs;
  SqliteChannel? sql;
  _World? live;

  setUp(() {
    sql = SqliteChannel.install();
    docs = Directory.systemTemp.createTempSync('request_count_gate');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({
      'halo.db.passphrase': '0e' * 32,
      'halo.d.key': "x'${'0d' * 32}'",
    });
  });

  tearDown(() async {
    await live?.db.close();
    live = null;
    sql?.uninstall();
    m.setMockMethodCallHandler(paths, null);
    if (docs.existsSync()) docs.deleteSync(recursive: true);
  });

  Future<_World?> world([HaloContainer c = HaloContainer.everyday]) async {
    if (sql == null) {
      markTestSkipped('no sqlite on this host');
      return null;
    }
    return live = await _World.make(c);
  }

  test('a sender past its own lock sends five: two show', () async {
    final w = await world();
    if (w == null) return;
    for (final u in ['t1', 't2', 't3', 't4', 't5']) {
      await w.text(u);
    }
    expect(await w.shown(), ['t1', 't2']);
    expect(await w.held(), 3);
  });

  test('five in one go: two show', () async {
    final w = await world();
    if (w == null) return;
    await w.batch(['t1', 't2', 't3', 't4', 't5']);
    expect(await w.shown(), ['t1', 't2']);
    expect(await w.held(), 3);
  });

  test('one deleted here, one they unsent, two more: none shows', () async {
    final w = await world();
    if (w == null) return;
    await w.text('t1');
    await w.text('t2');
    await w.db.deleteMessage('t1');
    await w.unsend('t2');
    expect(await w.shown(), isEmpty, reason: 'both rows went');
    await w.text('t3');
    await w.text('t4');
    expect(await w.shown(), isEmpty);
    expect(await w.held(), 2);
  });

  test('one burned here: the third stays held, sent again too', () async {
    final w = await world();
    if (w == null) return;
    await w.text('t1');
    await w.text('t2');
    await w.burn('t1');
    await w.text('t3');
    await w.text('t3');
    expect(await w.shown(), ['t2']);
  });

  for (final turn in ['declined', 'deleted']) {
    for (final c in [HaloContainer.everyday, HaloContainer.decoy]) {
      test(
        '${c == HaloContainer.decoy ? 'decoy' : 'everyday'}, a request $turn at the cap: what they send after is '
        'dropped, kept nowhere, told to no one',
        () async {
          final w = await world(c);
          if (w == null) return;
          await w.batch(['t1', 't2']);
          if (turn == 'declined') {
            await w.db.declineRequest(_s);
          } else {
            await w.db.deleteConversation(_s);
          }
          final before = await w.dump();
          final sent = w.io.sent.length;
          final rang = w.io.shown.length;
          await w.text('t3');
          await w.batch(['t4', 't5']);
          expect(await w.dump(), before);
          expect(w.io.sent, hasLength(sent));
          expect(w.io.shown, hasLength(rang));
          expect(await w.held(), 0);
          expect(await w.db.requestsFrom(_s), 2);
        },
      );
    }
  }

  test('a request deleted with two held: the held go with it', () async {
    final w = await world();
    if (w == null) return;
    await w.batch(['t1', 't2', 't3', 't4']);
    expect(await w.held(), 2);
    await w.db.deleteConversation(_s);
    expect(await w.held(), 0);
  });

  test('under the cap, a declined one still asks again', () async {
    final w = await world();
    if (w == null) return;
    await w.text('t1');
    await w.db.declineRequest(_s);
    await w.text('t2');
    expect(await w.shown(), ['t2']);
  });

  test('the decoy holds them the same way, on its own count', () async {
    final w = await world(HaloContainer.decoy);
    if (w == null) return;
    await w.batch(['t1', 't2']);
    await w.db.deleteMessage('t1');
    await w.db.deleteMessage('t2');
    await w.text('t3');
    expect(await w.shown(), isEmpty);
  });

  test('once accepted the next comes in', () async {
    final w = await world();
    if (w == null) return;
    await w.batch(['t1', 't2', 't3']);
    await w.db.deleteMessage('t1');
    await w.db.acceptRequest(_s);
    await w.text('t4');
    expect(await w.shown(), ['t2', 't4']);
  });
}
