// SPDX-License-Identifier: GPL-3.0-or-later
// once per database, at start: a row filed under this phone's own words
// before they were kept for it alone goes, with its one to one messages,
// its sessions on every identity, the keys kept for it and what was queued
// to it. everything else stays as it was, row for row: other people, a
// contact on the same key, note to self, own devices, groups (my own
// messages there carry my words too) and rooms. a mark says it ran, and it
// never runs again; a stop half way changes nothing and leaves no mark,
// and the next start runs it whole. the database runs on the host's sqlite
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/device_state.dart' show linkedDevicesForTest;
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        kOwnWordsTidied,
        linkedRoleForTest,
        useDatabasesForTest,
        AppStateSession,
        AppStateDevchat;
import 'package:kryfo/router.dart';
import 'package:kryfo/secure_store.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'source_body.dart';
import 'sqlite_channel.dart';

const _me = 'my-own-words';
const _alice = 'alice-bob-carol';
const _bob = 'bob-runs-this';
const _carol = 'carol-same-key';
const _frank = 'frank-on-three';
const _eve = 'eve-blocked-here';
const _notes = '_notes_self_';
const _ownDevices = '_own_devices_';
// the key the row under my words came on, which carol is on too
const _sharedX = 'ab12';

Uint8List _blob(int b) => Uint8List.fromList([b, b, b]);

// every table, row by row, but the search index's own and the marks
Future<Map<String, List<String>>> _dump(Database db) async {
  final names =
      [
        for (final r in await db.rawQuery(
          "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name",
        ))
          r['name'] as String,
      ]..removeWhere(
        (n) =>
            n.startsWith('sqlite_') ||
            n.startsWith('msg_fts') ||
            n == 'vault_meta',
      );
  return {
    for (final n in names)
      n: [for (final r in await db.query(n)) jsonEncode(r)]..sort(),
  };
}

Future<String?> _mark(Database db) async {
  final r = await db.query(
    'vault_meta',
    columns: ['v'],
    where: 'k = ?',
    whereArgs: [kOwnWordsTidied],
  );
  return r.isEmpty ? null : r.first['v'] as String?;
}

Future<void> _msg(
  Database db,
  String peer,
  String uid, {
  String? group,
  String dir = 'in',
  int sent = 1,
}) => db.insert('messages', {
  'peer_id': peer,
  'direction': dir,
  'plaintext': 'text $uid',
  'sent_at': 1000,
  'msg_uid': uid,
  'group_id': group,
  'sent': sent,
});

Future<void> _person(
  Database db,
  String id, {
  int accepted = 1,
  String xpub = '',
  int ident = 0,
  int blocked = 0,
}) => db.insert('contacts', {
  'halo_id': id,
  'onion': 'o-$id',
  'xpub': xpub,
  'first_seen': 1,
  'last_seen': 1,
  'accepted': accepted,
  'blocked': blocked,
  'ident': ident,
  'ikey': 'ik-$id',
});

// a phone in use: people, a request, a contact on the key the row under my
// words came on, a second identity, notes, own devices, a group I run, a
// group someone else runs, a room, and what waits for each
Future<void> _everyday(Database db) async {
  await _person(db, _alice, xpub: 'a1a1');
  await _person(db, _bob, accepted: 0, xpub: 'b2b2');
  await _person(db, _carol, xpub: _sharedX);
  await _person(db, _frank, ident: 3, xpub: 'f3f3');
  await _person(db, _eve, blocked: 1, xpub: 'e4e4');
  await db.insert('identities', {
    'id': 3,
    'kind': 'contact',
    'x_priv': _blob(3),
    'reg_id': 33,
    'created_at': 1,
  });
  // one to one, notes, a group of mine with my own message in it, someone
  // else's group with one under my words, a room
  await _msg(db, _alice, 'u-1');
  await _msg(db, _alice, 'u-2', dir: 'out', sent: 0);
  await _msg(db, _bob, 'u-3');
  await _msg(db, _notes, 'n-1', dir: 'out');
  await _msg(db, _me, 'g-1', group: 'g-mine', dir: 'out');
  await _msg(db, _alice, 'g-2', group: 'g-mine');
  await _msg(db, _me, 'g-3', group: 'g-bob');
  await _msg(db, 'room-key-1', 'r-1', group: 'r-room');
  for (final (uid, who) in [
    ('u-1', _me),
    ('g-1', _alice),
    ('g-2', _me),
    ('g-3', _bob),
  ]) {
    await db.insert('reactions', {
      'msg_uid': uid,
      'reactor': who,
      'emoji': 'x',
      'reacted_at': 1,
    });
  }
  for (final (g, admin) in [
    ('g-mine', _me),
    ('g-bob', _bob),
    ('r-room', null),
  ]) {
    await db.insert('groups', {
      'group_id': g,
      'name': g,
      'created_at': 1,
      'is_admin': admin == _me ? 1 : 0,
      'admin_id': admin,
    });
  }
  for (final (g, who) in [
    ('g-mine', _me),
    ('g-mine', _alice),
    ('g-bob', _me),
    ('g-bob', _bob),
  ]) {
    await db.insert('group_members', {
      'group_id': g,
      'halo_id': who,
      'joined_at': 1,
    });
  }
  await db.insert('room_keys', {'group_id': 'r-room', 'member': 'room-key-1'});
  await db.insert('group_ctl_out', {
    'group_id': 'g-mine',
    'member': _alice,
    'ctl': '{}',
    'since': 1,
  });
  await db.insert('group_media_owed', {
    'msg_uid': 'g-1',
    'group_id': 'g-mine',
    'member': _alice,
    'total': 2,
    'sent_to': 1,
    'since': 1,
    'next_at': 1,
  });
  // sessions: people on both identities, a contact's other device, and my
  // own devices
  for (final (ident, addr, dev) in [
    (0, _alice, 1),
    (0, _alice, 2),
    (0, _carol, 1),
    (3, _frank, 1),
    (0, _ownDevices, 2),
    (0, _ownDevices, 3),
  ]) {
    await db.insert('sessions', {
      'ident': ident,
      'address': addr,
      'device_id': dev,
      'record': _blob(dev),
    });
  }
  for (final (ident, addr) in [(0, _alice), (0, _carol), (3, _frank)]) {
    await db.insert('peer_identities', {
      'ident': ident,
      'address': addr,
      'identity_key': _blob(ident),
    });
  }
  await _queued(db, _alice, 'u-2');
  await _held(db, _bob);
  await _kept(db, _alice);
  await db.insert('vouches', {
    'halo_id': _bob,
    'voucher_id': _alice,
    'created_at': 1,
  });
  // one I vouched for stays mine
  await db.insert('vouches', {
    'halo_id': _carol,
    'voucher_id': _me,
    'created_at': 1,
  });
  await db.insert('drafts', {
    'chat': 'group:g-mine',
    'body': 'later',
    'updated_at': 1,
  });
  await db.insert('block_spans', {'peer_id': _eve, 'from_at': 1});
  await db.insert('blocked_drops', {'peer_id': _eve, 'uid': 'e-1', 'at': 1});
  // a file of mine still going to the group
  await db.insert('media_chunks', {
    'media_id': 'm-g',
    'idx': 0,
    'slice': 's',
    'total': 2,
    'at': 1,
    'sender': _me,
    'group_id': 'g-mine',
  });
  // what hangs on my group message by its uid alone, and on alice's
  await db.insert('frame_order', {
    'msg_uid': 'g-1',
    'sender': _alice,
    'kind': 'react',
    'w': 1,
  });
  await db.insert('notif_rings', {'chat': _alice, 'msg_uid': 'u-1', 'at': 1});
  // the group's own under my words, which a one to one tidy never takes
  await db.insert('file_fetches', {
    'msg_uid': 'f-g',
    'sender': _me,
    'group_id': 'g-bob',
    'wire': 'w',
    'size': 1,
    'path': 'p',
    'at': 1,
  });
  await db.insert('taken_out', {
    'msg_uid': 'g-1',
    'kind': 'unsend',
    'peer_id': _me,
    'group_id': 'g-mine',
    'at': 1,
  });
}

// what waits to go to [who], and what was kept beside their chat
Future<void> _queued(Database db, String who, String uid) async {
  for (final kind in ['unsend', 'react']) {
    await db.insert('frames_out', {
      'msg_uid': uid,
      'kind': kind,
      'peer_id': who,
      'body': '',
      'at': 1,
    });
  }
  await db.insert('edits_out', {
    'msg_uid': uid,
    'peer_id': who,
    'new_text': 'edited',
    'at': 1,
  });
  await db.insert('pins_out', {
    'msg_uid': uid,
    'peer_id': who,
    'pinned': 1,
    'at': 1,
  });
  await db.insert('notif_tags', {'chat': who, 'tag': 'tag-$who'});
  await db.insert('notif_rings', {'chat': who, 'msg_uid': uid, 'at': 1});
  await db.insert('photo_peers', {'halo_id': who});
  await db.insert('contact_photos', {'halo_id': who, 'theirs': _blob(9)});
  await db.insert('drafts', {'chat': who, 'body': 'half', 'updated_at': 1});
}

Future<void> _held(Database db, String who) async {
  await db.insert('held_onion', {'peer_id': who, 'cipher': 'c', 'at': 1});
  await db.insert('shield', {
    'halo_id': who,
    'headline': 'h',
    'lines': '[]',
    'at': 1,
  });
}

Future<void> _kept(Database db, String who) async {
  await db.insert('first_kept', {
    'hash': 'h-$who',
    'cipher': 'c',
    'peer': who,
    'at': 1,
    'next_at': 1,
  });
  await db.insert('media_wants', {
    'media_id': 'm-$who',
    'peer_id': who,
    'total': 2,
    'can_resend': 1,
    'last_at': 1,
  });
  await db.insert('media_chunks', {
    'media_id': 'm-$who',
    'idx': 0,
    'slice': 's',
    'total': 2,
    'at': 1,
    'sender': who,
  });
  await db.insert('heal_lines', {'peer': who, 'at': 1, 'kind': 1});
  await db.insert('heal_nonces', {
    'ident': 0,
    'nonce': 'n-$who',
    'at': 1,
    'peer': who,
  });
}

// what a phone reached before the check keeps under its own words: a
// request on carol's key, its messages (two going by the uids of alice's
// message and of my group message), a
// reply of mine still waiting, its sessions on both identities, its
// device's, and everything kept or queued for it
Future<void> _underMyWords(Database db) async {
  await _person(db, _me, accepted: 0, xpub: _sharedX);
  await _msg(db, _me, 'p-1');
  await _msg(db, _me, 'u-1');
  await _msg(db, _me, 'g-1');
  await _msg(db, _me, 'p-2', dir: 'out', sent: 0);
  await db.insert('file_fetches', {
    'msg_uid': 'f-p',
    'sender': _me,
    'wire': 'w',
    'size': 1,
    'path': 'p',
    'at': 1,
  });
  await db.insert('taken_out', {
    'msg_uid': 'p-2',
    'kind': 'edit',
    'peer_id': _me,
    'at': 1,
  });
  await db.insert('reactions', {
    'msg_uid': 'p-1',
    'reactor': _me,
    'emoji': 'y',
    'reacted_at': 1,
  });
  for (final (ident, dev) in [(0, 1), (0, 2), (3, 1)]) {
    await db.insert('sessions', {
      'ident': ident,
      'address': _me,
      'device_id': dev,
      'record': _blob(7),
    });
  }
  for (final ident in [0, 3]) {
    await db.insert('peer_identities', {
      'ident': ident,
      'address': _me,
      'identity_key': _blob(7),
    });
  }
  await _queued(db, _me, 'p-2');
  await _held(db, _me);
  await _kept(db, _me);
  await db.insert('first_kept', {
    'hash': 'h-opened',
    'cipher': 'c',
    'at': 1,
    'next_at': 1,
    'opened_id': _me,
  });
  await db.insert('vouches', {
    'halo_id': _me,
    'voucher_id': _alice,
    'created_at': 1,
  });
  await db.insert('block_spans', {'peer_id': _me, 'from_at': 1});
  await db.insert('blocked_drops', {'peer_id': _me, 'uid': 'x-1', 'at': 1});
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  SqliteChannel? sql;
  late Directory docs;
  late HaloDb live;
  late Database db;
  late ArrivalIo io;
  late AppState app;

  setUp(() async {
    sql = SqliteChannel.install();
    docs = Directory.systemTemp.createTempSync('own_words_tidy');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    FlutterSecureStorage.setMockInitialValues({
      'peer_fc': jsonEncode({_alice: 'fc-alice', _me: 'fc-other'}),
      'pair_read': jsonEncode([_alice, _me]),
    });
    SharedPreferences.setMockInitialValues({});
    if (sql == null) return;
    live = HaloDb();
    db = await live.open();
    io = ArrivalIo();
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    app = AppState(io: io, router: router)..myId = _me;
    useDatabasesForTest(live, Session(live));
  });

  tearDown(() async {
    linkedRoleForTest = false;
    linkedDevicesForTest = null;
    if (sql != null) await live.close();
    sql?.uninstall();
    m.setMockMethodCallHandler(paths, null);
    if (docs.existsSync()) docs.deleteSync(recursive: true);
  });

  bool skip() {
    if (sql != null) return false;
    markTestSkipped('no sqlite on this host');
    return true;
  }

  test('a row under my own words goes with what hangs on it, and nothing '
      'else changes', () async {
    if (skip()) return;
    await _everyday(db);
    final before = await _dump(db);
    await _underMyWords(db);
    expect(await _dump(db), isNot(before));
    await app.tidyOwnWords();
    expect(await _dump(db), before);
    expect(await _mark(db), '1');
    // the keys kept for it, and only those
    expect(jsonDecode((await secureStore.read(key: 'peer_fc'))!), {
      _alice: 'fc-alice',
    });
    expect(jsonDecode((await secureStore.read(key: 'pair_read'))!), [_alice]);
    // its notification left the shade
    expect(io.unrang, [_me]);
    expect(io.unrangTags, {'tag-$_me'});
  });

  test('a phone with nothing under its words: nothing changes', () async {
    if (skip()) return;
    await _everyday(db);
    final before = await _dump(db);
    await app.tidyOwnWords();
    expect(await _dump(db), before);
    expect(await _mark(db), '1');
    expect(io.unrang, isEmpty);
    expect(jsonDecode((await secureStore.read(key: 'pair_read'))!), [_alice]);
  });

  test('it runs once: the mark keeps a later start from running it', () async {
    if (skip()) return;
    await _everyday(db);
    await app.tidyOwnWords();
    await _underMyWords(db);
    final after = await _dump(db);
    await app.tidyOwnWords();
    expect(await _dump(db), after);
    expect(await live.dropOwnWordsRow(_me), isNull);
    expect(await _dump(db), after);
  });

  test('a stop half way changes nothing, and the next start runs it '
      'whole', () async {
    if (skip()) return;
    await _everyday(db);
    final before = await _dump(db);
    await _underMyWords(db);
    final kept = await _dump(db);
    // the write fails late, after most of its deletes ran
    await db.execute(
      'CREATE TRIGGER stop_here BEFORE DELETE ON photo_peers '
      "BEGIN SELECT RAISE(ABORT, 'stopped'); END",
    );
    await expectLater(live.dropOwnWordsRow(_me), throwsA(anything));
    expect(await _dump(db), kept);
    expect(await _mark(db), isNull);
    // through the start: the failure is logged, no mark, nothing changed
    await app.tidyOwnWords();
    expect(await _dump(db), kept);
    expect(await _mark(db), isNull);
    await db.execute('DROP TRIGGER stop_here');
    await app.tidyOwnWords();
    expect(await _dump(db), before);
    expect(await _mark(db), '1');
  });

  test('a chat with oneself from before own cards were turned away '
      'stays', () async {
    if (skip()) return;
    final myX = 'c7' * 32;
    final mine = Uint8List.fromList([5, for (var i = 0; i < 32; i++) 0xc7]);
    app.myXPub = myX;
    await _everyday(db);
    await _person(db, _me, xpub: myX);
    await _msg(db, _me, 's-1', dir: 'out');
    await _msg(db, _me, 's-2');
    await db.insert('sessions', {
      'ident': 0,
      'address': _me,
      'device_id': 1,
      'record': _blob(7),
    });
    await db.insert('peer_identities', {
      'ident': 0,
      'address': _me,
      'identity_key': mine,
    });
    final kept = await _dump(db);
    await app.tidyOwnWords();
    expect(await _dump(db), kept);
    expect(await _mark(db), isNull);
    expect(
      (jsonDecode((await secureStore.read(key: 'peer_fc'))!) as Map).keys,
      contains(_me),
    );
    // one key held for it that is not mine: it goes, as any other row
    await db.update(
      'peer_identities',
      {'identity_key': _blob(7)},
      where: 'address = ?',
      whereArgs: [_me],
    );
    await app.tidyOwnWords();
    expect(await _mark(db), '1');
    expect(
      await db.query('contacts', where: 'halo_id = ?', whereArgs: [_me]),
      isEmpty,
    );
    expect(
      await db.query(
        'messages',
        where: 'peer_id = ? AND group_id IS NULL',
        whereArgs: [_me],
      ),
      isEmpty,
    );
  });

  test('a linked computer runs none of it', () async {
    if (skip()) return;
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    await _everyday(db);
    await _underMyWords(db);
    final kept = await _dump(db);
    await app.tidyOwnWords();
    expect(await _dump(db), kept);
    expect(await _mark(db), isNull);
  });

  test('the start runs it before the chats are read, listened on or sent '
      'to', () {
    final boot = bodyOf(sourceOf('lib/app/state.dart'), 'Future<void> _boot(');
    final at = boot.indexOf('await tidyOwnWords();');
    expect(at, greaterThan(boot.indexOf('myId = ')));
    for (final later in [
      'await refreshContacts();',
      'startOutboxDrain();',
      '_bootSignal()',
      'startEngineIn(',
    ]) {
      expect(at, lessThan(boot.indexOf(later)), reason: later);
    }
  });
}
