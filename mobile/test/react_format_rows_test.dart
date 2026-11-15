// SPDX-License-Identifier: GPL-3.0-or-later
// what is kept beside a row on a real sqlite: a message's formatting, under
// its uid, chat and sender, gone with its message; an effect owed once,
// dropped by a plain swap, gone with its message
import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/format/format_rows.dart';
import 'package:kryfo/format/format_spans.dart';
import 'package:kryfo/format/format_store.dart';
import 'package:kryfo/message_envelope.dart' show ReactionFrame;
import 'package:kryfo/reactions/react_hooks.dart';
import 'package:kryfo/main.dart' show HaloDb;
import 'package:kryfo/reactions/replay_rows.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqlite3/open.dart';

const _plain = '/usr/lib/x86_64-linux-gnu/libsqlite3.so.0';

class _Rows extends HaloDb {
  _Rows(this.db);
  final Database db;
  @override
  Future<Database> open() async => db;
}

void main() {
  final skip = File(_plain).existsSync() ? false : 'no system sqlite here';
  late Database db;
  late _Rows d;

  setUp(() async {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open(_plain));
    db = await databaseFactoryFfiNoIsolate.openDatabase(inMemoryDatabasePath);
    await db.execute(
      'CREATE TABLE messages (id INTEGER PRIMARY KEY, peer_id TEXT, '
      'direction TEXT, group_id TEXT, msg_uid TEXT, plaintext TEXT)',
    );
    await db.insert('messages', {
      'peer_id': 'bob',
      'direction': 'in',
      'msg_uid': 'm1',
      'plaintext': 'hello world',
    });
    d = _Rows(db);
  });

  tearDown(() => db.close());

  const bobs = (uid: 'm1', chat: 'bob', from: 'bob');

  test('formatting kept, read against its words, gone with the row', () async {
    await saveFormatOn(d, bobs, const [FormatSpan(Fmt.bold, 0, 5)]);
    expect(await formatsOn(d, {bobs: 'hello world'}), {
      bobs: const [FormatSpan(Fmt.bold, 0, 5)],
    });
    // words too short for the ranges: none drawn
    expect(await formatsOn(d, {bobs: 'hey'}), isEmpty);
    await db.delete('messages', where: 'msg_uid = ?', whereArgs: ['m1']);
    expect(await db.query('msg_format'), isEmpty);
  }, skip: skip);

  group('a uid another sender also sent', () {
    const g = 'group:g1';
    const alice = (uid: 'u1', chat: g, from: 'alice');
    const mallory = (uid: 'u1', chat: g, from: 'mallory');
    const ours = (uid: 'u1', chat: 'bob', from: '');
    const link = [FormatSpan(Fmt.link, 0, 5, url: 'https://evil.example')];

    setUp(() async {
      for (final (peer, dir, group) in [
        ('alice', 'in', 'g1'),
        ('mallory', 'in', 'g1'),
        ('bob', 'out', null),
      ]) {
        await db.insert('messages', {
          'peer_id': peer,
          'direction': dir,
          'group_id': group,
          'msg_uid': 'u1',
          'plaintext': 'hello world',
        });
      }
    });

    test('the forger\'s ranges never land on alice\'s or ours', () async {
      await keepArrivedFormat(d, alice, 'hello world', const [
        FormatSpan(Fmt.bold, 0, 5),
      ]);
      await keepArrivedFormat(d, mallory, 'hello world', link);
      final got = await formatsOn(d, {
        alice: 'hello world',
        ours: 'hello world',
        mallory: 'hello world',
      });
      expect(got[alice], const [FormatSpan(Fmt.bold, 0, 5)]);
      expect(got[ours], isNull);
      expect(got[mallory], link);
    });

    test('the forged twin going takes only its own ranges', () async {
      await keepArrivedFormat(d, alice, 'hello world', const [
        FormatSpan(Fmt.bold, 0, 5),
      ]);
      await keepArrivedFormat(d, mallory, 'hello world', link);
      await db.delete(
        'messages',
        where: 'msg_uid = ? AND peer_id = ?',
        whereArgs: ['u1', 'mallory'],
      );
      final got = await formatsOn(d, {
        alice: 'hello world',
        mallory: 'hello world',
      });
      expect(got.keys, [alice]);
    });

    test('a first-shape table moves over, unsure uids dropped', () async {
      final old = await databaseFactoryFfiNoIsolate.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false),
      );
      addTearDown(old.close);
      await old.execute(
        'CREATE TABLE messages (id INTEGER PRIMARY KEY, peer_id TEXT, '
        'direction TEXT, group_id TEXT, msg_uid TEXT, plaintext TEXT)',
      );
      await old.execute(
        'CREATE TABLE msg_format (msg_uid TEXT PRIMARY KEY, f TEXT NOT NULL)',
      );
      await old.execute(
        'CREATE TRIGGER msg_format_follow AFTER DELETE ON messages WHEN '
        'old.msg_uid IS NOT NULL BEGIN DELETE FROM msg_format WHERE '
        'msg_uid = old.msg_uid; END',
      );
      for (final (peer, dir, uid) in [
        ('carol', 'out', 'one'),
        ('alice', 'in', 'two'),
        ('mallory', 'in', 'two'),
      ]) {
        await old.insert('messages', {
          'peer_id': peer,
          'direction': dir,
          'msg_uid': uid,
          'plaintext': 'hello world',
        });
        await old.insert('msg_format', {
          'msg_uid': uid,
          'f': '[["b",0,5]]',
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      final od = _Rows(old);
      final mine = (uid: 'one', chat: 'carol', from: '');
      expect(await formatsOn(od, {mine: 'hello world'}), {
        mine: const [FormatSpan(Fmt.bold, 0, 5)],
      });
      expect(await old.query('msg_format', where: "msg_uid = 'two'"), isEmpty);
      final triggers = await old.rawQuery(
        "SELECT name FROM sqlite_master WHERE type = 'trigger'",
      );
      expect([for (final t in triggers) t['name']], ['msg_format_gone']);
    });

    test(
      'a chat\'s formatted messages in one read, each with its words',
      () async {
        await keepArrivedFormat(d, alice, 'hello world', const [
          FormatSpan(Fmt.bold, 0, 5),
        ]);
        await keepArrivedFormat(d, mallory, 'hello world', link);
        final got = await chatFormatsOn(d, g);
        expect(got[alice]!.$1, 'hello world');
        expect(got[alice]!.$2, const [FormatSpan(Fmt.bold, 0, 5)]);
        expect(got[mallory]!.$2, link);
        expect(got.keys.where((k) => k.chat != g), isEmpty);
        final idx = await db.rawQuery(
          "SELECT name FROM sqlite_master WHERE type = 'index' "
          "AND name = 'msg_format_chat'",
        );
        expect(idx, hasLength(1));
      },
    );

    test('two bubbles of one uid read once each, no loop', () async {
      var reads = 0;
      final cache = FormatCache(
        read: (keys) {
          reads++;
          return formatsOn(d, keys);
        },
      );
      await keepArrivedFormat(d, alice, 'hello world', const [
        FormatSpan(Fmt.bold, 0, 5),
      ]);
      for (var round = 0; round < 5; round++) {
        cache.of(alice, 'hello world');
        cache.of(mallory, 'hello world');
        // the same key over other words, as a translation once did
        cache.of(alice, 'hola mundo!');
        await pumpEventQueue();
      }
      expect(cache.of(alice, 'hello world'), const [
        FormatSpan(Fmt.bold, 0, 5),
      ]);
      expect(cache.of(mallory, 'hello world'), isEmpty);
      expect(reads, lessThanOrEqualTo(2));
    });
  }, skip: skip);

  test('an effect is owed once; a plain swap drops it', () async {
    await noteReplay(d, 'm1', 'bob', '❤️', big: true);
    expect(await db.query('fx_owed'), hasLength(1));
    await noteReplay(d, 'm1', 'bob', '👍', big: false);
    expect(await db.query('fx_owed'), isEmpty);
    await noteReplay(d, 'm1', 'bob', kFokiaForTest, big: true);
    await db.delete('messages', where: 'msg_uid = ?', whereArgs: ['m1']);
    expect(await db.query('fx_owed'), isEmpty);
  }, skip: skip);

  test(
    'one big effect a reactor every ten seconds, the rest are taps',
    () async {
      var now = 1000000;
      bigEffectClock = () => now;
      forgetBigEffects();
      addTearDown(() {
        bigEffectClock = () => DateTime.now().millisecondsSinceEpoch;
        forgetBigEffects();
      });
      Future<void> held(String uid, String who) => oweReplay(
        d,
        ReactionFrame(targetUid: uid, emoji: '\u2764\uFE0F', big: true),
        who,
      );
      Future<List<Object?>> owed() async => [
        for (final r in await db.query('fx_owed', orderBy: 'msg_uid'))
          '${r['msg_uid']}/${r['reactor']}',
      ];
      await held('m1', 'bob');
      await held('m2', 'bob');
      // someone else's own is theirs
      await held('m3', 'carol');
      expect(await owed(), ['m1/bob', 'm3/carol']);
      now += kBigEffectGap.inMilliseconds;
      await held('m4', 'bob');
      expect(await owed(), ['m1/bob', 'm3/carol', 'm4/bob']);
    },
    skip: skip,
  );

  test('an edit before it went leaves the old ranges off the wire', () {
    final cache = FormatCache(read: (_) async => {});
    cache.put(
      (uid: 's1', chat: 'bob', from: ''),
      'hello world',
      const [FormatSpan(Fmt.spoiler, 6, 11)],
    );
    expect(cache.peek('s1', 'hello world'), const [
      FormatSpan(Fmt.spoiler, 6, 11),
    ]);
    expect(cache.peek('s1', 'hi, world is edited'), isNull);
  });

  test('at most the newest kReplayMost are kept', () async {
    for (var i = 0; i < kReplayMost + 5; i++) {
      await noteReplay(d, 'm$i', 'bob', '🔥', big: true);
    }
    expect(await db.query('fx_owed'), hasLength(kReplayMost));
  }, skip: skip);
}

const kFokiaForTest = '\u{1F9AD}';
