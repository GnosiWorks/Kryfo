// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer whose start check has not confirmed it sends nothing:
// its texts, edits, pins, reactions and receipts wait, checking or
// retrying, and the wire turns anything else down. confirmed, each
// goes once. a removal holds it all again at once, for good. the database
// methods are the real ones over rows kept in maps; the wire and signal
// are stand-ins
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/device_state.dart' show linkedDevicesForTest;
import 'package:kryfo/devices/link_check.dart';
import 'package:kryfo/devices/linked_lock.dart' show LinkedEnd;
import 'package:kryfo/main.dart'
    show
        AppIo,
        AppState,
        HaloDb,
        deviceUnlinked,
        engineSendHold,
        linkCheckResetForTest,
        linkRemovedForTest,
        linkSendsHeld,
        linkedEndResetForTest,
        linkedEndsForTest,
        linkedRoleForTest,
        linkedWipeForTest,
        useDatabasesForTest,
        kFrameReaction,
        AppStateOutbox,
        AppStateRoute,
        HaloEngine,
        engineDeviceWireForTest,
        lastWordWireForTest,
        checkAskWireForTest,
        useEngineForTest;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'mem_db.dart';

const _bob = 'bob-who-writes';

// the engine's last word path, noted; nothing else of it runs here
class _LastSpy implements HaloEngine {
  final words = <(String, bool)>[];
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
  @override
  Future<String> nostrSendLast(
    int ident,
    String arg,
    String b64Cipher, {
    bool opener = false,
  }) async {
    words.add((arg, opener));
    return 'ok';
  }

  final asks = <(String, bool)>[];
  @override
  Future<String> nostrSendAsk(
    int ident,
    String arg,
    String b64Cipher, {
    bool opener = false,
  }) async {
    asks.add((arg, opener));
    return 'ok';
  }
}

class _Rows extends HaloDb {
  _Rows(this.mem);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
  @override
  Future<List<Map<String, Object?>>> unsentOutbox({
    Set<String> skip = const {},
  }) async => [
    for (final r in mem.rows('messages'))
      if (r['direction'] == 'out' &&
          r['sent'] == 0 &&
          r['msg_uid'] != null &&
          r['group_id'] == null &&
          !skip.contains(r['peer_id']))
        r,
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;
  late MemDb mem;
  late _Rows db;
  late ArrivalIo io;
  late AppState app;
  // the engine's own hold, as the app sets it
  final engineHeld = <bool>[];

  setUp(() async {
    docs = Directory.systemTemp.createTempSync('link_hold');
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
    await mem.insert('contacts', {
      'halo_id': _bob,
      'onion': 'o-$_bob',
      'xpub': 'x-$_bob',
      'first_seen': 1,
      'last_seen': 1,
      'accepted': 1,
      'back_paired': 1,
      'blocked': 0,
    });
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    app = AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
    useDatabasesForTest(db, Session(db));
    linkCheckResetForTest();
    linkedEndResetForTest();
    engineHeld.clear();
    engineSendHold = engineHeld.add;
  });

  tearDown(() {
    linkCheckResetForTest();
    linkedEndResetForTest();
    linkedRoleForTest = false;
    linkedWipeForTest = null;
    linkedDevicesForTest = null;
    docs.deleteSync(recursive: true);
  });

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 50));

  Future<void> queued() async {
    await mem.insert('messages', {
      'peer_id': _bob,
      'direction': 'out',
      'plaintext': 'text t1',
      'sent_at': 1,
      'msg_uid': 't1',
      'sent': 0,
    });
    await db.queueEdit('e1', _bob, 'changed');
    await db.queuePin('p1', _bob, true);
    await db.queueFrame('r1', kFrameReaction, _bob, 'x');
    for (final t in ['edits_out', 'pins_out', 'frames_out']) {
      for (final r in mem.rows(t)) {
        await mem.update(
          t,
          {'at': DateTime.now().millisecondsSinceEpoch - 60000},
          where: 'msg_uid = ?',
          whereArgs: [r['msg_uid']],
        );
      }
    }
  }

  List<String> went() => [
    for (final (_, c) in io.sent)
      () {
        final m = unwrapMessage(c.substring(c.indexOf(' ', 3) + 1));
        if (m.edit != null) return 'edit ${m.edit!.targetUid}';
        if (m.pin != null) return 'pin ${m.pin!.targetUid}';
        if (m.reaction != null) return 'reaction ${m.reaction!.targetUid}';
        if (m.deliveredUid != null) return 'receipt ${m.deliveredUid}';
        return 'text ${m.msgUid}';
      }(),
  ]..sort();

  int tries(String table) => (mem.rows(table).single['tries'] as int?) ?? 0;

  test('checking, then retrying: nothing goes and no try is used; '
      'confirmed, each goes once', () async {
    await queued();
    for (final stage in LinkCheckStage.values) {
      linkCheck.value = stage;
      expect(linkSendsHeld, isTrue);
      expect(app.everydayHeld, isTrue);
      await app.drainOutbox();
      await app.receiptForTest(_bob, 'm1');
      await app.askForMissingSlices();
      await app.sendOpenersAgain();
      await settle();
      expect(io.sent, isEmpty, reason: '$stage');
      expect(mem.rows('messages').single['sent'], 0);
      expect(tries('edits_out'), 0);
      expect(tries('pins_out'), 0);
    }

    // its phone's list named it
    linkCheck.value = null;
    expect(app.everydayHeld, isFalse);
    await app.drainOutbox();
    await settle();
    await app.drainOutbox();
    await settle();
    expect(went(), [
      'edit e1',
      'pin p1',
      'reaction r1',
      'receipt m1',
      'text t1',
    ]);
    expect(mem.rows('messages').single['sent'], 1);
  });

  test('retrying: every send still held, and a removal read later still '
      'wipes', () async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    await queued();
    linkCheck.value = LinkCheckStage.checking;
    engineSendHold(true);
    final heldBefore = engineHeld.length;
    linkCheck.value = LinkCheckStage.retrying;
    expect(linkSendsHeld, isTrue);
    expect(app.everydayHeld, isTrue);
    // the engine's hold is not let go by it
    expect(engineHeld.skip(heldBefore), everyElement(isTrue));
    await app.drainOutbox();
    await app.receiptForTest(_bob, 'm1');
    await settle();
    expect(io.sent, isEmpty);
    expect(await const AppIo().relaySend(0, 'x', 'c'), 'error: held');

    // the check goes on behind it: a removal it reads wipes
    final removed = <LinkedEnd>[];
    var turns = 0;
    await LinkCheck(
      stage: linkCheck,
      standing: () async => ++turns >= 3 ? LinkedEnd.removed : null,
      caught: () async => LinkCaught.none,
      drained: () async => false,
      removed: (why) async => removed.add(why),
      confirmed: () => fail('not confirmed'),
      over: () => false,
      online: () => true,
      routeUp: () => true,
      wait: (_) async {},
    ).run();
    expect(removed, [LinkedEnd.removed]);
    expect(linkCheck.value, LinkCheckStage.retrying);
    expect(linkSendsHeld, isTrue);
  });

  test('the wire turns down every send while held, typing too', () async {
    const wire = AppIo();
    linkCheck.value = LinkCheckStage.checking;
    expect(await wire.relaySend(0, 'x', 'c'), 'error: held');
    expect(await wire.onionSend('o', 'c'), 'error: held');
    expect(await wire.typingSend('o', 'c'), 'error: held');
    expect(await wire.firstContactSend(0, 'x', 'f', 'c'), 'error: held');
    linkCheck.value = LinkCheckStage.retrying;
    expect(await wire.firstContactSend(0, 'x', 'f', 'c'), 'error: held');
    expect(await wire.relaySend(0, 'x', 'c'), 'error: held');
  });

  test('open and confirmed, a removal holds everything from that moment, '
      'and nothing lets it go', () async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    final wiped = Completer<void>();
    linkedWipeForTest = () => wiped.future;
    await queued();
    expect(app.everydayHeld, isFalse);

    final end = linkedEndsForTest(LinkedEnd.removed);
    // held before the wipe has even begun its work, in the engine too
    expect(linkRemovedForTest, isTrue);
    expect(engineHeld, isNotEmpty);
    expect(engineHeld, everyElement(isTrue));
    expect(linkSendsHeld, isTrue);
    expect(deviceUnlinked.value, LinkedEnd.removed);
    await app.drainOutbox();
    await app.receiptForTest(_bob, 'm1');
    await settle();
    expect(io.sent, isEmpty);
    expect(mem.rows('messages').single['sent'], 0);

    // a check that finished meanwhile lets nothing go
    linkCheck.value = null;
    expect(app.everydayHeld, isTrue);
    wiped.complete();
    await end;
  });

  test(
    'an end that is not a removal does not hold its own last word',
    () async {
      linkedDevicesForTest = true;
      linkedRoleForTest = true;
      linkedWipeForTest = () async {};
      await linkedEndsForTest(LinkedEnd.self);
      expect(linkRemovedForTest, isFalse);
      expect(engineHeld, isEmpty);
      expect(linkSendsHeld, isFalse);
    },
  );

  // review R1: the last word alone skips the start check's hold, and only
  // while an end runs; the decoy and a removal still hold it
  test('the last word goes while the check holds, nothing else, and not in '
      'the decoy or after a removal', () async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    // no native engine here: the spy stays for the rest of this file
    final spy = _LastSpy();
    useEngineForTest(spy);
    const arg = 'ab/1/4.00';
    final last = lastWordWireForTest;
    linkCheck.value = LinkCheckStage.checking;
    // no end under way: held like the rest
    expect(await last.send(0, arg, 'c'), 'held');
    expect(await last.sendOpener(0, arg, 'c'), 'held');

    final wiped = Completer<void>();
    linkedWipeForTest = () => wiped.future;
    final end = linkedEndsForTest(LinkedEnd.unused);
    await settle();
    expect(deviceUnlinked.value, LinkedEnd.unused);
    // the everyday wire and the app's sends stay held
    expect(await engineDeviceWireForTest.send(0, arg, 'c'), 'held');
    expect(await const AppIo().relaySend(0, 'x', 'c'), 'error: held');
    expect(linkSendsHeld, isTrue);
    // the word goes, at every stage of the check
    expect(await last.send(0, arg, 'c'), 'ok');
    linkCheck.value = LinkCheckStage.values.last;
    expect(await last.sendOpener(0, arg, 'c'), 'ok');
    expect(spy.words, [(arg, false), (arg, true)]);
    expect(engineHeld, isNot(contains(false)));

    // the decoy open: nothing of the everyday account leaves
    app.quietMarkedForTest = true;
    expect(await last.send(0, arg, 'c'), 'held');
    app.quietMarkedForTest = false;
    // a removal read meanwhile holds it for good
    unawaited(linkedEndsForTest(LinkedEnd.removed));
    expect(linkRemovedForTest, isTrue);
    expect(await last.send(0, arg, 'c'), 'held');
    expect(spy.words, hasLength(2));
    wiped.complete();
    await end;
  });

  test('the ask of my phone goes only while the check holds, never in the '
      'decoy or after a removal', () async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    final spy = _LastSpy();
    useEngineForTest(spy);
    const arg = 'ab/1/4.00';
    final ask = checkAskWireForTest;
    // confirmed: nothing on this path
    linkCheck.value = null;
    expect(await ask.send(0, arg, 'c'), 'held');
    linkCheck.value = LinkCheckStage.checking;
    expect(await ask.send(0, arg, 'c'), 'ok');
    linkCheck.value = LinkCheckStage.retrying;
    expect(await ask.sendOpener(0, arg, 'c'), 'ok');
    expect(spy.asks, [(arg, false), (arg, true)]);
    // the everyday wire stays held all the while
    expect(await engineDeviceWireForTest.send(0, arg, 'c'), 'held');
    app.quietMarkedForTest = true;
    expect(await ask.send(0, arg, 'c'), 'held');
    app.quietMarkedForTest = false;
    linkedWipeForTest = () async {};
    await linkedEndsForTest(LinkedEnd.removed);
    expect(await ask.send(0, arg, 'c'), 'held');
    expect(spy.asks, hasLength(2));
  });
}
