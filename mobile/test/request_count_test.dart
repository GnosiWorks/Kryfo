// SPDX-License-Identifier: GPL-3.0-or-later
// a request's two are counted on the contact's row, both ways: what we sent
// a stranger and what a stranger sent us. a delete, an unsend, a timer, a
// cleared chat, a decline or a restart gives no slot back. only an accept
// or an add ends theirs, and a reply or an add back ends ours. ours counts
// only while they have not answered
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/main.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'sqlite_channel.dart';

const _them = 'amber-otter-lake';
const _stranger = 'brisk-cedar-moon';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  late Directory docs;
  SqliteChannel? sql;

  setUp(() {
    sql = SqliteChannel.install();
    docs = Directory.systemTemp.createTempSync('request_count');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    FlutterSecureStorage.setMockInitialValues({
      'halo.db.passphrase': '0e' * 32,
      'halo.d.key': "x'${'0d' * 32}'",
    });
    SharedPreferences.setMockInitialValues({});
  });
  tearDown(() {
    sql?.uninstall();
    m.setMockMethodCallHandler(paths, null);
    if (docs.existsSync()) docs.deleteSync(recursive: true);
  });

  bool skip() {
    if (sql != null) return false;
    markTestSkipped('no sqlite on this host');
    return true;
  }

  // we added [_them], who never answered; [_stranger] wrote to us
  Future<HaloDb> make([HaloContainer c = HaloContainer.everyday]) async {
    final db = HaloDb(c);
    await db.upsertContact(_them, 'o', 'x-them');
    await db.upsertContact(_stranger, 'o', 'x-stranger', accepted: 0);
    return db;
  }

  Future<void> sendTwo(HaloDb db) async {
    for (final u in ['o1', 'o2']) {
      await db.saveMessage(_them, 'out', 'hi $u', msgUid: u);
    }
  }

  // two in, each let in through its slot, as the arrival does
  Future<void> takeTwo(HaloDb db) async {
    for (final u in ['i1', 'i2']) {
      expect(await db.takeRequestSlot(_stranger, cap: 2), isTrue);
      await db.saveMessage(_stranger, 'in', 'hey $u', msgUid: u);
    }
  }

  Future<int> recvCol(HaloDb db, String id) async => Sqflite.firstIntValue(
    await (await db.open()).rawQuery(
      'SELECT req_recv FROM contacts WHERE halo_id = ?',
      [id],
    ),
  )!;

  Future<int> sentCol(HaloDb db, String id) async => Sqflite.firstIntValue(
    await (await db.open()).rawQuery(
      'SELECT req_sent FROM contacts WHERE halo_id = ?',
      [id],
    ),
  )!;

  test('a delete or an unsend of both frees no slot, either side', () async {
    if (skip()) return;
    final db = await make();
    await sendTwo(db);
    await takeTwo(db);
    expect(await db.countMessagesTo(_them), 2);
    expect(await db.requestsFrom(_stranger), 2);
    for (final u in ['o1', 'o2', 'i1', 'i2']) {
      await db.deleteMessage(u);
    }
    expect(
      await (await db.open()).query('messages'),
      isEmpty,
      reason: 'the rows did go',
    );
    expect(await db.countMessagesTo(_them), 2);
    expect(await db.requestsFrom(_stranger), 2);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
    // a third of ours would be the third: the lock holds
    await db.saveMessage(_them, 'out', 'again', msgUid: 'o3');
    expect(await db.countMessagesTo(_them), 3);
  });

  test('a timer that burns them frees no slot', () async {
    if (skip()) return;
    final db = await make();
    final past = DateTime.now().millisecondsSinceEpoch - 1000;
    for (final u in ['o1', 'o2']) {
      await db.saveMessage(
        _them,
        'out',
        u,
        msgUid: u,
        burnAt: past,
        burnSecs: 5,
      );
    }
    for (final u in ['i1', 'i2']) {
      expect(await db.takeRequestSlot(_stranger, cap: 2), isTrue);
      await db.saveMessage(
        _stranger,
        'in',
        u,
        msgUid: u,
        burnAt: past,
        burnSecs: 5,
      );
    }
    await db.purgeExpiredBurns();
    expect(await (await db.open()).query('messages'), isEmpty);
    expect(await db.countMessagesTo(_them), 2);
    expect(await db.requestsFrom(_stranger), 2);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
  });

  test('a cleared chat and a restart free no slot', () async {
    if (skip()) return;
    var db = await make();
    await sendTwo(db);
    await takeTwo(db);
    await db.clearConversation(_them);
    await db.clearConversation(_stranger);
    await db.close();
    db = HaloDb();
    expect(await db.countMessagesTo(_them), 2);
    expect(await db.requestsFrom(_stranger), 2);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
  });

  test('our own deleted chat, added again, keeps its count', () async {
    if (skip()) return;
    final db = await make();
    await sendTwo(db);
    await db.deleteConversation(_them);
    await db.upsertContact(_them, 'o', 'x-them');
    expect(await db.countMessagesTo(_them), 2);
  });

  test('the file a backup holds brings its counts back with it', () async {
    if (skip()) return;
    var db = await make();
    await sendTwo(db);
    await takeTwo(db);
    await db.close();
    // a backup carries the database file whole
    final file = File(p.join(docs.path, 'halo.db'));
    expect(file.existsSync(), isTrue);
    final kept = file.readAsBytesSync();
    db = HaloDb();
    for (final u in ['o1', 'o2', 'i1', 'i2']) {
      await db.deleteMessage(u);
    }
    await db.close();
    file.writeAsBytesSync(kept);
    db = HaloDb();
    expect(await sentCol(db, _them), 2);
    expect(await recvCol(db, _stranger), 2);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
  });

  test('two at the last slot: only one gets it', () async {
    if (skip()) return;
    final db = await make();
    expect(await db.takeRequestSlot(_stranger, cap: 2), isTrue);
    final both = await Future.wait([
      db.takeRequestSlot(_stranger, cap: 2),
      db.takeRequestSlot(_stranger, cap: 2),
    ]);
    expect(both.where((b) => b), hasLength(1));
    expect(await recvCol(db, _stranger), 2);
  });

  test('an accept ends the stranger\'s count; a reply and an add back end '
      'ours', () async {
    if (skip()) return;
    final db = await make();
    await sendTwo(db);
    await takeTwo(db);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
    await db.acceptRequest(_stranger);
    expect(await recvCol(db, _stranger), 0);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isTrue);
    expect(await recvCol(db, _stranger), 0, reason: 'taken in: not counted');
    // they reply
    await db.saveMessage(_them, 'in', 'hello back', msgUid: 'r1');
    expect(await sentCol(db, _them), 0);
    // and nothing of ours counts once they have answered
    await db.saveMessage(_them, 'out', 'great', msgUid: 'o3');
    expect(await sentCol(db, _them), 0);
    await db.markBackPaired(_them);
    expect(await sentCol(db, _them), 0);
  });

  test('an add of a stranger who wrote takes them in, count and all', () async {
    if (skip()) return;
    final db = await make();
    await takeTwo(db);
    await db.upsertContact(_stranger, 'o', 'x-stranger');
    expect(await recvCol(db, _stranger), 0);
  });

  test('a decline, a block or an unblock gives no slot back; only an '
      'accept does', () async {
    if (skip()) return;
    final db = await make();
    await sendTwo(db);
    await takeTwo(db);
    await db.setBlocked(_stranger, true);
    await db.setBlocked(_stranger, false);
    await db.setBlocked(_them, true);
    await db.setBlocked(_them, false);
    expect(await db.requestsFrom(_stranger), 2);
    expect(await db.countMessagesTo(_them), 2);
    await db.declineRequest(_stranger);
    expect(await recvCol(db, _stranger), 2);
    expect(await db.requestsFrom(_stranger), 2);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
    await db.acceptRequest(_stranger);
    expect(await recvCol(db, _stranger), 0);
  });

  test('a request\'s chat deleted here gives no slot back; an add of them '
      'does', () async {
    if (skip()) return;
    final db = await make();
    await takeTwo(db);
    await db.deleteConversation(_stranger);
    expect(await recvCol(db, _stranger), 2);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
    await db.upsertContact(_stranger, 'o', 'x-stranger');
    expect(await recvCol(db, _stranger), 0);
  });

  test('ours to someone who has answered counts nothing, cleared or '
      'deleted', () async {
    if (skip()) return;
    final db = await make();
    await db.saveMessage(_them, 'in', 'hi there', msgUid: 'r1');
    for (var i = 0; i < 5; i++) {
      await db.saveMessage(_them, 'out', 'more $i', msgUid: 'o$i');
    }
    expect(await sentCol(db, _them), 0);
    await db.clearConversation(_them);
    expect(await sentCol(db, _them), 0);
    await db.deleteConversation(_them);
    expect(await sentCol(db, _them), 0);
  });

  test('a word from them in a group ends our request too', () async {
    if (skip()) return;
    final db = await make();
    await sendTwo(db);
    expect(await sentCol(db, _them), 2);
    await db.saveMessage(_them, 'in', 'hi all', msgUid: 'g1', groupId: 'g1');
    expect(await sentCol(db, _them), 0);
  });

  test('no contact row: no slot, whatever the cap', () async {
    if (skip()) return;
    final db = await make();
    expect(await db.takeRequestSlot('nobody-here-yet', cap: 2), isFalse);
    expect(await db.takeRequestSlot('nobody-here-yet'), isFalse);
  });

  test('a save that failed after its row landed keeps its slot', () async {
    if (skip()) return;
    final db = await make();
    await takeTwo(db);
    await db.deleteMessage('i1');
    expect(await db.takeRequestSlot(_stranger, cap: 3), isTrue);
    await db.saveMessage(_stranger, 'in', 'third', msgUid: 'i3');
    await db.giveRequestSlot(_stranger, uid: 'i3');
    expect(await recvCol(db, _stranger), 3);
  });

  test(
    'a save that failed gives its slot back, never below the rows',
    () async {
      if (skip()) return;
      final db = await make();
      await takeTwo(db);
      expect(await db.takeRequestSlot(_stranger, cap: 3), isTrue);
      await db.giveRequestSlot(_stranger);
      expect(await recvCol(db, _stranger), 2);
      await db.giveRequestSlot(_stranger);
      expect(await recvCol(db, _stranger), 2);
    },
  );

  test('an introduced sender is counted with no cap', () async {
    if (skip()) return;
    final db = await make();
    for (var i = 0; i < 4; i++) {
      expect(await db.takeRequestSlot(_stranger), isTrue);
    }
    expect(await recvCol(db, _stranger), 4);
  });

  Future<Map<String, Object?>?> rowOf(HaloDb db, String id) async {
    final r = await (await db.open()).query(
      'contacts',
      where: 'halo_id = ?',
      whereArgs: [id],
    );
    return r.isEmpty ? null : r.single;
  }

  test('a request forgotten keeps its count', () async {
    if (skip()) return;
    final db = await make();
    await takeTwo(db);
    for (final u in ['i1', 'i2']) {
      await db.deleteMessage(u);
    }
    await db.forgetRequest(_stranger);
    expect(await db.requestsFrom(_stranger), 2);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
  });

  test('"this isn\'t them" keeps their count on a row that holds no key, '
      'unseen', () async {
    if (skip()) return;
    final db = await make();
    await takeTwo(db);
    await db.removeAndBlockKey(_stranger, 'x-stranger');
    final r = await rowOf(db, _stranger);
    expect(r, isNotNull);
    expect([r!['req_recv'], r['xpub'], r['onion']], [2, '', '']);
    expect([r['accepted'], r['archived']], [0, 1]);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
  });

  test('a seat let go from the other side leaves a row that counts as it '
      'was', () async {
    if (skip()) return;
    final db = await make();
    await takeTwo(db);
    await db.declineRequest(_stranger);
    final was = await rowOf(db, _stranger);
    await db.dropSeats(_stranger, 'x-stranger');
    final r = await rowOf(db, _stranger);
    expect(r, was);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isFalse);
  });

  test('one with no count still goes whole', () async {
    if (skip()) return;
    final db = await make();
    await db.removeAndBlockKey(_them, 'x-them');
    expect(await rowOf(db, _them), isNull);
    await db.forgetRequest(_stranger);
    expect(await rowOf(db, _stranger), isNull);
  });

  test('an accepted row keeps no stranger count: an upgrade clears one an '
      'older app left, and a delete never parks one', () async {
    if (skip()) return;
    final db = await make();
    await takeTwo(db);
    for (final u in ['i1', 'i2']) {
      await db.deleteMessage(u);
    }
    // accepted by an app that kept no count
    final raw = await db.open();
    await raw.update('contacts', {
      'accepted': 1,
    }, where: "halo_id = '$_stranger'");
    await requestCountColumns(raw);
    expect(await recvCol(db, _stranger), 0);
    await raw.update('contacts', {
      'req_recv': 2,
    }, where: "halo_id = '$_stranger'");
    await db.deleteConversation(_stranger);
    expect(await recvCol(db, _stranger), 0);
    expect(await db.takeRequestSlot(_stranger, cap: 2), isTrue);
  });

  test('ours stops counting at five', () async {
    if (skip()) return;
    final db = await make();
    for (var i = 0; i < 9; i++) {
      await db.saveMessage(_them, 'out', 'hi $i', msgUid: 'o$i');
    }
    expect(await sentCol(db, _them), 5);
    expect(await db.countMessagesTo(_them), 9, reason: 'the rows still count');
  });

  test('the decoy keeps its own counts', () async {
    if (skip()) return;
    final everyday = await make();
    final decoy = await make(HaloContainer.decoy);
    await takeTwo(decoy);
    await sendTwo(decoy);
    expect(await decoy.requestsFrom(_stranger), 2);
    expect(await everyday.requestsFrom(_stranger), 0);
    expect(await everyday.countMessagesTo(_them), 0);
    await decoy.clearConversation(_stranger);
    expect(await decoy.takeRequestSlot(_stranger, cap: 2), isFalse);
  });
}
