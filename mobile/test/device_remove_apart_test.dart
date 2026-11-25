// SPDX-License-Identifier: GPL-3.0-or-later
// a removal of one of my computers reaches a contact I deleted or blocked
// too, so the computer that went cannot go on writing to them as me: their
// phone alone gets my list and nothing else, a deleted one only when they
// could hold the computer, and what is kept for it goes once their phone
// holds the list or the removal's window is over
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/device_sessions.dart';
import 'package:kryfo/devchat/dev_key.dart';
import 'package:kryfo/devices/device_send.dart';
import 'package:kryfo/devices/device_state.dart';
import 'package:kryfo/identities.dart';
import 'package:kryfo/main.dart' show HaloDb;
import 'package:kryfo/message_envelope.dart' show kEnvelopePrefix;
import 'package:kryfo/wire_pad.dart' show kSealSizes;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'signal_kit.dart';
import 'signal_ls/shim_lib.dart' show shim;
import 'sqlite_channel.dart';

final _keyFile =
    (jsonDecode(File('test/fixtures/upgrade_053/keys.json').readAsStringSync())
            as Map)
        .cast<String, String>();

const _day = 24 * 3600 * 1000;

// my list as the engine holds it: the phone and [computers], at [version]
class _Mine implements DeviceEngine {
  List<int> computers = [4];
  int version = 20;

  String get _list {
    final b = ByteData(8)..setUint64(0, version);
    return base64Encode([
      ...ascii.encode('KDL2'),
      ...List.filled(33, 7),
      ...b.buffer.asUint8List(),
    ]);
  }

  @override
  String call(String op, Map<String, Object?> args) => switch (op) {
    'current' => jsonEncode({
      'rows': [],
      'list': _list,
      'devices': [
        {'id': 1, 'phone': true},
        for (final c in computers) {'id': c, 'phone': false},
      ],
    }),
    'fanout' => jsonEncode({
      'rows': [],
      'slots': [
        {
          'identity': args['contact'],
          'device': 1,
          'key': args['contact'],
          'reg': 0,
        },
      ],
    }),
    _ => jsonEncode({'rows': [], 'err': 'no_bundle'}),
  };

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('engine: ${i.memberName}');
}

class _Wire implements DeviceWire {
  @override
  Future<String> send(int ident, String arg, String cipher) async => 'ok';
  @override
  Future<String> sendOpener(int ident, String arg, String cipher) async => 'ok';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  late Directory docs;
  SqliteChannel? sql;
  final opened = <HaloDb>[];

  setUp(() {
    sql = SqliteChannel.install();
    docs = Directory.systemTemp.createTempSync('device_remove_apart');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    FlutterSecureStorage.setMockInitialValues({
      'halo.db.passphrase': _keyFile['everyday']!,
      'halo.d.key': _keyFile['decoy']!,
    });
    SharedPreferences.setMockInitialValues({});
    useDevKeysForTest(null);
    linkedDevicesForTest = false;
  });

  tearDown(() async {
    for (final d in opened) {
      await d.close();
    }
    opened.clear();
    linkedDevicesForTest = false;
    sql?.uninstall();
    if (docs.existsSync()) docs.deleteSync(recursive: true);
  });

  bool skip() {
    if (sql == null || shim == null) {
      markTestSkipped('needs sqlite and the shim');
      return true;
    }
    return false;
  }

  // a phone with bob as a contact who reads lists; [push] runs the pump:
  // a current contact through [contact], one deleted or blocked through
  // [apart], and each frame that went to a phone is kept with its peer
  Future<
    ({
      Database db,
      DeviceSend send,
      _Mine mine,
      Future<void> Function() push,
      List<(String, Map<String, dynamic>)> went,
      void Function(int) add,
      String bob,
    })
  >
  rig() async {
    linkedDevicesForTest = true;
    final d = HaloDb(HaloContainer.everyday);
    opened.add(d);
    final db = await d.open();
    final bob = '05${'b' * 64}';
    await db.insert('contacts', {
      'halo_id': 'bob',
      'onion': '',
      'xpub': '',
      'first_seen': 0,
      'last_seen': 0,
      'ident': kMainIdent,
      'ikey': bob,
      'caps': 'dv,pq',
      'accepted': 1,
    });
    var clock = 1_780_000_000_000;
    final mine = _Mine();
    final store = await testStore();
    final send = DeviceSend(
      state: DeviceState(mine),
      db: () async => db,
      sessions: (_) async => DeviceSessions(store),
      wire: _Wire(),
      clock: () => clock,
      random: Random(5),
    );
    final went = <(String, Map<String, dynamic>)>[];
    ({DevMe me, DevContact c}) who(int i, String id) => (
      me: (ident: i, identity: Uint8List(33), device: 1),
      c: (peer: 'p-$id', identity: id, devices: true, phoneClassic: false),
    );
    Future<void> push() => send.pushes(
      // as the app's: accepted and not blocked
      contact: (i, id) async {
        final r = await db.query(
          'contacts',
          where: 'ikey = ? AND accepted = 1 AND blocked = 0',
          whereArgs: [id],
        );
        return r.isEmpty ? null : who(i, id);
      },
      apart: (i, id) async => who(i, id),
      phone: (me, c) =>
          (measure: (f) async => kSealSizes[0], seal: (f, n) async => f),
      send: (me, c, cipher) async {
        went.add((
          c.identity,
          jsonDecode(cipher.substring(kEnvelopePrefix.length))
              as Map<String, dynamic>,
        ));
        return true;
      },
    );
    return (
      db: db,
      send: send,
      mine: mine,
      push: push,
      went: went,
      add: (int ms) => clock += ms,
      bob: bob,
    );
  }

  Future<void> delete(Database db, DeviceSend send, String id) async {
    await send.forget(kMainIdent, id, gone: true);
    await db.update(
      'contacts',
      {'accepted': 0, 'archived': 1},
      where: 'ikey = ?',
      whereArgs: [id],
    );
  }

  Future<void> removed(_Mine mine, DeviceSend send, int device) async {
    mine.computers.remove(device);
    mine.version++;
    await send.listsChanged([
      (
        ident: kMainIdent,
        version: mine.version,
        added: const [],
        removed: true,
      ),
    ]);
  }

  Future<List<Map<String, Object?>>> rows(Database db, String id) =>
      db.query('dev_pushes', where: 'peer = ?', whereArgs: [id]);

  Future<List<Map<String, Object?>>> marks(Database db, String id) => db.query(
    'dev_marks',
    where: "peer = ? AND kind = 'gone_reader'",
    whereArgs: [id],
  );

  test('a contact I deleted gets the removal of a computer they could hold, '
      'on their phone alone and with nothing but my list', () async {
    if (skip()) return;
    final r = await rig();
    await delete(r.db, r.send, r.bob);
    // the delete itself sends nothing
    await r.push();
    expect(r.went, isEmpty);
    expect(await marks(r.db, r.bob), hasLength(1));
    await removed(r.mine, r.send, 4);
    expect((await rows(r.db, r.bob)).single['kind'], 'remove');
    await r.push();
    expect(r.went, hasLength(1));
    final (to, frame) = r.went.single;
    expect(to, r.bob);
    expect(frame.keys.toSet(), {'u', 'dl'});
    expect(frame['u'], 'dl:${r.mine.version}');
    // their phone holds it: nothing is owed, and with no computer left that
    // they could hold, nothing of them is kept
    await r.send.listTaken(kMainIdent, r.bob, r.mine.version);
    expect(await rows(r.db, r.bob), isEmpty);
    expect(await marks(r.db, r.bob), isEmpty);
  });

  test('a removal owed when I delete them still goes', () async {
    if (skip()) return;
    final r = await rig();
    await removed(r.mine, r.send, 4);
    await delete(r.db, r.send, r.bob);
    expect((await rows(r.db, r.bob)).single['kind'], 'remove');
    await r.push();
    expect(r.went.single.$2.keys.toSet(), {'u', 'dl'});
  });

  test('one deleted before they could hold a computer of mine, and a request '
      'I never took, get nothing: not even a computer linked after', () async {
    if (skip()) return;
    final r = await rig();
    r.mine.computers = [];
    await delete(r.db, r.send, r.bob);
    expect(await marks(r.db, r.bob), isEmpty);
    final carol = '05${'c' * 64}';
    await r.db.insert('contacts', {
      'halo_id': 'carol',
      'onion': '',
      'xpub': '',
      'first_seen': 0,
      'last_seen': 0,
      'ident': kMainIdent,
      'ikey': carol,
      'caps': 'dv,pq',
      'accepted': 0,
      'archived': 1,
    });
    r.mine.computers = [5];
    r.mine.version++;
    await removed(r.mine, r.send, 5);
    await r.push();
    expect(await rows(r.db, r.bob), isEmpty);
    expect(await rows(r.db, carol), isEmpty);
    expect(r.went, isEmpty);
  });

  test('one deleted while computer 4 was on my list gets its removal, not '
      'the removal of one linked after', () async {
    if (skip()) return;
    final r = await rig();
    await delete(r.db, r.send, r.bob);
    r.mine.computers.add(5);
    r.mine.version++;
    await removed(r.mine, r.send, 5);
    expect(await rows(r.db, r.bob), isEmpty);
    await removed(r.mine, r.send, 4);
    expect(await rows(r.db, r.bob), hasLength(1));
  });

  test('a contact I blocked gets the removal on their phone alone; what was '
      'owed them besides waits for the unblock', () async {
    if (skip()) return;
    final r = await rig();
    await r.db.update('contacts', {'blocked': 1});
    await r.send.listsChanged([
      (ident: kMainIdent, version: 21, added: const [6], removed: false),
    ]);
    r.mine.version = 21;
    r.mine.computers.add(6);
    await removed(r.mine, r.send, 4);
    r.add(_day);
    await r.push();
    expect(r.went, hasLength(1));
    expect(r.went.single.$2.keys.toSet(), {'u', 'dl'});
    final left = await rows(r.db, r.bob);
    expect(
      left.where((x) => x['kind'] == 'add').single['sent_at'],
      0,
      reason: 'a list with bundles waits for the unblock',
    );
  });

  test('a deleted contact whose phone never answers: the removal goes in its '
      'window and is then dropped, never kept or brought back', () async {
    if (skip()) return;
    final r = await rig();
    await delete(r.db, r.send, r.bob);
    await removed(r.mine, r.send, 4);
    await r.push();
    for (var i = 0; i < kRemovePushKept.inDays + 5; i++) {
      r.add(_day);
      await r.push();
    }
    expect(await rows(r.db, r.bob), isEmpty);
    final went = r.went.length;
    expect(went, greaterThan(3));
    // they write: nothing comes back
    await r.send.heard(kMainIdent, r.bob, 0);
    r.add(_day);
    await r.push();
    expect(r.went, hasLength(went));
  });

  test('a blocked contact whose phone never answers: the removal goes in its '
      "window, is then kept as anyone's, and goes again only once they are "
      'unblocked and heard', () async {
    if (skip()) return;
    final r = await rig();
    await r.db.update('contacts', {'blocked': 1});
    await removed(r.mine, r.send, 4);
    await r.push();
    for (var i = 0; i < kRemovePushKept.inDays + 5; i++) {
      r.add(_day);
      await r.push();
    }
    expect((await rows(r.db, r.bob)).single['kind'], kRemoveKept);
    final went = r.went.length;
    expect(went, greaterThan(3));
    await r.send.heard(kMainIdent, r.bob, 0);
    r.add(_day);
    await r.push();
    expect(r.went, hasLength(went), reason: 'still blocked');
    await r.db.update('contacts', {'blocked': 0});
    await r.send.heard(kMainIdent, r.bob, 0);
    await r.push();
    expect(r.went, hasLength(went + 1));
  });

  test('a removal kept for a contact goes once they are deleted', () async {
    if (skip()) return;
    final r = await rig();
    await r.db.insert('dev_pushes', {
      'ident': kMainIdent,
      'peer': r.bob,
      'version': 20,
      'kind': kRemoveKept,
      'due_at': 0,
      'devs': '',
      'sent_at': 1,
    });
    await r.db.update('contacts', {'accepted': 0, 'archived': 1});
    await r.send.heard(kMainIdent, r.bob, 0);
    await r.push();
    expect(await rows(r.db, r.bob), isEmpty);
    expect(r.went, isEmpty);
  });
}
