// SPDX-License-Identifier: GPL-3.0-or-later
// a removal of one of my devices reaches a contact whose phone was away
// for longer than the removal push is kept: the next word heard from them
// brings it back, so their phone stops writing to the device that went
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

class _PhoneOnly implements DeviceEngine {
  @override
  String call(String op, Map<String, Object?> args) => switch (op) {
    'current' => jsonEncode({
      'rows': [],
      'list': base64Encode([...ascii.encode('KDL2'), 5, ...List.filled(32, 7)]),
      'devices': [
        {'id': 1, 'phone': true},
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
    docs = Directory.systemTemp.createTempSync('device_remove_reach');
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

  // a phone with bob as a contact who reads lists, its push pump, and the
  // times each copy to bob's phone went
  Future<
    ({
      Database db,
      DeviceSend send,
      Future<void> Function() push,
      List<int> went,
      void Function(int) add,
      int Function() now,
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
    final store = await testStore();
    final send = DeviceSend(
      state: DeviceState(_PhoneOnly()),
      db: () async => db,
      sessions: (_) async => DeviceSessions(store),
      wire: _Wire(),
      clock: () => clock,
      random: Random(5),
    );
    final went = <int>[];
    Future<void> push() => send.pushes(
      contact: (i, id) async => (
        me: (ident: i, identity: Uint8List(33), device: 1),
        c: (peer: 'p-$id', identity: id, devices: true, phoneClassic: false),
      ),
      phone: (me, c) =>
          (measure: (f) async => kSealSizes[0], seal: (f, n) async => 'sealed'),
      send: (me, c, cipher) async {
        went.add(clock);
        return true;
      },
    );
    return (
      db: db,
      send: send,
      push: push,
      went: went,
      add: (int ms) => clock += ms,
      now: () => clock,
      bob: bob,
    );
  }

  test('a removal not answered for longer than it is kept goes again once '
      'the contact is heard from', () async {
    if (sql == null || shim == null) {
      markTestSkipped('needs sqlite and the shim');
      return;
    }
    final r = await rig();
    final db = r.db, send = r.send, push = r.push, went = r.went, bob = r.bob;
    // a device of mine removed: my list without it goes to bob at once
    await send.listsChanged([
      (ident: kMainIdent, version: 20, added: const [], removed: true),
    ]);
    await push();
    expect(went, hasLength(1));
    // bob's phone is away: no answer, the push goes again now and then,
    // and is let go once it is past its keep
    const day = Duration(days: 1);
    for (var i = 0; i < kRemovePushKept.inDays + 20; i++) {
      r.add(day.inMilliseconds);
      await push();
    }
    expect(await db.query('dev_pushes', where: "kind = 'remove'"), isEmpty);
    // a try goes while the one before is still on the relays
    final gaps = [for (var i = 1; i < went.length; i++) went[i] - went[i - 1]];
    expect(gaps.reduce(max), kRemovePushGapMost.inMilliseconds);
    expect(kRemovePushGapMost, lessThan(kRelayKept));
    // kept quiet: nothing more goes while bob stays away
    final quiet = went.length;
    for (var i = 0; i < 40; i++) {
      r.add(day.inMilliseconds);
      await push();
    }
    expect(went, hasLength(quiet));
    final before = went.length;
    // bob comes back and writes: his phone still holds my old list
    r.add(day.inMilliseconds);
    await send.heard(kMainIdent, bob, r.now());
    await push();
    expect(
      went.length,
      greaterThan(before),
      reason: 'his phone still lists the removed device and writes to it',
    );
    // his phone takes it: nothing is owed any more
    await send.listTaken(kMainIdent, bob, 20);
    expect(await db.query('dev_pushes'), isEmpty);
  });

  test('two removals past their keep leave one kept, the newest', () async {
    if (sql == null || shim == null) {
      markTestSkipped('needs sqlite and the shim');
      return;
    }
    final r = await rig();
    final old = r.now() - kRemovePushKept.inMilliseconds - 1;
    for (final v in [20, 21]) {
      await r.db.insert('dev_pushes', {
        'ident': kMainIdent,
        'peer': r.bob,
        'version': v,
        'kind': 'remove',
        'due_at': old,
        'devs': '',
        'sent_at': r.now() - 1000,
      });
    }
    await r.push();
    final rows = await r.db.query('dev_pushes');
    expect(rows, hasLength(1));
    expect(rows.single['kind'], kRemoveKept);
    expect(rows.single['version'], 21);
    expect(r.went, isEmpty);
  });
}
