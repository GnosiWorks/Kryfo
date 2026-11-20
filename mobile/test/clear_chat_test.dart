// SPDX-License-Identifier: GPL-3.0-or-later
// clear for both in a 1:1 chat, on the host's sqlite: the frame and its
// checks, what a clear takes on the side it reaches and what it leaves,
// one taken once, what lands late, and the clearer's own side: its chat
// empty, the frame queued with its point and gone once a route takes it
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/clear_chat.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_frame.dart' show kDevInKept;
import 'package:kryfo/devices/own_answer.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateClear,
        AppStateOutbox,
        AppStateReceive,
        AppStateRoute,
        HaloDb,
        kFrameClear,
        useDatabasesForTest;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/reactions/replay_rows.dart' show makeReplayTable;
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/translate/settings.dart' show DbTranslateStore;
import 'package:kryfo/twin_triggers.dart' show kTwinTriggers;
import 'package:kryfo/typing.dart';
import 'package:kryfo/voice/transcript_store.dart' show DbVoiceTxStore;
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';
import 'sqlite_channel.dart';

const _alice = 'amber-otter-lake';
const _eve = 'eager-fox-river';
const _gid = 'g0a1b2c3d4e5f60718293a4b5c6d7e8f9';
const _min = 60000;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the frame', () {
    test('goes out and reads back, and nothing else passes as one', () {
      const f = ClearFrame(id: 'c0a1b2', theirs: 'u9');
      expect(ClearFrame.fromWire(f.toWire())!.theirs, 'u9');
      expect(ClearFrame.fromWire({'i': 'c1'})!.theirs, isNull);
      for (final bad in <Object?>[
        null,
        'c1',
        {'i': 'c1', 'g': 'grp'},
        {'i': ''},
        {'i': 'c 1'},
        {'i': 'c1', 'o': 7},
        {'i': 'x' * 65},
      ]) {
        expect(ClearFrame.fromWire(bad), isNull, reason: '$bad');
      }
    });

    test('its point is when they wrote it, never past when it came', () {
      expect(clearPointOf(written: 100, came: 500), 100);
      expect(clearPointOf(written: 900, came: 500), 500);
    });

    test(
      'the envelope carries it with no uid, no words, no formatting',
      () async {
        final w = await wrapMessage(
          '',
          clear: const ClearFrame(id: 'c1', theirs: 'u1'),
          writtenAt: 42,
        );
        final j = jsonDecode(w.substring(kEnvelopePrefix.length)) as Map;
        expect(j['cl'], {'i': 'c1', 'o': 'u1'});
        expect(j.containsKey('u'), isFalse);
        final env = unwrapMessage(w);
        expect(env.clear!.id, 'c1');
        expect(env.writtenAt, 42);
        expect(env.msgUid, isNull);
      },
    );

    test('this app says it takes one; the dev chat never lets one in', () {
      expect(kMyCaps, contains(kCapClear));
      expect(kKnownCaps, contains(kCapClear));
      expect(kDevInKept, isNot(contains(kClearWire)));
    });

    test('a hide and an unhide carry both marks with the chat', () {
      final src = File('lib/vault_life.dart').readAsStringSync();
      for (final k in [clearInKey(''), clearOutKey('')]) {
        expect(src, contains("'$k' || ?1"), reason: k);
      }
    });

    test(
      'a computer hands one to its phone as a clear and nothing more',
      () async {
        final real = ownAnswerOf(
          await wrapMessage(
            '',
            clear: const ClearFrame(id: 'c7', theirs: 'u1'),
            sender: asSender('me'),
          ),
        );
        expect((real!.kind, real.uid), (AnswerKind.clear, 'c7'));
        final a = ownAnswerOf('halo/1:{"m":"","w":5,"cl":{"i":"c1","o":"u1"}}');
        expect(a!.kind, AnswerKind.clear);
        expect(a.uid, 'c1');
        // words or a uid beside it, or a bad clear, is no answer
        expect(ownAnswerOf('halo/1:{"m":"hi","cl":{"i":"c1"}}'), isNull);
        expect(ownAnswerOf('halo/1:{"m":"","u":"x","cl":{"i":"c1"}}'), isNull);
        expect(ownAnswerOf('halo/1:{"m":"","cl":{"i":"c1","g":1}}'), isNull);
        expect(ownAnswerOf('halo/1:{"m":"","un":"u","cl":{"i":"c1"}}'), isNull);
      },
    );
  });

  group('a chat hidden here, its vault shut', () {
    test('the clear waits sealed for the vault, once, kept past a flood, '
        'and nothing is answered', () async {
      SharedPreferences.setMockInitialValues({});
      final live = ArrivalRows(HaloContainer.everyday);
      final io = ArrivalIo();
      final store = ArrivalStore();
      await store.putHidden(
        _alice,
        kHiddenPeer,
        peerCard(RouterCard(_alice, 'o-a', 'x-a', backPaired: true)),
        1,
      );
      await store.putMeta('pub', 'pub-A');
      final router = VaultRouter(store, ArrivalSeal());
      await router.load();
      final app = AppState(io: io, router: router)..myId = 'me';
      useDatabasesForTest(live, Session(live));
      final f = await wrapMessage(
        '',
        clear: const ClearFrame(id: 'c1'),
        sender: asSender(_alice),
        writtenAt: 5,
      );
      io.opens['k1'] = (_alice, f);
      io.opens['k2'] = (_alice, f);
      await app.receiveOnion(['k1', 'k2']);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(store.inbox, hasLength(1));
      expect(store.inbox.single['uid'], 'c1');
      expect(store.inbox.single['part'], kKeepPart);
      expect(io.sent, isEmpty);
      expect(live.rowWrites, isEmpty);
    });

    test('one clear a sender keeps a slot; more of theirs, and one naming a '
        'group, wait as any arrival does', () async {
      SharedPreferences.setMockInitialValues({});
      final live = ArrivalRows(HaloContainer.everyday);
      final io = ArrivalIo();
      final store = ArrivalStore();
      await store.putHidden(
        _alice,
        kHiddenPeer,
        peerCard(RouterCard(_alice, 'o-a', 'x-a', backPaired: true)),
        1,
      );
      await store.putHidden(
        _gid,
        kHiddenGroup,
        groupCard([RouterCard(_alice, 'o-a', 'x-a', backPaired: true)]),
        1,
      );
      await store.putMeta('pub', 'pub-A');
      final router = VaultRouter(store, ArrivalSeal());
      await router.load();
      final app = AppState(io: io, router: router)..myId = 'me';
      useDatabasesForTest(live, Session(live));
      Future<String> cl(String id, {String? group}) => wrapMessage(
        '',
        clear: ClearFrame(id: id),
        groupId: group,
        sender: asSender(_alice),
        writtenAt: 5,
      );
      final first = await cl('c1');
      io.opens['k1'] = (_alice, first);
      io.opens['k2'] = (_alice, await cl('c2'));
      io.opens['k3'] = (_alice, await cl('c3'));
      io.opens['k4'] = (_alice, first);
      io.opens['k5'] = (_alice, await cl('cg', group: _gid));
      await app.receiveOnion(['k1', 'k2', 'k3', 'k4', 'k5']);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      final kept = [
        for (final r in store.inbox)
          if (r['part'] == kKeepPart) r['uid'],
      ];
      expect(kept, ['c1']);
      expect(store.inbox, hasLength(4));
    });
  });

  group('on the phone', () {
    final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const paths = MethodChannel('plugins.flutter.io/path_provider');
    late Directory docs;
    SqliteChannel? sql;
    late HaloDb db;
    late ArrivalIo io;
    late AppState app;
    var n = 0;

    setUp(() async {
      sql = SqliteChannel.install();
      docs = Directory.systemTemp.createTempSync('clear_chat');
      m.setMockMethodCallHandler(paths, (_) async => docs.path);
      FlutterSecureStorage.setMockInitialValues({
        'halo.db.passphrase': '0e' * 32,
      });
      SharedPreferences.setMockInitialValues({});
      if (sql == null) return;
      db = HaloDb();
      for (final p in [_alice, _eve]) {
        await db.upsertContact(p, 'o' * 56, 'x-$p');
        await (await db.open()).update(
          'contacts',
          {'back_paired': 1, 'caps': 'cc', 'nickname': 'nick $p'},
          where: 'halo_id = ?',
          whereArgs: [p],
        );
      }
      io = ArrivalIo();
      final router = VaultRouter(ArrivalStore(), ArrivalSeal());
      await router.load();
      app = AppState(io: io, router: router)
        ..myId = 'me'
        ..sendModeForTest = 'fast';
      useDatabasesForTest(db, Session(db));
    });

    tearDown(() async {
      if (sql != null) {
        await db.close();
        sql!.uninstall();
      }
      m.setMockMethodCallHandler(paths, null);
      if (docs.existsSync()) docs.deleteSync(recursive: true);
    });

    bool skip() {
      if (sql != null) return false;
      markTestSkipped('no sqlite on this host');
      return true;
    }

    final now = DateTime.now().millisecondsSinceEpoch;

    Future<void> row(
      String uid,
      int written, {
      String dir = 'in',
      String peer = _alice,
      String? group,
      String? media,
      bool got = false,
    }) async {
      await db.saveMessage(
        peer,
        dir,
        'text $uid',
        msgUid: uid,
        groupId: group,
        writtenAt: written,
        sentAt: written,
        mediaPath: media,
      );
      // their receipt came for it
      if (got) {
        await (await db.open()).update(
          'messages',
          {'delivered': 1},
          where: 'msg_uid = ?',
          whereArgs: [uid],
        );
      }
    }

    Future<Set<String>> uids({String peer = _alice}) async => {
      for (final r in await (await db.open()).query(
        'messages',
        columns: ['msg_uid'],
        where: 'peer_id = ?',
        whereArgs: [peer],
      ))
        r['msg_uid'] as String,
    };

    Future<void> from(String who, String plain) async {
      final c = 'c${n++}';
      io.opens[c] = (who, plain);
      await app.receiveOnion([c]);
      await Future<void>.delayed(const Duration(milliseconds: 30));
    }

    // [ok] true, or ten seconds gone
    Future<void> until(Future<bool> Function() ok) async {
      final end = DateTime.now().add(const Duration(seconds: 10));
      while (!await ok() && DateTime.now().isBefore(end)) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
    }

    Future<String> clear(
      String who,
      int written, {
      String id = 'c1',
      String? theirs,
      String? group,
    }) => wrapMessage(
      '',
      clear: ClearFrame(id: id, theirs: theirs),
      groupId: group,
      sender: asSender(who),
      writtenAt: written,
    );

    Future<String> said(String who, String uid, int written) => wrapMessage(
      'hi $uid',
      msgUid: uid,
      sender: asSender(who),
      writtenAt: written,
    );

    test('their rows up to its time and mine up to the newest of mine they '
        'held go, with their files; the rest stays', () async {
      if (skip()) return;
      final file = File('${docs.path}/a2.jpg')..writeAsBytesSync([1, 2, 3]);
      await row('a1', now - 50 * _min);
      await row('a2', now - 40 * _min, media: file.path);
      await row('b1', now - 35 * _min, dir: 'out');
      // mine after the last of mine they held: they never saw it
      await row('b2', now - 20 * _min, dir: 'out');
      // theirs after the clear was made
      await row('a3', now - 5 * _min);
      await row('e1', now - 45 * _min, peer: _eve);
      await row('g1', now - 45 * _min, group: _gid);
      final contactBefore = await db.getContact(_alice);
      await from(_alice, await clear(_alice, now - 10 * _min, theirs: 'b1'));
      expect(await uids(), {'b2', 'a3', 'g1'});
      expect(await uids(peer: _eve), {'e1'});
      expect(file.existsSync(), isFalse);
      final contactAfter = await db.getContact(_alice);
      for (final k in ['nickname', 'xpub', 'accepted', 'verified', 'caps']) {
        expect(contactAfter![k], contactBefore![k], reason: k);
      }
      // nothing is answered for it
      expect(io.sent, isEmpty);
    });

    test('without the newest of mine they held, mine go up to the newest '
        'they got before its time', () async {
      if (skip()) return;
      await row('b1', now - 30 * _min, dir: 'out', got: true);
      await row('b2', now - 5 * _min, dir: 'out', got: true);
      await from(_alice, await clear(_alice, now - 10 * _min));
      expect(await uids(), {'b2'});
    });

    // the newest of mine they held was deleted here for me alone; mine
    // written after it never reached them and stay, as they do when that
    // row is still here
    test(
      'mine they never saw stay when the newest they held is gone here',
      () async {
        if (skip()) return;
        await row('b0', now - 40 * _min, dir: 'out', got: true);
        await row('b2', now - 20 * _min, dir: 'out');
        await from(_alice, await clear(_alice, now - 10 * _min, theirs: 'b1'));
        expect(await uids(), {'b2'});
      },
    );

    test(
      'with no row named and none of mine they got, mine all stay',
      () async {
        if (skip()) return;
        await row('a1', now - 50 * _min);
        await row('b1', now - 30 * _min, dir: 'out');
        await row('b2', now - 20 * _min, dir: 'out');
        await from(_alice, await clear(_alice, now - 10 * _min));
        expect(await uids(), {'b1', 'b2'});
      },
    );

    test('mine they got after its time stay with no row named', () async {
      if (skip()) return;
      await row('b1', now - 30 * _min, dir: 'out', got: true);
      await row('b2', now - 20 * _min, dir: 'out');
      await row('b3', now - 5 * _min, dir: 'out', got: true);
      await from(_alice, await clear(_alice, now - 10 * _min));
      expect(await uids(), {'b2', 'b3'});
    });

    test('a clock set ahead reaches no further than its arrival, and once '
        'put right their next words still come in', () async {
      if (skip()) return;
      await row('a1', now - 30 * _min);
      await from(_alice, await clear(_alice, now + 86400000));
      expect(await uids(), isEmpty);
      // their clock put right: written after it came, by this clock
      final later = DateTime.now().millisecondsSinceEpoch + 1000;
      await from(_alice, await said(_alice, 'a2', later));
      expect(await uids(), {'a2'});
    });

    test('my clock put back after a clear for both keeps nothing of theirs '
        'out until it passes the clear again', () async {
      if (skip()) return;
      final raw = await db.open();
      await clearMarkPut(raw, clearOutKey(_alice), now, now);
      expect(
        await clearKeepsOut(raw, _alice, written: null, mapped: now - 1),
        isTrue,
      );
      expect(
        await clearKeepsOut(
          raw,
          _alice,
          written: null,
          mapped: now - 2 * _min,
          now: now - _min,
        ),
        isFalse,
      );
    });

    test(
      'one clear goes once: again, or an older one, takes nothing new',
      () async {
        if (skip()) return;
        await row('a1', now - 30 * _min);
        await from(_alice, await clear(_alice, now - 10 * _min));
        expect(await uids(), isEmpty);
        await row('b9', now - 15 * _min, dir: 'out', got: true);
        await row('a9', now - 15 * _min);
        // the same clear on another route, and an older one
        await from(_alice, await clear(_alice, now - 10 * _min));
        await from(_alice, await clear(_alice, now - 20 * _min, id: 'c0'));
        expect(await uids(), {'b9', 'a9'});
        // a newer one takes them
        await from(_alice, await clear(_alice, now - 1 * _min, id: 'c2'));
        expect(await uids(), isEmpty);
      },
    );

    test('a clear cut short before its delete is taken again on its next '
        'copy', () async {
      if (skip()) return;
      await row('a1', now - 30 * _min);
      final raw = await db.open();
      await raw.execute(
        'CREATE TRIGGER cut_short BEFORE DELETE ON messages '
        "BEGIN SELECT RAISE(ABORT, 'cut'); END",
      );
      final f = await clear(_alice, now - 10 * _min);
      // cut short: the arrival fails, as a crash mid-delete would leave it
      try {
        await from(_alice, f);
      } catch (_) {}
      expect(await uids(), {'a1'});
      await raw.execute('DROP TRIGGER cut_short');
      await from(_alice, f);
      expect(await uids(), isEmpty);
    });

    test('what they wrote before it and lands after it stays out; what they '
        'wrote after it goes in, even when it overtook it', () async {
      if (skip()) return;
      await from(_alice, await said(_alice, 'late-new', now - 2 * _min));
      await from(_alice, await clear(_alice, now - 10 * _min));
      expect(await uids(), {'late-new'});
      await from(_alice, await said(_alice, 'late-old', now - 12 * _min));
      expect(await uids(), {'late-new'});
      await from(_alice, await said(_alice, 'after', now - 1 * _min));
      expect(await uids(), {'late-new', 'after'});
    });

    test('one kept out by a clear is ticked, whatever its clock says: one a '
        'relay held and one that came now with their clock put back', () async {
      if (skip()) return;
      await from(_alice, await clear(_alice, now - 10 * _min));
      // their clock put back: written now, it says before the clear
      await from(_alice, await said(_alice, 'stepped', now - 12 * _min));
      final c = 'r${n++}';
      io.opens[c] = (_alice, await said(_alice, 'held', now - 40 * _min));
      await app.receiveRelay(
        [(peer: 'x-$_alice', cipher: c)],
        written: [now - 40 * _min],
        reached: [(from: now - 41 * _min, until: now - 39 * _min)],
      );
      // the receipts go out unawaited: waited for, however slow the host
      for (
        var i = 0;
        i < 250 &&
            (io.ticksFor('stepped').isEmpty || io.ticksFor('held').isEmpty);
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect(await uids(), isEmpty);
      expect(io.ticksFor('stepped'), isNotEmpty);
      expect(io.ticksFor('held'), isNotEmpty);
    });

    test('the far side sees the same ticks from a chat in view as from a '
        'hidden chat with the vault shut', () async {
      if (skip()) return;
      final w = now - 12 * _min;
      Future<List<String>> frames() async => [
        await said(_alice, 't1', w),
        await wrapMessage(
          '',
          msgUid: 't1',
          preview: const {'u': 'https://kryfo.app', 't': 'Kryfo'},
          sender: asSender(_alice),
          writtenAt: w,
        ),
        for (var i = 0; i < 2; i++)
          await wrapMessage(
            '',
            msgUid: 's1',
            mediaId: 's1',
            chunkIndex: i,
            chunkTotal: 2,
            fileB64: base64Encode(List.filled(300, i)),
            fileName: 'x.bin',
            sender: asSender(_alice),
            writtenAt: w,
          ),
      ];
      Map<String, int> ticks(ArrivalIo o) => {
        for (final u in ['t1', 's1']) u: o.ticksFor(u).length,
      };
      // a receipt goes out unawaited: wait for both, then a little more
      // for any second one
      Future<void> settle(ArrivalIo o) async {
        for (var i = 0; i < 150 && ticks(o).values.contains(0); i++) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }

      // in view: a clear from them, then their frames from before it
      await from(_alice, await clear(_alice, now - 10 * _min));
      for (final f in await frames()) {
        await from(_alice, f);
      }
      expect(await uids(), isEmpty);
      await settle(io);
      final shown = ticks(io);

      // hidden here, the vault shut: every frame waits sealed
      final store = ArrivalStore();
      await store.putHidden(
        _alice,
        kHiddenPeer,
        peerCard(RouterCard(_alice, 'o-a', 'x-a', backPaired: true)),
        1,
      );
      await store.putMeta('pub', 'pub-A');
      final router = VaultRouter(store, ArrivalSeal());
      await router.load();
      final hio = ArrivalIo();
      final hidden = AppState(io: hio, router: router)..myId = 'me';
      final fs = await frames();
      for (var i = 0; i < fs.length; i++) {
        hio.opens['h$i'] = (_alice, fs[i]);
        await hidden.receiveOnion(['h$i']);
        await Future<void>.delayed(const Duration(milliseconds: 30));
      }
      expect(store.inbox, isNotEmpty);
      await settle(hio);
      expect(shown, ticks(hio));
      expect(shown, {'t1': 1, 's1': 1});
    });

    test('my clear: theirs from before it that a relay held stays out and is '
        'ticked; one that came now is placed by this clock and comes in, '
        'whatever their clock says', () async {
      if (skip()) return;
      await row('a1', now - 30 * _min);
      await app.clearChat(_alice, both: true);
      await from(_alice, await said(_alice, 'stepped', now - 31 * _min));
      final c = 'r${n++}';
      io.opens[c] = (_alice, await said(_alice, 'held', now - 40 * _min));
      await app.receiveRelay(
        [(peer: 'x-$_alice', cipher: c)],
        written: [now - 40 * _min],
        reached: [(from: now - 41 * _min, until: now - 39 * _min)],
      );
      // the arrivals finish on their own time: a busy host is slow, never
      // wrong
      await until(
        () async =>
            (await uids()).contains('stepped') &&
            io.ticksFor('held').isNotEmpty,
      );
      expect(await uids(), {'stepped'});
      expect(io.ticksFor('held'), isNotEmpty);
    });

    test('from someone else it takes only their own chat, and never from a '
        'stranger, someone blocked or inside a group', () async {
      if (skip()) return;
      await row('a1', now - 30 * _min);
      await row('e1', now - 30 * _min, peer: _eve);
      await row('g1', now - 30 * _min, group: _gid, peer: _eve);
      await from(_eve, await clear(_eve, now - 10 * _min));
      expect(await uids(), {'a1'});
      expect(await uids(peer: _eve), {'g1'});

      // a group frame
      await row('a2', now - 30 * _min);
      await from(
        _alice,
        await clear(_alice, now - 10 * _min, id: 'cg', group: _gid),
      );
      expect(await uids(), {'a1', 'a2'});

      // someone not accepted
      await (await db.open()).update(
        'contacts',
        {'accepted': 0},
        where: 'halo_id = ?',
        whereArgs: [_alice],
      );
      await from(_alice, await clear(_alice, now - 10 * _min, id: 'cs'));
      expect(await uids(), {'a1', 'a2'});

      // someone blocked
      await (await db.open()).update(
        'contacts',
        {'accepted': 1, 'blocked': 1},
        where: 'halo_id = ?',
        whereArgs: [_alice],
      );
      await from(_alice, await clear(_alice, now - 10 * _min, id: 'cb'));
      expect(await uids(), {'a1', 'a2'});
    });

    test('a key that moved and is not looked at yet clears nothing', () async {
      if (skip()) return;
      await row('a1', now - 30 * _min);
      await db.setKeyChanged(_alice, true);
      await from(_alice, await clear(_alice, now - 10 * _min, id: 'ck'));
      expect(await uids(), {'a1'});
      await db.setKeyChanged(_alice, false);
      await from(_alice, await clear(_alice, now - 10 * _min, id: 'ck2'));
      expect(await uids(), isEmpty);
    });

    test('a twin of the uid in a group keeps its reactions', () async {
      if (skip()) return;
      await row('x1', now - 30 * _min, group: _gid, peer: _eve);
      await row('x1', now - 30 * _min);
      await row('a1', now - 30 * _min);
      await db.addReaction('x1', _eve, 'ok');
      await db.addReaction('a1', _eve, 'ok');
      await from(_alice, await clear(_alice, now - 10 * _min));
      expect(await uids(), isEmpty);
      expect(await uids(peer: _eve), {'x1'});
      final left = await (await db.open()).query(
        'reactions',
        columns: ['msg_uid'],
      );
      expect([for (final r in left) r['msg_uid']], ['x1']);
    });

    test('a 1:1 row sharing a uid with a group poll takes nothing of the '
        'group\'s when it goes, on a file made before too; the poll itself '
        'still takes it all', () async {
      if (skip()) return;
      final voice = DbVoiceTxStore(() => db.open());
      final words = DbTranslateStore(() => db.open());
      await voice.kept(_gid);
      await words.kept(_gid);
      // a file made before: the triggers as they were
      const before = {
        'poll_votes_follow':
            'AFTER DELETE ON messages WHEN old.msg_uid IS NOT NULL BEGIN '
            'DELETE FROM poll_votes WHERE poll_uid = old.msg_uid; END',
        'polls_gone_mark':
            'AFTER DELETE ON messages WHEN old.poll IS NOT NULL AND '
            'old.msg_uid IS NOT NULL BEGIN INSERT OR REPLACE INTO polls_gone '
            "(uid, at) VALUES (old.msg_uid, CAST(strftime('%s','now') AS "
            'INTEGER) * 1000); END',
        'frame_order_follow':
            'AFTER DELETE ON messages WHEN old.msg_uid IS NOT NULL BEGIN '
            'DELETE FROM frame_order WHERE msg_uid = old.msg_uid; END',
        'group_media_owed_follow':
            'AFTER DELETE ON messages WHEN old.msg_uid IS NOT NULL BEGIN '
            'DELETE FROM group_media_owed WHERE msg_uid = old.msg_uid; END',
        'notif_rings_follow':
            'AFTER DELETE ON messages BEGIN DELETE FROM notif_rings WHERE '
            'msg_uid = old.msg_uid; END',
        'voice_tx_gone':
            'AFTER DELETE ON messages BEGIN DELETE FROM voice_tx WHERE uid = '
            'old.msg_uid; END',
        'translate_kept_gone':
            'AFTER DELETE ON messages BEGIN DELETE FROM translate_kept WHERE '
            'uid = old.msg_uid; END',
        'fx_owed_follow':
            'AFTER DELETE ON messages WHEN old.msg_uid IS NOT NULL BEGIN '
            'DELETE FROM fx_owed WHERE msg_uid = old.msg_uid; END',
      };
      var raw = await db.open();
      await makeReplayTable(raw);
      for (final e in before.entries) {
        await raw.execute('DROP TRIGGER IF EXISTS ${e.key}');
        await raw.execute('CREATE TRIGGER ${e.key} ${e.value}');
      }
      await db.close();
      raw = await db.open();
      await DbVoiceTxStore(() async => raw).kept(_gid);
      await DbTranslateStore(() async => raw).kept(_gid);
      // each made again in today's shape, so the next open writes nothing
      for (final name in before.keys) {
        final sql =
            (await raw.rawQuery(
                  'SELECT sql FROM sqlite_master WHERE name = ?',
                  [name],
                )).single['sql']
                as String;
        final want = kTwinTriggers[name]!;
        expect(
          sql.endsWith(want.substring(want.indexOf(name) + name.length)),
          isTrue,
          reason: name,
        );
      }

      await row('p1', now - 30 * _min, group: _gid, peer: _eve);
      await row('p1', now - 30 * _min);
      await raw.update('messages', {'poll': '{}'});
      await db.putPollVote('p1', _eve, _gid, [0], 1);
      await raw.insert('group_media_owed', {
        'msg_uid': 'p1',
        'group_id': _gid,
        'member': _eve,
        'total': 1,
        'sent_to': 1,
        'since': 1,
        'next_at': 1,
      });
      await db.noteRing(7, 'group:$_gid', 'p1');
      await raw.insert('frame_order', {
        'msg_uid': 'p1',
        'sender': _eve,
        'kind': 'edit',
        'w': 1,
      });
      await raw.insert('voice_tx', {
        'uid': 'p1',
        'chat': _gid,
        'lang': 'en',
        'model': 'm',
        'pieces': '[]',
      });
      await raw.insert('translate_kept', {
        'uid': 'p1',
        'chat': _gid,
        'src': 's',
        'way': 'w',
        'body': 'b',
      });
      await raw.insert('fx_owed', {
        'msg_uid': 'p1',
        'reactor': _eve,
        'emoji': 'x',
        'at': 1,
      });
      const tables = {
        'fx_owed': 'msg_uid',
        'poll_votes': 'poll_uid',
        'group_media_owed': 'msg_uid',
        'notif_rings': 'msg_uid',
        'frame_order': 'msg_uid',
        'voice_tx': 'uid',
        'translate_kept': 'uid',
      };
      Future<Map<String, int>> counts() async => {
        for (final e in tables.entries)
          e.key: (await raw.query(
            e.key,
            where: '${e.value} = ?',
            whereArgs: ['p1'],
          )).length,
      };

      // the 1:1 twin taken back
      await db.deleteMessage('p1', from: _alice);
      expect(await uids(), isEmpty);
      expect(await counts(), {for (final t in tables.keys) t: 1});
      expect(await raw.query('polls_gone'), isEmpty);

      // the group's poll goes: all of it with it
      await db.deleteMessage('p1');
      expect(await counts(), {for (final t in tables.keys) t: 0});
      expect((await raw.query('polls_gone')).single['uid'], 'p1');
    });

    test('clearing for both: mine empties, the frame waits with its point '
        'and the newest of theirs, and goes once a route is back', () async {
      if (skip()) return;
      await row('a1', now - 30 * _min);
      await row('a2', now - 20 * _min);
      await row('b1', now - 10 * _min, dir: 'out');
      await row('e1', now - 10 * _min, peer: _eve);
      io.down = true;
      await app.clearChat(_alice, both: true);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(await uids(), isEmpty);
      expect(await uids(peer: _eve), {'e1'});
      expect((await db.getContact(_alice))!['nickname'], 'nick $_alice');
      final raw = await db.open();
      final q = (await raw.query('frames_out')).single;
      expect(q['kind'], kFrameClear);
      expect(q['body'], 'a2');
      expect(io.sent, isEmpty);

      io.down = false;
      // its gap waited out
      await raw.rawUpdate('UPDATE frames_out SET next_at = 0, at = at - 60000');
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 80));
      final went = [
        for (final (_, c) in io.sent)
          if (c.contains('"cl"'))
            unwrapMessage(c.substring(c.indexOf('halo/'))),
      ];
      expect(went, hasLength(1));
      expect(went.single.clear!.theirs, 'a2');
      // every copy says the time it was made, not the time it went
      expect(went.single.writtenAt, (q['at'] as int) - 60000);
      expect(await raw.query('frames_out'), isEmpty);
    });

    test(
      'after clearing for both, what of theirs from before it a relay '
      'held lands late and stays out here too; what is newer comes in',
      () async {
        if (skip()) return;
        await row('a1', now - 30 * _min);
        io.down = true;
        await app.clearChat(_alice, both: true);
        final c = 'r${n++}';
        io.opens[c] = (_alice, await said(_alice, 'old', now - 40 * _min));
        await app.receiveRelay(
          [(peer: 'x-$_alice', cipher: c)],
          written: [now - 40 * _min],
          reached: [(from: now - 41 * _min, until: now - 39 * _min)],
        );
        await Future<void>.delayed(const Duration(milliseconds: 30));
        expect(await uids(), isEmpty);
        await from(_alice, await said(_alice, 'new', now + 1000));
        expect(await uids(), {'new'});
      },
    );

    test(
      'in the decoy a clear for both empties its chat and never leaves',
      () async {
        if (skip()) return;
        final decoy = HaloDb(HaloContainer.decoy);
        await decoy.upsertContact(_alice, 'o' * 56, 'x-$_alice');
        await (await decoy.open()).update(
          'contacts',
          {'back_paired': 1, 'caps': 'cc'},
          where: 'halo_id = ?',
          whereArgs: [_alice],
        );
        await decoy.saveMessage(_alice, 'in', 'hi', msgUid: 'd1');
        useDatabasesForTest(decoy, Session(decoy));
        await app.clearChat(_alice, both: true);
        await app.drainOutbox();
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(io.sent, isEmpty);
        expect(await (await decoy.open()).query('messages'), isEmpty);
        // the everyday side heard nothing of it
        expect(await (await db.open()).query('frames_out'), isEmpty);
        await decoy.close();
      },
    );

    test('clearing for me alone sends nothing', () async {
      if (skip()) return;
      await row('a1', now - 30 * _min);
      await app.clearChat(_alice, both: false);
      expect(await uids(), isEmpty);
      expect(await (await db.open()).query('frames_out'), isEmpty);
    });

    test('the box: there for a contact, tickable only when their app takes '
        'it, and not there for someone blocked or a request', () async {
      if (skip()) return;
      expect(await app.clearOfferOf(_alice), (shown: true, peerCan: true));
      final raw = await db.open();
      await raw.update(
        'contacts',
        {'caps': 'ty,pp'},
        where: 'halo_id = ?',
        whereArgs: [_alice],
      );
      expect(await app.clearOfferOf(_alice), (shown: true, peerCan: false));
      await raw.update(
        'contacts',
        {'accepted': 0},
        where: 'halo_id = ?',
        whereArgs: [_alice],
      );
      expect((await app.clearOfferOf(_alice)).shown, isFalse);
      await raw.update(
        'contacts',
        {'blocked': 1},
        where: 'halo_id = ?',
        whereArgs: [_eve],
      );
      expect((await app.clearOfferOf(_eve)).shown, isFalse);
      expect((await app.clearOfferOf('nobody-here-now')).shown, isFalse);
    });
  });
}
