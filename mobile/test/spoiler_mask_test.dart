// SPDX-License-Identifier: GPL-3.0-or-later
// a spoiler's words show only in its bubble: never in a notification, a
// banner or a desktop toast, the chat's line on home, a quote, a search hit
// or the history a linked computer copies
import 'dart:ffi';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/device_send.dart' show kOwnPassOnKeys;
import 'package:kryfo/format/format_lane.dart' show bubbleFormatKey;
import 'package:kryfo/format/format_rows.dart';
import 'package:kryfo/format/format_spans.dart';
import 'package:kryfo/format/format_store.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        useDatabasesForTest,
        AppStateReceive,
        AppStateRoute,
        chatHitsIn;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/search.dart' show SearchKind;
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqlite3/open.dart';

import 'arrival_fakes.dart';
import 'mem_db.dart';

const _plain = '/usr/lib/x86_64-linux-gnu/libsqlite3.so.0';
const _said = 'the killer is Bruce';
const _bruce = [FormatSpan(Fmt.spoiler, 14, 19)];
const _hidden = 'the killer is $kSpoilerMask';

class _Sql extends HaloDb {
  _Sql(this.db);
  final Database db;
  @override
  Future<Database> open() async => db;
}

class _Mem extends HaloDb {
  _Mem(this.mem);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
  @override
  Future<List<Map<String, Object?>>> unsentOutbox({
    Set<String> skip = const {},
  }) async => const [];
  @override
  Future<void> bumpUnread(String peerId) async {}
  @override
  Future<Map<String, Map<String, Object?>>> lastMessages() async => {};
  @override
  Future<int> pendingRequestCount() async => 0;
  @override
  Future<List<Map<String, Object?>>> pendingRequests() async => const [];
  @override
  Future<List<Map<String, Object?>>> askedRequests() async => const [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('maskSpoilers', () {
    test('a spoiler goes, the rest stays', () {
      expect(maskSpoilers(_said, _bruce), _hidden);
      expect(maskSpoilers(_said, const []), _said);
      expect(maskSpoilers(_said, const [FormatSpan(Fmt.bold, 0, 3)]), _said);
    });

    test('the mask says nothing of how long the words were', () {
      expect(
        maskSpoilers('a b', const [FormatSpan(Fmt.spoiler, 0, 1)]),
        '$kSpoilerMask b',
      );
      expect(
        maskSpoilers('${'x' * 40} b', const [FormatSpan(Fmt.spoiler, 0, 40)]),
        '$kSpoilerMask b',
      );
    });

    test('two that touch are one; an edge in an emoji takes all of it', () {
      expect(
        maskSpoilers('abcdef', const [
          FormatSpan(Fmt.spoiler, 0, 3),
          FormatSpan(Fmt.spoiler, 2, 5),
        ]),
        '${kSpoilerMask}f',
      );
      // 😀 is two units: a range on its second half hides the whole of it
      expect(
        maskSpoilers('a😀b', const [FormatSpan(Fmt.spoiler, 2, 3)]),
        'a${kSpoilerMask}b',
      );
      expect(
        maskSpoilers('a😀b', const [FormatSpan(Fmt.spoiler, 0, 2)]),
        '${kSpoilerMask}b',
      );
    });
  });

  test('a group message from my computer goes on with its formatting', () {
    // the phone passes only these keys on as its own; without the ranges the
    // members would read a spoiler typed on the computer in plain words
    expect(kOwnPassOnKeys, contains(kFormatWire));
  });

  test(
    'forwarded words come without a spoiler\'s, read first if need be',
    () async {
      const k = (uid: 'u1', chat: 'bob', from: 'bob');
      final cache = FormatCache(
        read: (keys) async => {for (final k in keys.keys) k: _bruce},
        readChat: (chat) async => {k: (_said, _bruce)},
      );
      // nothing held yet: it is read before the words go
      expect(await cache.maskedNow(k, _said), _hidden);
      expect(await cache.maskedNow(null, 'plain'), 'plain');
      // a read that fails sends none of the words
      final broken = FormatCache(
        read: (keys) async => {},
        readChat: (chat) async => null,
      );
      expect(await broken.maskedNow(k, _said), kSpoilerMask);
    },
  );

  test('a room keeps its formatting: its frame carries the ranges, and they '
      'are kept under the key its bubble reads', () async {
    const room = 'room0000000001';
    formatForWire = (_, _) async => _bruce;
    addTearDown(() => formatForWire = null);
    final env = unwrapMessage(
      await wrapMessage(
        _said,
        msgUid: 'r1',
        groupId: room,
        sender: asSender('sam'),
      ),
    );
    expect(env.groupId, room);
    expect(env.format, _bruce);
    // the arrival files it as state_arrivals does, for any group or room
    expect(
      formatKey(env.msgUid, formatChatOf('sam', env.groupId), from: 'sam'),
      bubbleFormatKey('r1', room, out: false, from: 'sam', group: true),
    );
  });

  test('the cache says nothing until it has read, then hides', () async {
    var reads = 0;
    final cache = FormatCache(
      read: (keys) async {
        reads++;
        return {for (final k in keys.keys) k: _bruce};
      },
    );
    const k = (uid: 'u1', chat: 'bob', from: 'bob');
    expect(cache.masked(k, _said), isNull);
    await pumpEventQueue();
    expect(cache.masked(k, _said), _hidden);
    expect(reads, 1);
    // no uid: nothing to read, the words as they are
    expect(cache.masked(null, _said), _said);
  });

  group('on a real sqlite', () {
    final skip = File(_plain).existsSync() ? false : 'no system sqlite here';
    late Database db;
    late _Sql d;

    setUp(() async {
      open.overrideFor(
        OperatingSystem.linux,
        () => DynamicLibrary.open(_plain),
      );
      db = await databaseFactoryFfiNoIsolate.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false),
      );
      await db.execute('''
        CREATE TABLE messages (
          id INTEGER PRIMARY KEY, peer_id TEXT, direction TEXT,
          plaintext TEXT, media_path TEXT, file_path TEXT, file_name TEXT,
          sent_at INTEGER, written_at INTEGER, sticker TEXT,
          burn_secs INTEGER, burn_at INTEGER, burn_unseen INTEGER DEFAULT 0,
          msg_uid TEXT, group_id TEXT, poll TEXT, preview TEXT,
          saved INTEGER DEFAULT 0
        )
      ''');
      await db.execute(
        'CREATE TABLE contacts (halo_id TEXT, blocked INTEGER, '
        'accepted INTEGER)',
      );
      await db.execute('CREATE TABLE groups (group_id TEXT)');
      await db.execute('CREATE VIRTUAL TABLE msg_fts USING fts5(body)');
      await db.insert('contacts', {
        'halo_id': 'bob',
        'blocked': 0,
        'accepted': 1,
      });
      await db.insert('groups', {'group_id': 'g1'});
      var id = 0;
      for (final (peer, dir, group, uid) in [
        ('bob', 'in', null, 'u1'),
        ('alice', 'in', 'g1', 'u2'),
        // another sender's twin of u2: no spoiler of alice's goes on it
        ('mallory', 'in', 'g1', 'u2'),
      ]) {
        id++;
        await db.insert('messages', {
          'id': id,
          'peer_id': peer,
          'direction': dir,
          'group_id': group,
          'msg_uid': uid,
          'plaintext': _said,
          'sent_at': id,
          'written_at': group == null ? id : (peer == 'alice' ? 10 : 1),
        });
        await db.insert('msg_fts', {'rowid': id, 'body': _said});
      }
      d = _Sql(db);
      await saveFormatOn(d, (uid: 'u1', chat: 'bob', from: 'bob'), _bruce);
      await saveFormatOn(d, (
        uid: 'u2',
        chat: 'group:g1',
        from: 'alice',
      ), _bruce);
    });

    tearDown(() => db.close());

    test('the line on home', () async {
      expect((await d.lastMessages())['bob']!['plaintext'], _hidden);
      expect((await d.lastGroupMessages())['g1']!['plaintext'], _hidden);
    }, skip: skip);

    test('a search hit; another sender\'s twin keeps its words', () async {
      final hits = await d.searchMessages('killer', SearchKind.all);
      final byPeer = {for (final h in hits) h['peer_id']: h['plaintext']};
      expect(byPeer['bob'], _hidden);
      expect(byPeer['alice'], _hidden);
      expect(byPeer['mallory'], _said);
      // a word only under a spoiler finds nothing there
      final bruce = await d.searchMessages('Bruce', SearchKind.all);
      expect([for (final h in bruce) h['peer_id']], ['mallory']);
    }, skip: skip);

    test('hits left out still leave a full page', () async {
      // the newest match is a spoiler's alone: the page goes on past it
      await db.insert('messages', {
        'id': 4,
        'peer_id': 'bob',
        'direction': 'in',
        'msg_uid': 'u4',
        'plaintext': _said,
        'sent_at': 4,
        'written_at': 4,
      });
      await db.insert('msg_fts', {'rowid': 4, 'body': _said});
      await saveFormatOn(d, (uid: 'u4', chat: 'bob', from: 'bob'), _bruce);
      final one = await d.searchMessages('Bruce', SearchKind.all, limit: 1);
      expect([for (final h in one) h['peer_id']], ['mallory']);
      expect(
        await chatHitsIn(db, '"bruce"*', peerId: 'bob', limit: 1),
        isEmpty,
      );
      expect(
        await chatHitsIn(db, '"killer"*', peerId: 'bob', limit: 2),
        hasLength(2),
      );
    }, skip: skip);

    test('in-chat search finds no word inside a spoiler', () async {
      expect(await chatHitsIn(db, '"bruce"*', peerId: 'bob'), isEmpty);
      expect(await chatHitsIn(db, '"killer"*', peerId: 'bob'), hasLength(1));
      // another sender's twin has no spoiler: found
      expect(await chatHitsIn(db, '"bruce"*', groupId: 'g1'), hasLength(1));
    }, skip: skip);

    test('the saved list', () async {
      await db.update('messages', {'saved': 1}, where: "peer_id = 'bob'");
      final saved = await d.savedMessages();
      expect([for (final r in saved) r['plaintext']], [_hidden]);
    }, skip: skip);

    test('the rows a linked computer\'s history copy takes', () async {
      final rows = await db.query('messages', orderBy: 'id');
      final out = await maskSpoilerRows(db, rows);
      expect([for (final r in out) r['plaintext']], [_hidden, _hidden, _said]);
    }, skip: skip);

    test('a store that fails to say hides the words of every row that could '
        'have ranges', () async {
      // a table the reads cannot use: every read of it fails
      await db.execute('DROP TABLE msg_format');
      await db.execute('CREATE TABLE msg_format (msg_uid TEXT, chat TEXT)');
      expect((await d.lastMessages())['bob']!['plaintext'], kSpoilerMask);
      await db.update('messages', {'saved': 1}, where: "peer_id = 'bob'");
      expect(
        [for (final r in await d.savedMessages()) r['plaintext']],
        [kSpoilerMask],
      );
      // a search finds nothing it cannot show
      expect(await d.searchMessages('killer', SearchKind.all), isEmpty);
      // a row with no uid carries no ranges: as it is
      final rows = [
        {'peer_id': 'bob', 'direction': 'in', 'plaintext': 'plain'},
        {...(await db.query('messages', where: 'id = 1')).first},
      ];
      final out = await maskSpoilerRows(db, rows);
      expect([for (final r in out) r['plaintext']], ['plain', kSpoilerMask]);
      // the history copy for a linked computer stops instead
      await expectLater(
        maskSpoilerRows(db, rows, rethrowErrors: true),
        throwsA(anything),
      );
    }, skip: skip);

    test('a store with no formatting yet hands the rows back', () async {
      await db.execute('DROP TABLE msg_format');
      final rows = await db.query('messages');
      expect(identical(await maskSpoilerRows(db, rows), rows), isTrue);
    }, skip: skip);
  });

  group('a notification, its banner and a desktop toast', () {
    late Directory docs;
    late ArrivalIo io;
    late AppState app;

    setUp(() async {
      docs = Directory.systemTemp.createTempSync('spoiler_mask');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => docs.path,
          );
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({});
      final mem = MemDb();
      final db = _Mem(mem);
      useDatabasesForTest(db, Session(db));
      await mem.insert('contacts', {
        'halo_id': 'sam',
        'onion': '',
        'xpub': 'x-sam',
        'first_seen': 1,
        'last_seen': 1,
        'accepted': 1,
        'back_paired': 0,
        'nickname': 'Sam',
      });
      final router = VaultRouter(ArrivalStore(), ArrivalSeal());
      await router.load();
      io = ArrivalIo();
      app = AppState(io: io, router: router)
        ..myId = 'me'
        ..sendModeForTest = 'fast';
    });

    tearDown(() {
      formatForWire = null;
      docs.deleteSync(recursive: true);
    });

    test('say the words with the spoiler hidden', () async {
      formatForWire = (_, _) async => _bruce;
      io.opens['c1'] = (
        'sam',
        await wrapMessage(_said, msgUid: 'u9', sender: asSender('sam')),
      );
      formatForWire = null;
      expect(await app.receiveRelay([(peer: 'x-sam', cipher: 'c1')]), isEmpty);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(io.shown, isNotEmpty);
      for (final (_, body) in io.shown) {
        expect(body, contains(kSpoilerMask));
        expect(body, isNot(contains('Bruce')));
      }
      for (final b in io.banners) {
        expect(b.body, isNot(contains('Bruce')));
      }
    });
  });
}
