// SPDX-License-Identifier: GPL-3.0-or-later
// linked devices, own-device sync in the app: a copy of
// mine is filed once, as mine, in its chat, and never in a hidden chat, a
// chat with screenshots blocked or a chat it does not name; my words on a
// message land only on mine; read state, deletes and clears converge and a
// late copy of a deleted one stays out; a chat gone on my phone (deleted
// or hidden) is forgotten on a linked device and what comes for it after
// files nothing; the phone tells my devices what moved, never a hidden
// chat's, never from the decoy; what a contact on an older Kryfo sends goes
// on to my devices, what a contact who reaches them sends does not. the
// app's own schema in the host's sqlite, the engine stood in for
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devices/device_receive.dart';
import 'package:kryfo/devices/device_send.dart';
import 'package:kryfo/devices/device_state.dart';
import 'package:kryfo/devices/device_store.dart' show deviceTables;
import 'package:kryfo/devices/own_gone.dart';
import 'package:kryfo/heal.dart' show restoreCutsLinkedDevices;
import 'package:kryfo/message_envelope.dart' show GroupControl;
import 'package:kryfo/devices/own_sync.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        HaloEngine,
        devContactByKeyForTest,
        deviceReceiveForTest,
        engineDeviceWireForTest,
        ownAddedForTest,
        linkedRoleForTest,
        linkedChatsComing,
        historyCopyShown,
        ownShownId,
        appState,
        AppStateSession,
        ownApplyForTest,
        ownPassForTest,
        ownGroupFlushForTest,
        ownPassDueForTest,
        ownPassSoonResetForTest,
        AppStateRooms,
        AppStateGroupLanes,
        ownTellMeForTest,
        AppStateRefresh,
        ownHeldGoForTest,
        ownNoteForTest,
        ownAroundHideForTest,
        deviceSealOutcome,
        DeviceSent,
        DeviceQueued,
        DeviceHanded,
        deviceRelayedForTest,
        DeviceCannotReach,
        kNotFromDevice,
        phonePqForTest,
        phoneSealForTest,
        deviceSendForTest,
        ownSyncForTest,
        searchTables,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateOutbox,
        AppStateReceive,
        AppStateContacts,
        AppStateMessages;
import 'package:kryfo/devices/history_link.dart'
    show HistoryCopyStage, HistoryCopyStep;
import 'package:kryfo/devices/own_device_store.dart' show ownPhoneHeard;
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_ffi/kryfo_signal.dart'
    show LsIdentity, LsSessionInfo;
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/supporter.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'sqlite_ffi.dart';

class _Rows extends HaloDb {
  _Rows(this.s, [super.container]);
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

// own sync with one desk of mine, each frame it would send noted
class _Told extends OwnSync {
  _Told()
    : super(
        state: _NoState(),
        db: () async => throw StateError('no own rows here'),
        send: _NoSend(),
        me: (_) async => null,
        apply: ownApplyForTest,
      );
  final ops = <(String, String?, Map<String, Object?>)>[];
  final forwards = <(String, String)>[];
  final came = <int>[];

  @override
  Future<List<OwnPeer>> others(int ident) async => [(id: 4, key: 'k', reg: 1)];

  @override
  Future<bool> op(
    int ident,
    String kind,
    OwnChat? chat,
    Map<String, Object?> a, {
    OwnPeer? only,
    OwnPeer? except,
  }) async {
    ops.add((kind, chat == null ? null : ownChatName(chat), a));
    return true;
  }

  @override
  Future<bool> forward(
    int ident,
    String sender,
    String frame,
    int came, {
    Map<String, Object?>? inbox,
  }) async {
    forwards.add((sender, frame));
    this.came.add(came);
    return true;
  }

  // each own copy: the chat it names, and who it says were not reached
  final copies = <(String, List<String>)>[];
  final copyFrames = <String>[];

  @override
  Future<bool> copy(
    int ident,
    OwnChat chat,
    String frame, {
    List<String> notReached = const [],
    OwnPeer? only,
  }) async {
    copies.add((ownChatName(chat), notReached));
    copyFrames.add(frame);
    return true;
  }
}

// the io that also notes whom a linked device sealed for
class _SealIo extends ArrivalIo {
  final sealed = <String>[];
  @override
  Future<({int ident, String cipher})> seal(String peer, String plain) {
    sealed.add(peer);
    return super.seal(peer, plain);
  }
}

String _f(Map<String, Object?> j) => 'halo/1:${jsonEncode(j)}';

// the receiving side as the app reaches it: each line opens to what is set
class _Recv implements DeviceReceive {
  final copies = <String, DevCopyIn>{};
  @override
  Future<DevCopyIn?> receive(
    String tag,
    String cipher, {
    int? heldSince,
  }) async => copies[cipher];

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

// a session store that holds no session: the phone's seal is stood in for
class _NoSession implements SignalSession {
  @override
  LsIdentity identity = LsIdentity(Uint8List(0), Uint8List(33));
  @override
  Future<LsSessionInfo?> sessionInfo(String peer) async => null;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

// the burst as the phone's seal meets it: what it gives back, or throws
class _Burst implements DeviceSend {
  DevBurst? gives;
  Object? throws;
  @override
  Future<DevBurst?> burst(
    DevMe me,
    DevContact c,
    String frame, {
    DevPhone? phone,
    String? Function(DevSlot slot, String frame)? frameFor,
    bool force = false,
    bool ownCopy = true,
    bool mustReach = false,
    Duration? settle,
  }) async {
    final t = throws;
    if (t != null) throw t;
    return gives;
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

const _x = '7a1f0c3e9b2d4a5f6e7d8c9b0a1f2e3d4c5b6a7f8e9d0c1b2a3f4e5d6c7b8a9f';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;
  late Directory docs;
  late SqliteMem s;
  late _Rows db;
  late _SealIo io;
  late ArrivalStore store;
  late AppState app;
  late _Told told;
  var n = 0;

  Future<AppState> start() async {
    final router = VaultRouter(store, ArrivalSeal());
    await router.load();
    useDatabasesForTest(db, Session(db));
    return AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
  }

  Future<void> person(
    String id, {
    String caps = 'dv,pq,ty',
    int shots = 0,
    int accepted = 1,
  }) => s.insert('contacts', {
    'halo_id': id,
    'onion': '',
    'xpub': 'x-$id',
    'first_seen': 1,
    'last_seen': 1,
    'accepted': accepted,
    'back_paired': 1,
    'ident': 0,
    'ikey': '05${id.hashCode.toRadixString(16).padLeft(8, '0') * 8}',
    'caps': caps,
    'shots_on': shots,
  });

  setUp(() async {
    if (skip != null) return;
    docs = Directory.systemTemp.createTempSync('own_sync_app');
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
    s = SqliteMem.open(path: p.join(docs.path, 'halo.db'))!;
    await appSchemaOn(s);
    await searchTables(s, fresh: true);
    await deviceTables(s, (d, sql) async {
      try {
        await d.execute(sql);
      } catch (_) {
        // a column the schema has already
      }
    });
    await person('bob');
    await person('carol', shots: 1);
    await person('old-friend', caps: 'ty');
    await person('hid');
    await s.insert('groups', {
      'group_id': 'g1',
      'name': 'Friends',
      'created_at': 1,
      'is_admin': 1,
      'admin_id': 'me',
    });
    for (final (i, m) in ['me', 'bob', 'hid', 'old-friend'].indexed) {
      await s.insert('group_members', {
        'group_id': 'g1',
        'halo_id': m,
        'joined_at': i,
      });
    }
    store = ArrivalStore();
    await store.putHidden(
      'hid',
      kHiddenPeer,
      peerCard(RouterCard('hid', '', 'x-hid', backPaired: true)),
      1,
    );
    db = _Rows(s);
    io = _SealIo();
    app = await start();
    told = _Told();
    ownSyncForTest(told);
  });

  tearDown(() async {
    if (skip != null) return;
    ownSyncForTest(null);
    linkedDevicesForTest = false;
    linkedRoleForTest = false;
    ownNoted = null;
    phonePqForTest = null;
    await s.close();
    docs.deleteSync(recursive: true);
  });

  Future<List<Map<String, Object?>>> rows(String uid) =>
      s.query('messages', where: 'msg_uid = ?', whereArgs: [uid]);

  Future<bool> copy(String chat, String f, {List<String> n = const []}) =>
      ownApplyForTest.copy(0, ownChatOf(chat)!, f, notReached: n);

  Future<bool> op(String kind, String? chat, Map<String, dynamic> a) =>
      ownApplyForTest.op(0, chat == null ? null : ownChatOf(chat), kind, a);

  // a frame from [from] on its session, read off a lane
  Future<void> comes(String from, String wire) async {
    final c = 'c-${n++}';
    io.opens[c] = (from, wire);
    await app.receiveOnion([c]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  test('a copy of mine is filed once, as mine, in the chat it names', () async {
    final f = _f({'u': 'u-1', 'm': 'from my desk', 'w': 5});
    expect(await copy('p:bob', f), isTrue);
    expect(await copy('p:bob', f), isFalse);
    final r = await rows('u-1');
    expect(r, hasLength(1));
    expect(r.single['direction'], 'out');
    expect(r.single['peer_id'], 'bob');
    expect(r.single['plaintext'], 'from my desk');
    // a group's under the group, as this phone's own
    final g = _f({'u': 'u-g', 'm': 'hi all', 'g': 'g1'});
    expect(await copy('g:g1', g), isTrue);
    final gr = (await rows('u-g')).single;
    expect(
      (gr['peer_id'], gr['group_id'], gr['direction']),
      ('me', 'g1', 'out'),
    );
    // a frame of another chat than it names, a group frame named as a 1:1
    expect(await copy('p:bob', _f({'u': 'u-x', 'm': 'x', 'g': 'g1'})), isFalse);
    expect(await copy('g:g1', _f({'u': 'u-y', 'm': 'y'})), isFalse);
    expect(await rows('u-x'), isEmpty);
    expect(await rows('u-y'), isEmpty);
  }, skip: skip);

  test('a group frame my desk could not send goes on from the phone to the '
      'members it names, as the phone\'s own, and to no one else', () async {
    final g = _f({
      'u': 'u-gp',
      'm': 'from the desk',
      'g': 'g1',
      'h': 'desk-id',
      'o': 'desk-onion.onion',
    });
    expect(
      await copy('g:g1', g, n: ['old-friend', 'not-a-member', 'me']),
      isTrue,
    );
    final went = [
      for (final (to, c) in io.sent)
        if (c.contains('from the desk')) (to, c),
    ];
    expect(went, hasLength(1));
    expect(went.single.$1, contains('x-old-friend'));
    // the desk's own onion and id never go on
    expect(went.single.$2, isNot(contains('desk-onion')));
    expect(went.single.$2, isNot(contains('desk-id')));
    // and a linked device passes nothing on
    linkedRoleForTest = true;
    io.sent.clear();
    await copy(
      'g:g1',
      _f({'u': 'u-gq', 'm': 'again', 'g': 'g1'}),
      n: ['old-friend'],
    );
    expect(io.sent, isEmpty);
  }, skip: skip);

  test('a linked device never seals on the identity pair: what it cannot '
      'send on its device sessions goes nowhere', () async {
    linkedRoleForTest = true;
    final ok = await app.sendEnvelopeForTest(
      'bob',
      _f({'u': 'u-s', 'm': 'from the desk'}),
    );
    expect(ok, isFalse);
    expect(io.sent, isEmpty);
  }, skip: skip);

  test('a picture of mine sent in slices is put together and filed once, '
      'as mine', () async {
    final bytes = List.generate(300, (i) => i % 256);
    final b = base64Encode(bytes);
    // each slice but the last a multiple of four characters
    final a = b.substring(0, 200), c = b.substring(200);
    Map<String, Object?> slice(int i, String part) => {
      'u': 'm-1',
      'mid': 'm-1',
      'ci': i,
      'ct': 2,
      'i': part,
      'm': 'a picture',
    };
    expect(await copy('p:bob', _f(slice(0, a))), isFalse);
    expect(await rows('m-1'), isEmpty);
    expect(await copy('p:bob', _f(slice(1, c))), isTrue);
    final r = (await rows('m-1')).single;
    expect(r['direction'], 'out');
    expect(File(r['media_path'] as String).readAsBytesSync(), bytes);
    expect(await s.query('media_chunks'), isEmpty);
    expect(await copy('p:bob', _f(slice(1, c))), isFalse);
  }, skip: skip);

  test('never a hidden chat\'s, nor one with screenshots blocked', () async {
    expect(await copy('p:hid', _f({'u': 'u-h', 'm': 'hidden'})), isFalse);
    expect(await copy('p:carol', _f({'u': 'u-c', 'm': 'shots'})), isFalse);
    expect(await rows('u-h'), isEmpty);
    expect(await rows('u-c'), isEmpty);
  }, skip: skip);

  test('my word on a message lands only on mine', () async {
    await s.insert('messages', {
      'peer_id': 'bob',
      'direction': 'in',
      'plaintext': 'his',
      'sent_at': 1,
      'msg_uid': 'u-his',
    });
    await copy('p:bob', _f({'u': 'u-mine', 'm': 'mine', 'w': 2}));
    await copy(
      'p:bob',
      _f({
        'ed': {'u': 'u-his', 'm': 'changed'},
        'w': 3,
      }),
    );
    await copy(
      'p:bob',
      _f({
        'ed': {'u': 'u-mine', 'm': 'mine, changed'},
        'w': 3,
      }),
    );
    // my row of another chat is not this chat's to edit
    await copy('p:old-friend', _f({'u': 'u-there', 'm': 'there', 'w': 2}));
    await copy(
      'p:bob',
      _f({
        'ed': {'u': 'u-there', 'm': 'moved'},
        'w': 3,
      }),
    );
    expect((await rows('u-there')).single['plaintext'], 'there');
    await copy('p:bob', _f({'un': 'u-his'}));
    expect((await rows('u-his')).single['plaintext'], 'his');
    expect((await rows('u-mine')).single['plaintext'], 'mine, changed');
    await copy('p:bob', _f({'un': 'u-mine'}));
    expect(await rows('u-mine'), isEmpty);
    // taken back here: a late copy of it never comes back
    await copy('p:bob', _f({'u': 'u-mine', 'm': 'mine', 'w': 2}));
    expect(await rows('u-mine'), isEmpty);
  }, skip: skip);

  test('read state, deletes and clears converge; a late copy of a deleted '
      'message stays out; a clear keeps what came after it', () async {
    await s.update('contacts', {'unread': 3}, where: "halo_id = 'bob'");
    expect(await op('read', 'p:bob', {'t': 9}), isTrue);
    expect(
      (await s.query('contacts', where: "halo_id = 'bob'")).single['unread'],
      0,
    );
    await copy('p:bob', _f({'u': 'u-d', 'm': 'to delete', 'w': 2}));
    expect(
      await op('del', 'p:bob', {
        'u': ['u-d'],
      }),
      isTrue,
    );
    expect(await rows('u-d'), isEmpty);
    await copy('p:bob', _f({'u': 'u-d', 'm': 'to delete', 'w': 2}));
    expect(await rows('u-d'), isEmpty);
    // a delete naming a message of another chat takes nothing
    await copy('p:old-friend', _f({'u': 'u-o', 'm': 'other', 'w': 2}));
    expect(
      await op('del', 'p:bob', {
        'u': ['u-o'],
      }),
      isFalse,
    );
    expect(await rows('u-o'), hasLength(1));
    await s.insert('messages', {
      'peer_id': 'bob',
      'direction': 'in',
      'plaintext': 'old',
      'sent_at': 100,
      'msg_uid': 'u-old',
    });
    await s.insert('messages', {
      'peer_id': 'bob',
      'direction': 'in',
      'plaintext': 'new',
      'sent_at': 300,
      'msg_uid': 'u-new',
    });
    expect(await op('clear', 'p:bob', {'t': 200}), isTrue);
    expect(await rows('u-old'), isEmpty);
    expect(await rows('u-new'), hasLength(1));
  }, skip: skip);

  test('a linked device forgets a chat gone on my phone, and what comes for it '
      'after files nothing (P1)', () async {
    linkedRoleForTest = true;
    await copy('p:bob', _f({'u': 'u-1', 'm': 'before', 'w': 1}));
    final ikey =
        (await s.query('contacts', where: "halo_id = 'bob'")).single['ikey']
            as String;
    expect(await op('gone', 'p:bob', {}), isTrue);
    expect(await rows('u-1'), isEmpty);
    expect(
      (await s.query('contacts', where: "halo_id = 'bob'")).single['accepted'],
      isNot(1),
    );
    // his devices' copies find no contact here
    expect(await devContactByKeyForTest(0, ikey), isNull);
    // nor does my phone's forward or copy of his chat
    expect(
      await ownApplyForTest.forward(
        0,
        'bob',
        _f({'u': 'u-2', 'm': 'after'}),
        5,
      ),
      isFalse,
    );
    expect(await copy('p:bob', _f({'u': 'u-3', 'm': 'after'})), isFalse);
    expect(await rows('u-2'), isEmpty);
    expect(await rows('u-3'), isEmpty);
  }, skip: skip);

  test('a linked device takes its phone\'s rows: a contact new here, a group '
      'with its members, a group gone', () async {
    linkedRoleForTest = true;
    expect(
      await op('contact', 'p:dan', {
        'r': {
          'nickname': 'Dan',
          'accepted': 1,
          'ikey': '05${'ab' * 32}',
          'caps': 'dv',
        },
      }),
      isTrue,
    );
    final dan = (await s.query('contacts', where: "halo_id = 'dan'")).single;
    expect((dan['nickname'], dan['accepted']), ('Dan', 1));
    expect(
      await op('group', 'g:g2', {
        'r': {'name': 'Climbing', 'created_at': 7},
        'm': ['me', 'bob', 'eve'],
        'p': [
          {'h': 'eve', 'o': 'o-eve', 'x': 'x-eve'},
        ],
      }),
      isTrue,
    );
    expect(
      (await s.query('groups', where: "group_id = 'g2'")).single['name'],
      'Climbing',
    );
    final members = await s.query('group_members', where: "group_id = 'g2'");
    expect({for (final r in members) r['halo_id']}, {'me', 'bob', 'eve'});
    expect(await s.query('contacts', where: "halo_id = 'eve'"), hasLength(1));
    expect(await op('ungroup', 'g:g2', {}), isTrue);
    expect(await s.query('groups', where: "group_id = 'g2'"), isEmpty);
    // a phone never takes a group from a device
    linkedRoleForTest = false;
    expect(
      await op('group', 'g:g3', {
        'r': {'name': 'x'},
        'm': ['me'],
      }),
      isFalse,
    );
  }, skip: skip);

  test('the phone tells my devices what moved: nothing on the first pass, then '
      'a rename, a chat gone; never a hidden chat\'s', () async {
    await ownPassForTest();
    expect(told.ops, isEmpty);
    await s.update('contacts', {'nickname': 'Bobby'}, where: "halo_id = 'bob'");
    await ownPassForTest();
    expect(told.ops.map((o) => (o.$1, o.$2)), [('contact', 'p:bob')]);
    expect((told.ops.single.$3['r'] as Map)['nickname'], 'Bobby');
    // the same again tells nothing
    await ownPassForTest();
    expect(told.ops, hasLength(1));
    // a chat that leaves the everyday side goes as gone
    await s.update('contacts', {'accepted': 0}, where: "halo_id = 'bob'");
    await ownPassForTest();
    expect(told.ops.last.$1, 'gone');
    expect(told.ops.last.$2, 'p:bob');
    // and nothing ever names the hidden chat
    expect(told.ops.where((o) => o.$2 == 'p:hid'), isEmpty);
  }, skip: skip);

  test('a request\'s counts moving tell my devices nothing', () async {
    await ownPassForTest();
    expect(told.ops, isEmpty);
    await s.update('contacts', {
      'req_sent': 2,
      'req_recv': 1,
    }, where: "halo_id = 'bob'");
    await ownPassForTest();
    await s.update('contacts', {'req_sent': 0}, where: "halo_id = 'bob'");
    await ownPassForTest();
    expect(told.ops, isEmpty);
  }, skip: skip);

  test('my badge rides my profile to my devices: at once to a device just '
      'linked, and when it moves', () async {
    await saveSupporterTier(SupporterTier.patron);
    await saveShareBadge(true);
    await ownPassForTest();
    expect(told.ops, isEmpty);
    await ownTellMeForTest();
    expect(told.ops.single.$1, 'profile');
    expect(told.ops.single.$2, isNull);
    expect(told.ops.single.$3['h'], 'me');
    expect(told.ops.single.$3['bg'], {'t': 'patron', 's': false, 'c': true});
    // told once: the next pass has nothing new
    await ownPassForTest();
    expect(told.ops, hasLength(1));
    // a choice that moves goes at the next pass, and so does a tier
    await saveShowBadgeSelf(true);
    await ownPassForTest();
    expect(told.ops.last.$3['bg'], {'t': 'patron', 's': true, 'c': true});
    await saveSupporterTier(SupporterTier.guardian);
    await ownPassForTest();
    expect(told.ops.last.$3['bg'], {'t': 'guardian', 's': true, 'c': true});
    expect(told.ops, hasLength(3));
  }, skip: skip);

  test('a badge or a choice that moves on the everyday side asks for a pass; '
      'the decoy\'s or the vault\'s never', () async {
    var moved = 0;
    supporterMoved = () => moved++;
    addTearDown(() => supporterMoved = null);
    await saveSupporterTier(SupporterTier.patron);
    await saveShowBadgeSelf(true);
    await saveShareBadge(true);
    expect(moved, 3);
    for (final c in [HaloContainer.decoy, HaloContainer.vault]) {
      await saveSupporterTier(SupporterTier.guardian, c);
      await saveShowBadgeSelf(false, c);
      await saveShareBadge(false, c);
    }
    expect(moved, 3);
  }, skip: skip);

  test('a linked device wears and shares my badge as my phone does, so what '
      'it sends carries it and clears it at no contact', () async {
    linkedRoleForTest = true;
    expect(await app.sharedBadge(), isNull);
    expect(
      await op('profile', null, {
        'h': 'my-phone',
        'bg': {'t': 'patron', 's': true, 'c': true},
      }),
      isTrue,
    );
    expect(await loadSupporterTier(), SupporterTier.patron);
    expect(await loadShowBadgeSelf(), isTrue);
    expect(await app.sharedBadge(), 'patron');
    // the phone stops sharing it, or holds a tier this build does not know
    await op('profile', null, {
      'h': 'my-phone',
      'bg': {'t': 'patron', 's': true, 'c': false},
    });
    expect(await app.sharedBadge(), isNull);
    await op('profile', null, {
      'h': 'my-phone',
      'bg': {'t': 'emperor', 'c': true},
    });
    expect(await loadSupporterTier(), SupporterTier.none);
    expect(await loadShowBadgeSelf(), isTrue);
    expect(await app.sharedBadge(), isNull);
    // a profile op on the phone moves nothing
    linkedRoleForTest = false;
    await op('profile', null, {
      'h': 'x',
      'bg': {'t': 'guardian', 'c': true},
    });
    expect(await loadSupporterTier(), SupporterTier.none);
  }, skip: skip);

  test('a linked device shows its phone\'s name as its own, never the one '
      'its container made before the link', () async {
    linkedRoleForTest = true;
    await op('profile', null, {'h': 'my-phone'});
    expect(ownShownId, 'my-phone');
    linkedRoleForTest = false;
    expect(ownShownId, appState.sessionId);
  }, skip: skip);

  test(
    'my phone tells a device my profile again at its first word, once',
    () async {
      await ownApplyForTest.heard(0, 2, 'k2', 1000);
      expect(told.ops.map((o) => o.$1), ['profile']);
      expect(told.ops.single.$3['h'], 'me');
      await ownApplyForTest.heard(0, 2, 'k2', 2000);
      expect(told.ops, hasLength(1));
      // a new key on the id is a new device
      await ownApplyForTest.heard(0, 2, 'k3', 3000);
      expect(told.ops, hasLength(2));
    },
    skip: skip,
  );

  test('a device that says it asks for adds hears my profile once more, '
      'and it says my phone adds', () async {
    await ownApplyForTest.heard(0, 2, 'k2', 1000);
    expect(told.ops, hasLength(1));
    // its word after its update: it asks its phone to add people
    await s.insert('signal_meta', {'k': ownAsksDevMeta(0, 2, 'k2'), 'v': '1'});
    await ownApplyForTest.heard(0, 2, 'k2', 2000);
    expect(told.ops.map((o) => o.$1), ['profile', 'profile']);
    expect(told.ops.last.$3, containsPair('aq', true));
    // once: its later words tell nothing again
    await ownApplyForTest.heard(0, 2, 'k2', 3000);
    expect(told.ops, hasLength(2));
    // another device that never said so is told nothing more
    await ownApplyForTest.heard(0, 3, 'k9', 4000);
    await ownApplyForTest.heard(0, 3, 'k9', 5000);
    expect(told.ops, hasLength(3));
    // one that says so at its first word is told once, not twice
    await s.insert('signal_meta', {'k': ownAsksDevMeta(0, 4, 'k4'), 'v': '1'});
    await ownApplyForTest.heard(0, 4, 'k4', 6000);
    await ownApplyForTest.heard(0, 4, 'k4', 7000);
    expect(told.ops, hasLength(4));
  }, skip: skip);

  test(
    'a profile not told at a first word, the decoy open, goes at the next',
    () async {
      final decoy = _Rows(s, HaloContainer.decoy);
      useDatabasesForTest(db, Session(decoy));
      await ownApplyForTest.heard(0, 2, 'k2', 1000);
      expect(told.ops, isEmpty);
      useDatabasesForTest(db, Session(db));
      await ownApplyForTest.heard(0, 2, 'k2', 2000);
      expect(told.ops.map((o) => o.$1), ['profile']);
      await ownApplyForTest.heard(0, 2, 'k2', 3000);
      expect(told.ops, hasLength(1));
    },
    skip: skip,
  );

  test('a linked computer says its chats are still coming until its copy '
      'began and while its phone is quiet a day', () async {
    final t = DateTime(2026, 11, 8, 22);
    expect(await linkedChatsComing(now: () => t), isFalse);
    linkedRoleForTest = true;
    historyCopyShown.value = null;
    expect(await linkedChatsComing(now: () => t), isTrue);
    // a copy under way has its own card
    historyCopyShown.value = const HistoryCopyStage(HistoryCopyStep.copying);
    expect(await linkedChatsComing(now: () => t), isFalse);
    historyCopyShown.value = const HistoryCopyStage(HistoryCopyStep.whole);
    await ownPhoneHeard(s, t.millisecondsSinceEpoch);
    expect(await linkedChatsComing(now: () => t), isFalse);
    expect(
      await linkedChatsComing(now: () => t.add(const Duration(days: 2))),
      isTrue,
    );
    historyCopyShown.value = null;
  }, skip: skip);

  test('nothing is told while the decoy is open', () async {
    final decoy = _Rows(s, HaloContainer.decoy);
    useDatabasesForTest(db, Session(decoy));
    await ownPassForTest();
    await s.update('contacts', {'nickname': 'B'}, where: "halo_id = 'bob'");
    await ownPassForTest();
    expect(told.ops, isEmpty);
    final noted = <String>[];
    ownNoted = (kind, chat, a) => noted.add(kind);
    await Session(decoy).clearUnread('bob');
    expect(noted, isEmpty);
    // the everyday side's own session tells it
    await Session(db).clearUnread('bob');
    expect(noted, ['read']);
  }, skip: skip);

  test(
    'what a contact on an older Kryfo, or one my list has not reached, '
    'sends goes on to my devices; a chat with screenshots blocked does not',
    () async {
      phonePqForTest = (_) async => true;
      // bob reads lists, on a pq session, and holds mine: he reaches my desk
      await comes(
        'bob',
        _f({
          'u': 'u-b0',
          'm': 'he reaches it',
          'cp': ['dv', 'pq', 'ty'],
        }),
      );
      expect(told.forwards, isEmpty);
      await comes('old-friend', _f({'u': 'u-o', 'm': 'from 0.5'}));
      expect(told.forwards.map((x) => x.$1), ['old-friend']);
      expect(jsonDecode(told.forwards.single.$2.substring(7))['m'], 'from 0.5');
      // bob reads lists, and mine naming the desk is still on its way
      final ikey = (await s.query(
        'contacts',
        where: "halo_id = 'bob'",
      )).single['ikey'];
      await s.insert('dev_pushes', {
        'ident': 0,
        'peer': ikey,
        'version': 9,
        'kind': 'add',
        'due_at': 0,
      });
      await comes(
        'bob',
        _f({
          'u': 'u-b',
          'm': 'from bob',
          'cp': ['dv', 'pq', 'ty'],
        }),
      );
      expect(told.forwards.map((x) => x.$1), ['old-friend', 'bob']);
      await comes('carol', _f({'u': 'u-c', 'm': 'shots on'}));
      expect(told.forwards, hasLength(2));
    },
    skip: skip,
  );

  test('a clear for both this phone left out never goes on to my devices; '
      'one it took does', () async {
    final w = DateTime.now().millisecondsSinceEpoch - 60000;
    await s.update('contacts', {
      'key_changed': 1,
    }, where: "halo_id = 'old-friend'");
    await comes(
      'old-friend',
      _f({
        'm': '',
        'w': w,
        'cl': {'i': 'cl-1'},
      }),
    );
    expect(told.forwards, isEmpty);
    await s.update('contacts', {
      'key_changed': 0,
    }, where: "halo_id = 'old-friend'");
    await comes(
      'old-friend',
      _f({
        'm': '',
        'w': w,
        'cl': {'i': 'cl-2'},
      }),
    );
    expect(told.forwards.map((x) => x.$1), ['old-friend']);
    expect(told.forwards.single.$2, contains('cl-2'));
  }, skip: skip);

  test('a clear from a block that ended never goes on to my devices', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await s.insert('block_spans', {
      'peer_id': 'old-friend',
      'from_at': now - 3 * 3600000,
      'to_at': now - 60000,
    });
    await comes(
      'old-friend',
      _f({
        'm': '',
        'w': now - 2 * 3600000,
        'cl': {'i': 'cl-held'},
      }),
    );
    expect(told.forwards, isEmpty);
  }, skip: skip);

  test('nothing of a device copy leaves while the decoy is open', () async {
    final decoy = _Rows(s, HaloContainer.decoy);
    useDatabasesForTest(db, Session(decoy));
    // the engine stand-in throws on any call: none is made
    expect(await engineDeviceWireForTest.send(0, 'x/5/1.00', 'c'), 'held');
    expect(
      await engineDeviceWireForTest.sendOpener(0, 'x/5/1.00', 'c'),
      'held',
    );
  }, skip: skip);

  group('a frame a contact\'s linked computer sent my phone alone', () {
    Future<void> fromTheirDevice(String uid, String m, {List<int>? dm}) async {
      final recv = _Recv();
      deviceReceiveForTest(recv);
      try {
        recv.copies['c-$uid'] = (
          peer: 'bob',
          frame: _f({'u': uid, 'm': m, 'w': 1, 'dm': ?dm}),
        );
        await app.receiveRelay([(peer: '$_x/2/1', cipher: 'c-$uid')]);
        await Future<void>.delayed(const Duration(milliseconds: 100));
      } finally {
        deviceReceiveForTest(null);
      }
    }

    Future<Object?> bobKey() async =>
        (await s.query('contacts', where: "halo_id = 'bob'")).single['ikey'];

    test('goes on to my devices while my list is still on its way to them, '
        'as one from their phone does', () async {
      phonePqForTest = (_) async => true;
      await s.insert('dev_pushes', {
        'ident': 0,
        'peer': await bobKey(),
        'version': 9,
        'kind': 'add',
        'due_at': 0,
      });
      await fromTheirDevice('u-bd1', 'from his desk');
      expect((await rows('u-bd1')).single['plaintext'], 'from his desk');
      expect(told.forwards.map((x) => x.$1), ['bob']);
      expect(
        jsonDecode(told.forwards.single.$2.substring(7))['m'],
        'from his desk',
      );
    }, skip: skip);

    test('goes on while a device of theirs has not taken my list, though '
        'their phone has', () async {
      phonePqForTest = (_) async => true;
      await s.insert('dev_out', {
        'uid': 'dl:9',
        'ident': 0,
        'peer': await bobKey(),
        'device': 2,
        'at': 1,
      });
      await fromTheirDevice('u-bd2', 'list not with my desk');
      expect(told.forwards.map((x) => x.$1), ['bob']);
    }, skip: skip);

    test('a receipt alone from their computer stays on the phone; a reaction '
        'goes on', () async {
      phonePqForTest = (_) async => true;
      final recv = _Recv();
      deviceReceiveForTest(recv);
      try {
        recv.copies['c-dr'] = (peer: 'bob', frame: _f({'dr': 'u-mine'}));
        recv.copies['c-r'] = (
          peer: 'bob',
          frame: _f({
            'r': {'u': 'u-mine', 'e': 'x'},
            'w': 2,
          }),
        );
        await app.receiveRelay([(peer: '$_x/2/1', cipher: 'c-dr')]);
        await Future<void>.delayed(const Duration(milliseconds: 100));
        expect(told.forwards, isEmpty);
        await app.receiveRelay([(peer: '$_x/2/1', cipher: 'c-r')]);
        await Future<void>.delayed(const Duration(milliseconds: 100));
        expect(told.forwards, hasLength(1));
      } finally {
        deviceReceiveForTest(null);
      }
    }, skip: skip);

    test(
      'what a sender names as reached still goes on while my list naming '
      'a new device is on its way to them: an id may be one they knew',
      () async {
        phonePqForTest = (_) async => true;
        await s.insert('dev_pushes', {
          'ident': 0,
          'peer': await bobKey(),
          'version': 9,
          'kind': 'add',
          'due_at': 0,
        });
        await comes(
          'bob',
          _f({
            'u': 'u-dm9',
            'm': 'to an old key under my id',
            'cp': ['dv', 'pq', 'ty'],
            'dm': [4],
          }),
        );
        expect(told.forwards.map((x) => x.$1), ['bob']);
      },
      skip: skip,
    );

    test('a sender that names the devices of mine it reached decides: what '
        'it left out goes on, what it reached does not', () async {
      phonePqForTest = (_) async => true;
      // their phone reached my phone alone (a silent desk, a stale list)
      await comes(
        'bob',
        _f({
          'u': 'u-dm1',
          'm': 'my desk left out',
          'cp': ['dv', 'pq', 'ty'],
          'dm': <int>[],
        }),
      );
      expect(told.forwards.map((x) => x.$1), ['bob']);
      expect(
        (jsonDecode(told.forwards.single.$2.substring(7)) as Map).containsKey(
          'dm',
        ),
        isFalse,
      );
      expect((await rows('u-dm1')), hasLength(1));
      told.forwards.clear();
      await comes(
        'bob',
        _f({
          'u': 'u-dm2',
          'm': 'my desk reached',
          'cp': ['dv', 'pq', 'ty'],
          'dm': [4],
        }),
      );
      expect(told.forwards, isEmpty);
      // their computer's, the same
      await fromTheirDevice('u-dm3', 'reached', dm: [4]);
      expect(told.forwards, isEmpty);
      await fromTheirDevice('u-dm4', 'left out', dm: [7]);
      expect(told.forwards.map((x) => x.$1), ['bob']);
    }, skip: skip);

    test('goes on though their phone holds my list and no copy of it is '
        'owed: their computer may still not reach mine', () async {
      phonePqForTest = (_) async => true;
      // a contact's message copy is no list
      await s.insert('dev_out', {
        'uid': 'u-other',
        'ident': 0,
        'peer': await bobKey(),
        'device': 2,
        'at': 1,
      });
      await fromTheirDevice('u-bd3', 'he may not reach it');
      expect((await rows('u-bd3')), hasLength(1));
      expect(told.forwards.map((x) => x.$1), ['bob']);
      // what their phone sends, guessed to reach my devices, still does not
      told.forwards.clear();
      await comes(
        'bob',
        _f({
          'u': 'u-bp3',
          'm': 'from his phone',
          'cp': ['dv', 'pq', 'ty'],
        }),
      );
      expect(told.forwards, isEmpty);
    }, skip: skip);
  });

  group('what I send from my phone reaches my devices when no burst went', () {
    late _Burst send;
    setUp(() {
      if (skip != null) return;
      send = _Burst();
      deviceSendForTest(send);
    });
    tearDown(() {
      if (skip != null) return;
      deviceSendForTest(null);
    });

    Future<String> seal(
      String peer,
      String f, {
      Future<String> Function(String, int?)? classic,
    }) => phoneSealForTest(
      0,
      _NoSession(),
      peer,
      f,
      classic ?? (fr, n) async => 'classic',
    );

    test(
      'a seal no burst went with tells a contact who reads device lists '
      'it reached none of their devices; nobody else, nothing but a message',
      () async {
        final sealed = <String>[];
        Future<String> classic(String fr, int? n) async {
          sealed.add(fr);
          return 'classic';
        }

        Object? dmOf(int i) =>
            (jsonDecode(sealed[i].substring(7)) as Map)['dm'];
        bool hasDm(int i) =>
            (jsonDecode(sealed[i].substring(7)) as Map).containsKey('dm');

        // their devices all silent, or not held: no burst
        await seal(
          'bob',
          _f({'u': 'u-n1', 'm': 'a', 'w': 1}),
          classic: classic,
        );
        expect(dmOf(0), isEmpty);
        // a device step that threw before my phone's copy
        send.throws = StateError('a row that does not read');
        await seal(
          'bob',
          _f({'u': 'u-n2', 'm': 'b', 'w': 2}),
          classic: classic,
        );
        expect(dmOf(1), isEmpty);
        send.throws = null;
        // no identity key of theirs held here, though they read lists
        await s.update('contacts', {'ikey': null}, where: "halo_id = 'bob'");
        await seal(
          'bob',
          _f({'u': 'u-n3', 'm': 'c', 'w': 3}),
          classic: classic,
        );
        expect(dmOf(2), isEmpty);
        // an older Kryfo, a receipt
        await seal(
          'old-friend',
          _f({'u': 'u-n4', 'm': 'd', 'w': 4}),
          classic: classic,
        );
        expect(hasDm(3), isFalse);
        await seal('bob', _f({'dr': 'u-theirs'}), classic: classic);
        expect(hasDm(4), isFalse);
        // my own copies never carry it
        expect(told.copyFrames, isNotEmpty);
        for (final f in told.copyFrames) {
          expect(f, isNot(contains('"dm"')));
        }
      },
      skip: skip,
    );

    test('to a contact without an identity key', () async {
      await s.update('contacts', {
        'ikey': null,
      }, where: "halo_id = 'old-friend'");
      final f = _f({'u': 'u-r1', 'm': 'my reply', 'w': 1});
      expect(await seal('old-friend', f), 'classic');
      expect(told.copies.map((c) => c.$1), ['p:old-friend']);
    }, skip: skip);

    test('to a contact the burst makes nothing for, or whose device step '
        'fails before my phone\'s copy', () async {
      final f = _f({'u': 'u-r2', 'm': 'not held', 'w': 1});
      expect(await seal('bob', f), 'classic');
      send.throws = StateError('a row that does not read');
      final g = _f({'u': 'u-r3', 'm': 'failed', 'w': 2});
      expect(await seal('bob', g), 'classic');
      expect(told.copies.map((c) => c.$1), ['p:bob', 'p:bob']);
    }, skip: skip);

    test('nothing more when the burst went, for a receipt, in a chat with '
        'screenshots blocked, or when my phone\'s seal fails', () async {
      send.gives = (phone: 'burst', size: 1, copies: 2);
      expect(await seal('bob', _f({'u': 'u-r4', 'm': 'x', 'w': 1})), 'burst');
      send.gives = null;
      await seal('bob', _f({'dr': 'u-theirs'}));
      await seal('carol', _f({'u': 'u-r5', 'm': 'shots', 'w': 1}));
      Object? thrown;
      try {
        await seal(
          'bob',
          _f({'u': 'u-r6', 'm': 'held', 'w': 1}),
          classic: (fr, n) async => throw StateError('key held'),
        );
      } catch (e) {
        thrown = e;
      }
      expect(thrown, isA<StateError>());
      expect(told.copies, isEmpty);
    }, skip: skip);
  });

  test(
    'a linked computer takes a reaction, an edit and a take-back once, '
    'and counts one unread, from its own copy and my phone\'s pass-on',
    () async {
      linkedRoleForTest = true;
      final recv = _Recv();
      deviceReceiveForTest(recv);
      var k = 0;
      Future<void> direct(String f) async {
        final c = 'dd-${k++}';
        recv.copies[c] = (peer: 'bob', frame: f);
        await app.receiveRelay([(peer: '$_x/1/4', cipher: c)]);
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }

      Future<void> passed(String f) async {
        await ownApplyForTest.forward(0, 'bob', f, 5);
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }

      Future<Object?> unread() async => (await s.query(
        'contacts',
        columns: ['unread'],
        where: "halo_id = 'bob'",
      )).single['unread'];

      try {
        final m = _f({'u': 'u-twice', 'm': 'hello', 'w': 1});
        await direct(m);
        await passed(m);
        expect(await rows('u-twice'), hasLength(1));
        expect(await unread(), 1);
        final r = _f({
          'r': {'u': 'u-twice', 'e': 'x'},
          'w': 2,
        });
        await passed(r);
        await direct(r);
        final rs = await s.query('reactions', where: "msg_uid = 'u-twice'");
        expect(rs, hasLength(1));
        final e = _f({
          'ed': {'u': 'u-twice', 'm': 'hello again'},
          'w': 3,
        });
        await direct(e);
        await passed(e);
        expect((await rows('u-twice')).single['plaintext'], 'hello again');
        expect(await unread(), 1);
        final n2 = _f({'u': 'u-twice2', 'm': 'second', 'w': 4});
        await passed(n2);
        await direct(n2);
        expect(await unread(), 2);
        final un = _f({'un': 'u-twice2', 'w': 5});
        await direct(un);
        await passed(un);
        // the take-back stays a take-back: a late copy does not bring it back
        await direct(n2);
        final left = await rows('u-twice2');
        expect(left.where((x) => x['plaintext'] == 'second'), isEmpty);
      } finally {
        deviceReceiveForTest(null);
      }
    },
    skip: skip,
  );

  test('a linked computer files a contact\'s message once, whether its own '
      'copy or my phone\'s pass-on comes first', () async {
    linkedRoleForTest = true;
    final recv = _Recv();
    deviceReceiveForTest(recv);
    try {
      final a = _f({'u': 'u-dup1', 'm': 'direct first', 'w': 1});
      recv.copies['d-a'] = (peer: 'bob', frame: a);
      await app.receiveRelay([(peer: '$_x/1/4', cipher: 'd-a')]);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await ownApplyForTest.forward(0, 'bob', a, 5);
      expect(await rows('u-dup1'), hasLength(1));
      final b = _f({'u': 'u-dup2', 'm': 'pass-on first', 'w': 2});
      await ownApplyForTest.forward(0, 'bob', b, 5);
      recv.copies['d-b'] = (peer: 'bob', frame: b);
      await app.receiveRelay([(peer: '$_x/1/4', cipher: 'd-b')]);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(await rows('u-dup2'), hasLength(1));
    } finally {
      deviceReceiveForTest(null);
    }
  }, skip: skip);

  test('a linked device takes no contact device\'s copy of a chat with '
      'screenshots blocked', () async {
    linkedRoleForTest = true;
    final recv = _Recv();
    deviceReceiveForTest(recv);
    try {
      recv.copies['d1'] = (
        peer: 'carol',
        frame: _f({'u': 'u-cs', 'm': 'blocked shots', 'w': 1}),
      );
      recv.copies['d2'] = (
        peer: 'bob',
        frame: _f({'u': 'u-bs', 'm': 'fine', 'w': 1}),
      );
      await app.receiveRelay([
        (peer: '$_x/5/4', cipher: 'd1'),
        (peer: '$_x/5/4', cipher: 'd2'),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(await rows('u-cs'), isEmpty);
      expect(await rows('u-bs'), hasLength(1));
    } finally {
      deviceReceiveForTest(null);
    }
  }, skip: skip);

  test('a device of mine my list names comes with its notice, once', () async {
    final k = '05${'cd' * 32}';
    await ownAddedForTest(0, [(id: 6, key: k, reg: 3)]);
    await ownAddedForTest(0, [(id: 6, key: k, reg: 3)]);
    final rows = await s.query('own_devices');
    expect(rows, hasLength(1));
    expect(rows.single['notice'], 1);
    final keys = await s.query('own_device_keys');
    expect((keys.single['dev_id'], keys.single['key']), (6, k));
  }, skip: skip);

  test('M1 a group frame my desk names members for goes on only as a '
      'message: never a profile photo, a pq restart or an introduction, '
      'and nothing but what a message says', () async {
    Future<List<String>> sent(Map<String, Object?> j) async {
      io.sent.clear();
      await copy('g:g1', _f(j), n: ['old-friend']);
      return [
        for (final (_, c) in io.sent)
          if (c.contains('from the desk')) c,
      ];
    }

    for (final bad in <Map<String, Object?>>[
      {'pp': 'slice', 'u': 'u-pp'},
      {'rq': 'kdb1', 'u': 'u-rq'},
      {
        'in': {'h': 'x', 'o': 'o', 'x': 'x'},
        'u': 'u-in',
      },
      {'nd': {}, 'u': 'u-nd'},
      {'dl': 'x', 'u': 'u-dl'},
      {
        'u': 'u-ss',
        'ss': {'o': 1},
      },
    ]) {
      expect(
        await sent({'m': 'from the desk', 'g': 'g1', ...bad}),
        isEmpty,
        reason: '$bad',
      );
    }
    final ok = await sent({
      'u': 'u-ok',
      'm': 'from the desk',
      'g': 'g1',
      'bg': 'badge',
      'rs': ['bob'],
      'gs': {'o': 1},
      'fs': 'ab',
    });
    expect(ok, hasLength(1));
    for (final k in ['"bg"', '"rs"', '"gs"', '"fs"']) {
      expect(ok.single, isNot(contains(k)), reason: k);
    }
  }, skip: skip);

  test('M2 a hide tells my devices gone at once, and no pass runs while '
      'the chats move', () async {
    await ownPassForTest();
    expect(told.ops, isEmpty);
    await ownAroundHideForTest(['bob'], () async {
      // what the move drops of him (vault_life _ownRows)
      await s.delete('own_told', where: "chat = 'p:bob'");
      await s.update('contacts', {'accepted': 0}, where: "halo_id = 'bob'");
      await s.update('contacts', {
        'nickname': 'B',
      }, where: "halo_id = 'old-friend'");
      await ownPassForTest();
      expect(told.ops, isEmpty);
      expect(await s.query('own_told', where: "chat = 'p:bob'"), isEmpty);
    });
    expect(told.ops.map((o) => (o.$1, o.$2)), [('gone', 'p:bob')]);
    // and the passes run again after it
    await ownPassForTest();
    expect(
      told.ops.map((o) => (o.$1, o.$2)),
      contains(('contact', 'p:old-friend')),
    );
    expect(told.ops.where((o) => o.$2 == 'p:bob'), hasLength(1));
  }, skip: skip);

  test('M3 what a 0.5.x contact sends while the decoy is open waits on the '
      'everyday side, and goes on to my devices once it closes, stamped '
      'then', () async {
    phonePqForTest = (_) async => true;
    final decoy = _Rows(s, HaloContainer.decoy);
    useDatabasesForTest(db, Session(decoy));
    await comes('old-friend', _f({'u': 'u-od', 'm': 'during the decoy'}));
    expect(told.forwards, isEmpty);
    expect(await s.query('own_held'), hasLength(1));
    // nothing of it leaves while the decoy is open
    await ownHeldGoForTest();
    expect(told.forwards, isEmpty);
    useDatabasesForTest(db, Session(db));
    final before = DateTime.now().millisecondsSinceEpoch;
    await ownHeldGoForTest();
    expect(told.forwards.map((x) => x.$1), ['old-friend']);
    expect(
      jsonDecode(told.forwards.single.$2.substring(7))['m'],
      'during the decoy',
    );
    expect(told.came.single, greaterThanOrEqualTo(before));
    expect(await s.query('own_held'), isEmpty);
    // one of a chat gone since takes nothing
    useDatabasesForTest(db, Session(decoy));
    await comes('old-friend', _f({'u': 'u-od2', 'm': 'again'}));
    expect(await s.query('own_held'), hasLength(1));
    await s.update('contacts', {
      'accepted': 0,
    }, where: "halo_id = 'old-friend'");
    useDatabasesForTest(db, Session(db));
    await ownHeldGoForTest();
    expect(told.forwards, hasLength(1));
    expect(await s.query('own_held'), isEmpty);
  }, skip: skip);

  test('M4 L3 a chat gone on my phone leaves the shade of a linked device, '
      'and the device keeps no more of the person than the phone does after '
      'a hide', () async {
    linkedRoleForTest = true;
    await s.insert('notif_tags', {'chat': 'bob', 'tag': 't-bob'});
    await s.insert('gone_in', {'msg_uid': 'x', 'peer_id': 'bob', 'at': 1});
    await s.insert('frame_order', {
      'msg_uid': 'os:p:bob',
      'sender': 'own:0/1/k',
      'kind': 'st',
      'w': 1,
    });
    expect(await op('gone', 'p:bob', {}), isTrue);
    expect(io.unrang, contains('bob'));
    expect(io.unrangTags, contains('t-bob'));
    // a group still names him: a key-only row
    final b = (await s.query('contacts', where: "halo_id = 'bob'")).single;
    expect((b['accepted'], b['nickname'], b['note']), (0, null, null));
    expect(b['ikey'], isNotNull);
    expect(await s.query('gone_in', where: "peer_id = 'bob'"), isEmpty);
    expect(
      await s.query('frame_order', where: "msg_uid = 'os:p:bob'"),
      isEmpty,
    );
    // one nothing names goes
    await s.update('contacts', {'shots_on': 0}, where: "halo_id = 'carol'");
    expect(await op('gone', 'p:carol', {}), isTrue);
    expect(await s.query('contacts', where: "halo_id = 'carol'"), isEmpty);
    // a group gone leaves the shade too
    await op('group', 'g:g2', {
      'r': {'name': 'Climbing', 'created_at': 7},
      'm': ['me', 'bob'],
    });
    expect(await op('ungroup', 'g:g2', {}), isTrue);
    expect(io.unrang, contains('group:g2'));
  }, skip: skip);

  test('M5 a linked device\'s seal that went counts as sent; one that cannot '
      'reach them says so', () {
    expect(deviceSealOutcome(const DeviceSent()), 'ok');
    expect(deviceSealOutcome(const DeviceCannotReach('bob')), kNotFromDevice);
    expect(deviceSealOutcome(StateError('x')), isNull);
    // copies that wait for a relay: waiting, not sent; handed: the phone's
    expect(deviceSealOutcome(const DeviceQueued()), 'parked');
    expect(deviceSealOutcome(const DeviceHanded()), 'parked');
    // a file's slice or a group control counts a queued copy as gone
    expect(const DeviceQueued(), isA<DeviceSent>());
  });

  test('a relay that takes a linked device\'s copy marks my message sent '
      'and starts its clock; a row held back, one of theirs or one sent '
      'stays as it is', () async {
    linkedRoleForTest = true;
    Future<void> row(String uid, String dir, int sent, {int? burn}) =>
        s.insert('messages', {
          'peer_id': 'bob',
          'direction': dir,
          'plaintext': uid,
          'sent_at': 1,
          'msg_uid': uid,
          'sent': sent,
          'burn_secs': ?burn,
        });
    Future<Map<String, Object?>> read(String uid) async => (await s.query(
      'messages',
      where: 'msg_uid = ?',
      whereArgs: [uid],
    )).single;
    await row('u-going', 'out', 0, burn: 3600);
    await row('u-held', 'out', -1);
    await row('u-theirs', 'in', 0);
    final rev = appState.chatRevOf('bob');
    await deviceRelayedForTest('u-going');
    expect((await read('u-going'))['sent'], 1);
    expect((await read('u-going'))['burn_at'], isNotNull);
    expect(appState.chatRevOf('bob'), rev + 1);
    await deviceRelayedForTest('u-going');
    expect(appState.chatRevOf('bob'), rev + 1);
    await deviceRelayedForTest('u-held');
    expect((await read('u-held'))['sent'], -1);
    await deviceRelayedForTest('u-theirs');
    expect((await read('u-theirs'))['sent'], 0);
    // on the phone it is the phone's own send that says so
    linkedRoleForTest = false;
    await row('u-phone', 'out', 0);
    await deviceRelayedForTest('u-phone');
    expect((await read('u-phone'))['sent'], 0);
  }, skip: skip);

  test('a block made on a linked device stays its own until my phone\'s '
      'block moves; one my phone makes or lifts is taken', () async {
    linkedRoleForTest = true;
    await person('dan');
    Future<int?> blocked(String id) async =>
        (await s.query(
              'contacts',
              where: 'halo_id = ?',
              whereArgs: [id],
            )).single['blocked']
            as int?;
    Future<List<Map<String, Object?>>> meta(String id) =>
        s.query('signal_meta', where: 'k = ?', whereArgs: ['own_pb:$id']);
    Future<void> phone(String id, int b, [String? name]) async {
      expect(
        await op('contact', 'p:$id', {
          'r': {'blocked': b, 'nickname': ?name},
        }),
        isTrue,
      );
    }

    await phone('bob', 0, 'B');
    await app.block('bob');
    expect(await blocked('bob'), 1);
    // the phone's next row, its block as it was: this one stays
    await phone('bob', 0, 'Bobby');
    expect(await blocked('bob'), 1);
    final b = (await s.query('contacts', where: "halo_id = 'bob'")).single;
    expect(b['nickname'], 'Bobby');
    // the phone blocks and lifts it: taken
    await phone('bob', 1);
    expect(await blocked('bob'), 1);
    await phone('bob', 0);
    expect(await blocked('bob'), 0);
    // a block here before any row of the phone's came
    await app.block('old-friend');
    await phone('old-friend', 0, 'Old');
    expect(await blocked('old-friend'), 1);
    // and one here lifted, the phone's still on: stays lifted
    await phone('dan', 1);
    expect(await blocked('dan'), 1);
    expect(await s.query('block_spans', where: "peer_id = 'dan'"), isNotEmpty);
    await app.unblock('dan');
    await phone('dan', 1, 'H');
    expect(await blocked('dan'), 0);
    // the chat gone: nothing of it stays
    expect(await op('gone', 'p:bob', {}), isTrue);
    expect(await meta('bob'), isEmpty);
  }, skip: skip);

  test('M6 a linked device keeps a whole chat\'s delete, its clear and its '
      'block to itself; my phone takes no block from it', () async {
    linkedRoleForTest = true;
    await ownPassForTest();
    await s.update('contacts', {'blocked': 1}, where: "halo_id = 'bob'");
    await ownPassForTest();
    expect(told.ops, isEmpty);
    await s.update('contacts', {'nickname': 'Bobby'}, where: "halo_id = 'bob'");
    await ownPassForTest();
    expect(told.ops.single.$1, 'contact');
    expect((told.ops.single.$3['r'] as Map).containsKey('blocked'), isFalse);
    await s.update('contacts', {'accepted': 0}, where: "halo_id = 'bob'");
    await ownPassForTest();
    expect(told.ops.where((o) => o.$1 == 'gone'), isEmpty);
    ownNoted = ownNoteForTest;
    await Session(db).clearConversation('old-friend');
    await Session(db).clearUnread('old-friend');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(told.ops.where((o) => o.$1 == 'clear'), isEmpty);
    expect(told.ops.where((o) => o.$1 == 'read'), hasLength(1));
    // the phone
    linkedRoleForTest = false;
    expect(
      await op('contact', 'p:old-friend', {
        'r': {'blocked': 1, 'nickname': 'Old'},
      }),
      isTrue,
    );
    final o = (await s.query(
      'contacts',
      where: "halo_id = 'old-friend'",
    )).single;
    expect((o['blocked'], o['nickname']), (0, 'Old'));
  }, skip: skip);

  test(
    'L4 a chat deleted on my phone is told gone at once, as a hide is',
    () async {
      await ownPassForTest();
      await app.deleteConversation('old-friend');
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(told.ops.map((o) => (o.$1, o.$2)), [('gone', 'p:old-friend')]);
    },
    skip: skip,
  );

  test('L5 a delete here lets go of own_gone rows past their time', () async {
    await s.insert('own_gone', {'chat': 'p:bob', 'uid': 'u-very-old', 'at': 1});
    await copy('p:bob', _f({'u': 'u-dd', 'm': 'x', 'w': 2}));
    expect(
      await op('del', 'p:bob', {
        'u': ['u-dd'],
      }),
      isTrue,
    );
    final kept = {for (final r in await s.query('own_gone')) r['uid']};
    expect(kept, {'u-dd'});
  }, skip: skip);

  group('a copy that comes after its message went stays out', () {
    int now() => DateTime.now().millisecondsSinceEpoch;
    Future<Set<Object?>> gone() async => {
      for (final r in await s.query('own_gone')) '${r['chat']} ${r['uid']}',
    };
    // the phone with a desk linked: what goes here is kept too
    Future<void> deskLinked() =>
        s.insert('own_devices', {'uid': 'desk', 'linked_at': 1});

    test(
      'a delete from my phone before its copy, and only in its chat',
      () async {
        linkedRoleForTest = true;
        expect(
          await op('del', 'p:bob', {
            'u': ['u-late'],
          }),
          isFalse,
        );
        expect(
          await copy('p:bob', _f({'u': 'u-late', 'm': 'gone', 'w': 2})),
          isFalse,
        );
        expect(await rows('u-late'), isEmpty);
        // the same uid in another chat is that chat's
        expect(
          await copy('p:old-friend', _f({'u': 'u-late', 'm': 'other', 'w': 2})),
          isTrue,
        );
        // a reaction or an edit of it after the delete files nothing either
        await op('del', 'p:bob', {
          'u': ['u-e'],
        });
        await copy(
          'p:bob',
          _f({
            'ed': {'u': 'u-e', 'm': 'changed'},
            'w': 3,
          }),
        );
        await copy('p:bob', _f({'u': 'u-e', 'm': 'first', 'w': 2}));
        expect(await rows('u-e'), isEmpty);
      },
      skip: skip,
    );

    test('my phone: a delete from my desk before its copy', () async {
      expect(
        await op('del', 'p:bob', {
          'u': ['u-desk'],
        }),
        isFalse,
      );
      expect(
        await copy('p:bob', _f({'u': 'u-desk', 'm': 'gone', 'w': 2})),
        isFalse,
      );
      expect(await rows('u-desk'), isEmpty);
      // a chat hidden on the phone keeps nothing of it on the everyday side
      expect(
        await op('del', 'p:hid', {
          'u': ['u-h'],
        }),
        isFalse,
      );
      expect(await gone(), {'p:bob u-desk'});
    }, skip: skip);

    test('a take-back before its copy', () async {
      linkedRoleForTest = true;
      expect(await copy('p:bob', _f({'un': 'u-tb'})), isFalse);
      expect(
        await copy('p:bob', _f({'u': 'u-tb', 'm': 'taken', 'w': 2})),
        isFalse,
      );
      expect(await rows('u-tb'), isEmpty);
    }, skip: skip);

    test('a copy sent again after a delete, a clear or a burn here', () async {
      linkedRoleForTest = true;
      final f = _f({'u': 'u-again', 'm': 'mine', 'w': now()});
      expect(await copy('p:bob', f), isTrue);
      await db.deleteMessage('u-again');
      expect(await copy('p:bob', f), isFalse);
      expect(await rows('u-again'), isEmpty);
      // a contact's message my phone passed on, burned here, sent on again
      final b = _f({'u': 'u-burn', 'm': 'his', 'b': 30, 'w': now()});
      expect(await ownApplyForTest.forward(0, 'bob', b, now()), isTrue);
      await s.update('messages', {
        'burn_at': 1,
        'sent': 1,
      }, where: "msg_uid = 'u-burn'");
      await db.purgeExpired();
      expect(await rows('u-burn'), isEmpty);
      expect(await ownApplyForTest.forward(0, 'bob', b, now()), isFalse);
      expect(await rows('u-burn'), isEmpty);
      // the phone does the same once a device is linked, and not before
      linkedRoleForTest = false;
      final p = _f({'u': 'u-p', 'm': 'from the desk', 'w': now()});
      expect(await copy('p:bob', p), isTrue);
      await db.deleteMessage('u-p');
      expect(await gone(), isNot(contains('p:bob u-p')));
      await deskLinked();
      expect(await copy('p:bob', p), isTrue);
      await db.deleteMessage('u-p');
      expect(await copy('p:bob', p), isFalse);
    }, skip: skip);

    test('a timed copy of mine whose time ran out, or that my phone burned '
        'first', () async {
      linkedRoleForTest = true;
      final t = now();
      expect(
        await copy(
          'p:bob',
          _f({'u': 'u-t0', 'm': 'old', 'b': 5, 'w': t - 6000}),
        ),
        isFalse,
      );
      expect(await rows('u-t0'), isEmpty);
      expect(
        await copy('p:bob', _f({'u': 'u-t1', 'm': 'new', 'b': 60, 'w': t})),
        isTrue,
      );
      expect((await rows('u-t1')).single['burn_at'], t + 60000);
      // read on my phone: his message burns there, and here when it comes
      await op('lit', 'p:bob', {
        'b': {'u-l0': t - 1, 'u-l1': t + 9000},
      });
      expect(
        await ownApplyForTest.forward(
          0,
          'bob',
          _f({'u': 'u-l0', 'm': 'burned', 'b': 10, 'w': t}),
          t,
        ),
        isFalse,
      );
      expect(await rows('u-l0'), isEmpty);
      expect(
        await ownApplyForTest.forward(
          0,
          'bob',
          _f({'u': 'u-l1', 'm': 'burning', 'b': 10, 'w': t}),
          t,
        ),
        isTrue,
      );
      expect((await rows('u-l1')).single['burn_at'], t + 9000);
    }, skip: skip);

    test('a clear before the copies of what it took', () async {
      linkedRoleForTest = true;
      expect(await op('clear', 'p:bob', {'t': 1000}), isTrue);
      expect(
        await copy('p:bob', _f({'u': 'u-c0', 'm': 'before', 'w': 500})),
        isFalse,
      );
      expect(
        await copy('p:bob', _f({'u': 'u-c1', 'm': 'after', 'w': 1500})),
        isTrue,
      );
      // a contact's frame my phone took before the clear, and after it
      expect(
        await ownApplyForTest.forward(
          0,
          'bob',
          _f({'u': 'u-c2', 'm': 'x'}),
          900,
        ),
        isFalse,
      );
      expect(
        await ownApplyForTest.forward(
          0,
          'bob',
          _f({'u': 'u-c3', 'm': 'y'}),
          1100,
        ),
        isTrue,
      );
      // a clear here
      final t = now();
      await Session(db).clearConversation('bob');
      expect(
        await copy('p:bob', _f({'u': 'u-c4', 'm': 'late', 'w': t - 10})),
        isFalse,
      );
      expect(await rows('u-c4'), isEmpty);
      // one for a chat not here yet is kept for when it comes
      expect(await op('clear', 'p:dan', {'t': 1000}), isTrue);
      expect(await gone(), contains('p:dan *'));
    }, skip: skip);

    test(
      'a chat deleted, then back: what was written before stays out',
      () async {
        linkedRoleForTest = true;
        await copy('p:bob', _f({'u': 'u-g0', 'm': 'held', 'w': 1}));
        await op('del', 'p:bob', {
          'u': ['u-g1'],
        });
        expect(await op('gone', 'p:bob', {'t': 2000}), isTrue);
        // one row for the chat stands for its uids
        expect(await gone(), {'p:bob *'});
        // my phone adds him again: the group kept his key-only row
        await s.update('contacts', {'accepted': 1}, where: "halo_id = 'bob'");
        expect(
          await copy('p:bob', _f({'u': 'u-g2', 'm': 'before', 'w': 1500})),
          isFalse,
        );
        expect(
          await copy('p:bob', _f({'u': 'u-g1', 'm': 'deleted', 'w': 1800})),
          isFalse,
        );
        expect(
          await copy('p:bob', _f({'u': 'u-g3', 'm': 'after', 'w': 2500})),
          isTrue,
        );
        // a group ended on my phone
        await op('del', 'g:g1', {
          'u': ['u-gg'],
        });
        expect(await op('ungroup', 'g:g1', {'t': 3000}), isTrue);
        expect(await gone(), {'p:bob *', 'g:g1 *'});
      },
      skip: skip,
    );

    test(
      'a contact\'s frame that reaches my phone after my desk deleted it',
      () async {
        await op('del', 'p:bob', {
          'u': ['u-direct'],
        });
        await comes('bob', _f({'u': 'u-direct', 'm': 'deleted on my desk'}));
        expect(await rows('u-direct'), isEmpty);
        await comes('bob', _f({'u': 'u-other', 'm': 'still here'}));
        expect(await rows('u-other'), hasLength(1));
      },
      skip: skip,
    );

    test('the decoy keeps its own and the vault a hidden chat\'s; nothing '
        'lands on the everyday side', () async {
      await deskLinked();
      // the everyday side learns a device is linked
      await copy('p:bob', _f({'u': 'u-e0', 'm': 'x', 'w': now()}));
      await db.deleteMessage('u-e0');
      expect(await gone(), {'p:bob u-e0'});
      for (final (c, file) in [
        (HaloContainer.decoy, 'decoy.db'),
        (HaloContainer.vault, 'vault.db'),
      ]) {
        final o = SqliteMem.open(path: p.join(docs.path, file))!;
        await appSchemaOn(o);
        await deviceTables(o, (d, sql) async {
          try {
            await d.execute(sql);
          } catch (_) {}
        });
        await o.insert('messages', {
          'peer_id': 'hid',
          'direction': 'out',
          'plaintext': 'there',
          'sent_at': now(),
          'msg_uid': 'u-$file',
        });
        final side = _Rows(o, c);
        await side.deleteMessage('u-$file');
        await side.clearConversation('hid');
        final there = {
          for (final r in await o.query('own_gone')) '${r['chat']} ${r['uid']}',
        };
        expect(
          there,
          c == HaloContainer.decoy ? isEmpty : {'p:hid u-$file', 'p:hid *'},
        );
        await o.close();
      }
      expect(await gone(), {'p:bob u-e0'});
    }, skip: skip);

    test('they go with the last device and with a restore', () async {
      await deskLinked();
      await op('del', 'p:bob', {
        'u': ['u-x'],
      });
      await ownGoneDropIfAlone(s);
      expect(await gone(), isNotEmpty);
      await s.update('own_devices', {'removed_at': 5});
      await ownGoneDropIfAlone(s);
      expect(await gone(), isEmpty);
      await op('del', 'p:bob', {
        'u': ['u-y'],
      });
      await restoreCutsLinkedDevices(s);
      expect(await gone(), isEmpty);
    }, skip: skip);

    test(
      'an earlier build\'s rows by uid alone make way for rows by chat',
      () async {
        final o = SqliteMem.open(path: p.join(docs.path, 'old.db'))!;
        await o.execute(
          'CREATE TABLE own_gone (uid TEXT PRIMARY KEY, at INTEGER NOT NULL)',
        );
        await o.insert('own_gone', {'uid': 'u', 'at': 1});
        await deviceTables(o, (d, sql) async {
          try {
            await d.execute(sql);
          } catch (_) {}
        });
        final cols = {
          for (final c in await o.rawQuery("PRAGMA table_info('own_gone')"))
            c['name'],
        };
        expect(cols, {'chat', 'uid', 'at', 'upto'});
        await o.close();
      },
      skip: skip,
    );

    test('a row lasts the copy window and a relay\'s fortnight', () async {
      expect(kOwnGoneFor, const Duration(days: 22));
      final t = now();
      await ownGoneNote(s, 'p:bob', ['u-w'], now: t);
      expect(
        (await ownGoneOf(s, 'p:bob', [
          'u-w',
        ], now: t + kOwnGoneFor.inMilliseconds - 1)).gone,
        isTrue,
      );
      expect(
        (await ownGoneOf(s, 'p:bob', [
          'u-w',
        ], now: t + kOwnGoneFor.inMilliseconds + 1)).gone,
        isFalse,
      );
    }, skip: skip);
  });

  group('a group whose create is still on its way to a member', () {
    // the phone's create for [m] in g1, still in its lane
    Future<void> owedCreate(String m) => db.queueGroupCtl(
      'g1',
      [m],
      const GroupControl(type: 'create', name: 'Friends', members: ['me']),
      now: 1,
    );

    List<Object?> groupOps(String chat) => [
      for (final (k, c, a) in told.ops)
        if (k == 'group' && c == chat) a['w'],
    ];

    test('the phone names, in the group it tells my devices, who still waits '
        'for the create, and no one once it went', () async {
      await ownPassForTest();
      told.ops.clear();
      await owedCreate('old-friend');
      await ownPassForTest();
      expect(groupOps('g:g1'), [
        ['old-friend'],
      ]);
      told.ops.clear();
      await s.delete('group_ctl_out');
      await ownPassForTest();
      expect(groupOps('g:g1'), [null]);
    }, skip: skip);

    test('a desk frame for a member still to get the create waits behind '
        'it, and the member gets both, in order, once the create lands '
        'late', () async {
      // the create waits out its lane's gap; the member is reachable now
      await db.queueGroupCtl(
        'g1',
        ['old-friend'],
        const GroupControl(type: 'create', name: 'Friends', members: ['me']),
        now: DateTime.now().millisecondsSinceEpoch + 3600000,
      );
      final g = _f({'u': 'u-late', 'm': 'from the desk', 'g': 'g1'});
      expect(await copy('g:g1', g, n: ['old-friend']), isTrue);
      // nothing went ahead of the create
      expect([
        for (final (_, c) in io.sent)
          if (c.contains('from the desk')) c,
      ], isEmpty);
      final lane = await s.query(
        'group_ctl_out',
        where: "member = 'old-friend'",
        orderBy: 'id',
      );
      expect(lane, hasLength(2));
      // the create's time comes: the create first, then the message
      await app.owedDueForTest('old-friend');
      await app.ctlPassForTest;
      final went = [
        for (final (_, c) in io.sent)
          if (c.contains('Friends') || c.contains('from the desk')) c,
      ];
      expect(went, hasLength(2));
      expect(went.first, contains('Friends'));
      expect(went.last, contains('from the desk'));
      expect(await s.query('group_ctl_out'), isEmpty);
    }, skip: skip);

    test('a create that leaves the lane unsent, for a member no longer in '
        'the group, tells my devices too', () async {
      await owedCreate('old-friend');
      await s.delete('group_members', where: "halo_id = 'old-friend'");
      ownPassSoonResetForTest();
      await app.owedDueForTest('old-friend');
      await app.ctlPassForTest;
      expect(await s.query('group_ctl_out'), isEmpty);
      expect(ownPassDueForTest, isTrue);
    }, skip: skip);

    test(
      'only a create row counts as owed, whatever a frame row says',
      () async {
        await owedCreate('old-friend');
        await db.queueGroupWrapped(
          'g1',
          ['bob'],
          _f({'u': 'u-c', 'm': '"t":"create"', 'g': 'g1'}),
          now: 1,
        );
        expect(await db.groupCreateOwed('g1'), ['old-friend']);
      },
      skip: skip,
    );

    test('a linked computer sends nothing itself to a member its phone says '
        'still waits for the create: the phone gets it, naming them', () async {
      linkedRoleForTest = true;
      expect(
        await op('group', 'g:g2', {
          'r': {'name': 'Climbing', 'created_at': 7, 'is_admin': 1},
          'm': ['me', 'bob', 'old-friend'],
          'w': ['old-friend'],
        }),
        isTrue,
      );
      final f = _f({'u': 'u-d', 'm': 'hi all', 'g': 'g2'});
      await app.sendGroupEnvelopeForTest('g2', 'old-friend', f);
      await app.sendGroupEnvelopeForTest('g2', 'bob', f);
      expect(io.sealed, ['bob']);
      await ownGroupFlushForTest();
      expect(told.copies.single.$1, 'g:g2');
      expect(told.copies.single.$2, contains('old-friend'));
      // the phone's next word without it: the computer sends itself again
      await op('group', 'g:g2', {
        'r': {'name': 'Climbing', 'created_at': 7, 'is_admin': 1},
        'm': ['me', 'bob', 'old-friend'],
      });
      io.sealed.clear();
      await app.sendGroupEnvelopeForTest('g2', 'old-friend', f);
      expect(io.sealed, ['old-friend']);
    }, skip: skip);
  });
}
