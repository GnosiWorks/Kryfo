// SPDX-License-Identifier: GPL-3.0-or-later
// clear for both from one phone to another: two identities on real signal
// (the host shim) and the host's sqlite. alice clears for both in her app,
// her frame is sealed on the chat's own session and opened on bob's, and
// bob's app clears their chat up to its point. what bob wrote after the
// newest of his alice held stays, and so does his chat with eve. a clear
// eve seals touches only eve's chat
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/clear_chat.dart' show ClearFrame;
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateClear,
        AppStateReceive,
        AppStateRoute,
        HaloDb,
        useDatabasesForTest;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart' show lsBundleOf;
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';
import 'signal_ls/shim_lib.dart';
import 'sqlite_channel.dart';

const _alice = 'amber-otter-lake';
const _bob = 'brisk-cedar-moon';
const _eve = 'eager-fox-river';
const _min = 60000;

// the wire of the app on a real signal store: what it seals goes out as
// the shim seals it, and what comes in opens only on the session it is for
class _SignalIo extends ArrivalIo {
  _SignalIo(this.phone);
  final Phone phone;

  @override
  Future<({int ident, String cipher})> seal(String peer, String plain) async =>
      (ident: 0, cipher: await phone.seal(peer, plain));

  @override
  Future<String?> decrypt(
    String peer,
    String cipher, {
    bool flagKeyChange = false,
  }) async {
    try {
      return await phone.read(peer, cipher);
    } catch (_) {
      return null;
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  final dirs = <Directory>[];
  SqliteChannel? sql;

  setUp(() {
    sql = SqliteChannel.install();
    FlutterSecureStorage.setMockInitialValues({
      'halo.db.passphrase': '0e' * 32,
    });
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() {
    sql?.uninstall();
    m.setMockMethodCallHandler(paths, null);
    for (final d in dirs) {
      if (d.existsSync()) d.deleteSync(recursive: true);
    }
    dirs.clear();
  });

  // a phone's own folder, its database and its app, the one the globals
  // name until the next is made
  Future<(HaloDb, AppState, _SignalIo)> app(Phone p, List<String> knows) async {
    final docs = Directory.systemTemp.createTempSync('clear_signal');
    dirs.add(docs);
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    final db = HaloDb();
    for (final k in knows) {
      await db.upsertContact(k, 'o' * 56, 'x-$k');
      await (await db.open()).update(
        'contacts',
        {'back_paired': 1, 'caps': 'cc,ty'},
        where: 'halo_id = ?',
        whereArgs: [k],
      );
    }
    final io = _SignalIo(p);
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    final a = AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
    useDatabasesForTest(db, Session(db));
    return (db, a, io);
  }

  // a session both ways, answered, as two phones that wrote to each other
  Future<void> pair(Phone a, String aName, Phone b, String bName) async {
    await a.ls!.processBundle(
      bName,
      lsBundleOf(shim!, await b.ls!.makeBundleB64()),
    );
    await b.read(aName, await a.seal(bName, 'hi'));
    await a.read(bName, await b.seal(aName, 'hey'));
  }

  Future<Set<String>> uids(HaloDb db, String peer) async => {
    for (final r in await (await db.open()).query(
      'messages',
      columns: ['msg_uid'],
      where: 'peer_id = ?',
      whereArgs: [peer],
    ))
      r['msg_uid'] as String,
  };

  test('alice clears for both: bob\'s copy goes up to its point, and only '
      'from her', () async {
    if (sql == null) {
      markTestSkipped('no sqlite on this host');
      return;
    }
    final alice = Phone(), bob = Phone(), eve = Phone();
    await alice.openLs();
    await bob.openLs();
    await eve.openLs();
    await pair(alice, _alice, bob, _bob);
    await pair(eve, _eve, bob, _bob);
    final now = DateTime.now().millisecondsSinceEpoch;

    // alice's phone: the chat as she holds it
    final (aDb, aApp, aIo) = await app(alice, [_bob]);
    await aDb.saveMessage(
      _bob,
      'out',
      'a1',
      msgUid: 'a1',
      writtenAt: now - 50 * _min,
    );
    await aDb.saveMessage(
      _bob,
      'in',
      'b1',
      msgUid: 'b1',
      writtenAt: now - 40 * _min,
    );
    await aApp.clearChat(_bob, both: true);
    await Future<void>.delayed(const Duration(milliseconds: 80));
    expect(await uids(aDb, _bob), isEmpty);
    final ciphers = [for (final (_, c) in aIo.sent) c];
    expect(ciphers, isNotEmpty);

    // bob's phone: the same chat, a later word of his, and eve's chat
    final (bDb, bApp, _) = await app(bob, [_alice, _eve]);
    await bDb.saveMessage(
      _alice,
      'in',
      'a1',
      msgUid: 'a1',
      writtenAt: now - 50 * _min,
    );
    await bDb.saveMessage(
      _alice,
      'out',
      'b1',
      msgUid: 'b1',
      writtenAt: now - 40 * _min,
    );
    await bDb.saveMessage(
      _alice,
      'out',
      'b2',
      msgUid: 'b2',
      writtenAt: now - 1000,
    );
    await bDb.saveMessage(
      _eve,
      'in',
      'e1',
      msgUid: 'e1',
      writtenAt: now - 45 * _min,
    );

    // eve seals a clear of her own: it takes her chat alone
    final evePlain = await wrapMessage(
      '',
      clear: const ClearFrame(id: 'ce1'),
      sender: asSender(_eve),
      writtenAt: now - 30 * _min,
    );
    await bApp.receiveOnion([await eve.seal(_bob, evePlain)]);
    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect(await uids(bDb, _alice), {'a1', 'b1', 'b2'});
    expect(await uids(bDb, _eve), isEmpty);

    // alice's own frame, as her app sealed it
    await bApp.receiveOnion([ciphers.first]);
    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect(await uids(bDb, _alice), {'b2'});
    final c = await bDb.getContact(_alice);
    expect(c!['accepted'], 1);
    expect(c['caps'], 'cc,ty');

    // the session still carries the next message both ways
    final next = await alice.seal(
      _bob,
      await wrapMessage(
        'still here',
        msgUid: 'a9',
        sender: asSender(_alice),
        writtenAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
    await bApp.receiveOnion([next]);
    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect(await uids(bDb, _alice), {'b2', 'a9'});
    await aDb.close();
    await bDb.close();
  }, skip: needsShim);
}
