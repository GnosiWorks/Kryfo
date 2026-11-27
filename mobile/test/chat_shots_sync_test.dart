// SPDX-License-Identifier: GPL-3.0-or-later
// a chat's screenshot block between two phones. real database methods over
// rows in maps; the wire and signal are stand-ins
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/chat_shots.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        useDatabasesForTest,
        AppStateRoute,
        AppStateScreen,
        AppStateReceive,
        AppStateDevices;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/typing.dart' show kCapGroupShots, kCapTyping;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'mem_db.dart';

class _Rows extends HaloDb {
  _Rows(this.mem, [super.container]);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
}

Future<void> _person(MemDb mem, String id, {int accepted = 1}) =>
    mem.insert('contacts', {
      'halo_id': id,
      'onion': 'o-$id',
      'xpub': 'x-$id',
      'first_seen': 1,
      'last_seen': 1,
      'accepted': accepted,
      'back_paired': 1,
    });

// one phone: its rows, its wire and its app
class _Phone {
  _Phone(this.me);
  final String me;
  final mem = MemDb();
  late final db = _Rows(mem);
  final io = ArrivalIo();
  late AppState app;
  var _n = 0;

  Future<void> start(String peer, {int accepted = 1}) async {
    await _person(mem, peer, accepted: accepted);
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    app = AppState(io: io, router: router)
      ..myId = me
      ..sendModeForTest = 'fast';
  }

  // this phone's databases are the app's now
  void use() => useDatabasesForTest(db, Session(db));

  ChatShots shots(String peer) => ChatShots.ofRow(
    mem.rows('contacts').firstWhere((r) => r['halo_id'] == peer),
  );

  // what went out since the last look, as signalEncrypt seals it
  Future<List<String>> wire(String peer) async {
    use();
    final out = <String>[];
    for (final (_, c) in io.sent.skip(_n)) {
      out.add(await app.shotsOnWire(peer, c.substring('to $peer '.length)));
    }
    _n = io.sent.length;
    return out;
  }

  Future<void> take(String from, List<String> plains) async {
    use();
    var i = 0;
    for (final p in plains) {
      final c = '$me-in-${io.opens.length}-${i++}';
      io.opens[c] = (from, p);
      await app.receiveRelay([(peer: 'x-$from', cipher: c)]);
    }
    await settle();
  }
}

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 60));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;
  late _Phone amy, bob;

  setUp(() async {
    docs = Directory.systemTemp.createTempSync('chat_shots_sync');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    amy = _Phone('amy');
    bob = _Phone('bob');
    await amy.start('bob');
    await bob.start('amy');
  });

  tearDown(() => docs.deleteSync(recursive: true));

  // a text from [from] to [to], as [from]'s seal sends it
  Future<void> text(_Phone from, _Phone to, String uid) async {
    from.use();
    final w = await wrapMessage(
      'hi $uid',
      msgUid: uid,
      sender: asSender(from.me),
    );
    await to.take(from.me, [await from.app.shotsOnWire(to.me, w)]);
  }

  test('a computer says nothing of the block, so the phone claims it for '
      'neither; on the computer the switch is not offered', () async {
    addTearDown(() => onDesktop = false);
    await text(bob, amy, 'b1');
    expect(amy.shots('bob').peerCan, isTrue);
    // bob's Kryfo now runs on a computer
    onDesktop = true;
    bob.use();
    final w = await bob.app.shotsOnWire(
      'amy',
      await wrapMessage('hi', msgUid: 'b2', sender: asSender('bob')),
    );
    final body = shotsBodyOf(w)!;
    expect(body.containsKey(kShotsWire), isFalse);
    expect(body['cp'], isNot(contains(kCapGroupShots)));
    expect(body['cp'], contains(kCapTyping));
    onDesktop = false;
    await amy.take('bob', [w]);
    expect(amy.shots('bob').peerCan, isFalse);
    expect(amy.shots('bob').blocking, isFalse);
    // what the computer itself holds of amy's word claims nothing there
    onDesktop = true;
    const held = ChatShots(on: true, at: 5, can: 9, known: true);
    expect(held.peerCan, isFalse);
    expect(held.blocking, isFalse);
    expect(const ChatShots(on: true, quiet: true).blocking, isFalse);
    onDesktop = false;
    expect(held.blocking, isTrue);
  });

  test('the switch waits until their phone says it knows the block', () async {
    amy.use();
    await amy.app.setChatShots('bob', true);
    await settle();
    expect(amy.shots('bob').on, isFalse);
    expect(amy.mem.rows('frames_out'), isEmpty);
    expect(amy.io.sent, isEmpty);
    // a text from bob's phone carries the key: now it can
    await text(bob, amy, 'b1');
    expect(amy.shots('bob').peerCan, isTrue);
    expect(amy.shots('bob').blocking, isFalse);
  });

  test(
    'on from one phone is on on the other, and either turns it off',
    () async {
      await text(bob, amy, 'b1');
      await text(amy, bob, 'a1');
      amy.use();
      await amy.app.setChatShots('bob', true);
      await settle();
      final a = amy.shots('bob');
      expect((a.on, a.by, a.blocking), (true, kShotsByMe, true));
      expect(a.when, greaterThan(0));
      // queued, and gone at once
      expect(amy.mem.rows('frames_out'), isEmpty);

      await bob.take('amy', await amy.wire('bob'));
      var b = bob.shots('amy');
      expect((b.on, b.by, b.at, b.blocking), (true, kShotsByThem, a.at, true));
      // the frame is no message on either side
      expect(
        bob.mem.rows('messages').where((r) => r['msg_uid'] == null),
        isEmpty,
      );

      // bob turns it off: amy's phone takes it, and says it was bob
      bob.use();
      await bob.app.setChatShots('amy', false);
      await settle();
      b = bob.shots('amy');
      expect((b.on, b.by), (false, kShotsByMe));
      expect(b.at, greaterThan(a.at));
      await amy.take('bob', await bob.wire('amy'));
      final a2 = amy.shots('bob');
      expect(
        (a2.on, a2.by, a2.at, a2.blocking),
        (false, kShotsByThem, b.at, false),
      );
    },
  );

  test(
    'every message carries the state, so a lost frame still lands',
    () async {
      await text(bob, amy, 'b1');
      amy.use();
      await amy.app.setChatShots('bob', true);
      await settle();
      // the frame never reaches bob; amy's next text does
      await amy.wire('bob');
      await text(amy, bob, 'a2');
      expect(bob.shots('amy').on, isTrue);
    },
  );

  test(
    'a message through the developer chat says nothing of their phone',
    () async {
      // bob's phone knows the block: his chat said so
      await text(bob, amy, 'b1');
      expect(amy.shots('bob').peerCan, isTrue);
      final was = amy.shots('bob').can;
      // later he writes to amy's developer chat, whose frames are rebuilt
      // without the word but with the support marker
      bob.use();
      final w = await wrapMessage(
        'hi from the dev chat',
        msgUid: 'b2',
        supportMarker: 1,
        sender: asSender(bob.me),
        writtenAt: DateTime.now().millisecondsSinceEpoch + 5000,
      );
      await amy.take('bob', [w]);
      expect(amy.shots('bob').peerCan, isTrue);
      expect(amy.shots('bob').can, was);
    },
  );

  test('an older word arriving late changes nothing', () async {
    await text(bob, amy, 'b1');
    await text(amy, bob, 'a1');
    amy.use();
    await amy.app.setChatShots('bob', true);
    await settle();
    final on = await amy.wire('bob');
    await amy.app.setChatShots('bob', false);
    await settle();
    final off = await amy.wire('bob');
    await bob.take('amy', off);
    await bob.take('amy', on);
    expect(bob.shots('amy').on, isFalse);
  });

  test('a request sets nothing here, but says what its phone knows', () async {
    await _person(amy.mem, 'eve', accepted: 0);
    final changed = await amy.db.takeShots(
      'eve',
      const ShotsWord(on: true, at: 99),
      counts: true,
      written: 50,
    );
    expect(changed, isTrue);
    final s = amy.shots('eve');
    expect((s.on, s.by, s.peerCan), (false, kShotsByNone, true));
    // someone with no row here: nothing
    expect(
      await amy.db.takeShots(
        'nobody',
        const ShotsWord(on: true, at: 99),
        counts: true,
        written: 50,
      ),
      isFalse,
    );
  });

  test('someone blocked: nothing of theirs is taken', () async {
    await text(bob, amy, 'b1');
    await amy.db.setBlocked('bob', true);
    bob.use();
    final w = await wrapMessage('', sender: asSender('bob'));
    await amy.take('bob', [shotsStamped(w, const ShotsWord(on: true, at: 5))]);
    expect(amy.shots('bob').on, isFalse);
  });

  test(
    'a newer message without the key: their phone no longer knows it',
    () async {
      await text(bob, amy, 'b1');
      amy.use();
      await amy.app.setChatShots('bob', true);
      await settle();
      expect(amy.shots('bob').blocking, isTrue);
      // bob's phone went back to a version without the block
      final w = await wrapMessage(
        'from an older phone',
        msgUid: 'b9',
        sender: asSender('bob'),
        writtenAt: DateTime.now().millisecondsSinceEpoch + 1000,
      );
      await amy.take('bob', [w]);
      final s = amy.shots('bob');
      expect(s.on, isTrue);
      expect(s.peerCan, isFalse);
      expect(s.blocking, isFalse);
      // and the switch waits again
      await amy.app.setChatShots('bob', false);
      expect(amy.shots('bob').on, isTrue);
    },
  );

  // a frame from [from]'s linked computer, as its seal sends it: no key
  Future<String> fromComputer(
    _Phone from,
    _Phone to,
    String uid,
    int at,
  ) async {
    addTearDown(() => onDesktop = false);
    onDesktop = true;
    from.use();
    final w = await from.app.shotsOnWire(
      to.me,
      await wrapMessage(
        'from the computer $uid',
        msgUid: uid,
        sender: asSender(from.me),
        writtenAt: at,
      ),
    );
    onDesktop = false;
    expect(shotsBodyOf(w)!.containsKey(kShotsWire), isFalse);
    return w;
  }

  Future<void> deviceCopy(_Phone to, String from, String frame) async {
    to.use();
    // these rows file no message (no unread count): the relay path drops
    // that the same way, after the block is taken
    try {
      await to.app.applyDeviceCopyForTest((peer: from, frame: frame));
    } on UnimplementedError catch (_) {}
    await settle();
  }

  test('a message from their linked computer leaves the switch available, '
      'and the next one from their phone still counts', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await text(bob, amy, 'b1');
    final first = amy.shots('bob').can;
    expect(first, greaterThan(0));
    // phone, then computer: the computer says nothing of the phone
    await deviceCopy(
      amy,
      'bob',
      await fromComputer(bob, amy, 'b2', now + 5000),
    );
    expect(amy.shots('bob').can, first);
    expect(amy.shots('bob').peerCan, isTrue);
    // and the switch turns on from here
    amy.use();
    await amy.app.setChatShots('bob', true);
    await settle();
    expect(amy.shots('bob').blocking, isTrue);
    // computer again, then phone: the phone's newer word moves it on
    await deviceCopy(
      amy,
      'bob',
      await fromComputer(bob, amy, 'b3', now + 6000),
    );
    expect(amy.shots('bob').blocking, isTrue);
    bob.use();
    final w = await wrapMessage(
      'from the phone',
      msgUid: 'b4',
      sender: asSender('bob'),
      writtenAt: now + 7000,
    );
    await amy.take('bob', [await bob.app.shotsOnWire('amy', w)]);
    expect(amy.shots('bob').can, now + 7000);
    expect(amy.shots('bob').blocking, isTrue);
  });

  test('their computer alone never makes the switch available', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await deviceCopy(amy, 'bob', await fromComputer(bob, amy, 'b1', now));
    expect(amy.shots('bob').can, 0);
    expect(amy.shots('bob').peerCan, isFalse);
    // a word passed on as a device's copy still sets the block, and
    // still says nothing of their phone
    await amy.db.takeShots(
      'bob',
      ShotsWord(on: true, at: now),
      counts: true,
      written: now + 1000,
      fromDevice: true,
    );
    expect((amy.shots('bob').can, amy.shots('bob').on), (0, true));
    expect(amy.shots('bob').peerCan, isFalse);
  });

  test('their phone going back to an older Kryfo still turns it off, '
      'whatever their computer sent', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await text(bob, amy, 'b1');
    await deviceCopy(
      amy,
      'bob',
      await fromComputer(bob, amy, 'b2', now + 5000),
    );
    expect(amy.shots('bob').peerCan, isTrue);
    final w = await wrapMessage(
      'from an older phone',
      msgUid: 'b3',
      sender: asSender('bob'),
      writtenAt: now + 6000,
    );
    await amy.take('bob', [w]);
    expect(amy.shots('bob').peerCan, isFalse);
  });

  test('a hidden chat keeps its block in the vault', () async {
    final everyday = MemDb(), hidden = MemDb();
    await _person(hidden, 'bob');
    final live = _Rows(everyday);
    final vault = _Rows(hidden, HaloContainer.vault);
    final s = await Session.withVault(live, vault);
    expect(identical(s.peerDb('bob'), vault), isTrue);
    await hidden.update('contacts', {'shots_can': 5});
    useDatabasesForTest(live, s);
    await amy.app.setChatShots('bob', true);
    await settle();
    expect(ChatShots.ofRow(hidden.rows('contacts').single).on, isTrue);
    expect(everyday.rows('contacts'), isEmpty);
  });

  test('as a chat starts blocking, what the shade shows of it goes, on '
      'both phones', () async {
    await text(bob, amy, 'b1');
    await text(amy, bob, 'a1');
    expect(amy.io.unrang, isNot(contains('bob')));
    amy.use();
    await amy.app.setChatShots('bob', true);
    await settle();
    expect(amy.io.unrang, contains('bob'));
    expect(bob.io.unrang, isNot(contains('amy')));
    await bob.take('amy', await amy.wire('bob'));
    expect(bob.io.unrang, contains('amy'));
    // already blocking: what comes after takes nothing down, so what it
    // rings stays
    final went = amy.io.unrang.length;
    for (final n in [2, 3, 4]) {
      await text(bob, amy, 'b$n');
    }
    expect(amy.io.unrang, hasLength(went));
  });
}
