// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer adds someone by asking its phone, which alone adds.
// the phone runs an ask only from a device its list still names, only on
// the main identity, once per ask, so many an hour per computer, never one
// that is old or made ahead of its clock, and never while the decoy or a
// vault is open: that one waits, says nothing, and is dropped if its
// computer was removed meanwhile. its word goes to the computer that asked
// and no other. the computer asks only once its phone said it adds, never
// while its start check holds it, and never for a room or its own invite;
// the phone's word is said once, for an ask that waits there
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart' hide LockState;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/device_send.dart';
import 'package:kryfo/devices/device_state.dart';
import 'package:kryfo/devices/device_store.dart' show deviceTables;
import 'package:kryfo/devices/link_check.dart';
import 'package:kryfo/devices/own_ask.dart';
import 'package:kryfo/devices/own_device_store.dart' show devMeta;
import 'package:kryfo/devices/own_sync.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        AppState,
        appState,
        HaloDb,
        HaloEngine,
        RemoteAdd,
        addsHere,
        askClock,
        askDoor,
        askSaid,
        buildHaloUri,
        handleHaloUriAdded,
        kOwnAsksHeldMeta,
        kOwnAsksMeta,
        kOwnPhoneAsksMeta,
        kOwnPhoneGroupsMeta,
        groupsHere,
        phoneGroups,
        phoneGroupsForTest,
        AppStateGroups,
        groupAskBeforeWrite,
        groupAsksCappedForTest,
        kOwnNewGroupsADay,
        linkCheckResetForTest,
        linkedRoleForTest,
        ownApplyForTest,
        ownAsksHeldGoForTest,
        ownPassForTest,
        ownSyncForTest,
        ownTellMeForTest,
        phoneAdds,
        phoneAddsForTest,
        phoneSaidStillForTest,
        stillAsksForTest,
        searchTables,
        useDatabasesForTest,
        useEngineForTest,
        AppStateAsks,
        AppStateOutbox,
        AppStateRoute;
import 'package:kryfo/restore_undo.dart' show takenTables;
import 'package:kryfo/screens/home_screen.dart' show ContactPreview;
import 'package:kryfo/screens/new_group_screen.dart';
import 'package:kryfo/theme.dart' show buildHaloTheme;
import 'package:kryfo/rooms.dart' show RoomLink;
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart' show showHaloToastAnywhere;
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'sqlite_ffi.dart';

class _Rows extends HaloDb {
  _Rows(this.s);
  final SqliteMem s;
  @override
  Future<Database> open() async => s;
}

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _NoState implements DeviceState {
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _NoSend implements DeviceSend {
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

const OwnPeer _desk = (id: 4, key: 'k4', reg: 1);
const OwnPeer _lap = (id: 5, key: 'k5', reg: 2);

// own sync with my devices as the engine would name them, each frame it
// would send noted
class _Told extends OwnSync {
  _Told()
    : super(
        state: _NoState(),
        db: () async => throw StateError('no own rows here'),
        send: _NoSend(),
        me: (_) async => null,
        apply: ownApplyForTest,
      );

  /// the devices my list names now
  final listed = <OwnPeer>{_desk, _lap};

  /// whether the engine lets this device ask (a linked one, not held)
  var mayAsk = true;

  final ops = <(String, Map<String, Object?>, OwnPeer?)>[];
  final asks = <OwnAsk>[];
  final askerCalls = <OwnPeer>[];

  @override
  Future<List<OwnPeer>> others(int ident) async => [...listed];

  @override
  Future<bool> asker(int ident, OwnPeer from) async {
    askerCalls.add(from);
    return ident == 0 &&
        listed.any((d) => d.id == from.id && d.key == from.key);
  }

  @override
  Future<bool> ask(int ident, OwnAsk ask) async {
    if (!mayAsk) return false;
    asks.add(ask);
    return true;
  }

  @override
  Future<bool> op(
    int ident,
    String kind,
    OwnChat? chat,
    Map<String, Object?> a, {
    OwnPeer? only,
    OwnPeer? except,
  }) async {
    ops.add((kind, a, only));
    return true;
  }

  @override
  Future<bool> copy(
    int ident,
    OwnChat chat,
    String frame, {
    List<String> notReached = const [],
    OwnPeer? only,
  }) async => true;

  /// the words on asks: the ask, the outcome, who, and the one device told
  List<(String, String, String?, OwnPeer?)> get said => [
    for (final (k, a, to) in ops)
      if (k == 'asked')
        (a['a'] as String, a['x'] as String, a['h'] as String?, to),
  ];
}

String _id(int n) => n.toRadixString(16).padLeft(32, '0');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;
  late Directory docs;
  late SqliteMem s;
  late _Rows db;
  late AppState app;
  late _Told told;
  late ArrivalIo io;
  // what the door was asked to add
  final doors = <String>[];
  // what the door answers with
  var doorSays = (kAskSent, 'cat-old-oak');
  var doorThrows = false;
  var now = 1_780_000_000_000;
  // what the computer said once its phone answered
  final said = <String>[];

  OwnAsk ask(int n, {String? text, int? at, String kind = kAskAdd}) =>
      (id: _id(n), kind: kind, text: text ?? '@wren$n', at: at ?? now);

  Future<bool> take(OwnAsk a, {OwnPeer from = _desk, int ident = 0}) =>
      ownApplyForTest.ask(ident, from, a);

  Future<Map<String, dynamic>> meta(String k) async {
    final v = await devMeta(s, k);
    return v == null ? {} : (jsonDecode(v) as Map).cast<String, dynamic>();
  }

  setUp(() async {
    if (skip != null) return;
    docs = Directory.systemTemp.createTempSync('linked_add');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    useEngineForTest(_Engine());
    linkedDevicesForTest = true;
    linkedRoleForTest = false;
    linkCheckResetForTest();
    phoneAddsForTest = false;
    phoneGroupsForTest = false;
    s = SqliteMem.open(path: p.join(docs.path, 'halo.db'))!;
    await appSchemaOn(s);
    await takenTables(s);
    await searchTables(s, fresh: true);
    await deviceTables(s, (d, sql) async {
      try {
        await d.execute(sql);
      } catch (_) {
        // a column the schema has already
      }
    });
    db = _Rows(s);
    // one contact and one group of mine hidden in a vault
    final store = ArrivalStore();
    await store.putHidden(
      'hid',
      kHiddenPeer,
      peerCard(const RouterCard('hid', '', 'x-hid', backPaired: true)),
      1,
    );
    await store.putHidden(
      'hg',
      kHiddenGroup,
      groupCard([const RouterCard('hid', '', 'x-hid', backPaired: true)]),
      1,
    );
    final router = VaultRouter(store, ArrivalSeal());
    await router.load();
    useDatabasesForTest(db, Session(db));
    io = ArrivalIo();
    app = AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
    told = _Told();
    ownSyncForTest(told);
    doors.clear();
    said.clear();
    doorSays = (kAskSent, 'cat-old-oak');
    doorThrows = false;
    now = 1_780_000_000_000;
    askClock = () => now;
    askDoor = (raw, out, a) async {
      doors.add(raw);
      if (doorThrows) throw StateError('the door fell over');
      out
        ..outcome = doorSays.$1
        ..who = doorSays.$2.isEmpty ? null : doorSays.$2;
      return ('', true);
    };
    askSaid = said.add;
  });

  tearDown(() async {
    if (skip != null) return;
    ownSyncForTest(null);
    linkedDevicesForTest = false;
    linkedRoleForTest = false;
    linkCheckResetForTest();
    phoneAddsForTest = false;
    phoneGroupsForTest = false;
    groupAskBeforeWrite = null;
    groupAsksCappedForTest = true;
    lockState.inVault = false;
    askClock = () => DateTime.now().millisecondsSinceEpoch;
    askDoor = (raw, out, a) => handleHaloUriAdded(raw, remote: out, app: a);
    askSaid = showHaloToastAnywhere;
    await s.close();
    docs.deleteSync(recursive: true);
  });

  group('my phone', () {
    test('runs a listed computer\'s ask through the door once, and its '
        'word goes to that computer alone', () async {
      final a = ask(1, text: 'kryfo://share?id=cat-old-oak&onion=o&xpub=ab');
      expect(await take(a), isTrue);
      expect(doors, [a.text]);
      expect(told.said, [(a.id, kAskSent, 'cat-old-oak', _desk)]);
      // the same ask again, from the same or another wrap: nothing more
      expect(await take(a), isTrue);
      expect(await take(a, from: _lap), isTrue);
      expect(doors, hasLength(1));
      expect(told.said, hasLength(1));
      // the same id under another text is the ask already taken
      expect(await take(ask(1, text: '@someone_else')), isTrue);
      expect(doors, hasLength(1));
    }, skip: skip);

    test('someone it added reaches every device of mine as any contact of '
        'the phone\'s does, before the computer hears the word', () async {
      // the first pass keeps what is there and tells nothing
      await ownPassForTest();
      told.ops.clear();
      askDoor = (raw, out, a) async {
        await s.insert('contacts', {
          'halo_id': 'cat-old-oak',
          'onion': '',
          'xpub': 'ab' * 32,
          'first_seen': 1,
          'last_seen': 1,
          'accepted': 1,
          'ident': 0,
        });
        out
          ..outcome = kAskSent
          ..who = 'cat-old-oak';
        return ('', true);
      };
      final a = ask(5);
      expect(await take(a), isTrue);
      final kinds = [for (final (k, _, _) in told.ops) k];
      expect(kinds, ['contact', 'asked']);
      // the row goes to all of them, the word to the one that asked
      expect(told.ops.first.$3, isNull);
      expect((told.ops.first.$2['r'] as Map)['accepted'], 1);
      expect(told.ops.last.$3, _desk);
    }, skip: skip);

    test('says what the door said, and names no one it did not '
        'add', () async {
      for (final (i, (x, who)) in [
        (kAskOk, 'cat-old-oak'),
        (kAskHave, 'cat-old-oak'),
        (kAskBad, ''),
        (kAskOwn, ''),
        (kAskNobody, ''),
        (kAskRegistry, ''),
        (kAskOnPhone, ''),
      ].indexed) {
        doorSays = (x, who);
        expect(await take(ask(10 + i)), isTrue);
        expect(told.said.last, (
          _id(10 + i),
          x,
          who.isEmpty ? null : who,
          _desk,
        ));
        // no word names someone when the door named none
        expect(told.ops.last.$2.containsKey('h'), who.isNotEmpty);
      }
    }, skip: skip);

    test('a computer my list no longer names gets no add and no word, '
        'whatever it asks and however often', () async {
      told.listed.remove(_desk);
      for (var i = 0; i < 3; i++) {
        expect(await take(ask(20 + i)), isFalse);
      }
      // the desk's id on another key is no device of mine either
      expect(await take(ask(23), from: (id: 5, key: 'k4', reg: 1)), isFalse);
      expect(await take(ask(24), from: (id: 9, key: 'k9', reg: 1)), isFalse);
      expect(doors, isEmpty);
      expect(told.ops, isEmpty);
      // nothing of it is kept: not as taken, not as waiting, not counted
      expect(await s.query('own_answers_seen'), isEmpty);
      expect(await meta(kOwnAsksHeldMeta), isEmpty);
      expect(
        await s.query('signal_meta', where: "k LIKE 'own_asks:%'"),
        isEmpty,
      );
      // the laptop, still listed, goes on
      expect(await take(ask(25), from: _lap), isTrue);
      expect(doors, hasLength(1));
      expect(told.said.single.$4, _lap);
    }, skip: skip);

    test('only a phone adds, only on the main identity, only an '
        'add', () async {
      expect(await take(ask(30), ident: 2), isFalse);
      expect(await take(ask(31, kind: 'group')), isFalse);
      expect(await take(ask(32, kind: 'accept')), isFalse);
      linkedRoleForTest = true;
      expect(await take(ask(33)), isFalse);
      linkedRoleForTest = false;
      linkedDevicesForTest = false;
      expect(await take(ask(34)), isFalse);
      linkedDevicesForTest = true;
      ownSyncForTest(null);
      expect(await take(ask(35)), isFalse);
      ownSyncForTest(told);
      expect(doors, isEmpty);
      expect(told.ops, isEmpty);
    }, skip: skip);

    test('an ask older than three days, or made ahead of the clock, adds '
        'no one and is answered as one for the phone', () async {
      final old = ask(40, at: now - kOwnAskFor.inMilliseconds - 1);
      final ahead = ask(41, at: now + kOwnAskAhead.inMilliseconds + 1);
      expect(await take(old), isFalse);
      expect(await take(ahead), isFalse);
      expect(doors, isEmpty);
      expect(told.said, [
        (old.id, kAskOnPhone, null, _desk),
        (ahead.id, kAskOnPhone, null, _desk),
      ]);
      // sent again it is not run either, and not answered twice
      expect(await take(old), isTrue);
      expect(doors, isEmpty);
      expect(told.said, hasLength(2));
      // one at the edge of both still goes
      expect(await take(ask(42, at: now - kOwnAskFor.inMilliseconds)), isTrue);
      expect(
        await take(ask(43, at: now + kOwnAskAhead.inMilliseconds)),
        isTrue,
      );
      expect(doors, hasLength(2));
    }, skip: skip);

    test('adds ten an hour for one computer: the eleventh adds no one, '
        'another computer has its own hour, and the hour passes', () async {
      for (var i = 0; i < kOwnAsksAnHour; i++) {
        expect(await take(ask(50 + i)), isTrue);
      }
      expect(doors, hasLength(kOwnAsksAnHour));
      final over = ask(70);
      expect(await take(over), isFalse);
      expect(doors, hasLength(kOwnAsksAnHour));
      expect(told.said.last, (over.id, kAskOnPhone, null, _desk));
      // the laptop is not held by the desk's count
      expect(await take(ask(71), from: _lap), isTrue);
      expect(doors, hasLength(kOwnAsksAnHour + 1));
      // the one turned away does not go later by being sent again
      now += 3600001;
      expect(await take(over), isTrue);
      expect(doors, hasLength(kOwnAsksAnHour + 1));
      // a new one does, the hour over
      expect(await take(ask(72)), isTrue);
      expect(doors, hasLength(kOwnAsksAnHour + 2));
    }, skip: skip);

    test('a count that does not read starts again and still '
        'holds', () async {
      await s.insert('signal_meta', {
        'k': 'own_asks:${_desk.id}:${_desk.key}',
        'v': 'not json',
      });
      for (var i = 0; i < kOwnAsksAnHour; i++) {
        expect(await take(ask(80 + i)), isTrue);
      }
      expect(await take(ask(99)), isFalse);
      expect(doors, hasLength(kOwnAsksAnHour));
    }, skip: skip);

    test('while the decoy is open an ask waits and says nothing; it runs '
        'once the everyday side is open again', () async {
      app.quietMarkedForTest = true;
      final a = ask(100);
      expect(await take(a), isTrue);
      expect(doors, isEmpty);
      expect(told.ops, isEmpty);
      expect((await meta(kOwnAsksHeldMeta)).keys, [a.id]);
      // sent again meanwhile it does not wait twice
      expect(await take(a), isTrue);
      expect(await meta(kOwnAsksHeldMeta), hasLength(1));
      // a pass while the decoy is still open moves nothing
      await ownAsksHeldGoForTest();
      expect(doors, isEmpty);
      app.quietMarkedForTest = false;
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(doors, [a.text]);
      expect(told.said, [(a.id, kAskSent, 'cat-old-oak', _desk)]);
      expect(await meta(kOwnAsksHeldMeta), isEmpty);
      // and not again at the next pass
      await ownAsksHeldGoForTest();
      expect(doors, hasLength(1));
    }, skip: skip);

    test('while a vault is open an ask waits the same way', () async {
      lockState.inVault = true;
      final a = ask(110);
      expect(await take(a), isTrue);
      expect(doors, isEmpty);
      expect(told.ops, isEmpty);
      await ownAsksHeldGoForTest();
      expect(doors, isEmpty);
      lockState.inVault = false;
      await ownAsksHeldGoForTest();
      expect(doors, [a.text]);
    }, skip: skip);

    test('a held ask of a computer removed meanwhile is dropped unsaid, '
        'one too old by then adds no one, and at most sixteen '
        'wait', () async {
      app.quietMarkedForTest = true;
      final gone = ask(120);
      final stale = ask(121, at: now - kOwnAskFor.inMilliseconds + 1000);
      final fine = ask(122);
      expect(await take(gone, from: _lap), isTrue);
      expect(await take(stale), isTrue);
      expect(await take(fine), isTrue);
      for (var i = 0; i < kOwnAsksHeldMost - 3; i++) {
        expect(await take(ask(130 + i)), isTrue);
      }
      expect(await meta(kOwnAsksHeldMeta), hasLength(kOwnAsksHeldMost));
      // the seventeenth is not kept: it ends there, unsaid
      final late = ask(160);
      expect(await take(late), isFalse);
      expect(await meta(kOwnAsksHeldMeta), hasLength(kOwnAsksHeldMost));
      // the laptop is removed while the decoy is open
      told.listed.remove(_lap);
      now += 2000;
      app.quietMarkedForTest = false;
      await ownAsksHeldGoForTest();
      expect(doors, isNot(contains(gone.text)));
      expect(doors, isNot(contains(stale.text)));
      expect(doors, contains(fine.text));
      expect(told.said.where((w) => w.$4 == _lap), isEmpty);
      expect(told.said.where((w) => w.$1 == gone.id), isEmpty);
      expect(told.said.where((w) => w.$1 == stale.id).single.$2, kAskOnPhone);
      expect(await meta(kOwnAsksHeldMeta), isEmpty);
      // the hour's cap holds for what waited too
      expect(doors.length, lessThanOrEqualTo(kOwnAsksAnHour));
    }, skip: skip);

    test('held rows that do not read are dropped', () async {
      await s.insert('signal_meta', {
        'k': kOwnAsksHeldMeta,
        'v': jsonEncode({
          _id(200): 'not a map',
          _id(201): {'l': 7, 't': now, 'dev': 4, 'dkey': 'k4'},
          _id(202): {'l': '@wren', 't': 'soon', 'dev': 4, 'dkey': 'k4'},
          _id(203): {'l': '@wren', 't': now, 'dev': '4', 'dkey': 'k4'},
          _id(204): {'l': '@wren', 't': now, 'dev': 4},
        }),
      });
      await ownAsksHeldGoForTest();
      expect(doors, isEmpty);
      expect(told.ops, isEmpty);
      expect(await meta(kOwnAsksHeldMeta), isEmpty);
      await s.insert('signal_meta', {'k': kOwnAsksHeldMeta, 'v': '{{'});
      await ownAsksHeldGoForTest();
      expect(doors, isEmpty);
    }, skip: skip);

    test('a door that fails answers as one for the phone', () async {
      doorThrows = true;
      final a = ask(210);
      expect(await take(a), isTrue);
      expect(told.said, [(a.id, kAskOnPhone, null, _desk)]);
    }, skip: skip);

    test('its profile says it adds for its computers', () async {
      await ownTellMeForTest();
      final me = told.ops.singleWhere((o) => o.$1 == 'profile').$2;
      expect(me, containsPair('aq', true));
    }, skip: skip);

    test('takes no word on an ask: that is a computer\'s to hear', () async {
      expect(
        await ownApplyForTest.op(0, null, 'asked', {
          'a': _id(1),
          'x': kAskOk,
          'h': 'cat-old-oak',
        }),
        isFalse,
      );
      expect(said, isEmpty);
    }, skip: skip);

    test('answers a listed computer\'s ask whether my list still names it, '
        'to that computer alone, and adds no one', () async {
      // my list as held here: the word names its version
      await s.insert('dev_lists', {
        'ident': 0,
        'owner': 'me',
        'version': 7,
        'wire': [1],
      });
      final a = ask(60, text: '-', kind: kAskStill);
      expect(await take(a), isTrue);
      expect(doors, isEmpty);
      expect(told.said, [(a.id, kAskOk, 'v7', _desk)]);
      // the same ask again: no second word
      expect(await take(a), isTrue);
      expect(told.said, hasLength(1));
      // not counted against its adds this hour
      expect(
        await s.query('signal_meta', where: "k LIKE 'own_asks:%'"),
        isEmpty,
      );
      // while the decoy is open: no word, nothing kept; asked again later
      app.quietMarkedForTest = true;
      expect(await take(ask(61, text: '-', kind: kAskStill)), isFalse);
      expect(told.said, hasLength(1));
      app.quietMarkedForTest = false;
      expect(await take(ask(61, text: '-', kind: kAskStill)), isTrue);
      expect(told.said.last, (_id(61), kAskOk, 'v7', _desk));
    }, skip: skip);

    test('a computer my list no longer names gets no word on whether it is '
        'still listed', () async {
      told.listed.remove(_desk);
      expect(await take(ask(62, text: '-', kind: kAskStill)), isFalse);
      expect(told.ops, isEmpty);
      // nor does a stale ask
      expect(
        await take(
          ask(63, text: '-', kind: kAskStill, at: now - 4 * 86400000),
          from: _lap,
        ),
        isFalse,
      );
      expect(told.ops, isEmpty);
    }, skip: skip);
  });

  // a contact of the phone's, shared with its devices
  Future<void> contact(String id, {int blocked = 0}) => s.insert('contacts', {
    'halo_id': id,
    'onion': '$id.onion',
    'xpub': 'ab' * 32,
    'first_seen': 1,
    'last_seen': 1,
    'accepted': 1,
    'blocked': blocked,
    'ident': 0,
  });

  OwnAsk groupAsk(
    int n,
    String kind, {
    String? group,
    String? name,
    List<String>? members,
    int? at,
  }) => (
    id: _id(n),
    kind: kind,
    text: ownGroupAskText(group: group, name: name, members: members),
    at: at ?? now,
  );

  Future<List<String>> ctlTo(String groupId) async => [
    for (final r in await s.query(
      'group_ctl_out',
      where: 'group_id = ?',
      whereArgs: [groupId],
      orderBy: 'member',
    ))
      r['member'] as String,
  ];

  group('my phone, for a group', () {
    setUp(() async {
      if (skip != null) return;
      await contact('wren');
      await contact('robin');
    });

    test('makes the group a listed computer asks for, as its own, and '
        'tells every device of it before the word', () async {
      await ownPassForTest();
      told.ops.clear();
      final a = groupAsk(
        1,
        kAskNewGroup,
        name: 'Night shift',
        members: ['wren', 'robin'],
      );
      expect(await take(a), isTrue);
      final g = (await s.query('groups')).single;
      final id = g['group_id'] as String;
      expect(g['name'], 'Night shift');
      expect(g['is_admin'], 1);
      expect(g['admin_id'], 'me');
      expect(
        (await s.query(
          'group_members',
          where: 'group_id = ?',
          whereArgs: [id],
        )).map((r) => r['halo_id']).toSet(),
        {'me', 'wren', 'robin'},
      );
      // the members get the create from the phone's own lanes
      expect(await ctlTo(id), ['robin', 'wren']);
      // every device gets the group, then the one that asked the word
      final kinds = [for (final (k, _, _) in told.ops) k];
      expect(kinds, ['group', 'asked']);
      expect(told.ops.first.$3, isNull);
      // as the phone holds it: me among the members, mine to run
      final op = told.ops.first.$2;
      expect((op['m'] as List).toSet(), {'me', 'wren', 'robin'});
      expect((op['r'] as Map)['is_admin'], 1);
      expect((op['r'] as Map)['admin_id'], 'me');
      expect(told.said.single, (a.id, kAskOk, id, _desk));
      // the same ask again makes nothing more
      expect(await take(a), isTrue);
      expect(await s.query('groups'), hasLength(1));
    }, skip: skip);

    test('makes no group with someone it does not hold, someone blocked, '
        'or itself, and says it is the phone\'s', () async {
      await contact('jay', blocked: 1);
      for (final (i, m) in [
        ['wren', 'stranger'],
        ['wren', 'jay'],
        ['me'],
      ].indexed) {
        final a = groupAsk(10 + i, kAskNewGroup, name: 'x', members: m);
        await take(a);
        expect(told.said.last, (a.id, kAskOnPhone, null, _desk), reason: '$m');
      }
      expect(await s.query('groups'), isEmpty);
    }, skip: skip);

    test('a group too big is answered as full', () async {
      final many = [for (var i = 0; i < 50; i++) 'p$i'];
      for (final m in many) {
        await contact(m);
      }
      final a = groupAsk(20, kAskNewGroup, name: 'x', members: many);
      await take(a);
      expect(told.said.last, (a.id, kAskFull, null, _desk));
      expect(await s.query('groups'), isEmpty);
    }, skip: skip);

    test('a new group asked while the phone was off for most of a day is '
        'made; one older than a day is not', () async {
      final late = groupAsk(
        30,
        kAskNewGroup,
        name: 'Late',
        members: ['wren'],
        at: now - const Duration(hours: 23).inMilliseconds,
      );
      final old = groupAsk(
        31,
        kAskNewGroup,
        name: 'Old',
        members: ['wren'],
        at: now - const Duration(days: 1).inMilliseconds - 1,
      );
      expect(await take(late), isTrue);
      expect(await take(old), isFalse);
      expect([for (final r in await s.query('groups')) r['name']], ['Late']);
      expect(told.said.last, (old.id, kAskOnPhone, null, _desk));
    }, skip: skip);

    test('renames and adds to a group of mine for ten minutes, never one '
        'it is not the admin of', () async {
      final id = await app.createGroupAndAnnounce('Day', ['wren']);
      final r = groupAsk(40, kAskGroupName, group: id, name: 'Night');
      expect(await take(r), isTrue);
      expect((await s.query('groups')).single['name'], 'Night');
      expect(told.said.last, (r.id, kAskOk, id, _desk));
      final add = groupAsk(41, kAskGroupAdd, group: id, members: ['robin']);
      expect(await take(add), isTrue);
      expect(
        await s.query('group_members', where: "halo_id = 'robin'"),
        hasLength(1),
      );
      // older than ten minutes: nothing changes
      final late = groupAsk(
        42,
        kAskGroupName,
        group: id,
        name: 'Late',
        at: now - kOwnGroupChangeFor.inMilliseconds - 1,
      );
      expect(await take(late), isFalse);
      expect((await s.query('groups')).single['name'], 'Night');
      // with the block on, an add could pause it: that is the phone's
      await s.update('groups', {'shots_on': 1});
      await contact('jay');
      final shots = groupAsk(44, kAskGroupAdd, group: id, members: ['jay']);
      await take(shots);
      expect(told.said.last, (shots.id, kAskOnPhone, null, _desk));
      expect(await s.query('group_members', where: "halo_id = 'jay'"), isEmpty);
      await s.update('groups', {'shots_on': 0});
      // a group someone else runs is theirs
      await s.update('groups', {'is_admin': 0, 'admin_id': 'wren'});
      final theirs = groupAsk(43, kAskGroupName, group: id, name: 'Mine');
      await take(theirs);
      expect(told.said.last, (theirs.id, kAskOnPhone, null, _desk));
      expect((await s.query('groups')).single['name'], 'Night');
    }, skip: skip);

    test('a group asked while a vault is open waits, and is made once it '
        'closes', () async {
      lockState.inVault = true;
      final a = groupAsk(50, kAskNewGroup, name: 'Held', members: ['wren']);
      expect(await take(a), isTrue);
      expect(await s.query('groups'), isEmpty);
      expect(told.said, isEmpty);
      expect((await meta(kOwnAsksHeldMeta))[a.id]['k'], kAskNewGroup);
      lockState.inVault = false;
      await ownAsksHeldGoForTest();
      expect([for (final r in await s.query('groups')) r['name']], ['Held']);
      expect(told.said.single.$2, kAskOk);
    }, skip: skip);

    test('never with a contact or about a group hidden in a vault, a room '
        'or an ended group', () async {
      await contact('hid');
      final mine = await app.createGroupAndAnnounce('Day', ['wren']);
      await s.insert('groups', {
        'group_id': 'hg',
        'name': 'Hidden',
        'created_at': 1,
        'is_admin': 1,
        'admin_id': 'me',
      });
      final room = await app.createGroupAndAnnounce('Room', ['wren']);
      await s.update(
        'groups',
        {'room_priv': 'rp', 'room_pub': 'rk'},
        where: 'group_id = ?',
        whereArgs: [room],
      );
      final ended = await app.createGroupAndAnnounce('Ended', ['wren']);
      await s.update(
        'groups',
        {'ended_at': 5, 'ended_by': 'me'},
        where: 'group_id = ?',
        whereArgs: [ended],
      );
      for (final (i, a) in [
        groupAsk(60, kAskNewGroup, name: 'x', members: ['wren', 'hid']),
        groupAsk(61, kAskGroupAdd, group: mine, members: ['hid']),
        groupAsk(62, kAskGroupName, group: 'hg', name: 'x'),
        groupAsk(63, kAskGroupName, group: room, name: 'x'),
        groupAsk(64, kAskGroupAdd, group: room, members: ['robin']),
        groupAsk(65, kAskGroupName, group: ended, name: 'x'),
      ].indexed) {
        await take(a);
        expect(told.said.last, (a.id, kAskOnPhone, null, _desk), reason: '$i');
      }
      expect(
        [for (final r in await s.query('groups', orderBy: 'name')) r['name']],
        ['Day', 'Ended', 'Hidden', 'Room'],
      );
      expect(
        await s.query('group_members', where: "halo_id IN ('hid', 'robin')"),
        isEmpty,
      );
    }, skip: skip);

    test('a decoy or a vault opened while an ask runs, right before it '
        'writes, makes nothing', () async {
      groupAskBeforeWrite = () => lockState.inVault = true;
      final a = groupAsk(70, kAskNewGroup, name: 'x', members: ['wren']);
      await take(a);
      expect(await s.query('groups'), isEmpty);
      expect(told.said.last, (a.id, kAskOnPhone, null, _desk));
    }, skip: skip);

    test('writes to the everyday database whatever session is open', () async {
      final other = SqliteMem.open(path: p.join(docs.path, 'other.db'))!;
      addTearDown(other.close);
      await appSchemaOn(other);
      useDatabasesForTest(db, Session(_Rows(other)));
      final a = groupAsk(71, kAskNewGroup, name: 'Mine', members: ['wren']);
      await take(a);
      expect([for (final r in await s.query('groups')) r['name']], ['Mine']);
      expect(await other.query('groups'), isEmpty);
      final id = told.said.last.$3!;
      final r = groupAsk(72, kAskGroupName, group: id, name: 'Ours');
      await take(r);
      expect((await s.query('groups')).single['name'], 'Ours');
      final add = groupAsk(73, kAskGroupAdd, group: id, members: ['robin']);
      await take(add);
      expect(
        await s.query('group_members', where: "halo_id = 'robin'"),
        hasLength(1),
      );
      expect(await other.query('group_members'), isEmpty);
    }, skip: skip);

    test(
      'three new groups a day for each computer: the fourth is the '
      'phone\'s, another computer has its own day, and the day passes',
      () async {
        final made = <String>[];
        for (var i = 0; i < kOwnNewGroupsADay + 1; i++) {
          final a = groupAsk(
            90 + i,
            kAskNewGroup,
            name: 'c$i',
            members: ['wren'],
          );
          await take(a);
          made.add(told.said.last.$2);
        }
        expect(made, [
          for (var i = 0; i < kOwnNewGroupsADay; i++) kAskOk,
          kAskOnPhone,
        ]);
        expect(await s.query('groups'), hasLength(kOwnNewGroupsADay));
        // renames and adds are not counted here
        final id = (await s.query('groups')).first['group_id'] as String;
        await take(groupAsk(95, kAskGroupName, group: id, name: 'r'));
        expect(told.said.last.$2, kAskOk);
        final lap = groupAsk(99, kAskNewGroup, name: 'l', members: ['wren']);
        await take(lap, from: _lap);
        expect(told.said.last.$2, kAskOk);
        now += const Duration(days: 1).inMilliseconds + 1;
        final next = groupAsk(100, kAskNewGroup, name: 'n', members: ['wren']);
        await take(next);
        expect(told.said.last.$2, kAskOk);
        // off, nothing is counted
        groupAsksCappedForTest = false;
        for (var i = 0; i < kOwnNewGroupsADay + 1; i++) {
          await take(
            groupAsk(110 + i, kAskNewGroup, name: 'o$i', members: ['wren']),
          );
          expect(told.said.last.$2, kAskOk);
        }
      },
      skip: skip,
    );

    test('a group a computer had made says so on the phone: a line in the '
        'group and a notification, by the computer\'s name once it has '
        'one', () async {
      final a = groupAsk(120, kAskNewGroup, name: 'Night', members: ['wren']);
      await take(a);
      final id = told.said.last.$3!;
      expect(await app.groupMadeFrom(id), l10n.groupMadeFromComputer);
      expect(io.rang, contains('group:$id'));
      expect(io.shown.last, ('Night', l10n.groupMadeFromComputer));
      // the line goes once the person closed it
      await app.dropGroupMadeFrom(id);
      expect(await app.groupMadeFrom(id), isNull);
      // a computer the person named
      await s.insert('own_devices', {
        'uid': 'u-desk',
        'name': 'Studio',
        'kind': 'computer',
        'linked_at': 1,
        'notice': 0,
      });
      await s.insert('own_device_keys', {
        'uid': 'u-desk',
        'ident': 0,
        'dev_id': _desk.id,
        'key': _desk.key,
        'reg': _desk.reg,
      });
      await take(groupAsk(121, kAskNewGroup, name: 'Day', members: ['wren']));
      final named = told.said.last.$3!;
      expect(await app.groupMadeFrom(named), l10n.groupMadeFromNamed('Studio'));
      expect(io.shown.last, ('Day', l10n.groupMadeFromNamed('Studio')));
      // a rename or an add rings nothing and adds no line
      final rung = io.rang.length;
      await take(groupAsk(122, kAskGroupName, group: named, name: 'Days'));
      expect(io.rang, hasLength(rung));
      // a group made on the phone itself has no line
      final own = await app.createGroupAndAnnounce('Mine', ['wren']);
      expect(await app.groupMadeFrom(own), isNull);
    }, skip: skip);
  });

  group('a linked computer', () {
    setUp(() {
      if (skip != null) return;
      linkedRoleForTest = true;
      phoneAddsForTest = true;
    });

    Future<bool> word(Map<String, dynamic> a) =>
        ownApplyForTest.op(0, null, 'asked', a);

    final card = buildHaloUri('cat-old-oak', 'o.onion', 'ab' * 32);

    test('hands the link to its phone and keeps the ask; the same one '
        'again is not asked twice', () async {
      expect(await app.askPhoneToAdd('  $card\n'), l10n.linkedAskSent);
      final a = told.asks.single;
      expect((a.kind, a.text, a.at), (kAskAdd, card, now));
      expect(RegExp(r'^[0-9a-f]{32}$').hasMatch(a.id), isTrue);
      expect(await meta(kOwnAsksMeta), {
        a.id: {'l': card, 't': now},
      });
      expect(await app.askPhoneToAdd(card), l10n.linkedAskSent);
      expect(told.asks, hasLength(1));
      // a name goes as a name
      expect(await app.askPhoneToAdd('@Wren_01'), l10n.linkedAskSent);
      expect(told.asks.last.text, '@wren_01');
      // nothing was added here
      expect(await s.query('contacts'), isEmpty);
    }, skip: skip);

    test('the door on a computer asks the phone and adds nothing '
        'here', () async {
      expect(await handleHaloUriAdded(card, app: app), (
        l10n.linkedAskSent,
        false,
      ));
      expect(told.asks.single.text, card);
      expect(await s.query('contacts'), isEmpty);
      // a computer never runs an ask of another device's
      final out = RemoteAdd();
      expect(await handleHaloUriAdded(card, remote: out, app: app), (
        l10n.linkedDoOnPhone,
        false,
      ));
      expect(out.outcome, kAskOnPhone);
      expect(told.asks, hasLength(1));
    }, skip: skip);

    test('asks nothing before its phone said it adds, and shows no add '
        'button', () async {
      phoneAddsForTest = false;
      expect(addsHere, isFalse);
      expect(await app.askPhoneToAdd(card), l10n.linkedAddOnPhone);
      expect(told.asks, isEmpty);
      expect(await meta(kOwnAsksMeta), isEmpty);
      // the phone's profile turns it on, and off again
      expect(
        await ownApplyForTest.op(0, null, 'profile', {'h': 'me', 'aq': true}),
        isTrue,
      );
      expect(phoneAdds.value, isTrue);
      expect(addsHere, isTrue);
      expect(await devMeta(s, kOwnPhoneAsksMeta), '1');
      expect(await app.askPhoneToAdd(card), l10n.linkedAskSent);
      for (final off in [
        {'h': 'me'},
        {'h': 'me', 'aq': 1},
        {'h': 'me', 'aq': 'true'},
        {'h': 'me', 'aq': false},
      ]) {
        phoneAddsForTest = true;
        await ownApplyForTest.op(0, null, 'profile', off);
        expect(phoneAdds.value, isFalse, reason: '$off');
        expect(await devMeta(s, kOwnPhoneAsksMeta), '0');
      }
    }, skip: skip);

    test('asks nothing while its start check holds it, and keeps nothing '
        'for later', () async {
      for (final stage in LinkCheckStage.values) {
        linkCheck.value = stage;
        expect(await app.askPhoneToAdd(card), l10n.linkCheckWaitLine);
      }
      expect(told.asks, isEmpty);
      expect(await meta(kOwnAsksMeta), isEmpty);
      linkCheck.value = null;
      expect(await app.askPhoneToAdd(card), l10n.linkedAskSent);
    }, skip: skip);

    test('an ask the engine does not let out is not kept as '
        'waiting', () async {
      told.mayAsk = false;
      expect(await app.askPhoneToAdd(card), l10n.linkedAddOnPhone);
      expect(await meta(kOwnAsksMeta), isEmpty);
    }, skip: skip);

    test('a room, its own invite, text that is no link and a link too '
        'long never leave it', () async {
      final room = RoomLink(
        roomId: 'room-one',
        name: 'Night shift',
        expiresAt: DateTime.now()
            .add(const Duration(hours: 2))
            .millisecondsSinceEpoch,
        creatorPub: 'a' * 64,
        fcPk: 'b' * 64,
      ).encode();
      expect(await app.askPhoneToAdd(room), l10n.linkedLinkOnPhone);
      expect(await app.askPhoneToAdd('hello there'), l10n.appInvalidUri);
      expect(await app.askPhoneToAdd(''), l10n.appInvalidUri);
      expect(await app.askPhoneToAdd('@x'), l10n.appInvalidUri);
      expect(
        await app.askPhoneToAdd('kryfo://share?id=only-an-id'),
        l10n.appInvalidUri,
      );
      expect(
        await app.askPhoneToAdd(
          buildHaloUri('cat-old-oak', 'o' * kOwnAskTextMost, 'ab' * 32),
        ),
        l10n.appInvalidUri,
      );
      // the phone's own id, as its profile told it
      await ownApplyForTest.op(0, null, 'profile', {
        'h': 'my-phone-words',
        'aq': true,
      });
      expect(
        await app.askPhoneToAdd(
          buildHaloUri('my-phone-words', 'o.onion', 'ab' * 32),
        ),
        l10n.appYourOwnInvite,
      );
      expect(told.asks, isEmpty);
      expect(await meta(kOwnAsksMeta), isEmpty);
    }, skip: skip);

    test('keeps at most sixteen asks waiting, and lets go of one its phone '
        'never answered in three days', () async {
      for (var i = 0; i < kOwnAsksWaitMost; i++) {
        expect(await app.askPhoneToAdd('@wren_$i'), l10n.linkedAskSent);
      }
      expect(await app.askPhoneToAdd('@one_more'), l10n.linkedDoOnPhone);
      expect(told.asks, hasLength(kOwnAsksWaitMost));
      now += kOwnAskFor.inMilliseconds + 1;
      expect(await app.askPhoneToAdd('@one_more'), l10n.linkedAskSent);
      expect((await meta(kOwnAsksMeta)).values.single['l'], '@one_more');
    }, skip: skip);

    test('says the phone\'s word once, for an ask that waits here; a word '
        'on any other ask is not said', () async {
      await app.askPhoneToAdd(card);
      final a = told.asks.single;
      // an ask that is not this computer's, and a word that does not read
      expect(await word({'a': _id(999), 'x': kAskOk, 'h': 'x'}), isFalse);
      expect(await word({'a': a.id, 'x': 'verified'}), isFalse);
      expect(await word({'a': a.id}), isFalse);
      expect(await word({'x': kAskOk}), isFalse);
      expect(said, isEmpty);
      expect(await meta(kOwnAsksMeta), hasLength(1));
      expect(await word({'a': a.id, 'x': kAskOk, 'h': 'cat-old-oak'}), isTrue);
      expect(said, [l10n.linkedAskAdded('cat-old-oak')]);
      expect(await meta(kOwnAsksMeta), isEmpty);
      // the same word again
      expect(await word({'a': a.id, 'x': kAskOk, 'h': 'cat-old-oak'}), isFalse);
      expect(said, hasLength(1));
      // the word adds no one here: their row comes as a contact op
      expect(await s.query('contacts'), isEmpty);
    }, skip: skip);

    test('each word reads as its own line', () async {
      final lines = <String, String>{
        kAskOk: l10n.linkedAskAdded('cat-old-oak'),
        kAskHave: l10n.appAlreadySaved('cat-old-oak'),
        kAskSent: l10n.helloSent,
        kAskBad: l10n.appInvalidUri,
        kAskOwn: l10n.appYourOwnInvite,
        kAskNobody: l10n.handleNobodyHasClaimed('@wren'),
        kAskRegistry: l10n.handleRegistryFailed,
        kAskOnPhone: l10n.linkedDoOnPhone,
        // a group's word, said of an add, is the phone's
        kAskFull: l10n.linkedDoOnPhone,
      };
      expect(lines.keys.toSet(), kOwnAskOutcomes);
      for (final e in lines.entries) {
        said.clear();
        await app.askPhoneToAdd('@wren');
        expect(
          await word({'a': told.asks.last.id, 'x': e.key, 'h': 'cat-old-oak'}),
          isTrue,
        );
        expect(said, [e.value], reason: e.key);
      }
      // added or saved without saying who: nothing to name
      for (final x in [kAskOk, kAskHave]) {
        said.clear();
        await app.askPhoneToAdd('@wren');
        expect(await word({'a': told.asks.last.id, 'x': x}), isTrue);
        expect(said, [l10n.linkedDoOnPhone]);
      }
    }, skip: skip);

    test('runs no ask itself and answers none', () async {
      expect(await take(ask(300)), isFalse);
      expect(doors, isEmpty);
      expect(told.ops, isEmpty);
      await ownAsksHeldGoForTest();
      expect(doors, isEmpty);
    }, skip: skip);

    test('the phone\'s word on this start\'s ask lets the check pass, a '
        'word on another ask does not', () async {
      await s.insert('dev_lists', {
        'ident': 0,
        'owner': 'me',
        'version': 4,
        'wire': [1],
      });
      stillAsksForTest.add(_id(70));
      expect(await word({'a': _id(71), 'x': kAskOk, 'h': 'v4'}), isFalse);
      expect(phoneSaidStillForTest, isFalse);
      expect(await word({'a': _id(70), 'x': kAskOnPhone}), isTrue);
      expect(phoneSaidStillForTest, isFalse);
      // a yes with no version, or a newer list than the one held here
      // (a device removed meanwhile): waits for the list
      expect(await word({'a': _id(70), 'x': kAskOk}), isTrue);
      expect(phoneSaidStillForTest, isFalse);
      expect(await word({'a': _id(70), 'x': kAskOk, 'h': 'v5'}), isTrue);
      expect(phoneSaidStillForTest, isFalse);
      expect(await word({'a': _id(70), 'x': kAskOk, 'h': 'v4'}), isTrue);
      expect(phoneSaidStillForTest, isTrue);
      // said nothing on the screen
      expect(said, isEmpty);
    }, skip: skip);
  });

  test('a phone asks no one: the add stays its own', () async {
    if (skip != null) return;
    expect(addsHere, isTrue);
    expect(await app.askPhoneToAdd('@wren'), l10n.linkedDoOnPhone);
    expect(told.asks, isEmpty);
  }, skip: skip);

  group('a linked computer, for a group', () {
    setUp(() {
      if (skip != null) return;
      linkedRoleForTest = true;
      phoneGroupsForTest = true;
    });

    Future<bool> word(Map<String, dynamic> a) =>
        ownApplyForTest.op(0, null, 'asked', a);

    test('asks its phone to make the group and makes nothing here; the '
        'phone\'s word says it is made', () async {
      expect(
        await app.askPhoneForGroup(
          kAskNewGroup,
          name: ' Night shift ',
          members: ['wren', 'robin'],
        ),
        l10n.linkedGroupAskSent,
      );
      final a = told.asks.single;
      expect(a.kind, kAskNewGroup);
      final g = ownGroupAskOf(a)!;
      expect(g.group, isNull);
      expect(g.name, 'Night shift');
      expect(g.members, ['wren', 'robin']);
      expect(await s.query('groups'), isEmpty);
      // the same again is on its way already
      expect(
        await app.askPhoneForGroup(
          kAskNewGroup,
          name: 'Night shift',
          members: ['wren', 'robin'],
        ),
        l10n.linkedGroupAskSent,
      );
      expect(told.asks, hasLength(1));
      expect(await word({'a': a.id, 'x': kAskOk, 'h': 'g1'}), isTrue);
      expect(said, [l10n.linkedGroupMade('Night shift')]);
      expect(await meta(kOwnAsksMeta), isEmpty);
    }, skip: skip);

    test('says why when the phone made none', () async {
      for (final (x, line) in [
        (kAskFull, l10n.appGroupHoldsUpTo(AppState.kGroupMemberCap)),
        (kAskOnPhone, l10n.linkedDoOnPhone),
      ]) {
        said.clear();
        await app.askPhoneForGroup(
          kAskNewGroup,
          name: 'x $x',
          members: ['wren'],
        );
        await word({'a': told.asks.last.id, 'x': x});
        expect(said, [line]);
      }
    }, skip: skip);

    test('a rename or an add is said as sent, and its yes says nothing '
        'more: it shows in the group', () async {
      expect(
        await app.askPhoneForGroup(kAskGroupName, group: 'g1', name: 'Night'),
        l10n.linkedChangeAskSent,
      );
      expect(
        await app.askPhoneForGroup(
          kAskGroupAdd,
          group: 'g1',
          members: ['robin'],
        ),
        l10n.linkedChangeAskSent,
      );
      expect(
        [for (final a in told.asks) a.kind],
        [kAskGroupName, kAskGroupAdd],
      );
      for (final a in told.asks) {
        await word({'a': a.id, 'x': kAskOk, 'h': 'g1'});
      }
      expect(said, isEmpty);
    }, skip: skip);

    test('a rename past its ten minutes is asked again, and the phone\'s '
        'late no on the old one is still said', () async {
      await app.askPhoneForGroup(kAskGroupName, group: 'g1', name: 'Night');
      final old = told.asks.single;
      now += kOwnGroupChangeFor.inMilliseconds + 1;
      expect(
        await app.askPhoneForGroup(kAskGroupName, group: 'g1', name: 'Night'),
        l10n.linkedChangeAskSent,
      );
      expect(told.asks, hasLength(2));
      expect(await word({'a': old.id, 'x': kAskOnPhone}), isTrue);
      expect(said, [l10n.linkedDoOnPhone]);
    }, skip: skip);

    test('an older phone gets no ask: the computer says it is the '
        'phone\'s, until the phone says it makes groups', () async {
      phoneGroupsForTest = false;
      expect(groupsHere, isFalse);
      expect(
        await app.askPhoneForGroup(kAskNewGroup, name: 'x', members: ['wren']),
        l10n.linkedGroupOnPhone,
      );
      expect(
        await app.askPhoneForGroup(kAskGroupName, group: 'g1', name: 'x'),
        l10n.linkedDoOnPhone,
      );
      expect(told.asks, isEmpty);
      expect(await meta(kOwnAsksMeta), isEmpty);
      // the phone's profile turns it on, and an older profile off
      await ownApplyForTest.op(0, null, 'profile', {
        'h': 'me',
        'aq': true,
        'ag': true,
      });
      expect(phoneGroups.value, isTrue);
      expect(groupsHere, isTrue);
      expect(await devMeta(s, kOwnPhoneGroupsMeta), '1');
      await ownApplyForTest.op(0, null, 'profile', {'h': 'me', 'aq': true});
      expect(phoneGroups.value, isFalse);
    }, skip: skip);

    test('too many people, or none, never leave it', () async {
      final many = [for (var i = 0; i < 50; i++) 'p$i'];
      expect(
        await app.askPhoneForGroup(kAskNewGroup, name: 'x', members: many),
        l10n.appGroupHoldsUpTo(AppState.kGroupMemberCap),
      );
      expect(
        await app.askPhoneForGroup(kAskNewGroup, name: 'x', members: ['me']),
        l10n.linkedGroupOnPhone,
      );
      expect(
        await app.askPhoneForGroup(kAskNewGroup, name: '  ', members: ['w']),
        l10n.linkedGroupOnPhone,
      );
      expect(told.asks, isEmpty);
    }, skip: skip);
  });

  group('a linked computer\'s new group screen', () {
    late List<ContactPreview> was;
    setUp(() {
      if (skip != null) return;
      linkedRoleForTest = true;
      phoneGroupsForTest = true;
      was = appState.contacts;
      appState.contacts = [ContactPreview(haloId: 'wren', avatarSeed: 'w')];
    });
    tearDown(() {
      if (skip != null) return;
      appState.contacts = was;
    });

    Future<void> open(WidgetTester t) async {
      await t.pumpWidget(
        MaterialApp(
          theme: buildHaloTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (c) => Scaffold(
              body: TextButton(
                onPressed: () => openNewGroup(c, onAdd: () async {}),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
    }

    Future<void> fillAndCreate(WidgetTester t) async {
      await t.enterText(find.byType(TextField).first, 'Night shift');
      await t.tap(find.text('wren'));
      await t.pump();
      await t.tap(find.text(l10n.newGroupCreate));
      await t.pump();
      await t.pump(const Duration(milliseconds: 600));
    }

    testWidgets('create asks the phone, says so and closes', (t) async {
      await open(t);
      expect(find.byType(NewGroupScreen), findsOneWidget);
      await fillAndCreate(t);
      expect(told.asks.single.kind, kAskNewGroup);
      expect(ownGroupAskOf(told.asks.single)?.members, ['wren']);
      expect(find.text(l10n.linkedGroupAskSent), findsOneWidget);
      await t.pumpAndSettle(const Duration(seconds: 5));
      expect(find.byType(NewGroupScreen), findsNothing);
      // nothing was made here
      expect(await s.query('groups'), isEmpty);
    }, skip: skip != null);

    testWidgets('an ask that cannot leave keeps the screen and says '
        'why', (t) async {
      told.mayAsk = false;
      await open(t);
      await fillAndCreate(t);
      expect(find.text(l10n.linkedGroupOnPhone), findsOneWidget);
      await t.pumpAndSettle(const Duration(seconds: 5));
      expect(find.byType(NewGroupScreen), findsOneWidget);
    }, skip: skip != null);

    testWidgets('an older phone: no screen, one line', (t) async {
      phoneGroupsForTest = false;
      await open(t);
      expect(find.byType(NewGroupScreen), findsNothing);
      expect(find.text(l10n.linkedGroupOnPhone), findsOneWidget);
      await t.pumpAndSettle(const Duration(seconds: 5));
    }, skip: skip != null);
  });
}
