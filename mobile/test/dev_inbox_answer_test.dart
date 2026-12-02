// SPDX-License-Identifier: GPL-3.0-or-later
// answers from a computer in the developer's inbox: the computer hands
// them to his phone, never seals one itself; the phone sends one as its
// own only from a device still listed, only in a chat of the inbox, never
// a hidden one, the developer chat, a group or someone blocked; words and
// a word on a message only, never a file; so many an hour; held while the
// decoy is open; a first answer takes a waiting chat on; the phone's copy
// says it went, its refusal that it did not
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart' show sha256;

import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/device_send.dart';
import 'package:kryfo/devices/device_state.dart';
import 'package:kryfo/devices/device_store.dart' show deviceTables;
import 'package:kryfo/devices/own_sync.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloDb,
        HaloEngine,
        linkedRoleForTest,
        ownApplyForTest,
        ownTellMeForTest,
        deviceSealOutcome,
        DeviceCannotReach,
        phonePqForTest,
        ownSyncForTest,
        searchTables,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateOutbox,
        AppStateDevchat,
        devInboxForTest,
        devAnswersForTest,
        answerClock,
        signalSeal,
        kNotSent,
        kAnswerTooMany,
        kAnswerNotInbox,
        DeviceHanded,
        kAnswerUnseenBurn,
        AppStateAnswers,
        passOnForTest,
        mediaOnForTest,
        ownGroupPhotoTake,
        AppStateOwnGroupPhoto,
        appState,
        AppStateFiles,
        kOwnHandedMeta,
        ownHandedUids,
        AppStateGroups,
        DeviceSent,
        DeviceQueued,
        deviceRelayedForTest,
        deviceTextFrameForTest,
        ownGroupFlushForTest;
import 'package:kryfo/image_strip.dart' show cleanSavedPhoto;
import 'package:kryfo/media_progress.dart' show quietMedia;
import 'package:kryfo/media_send.dart'
    show chunkDone, chunkDoneAt, sendChunkedMediaTo;
import 'package:kryfo/message_envelope.dart' show SenderInfo;
import 'package:kryfo/restore_undo.dart' show takenTables;
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/devchat/dev_key.dart';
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
  final inboxes = <Map<String, Object?>?>[];
  final came = <int>[];

  // my desks on my list; a test removes one
  List<OwnPeer> listed = const [(id: 4, key: 'k', reg: 1)];
  @override
  Future<List<OwnPeer>> others(int ident) async => listed;

  // whether my desk said it shows the inbox
  var takesInbox = true;
  @override
  Future<bool> devicesTakeInbox(int ident) async => takesInbox;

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
    inboxes.add(inbox);
    this.came.add(came);
    return true;
  }

  final answers = <(String, String)>[];
  @override
  Future<bool> answer(int ident, OwnChat chat, String frame) async {
    answers.add((ownChatName(chat), frame));
    return true;
  }

  // own copies of my frames: the chat, the frame, the members not reached
  final copies = <(String, String, List<String>)>[];
  @override
  Future<bool> copy(
    int ident,
    OwnChat chat,
    String frame, {
    List<String> notReached = const [],
    OwnPeer? only,
  }) async {
    copies.add((ownChatName(chat), frame, notReached));
    return true;
  }
}

// a computer's seal of a group frame, member by member: sent once a relay
// took it, queued while it waits, or not reachable from here
class _DeskIo extends ArrivalIo {
  final how = <String, Object>{};
  final sealed = <String>[];
  @override
  Future<({int ident, String cipher})> seal(String peer, String plain) async {
    sealed.add(peer);
    throw how[peer] ?? const DeviceSent();
  }
}

String _f(Map<String, Object?> j) => 'halo/1:${jsonEncode(j)}';

// the app's own seal, as a computer's outbox reaches it
class _SealIo extends ArrivalIo {
  @override
  Future<({int ident, String cipher})> seal(String peer, String plain) =>
      signalSeal(peer, plain);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;
  late Directory docs;
  late SqliteMem s;
  late _Rows db;
  late ArrivalIo io;
  late ArrivalStore store;
  late AppState app;
  late _Told told;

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
    int backPaired = 1,
  }) => s.insert('contacts', {
    'halo_id': id,
    'onion': '',
    'xpub': 'x-$id',
    'first_seen': 1,
    'last_seen': 1,
    'accepted': accepted,
    'back_paired': backPaired,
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
    await takenTables(s);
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
    // accepted, never wrote back: no chat a computer passes on to
    await person('quiet', backPaired: 0);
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
    io = ArrivalIo();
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

  // his phone: his pinned key is this phone's
  const devX =
      '2f3bddfadec1e445a44e0b7608b5fcaca5b84f00b1ba0341c233fc840ca87d3a';
  void devPhone() {
    useDevKeysForTest([
      const DevKey(
        keyId: 't1',
        threeWords: 'test-dev-key',
        xPub: devX,
        bundle: '',
        fc: '00',
      ),
    ]);
    app.myXPub = devX;
  }

  // a computer linked to his phone
  void devDesk({bool answers = true}) {
    linkedRoleForTest = true;
    devInboxForTest = true;
    devAnswersForTest = answers;
  }

  tearDown(() {
    useDevKeysForTest(null);
    devInboxForTest = false;
    devAnswersForTest = false;
    passOnForTest = false;
    mediaOnForTest = false;
    answerClock = () => DateTime.now().millisecondsSinceEpoch;
  });

  Future<void> inbox(String id, String state, {int accepted = 1}) async {
    await person(id, caps: '', accepted: accepted);
    await s.insert('support_chats', {
      'halo_id': id,
      'first_at': 7,
      'state': state,
    });
  }

  const OwnPeer desk = (id: 4, key: 'k', reg: 1);
  Future<bool> answer(String chat, Map<String, Object?> j, {OwnPeer? from}) =>
      ownApplyForTest.answer(0, from ?? desk, ownChatOf(chat)!, _f(j));

  // what the phone put on the wire to [peer], opened
  Future<List<Map<String, dynamic>>> wired(String peer) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    return [
      for (final (_, c) in io.sent)
        if (c.startsWith('to $peer halo/1:'))
          jsonDecode(c.substring('to $peer halo/1:'.length))
              as Map<String, dynamic>,
    ];
  }

  // what was held goes on its own after drainOutbox: wait for the hold to
  // empty, not a fixed time
  Future<void> heldGone() async {
    for (var i = 0; i < 500; i++) {
      if ((await s.query('own_answers_held')).isEmpty) return;
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }

  List<Map<String, Object?>> refusals() => [
    for (final (k, c, a) in told.ops)
      if (k == 'answer') {'c': c, ...a},
  ];

  group('his phone', () {
    test('a first answer from my computer takes a waiting chat on and goes '
        'as mine, its words alone', () async {
      devPhone();
      await inbox('waiting', 'open', accepted: 0);
      expect(
        await answer('p:waiting', {
          'u': 'u-a1',
          'm': 'Hello, how can I help?',
          'w': 1,
          'h': 'desk-made-up',
          'x': 'x-desk',
          'pw': 9,
          'pb': 20,
          'bg': 'gold',
          'cp': 'dv',
        }),
        isTrue,
      );
      final c = await s.query('contacts', where: "halo_id = 'waiting'");
      expect(c.single['accepted'], 1);
      final r = (await rows('u-a1')).single;
      expect(r['direction'], 'out');
      expect(r['plaintext'], 'Hello, how can I help?');
      // the accept's own word to them, then the answer
      final w = [
        for (final j in await wired('waiting'))
          if (j['u'] != null) j,
      ];
      expect(w, hasLength(1));
      expect(w.single['m'], 'Hello, how can I help?');
      expect(w.single['u'], 'u-a1');
      expect(w.single['h'], 'me');
      expect(w.single.containsKey('pw'), isFalse);
      expect(w.single.containsKey('cp'), isFalse);
      expect(w.single['x'], isNot('x-desk'));
      expect((await rows('u-a1')).single['sent'], 1);
      // the same answer again sends nothing more
      expect(await answer('p:waiting', {'u': 'u-a1', 'm': 'again'}), isTrue);
      expect(
        (await wired('waiting')).where((j) => j['u'] != null),
        hasLength(1),
      );
    }, skip: skip);

    test('a reply, a link\'s title, a reaction, an edit and a take-back go '
        'too', () async {
      devPhone();
      await inbox('answered', 'done');
      await s.insert('messages', {
        'peer_id': 'answered',
        'direction': 'in',
        'plaintext': 'my question',
        'sent_at': 1,
        'msg_uid': 'u-q',
      });
      expect(
        await answer('p:answered', {
          'u': 'u-r1',
          'm': 'see https://kryfo.app',
          'q': 'u-q',
          'pv': {'url': 'https://kryfo.app', 'title': 'Kryfo', 'by': 'sender'},
        }),
        isTrue,
      );
      final r = (await rows('u-r1')).single;
      expect(r['reply_to'], 'u-q');
      expect(jsonDecode(r['preview'] as String)['title'], 'Kryfo');
      expect(
        await answer('p:answered', {
          'm': '',
          'r': {'u': 'u-q', 'e': '👍'},
        }),
        isTrue,
      );
      expect(
        await answer('p:answered', {
          'm': '',
          'ed': {'u': 'u-r1', 'm': 'see the site'},
        }),
        isTrue,
      );
      expect((await rows('u-r1')).single['plaintext'], 'see the site');
      expect(await answer('p:answered', {'m': '', 'un': 'u-r1'}), isTrue);
      expect(await rows('u-r1'), isEmpty);
      final w = await wired('answered');
      expect(w.any((j) => j['r'] is Map && j['r']['e'] == '👍'), isTrue);
      expect(w.any((j) => j['ed'] is Map), isTrue);
      expect(w.any((j) => j['un'] == 'u-r1'), isTrue);
      // a reply or a reaction to another chat's message stays out of it
      await s.insert('messages', {
        'peer_id': 'bob',
        'direction': 'in',
        'plaintext': 'bob here',
        'sent_at': 1,
        'msg_uid': 'u-bob',
      });
      expect(
        await answer('p:answered', {'u': 'u-r2', 'm': 'hm', 'q': 'u-bob'}),
        isTrue,
      );
      expect((await rows('u-r2')).single['reply_to'], isNull);
      expect(
        await answer('p:answered', {
          'm': '',
          'r': {'u': 'u-bob', 'e': '👍'},
        }),
        isFalse,
      );
      // an edit of their words is none of mine
      expect(
        await answer('p:answered', {
          'm': '',
          'ed': {'u': 'u-q', 'm': 'changed'},
        }),
        isFalse,
      );
      expect((await rows('u-q')).single['plaintext'], 'my question');
    }, skip: skip);

    test('a chat through the developer chat is answered where his own answer '
        'goes', () async {
      devPhone();
      await s.insert('messages', {
        'peer_id': 'bob',
        'direction': 'in',
        'plaintext': 'via the dev chat',
        'sent_at': 1,
        'via_dev': 1,
      });
      expect(await answer('p:bob', {'u': 'u-b', 'm': 'got it'}), isTrue);
      expect((await wired('bob')).single['m'], 'got it');
    }, skip: skip);

    test('nothing outside the inbox or a chat passed on: one who never wrote '
        'back, a hidden one, the developer chat, a group, someone blocked; my '
        'computer hears it did not go', () async {
      devPhone();
      await s.insert('support_chats', {
        'halo_id': 'hid',
        'first_at': 1,
        'state': 'open',
      });
      await inbox('blocked', 'open');
      await s.update('contacts', {'blocked': 1}, where: "halo_id = 'blocked'");
      // a row the developer chat could leave, filed: still never answered
      await inbox('dev:k1', 'open');
      String uid(String c) => 'u-${c.substring(2).replaceAll(':', '-')}';
      for (final c in ['p:quiet', 'p:hid', 'p:dev:k1', 'p:blocked']) {
        expect(await answer(c, {'u': uid(c), 'm': 'no'}), isFalse, reason: c);
        expect(await rows(uid(c)), isEmpty, reason: c);
      }
      expect(await answer('g:g1', {'u': 'u-g', 'm': 'no'}), isFalse);
      expect(io.sent, isEmpty);
      // nor on another identity of mine
      expect(
        await ownApplyForTest.answer(
          1,
          desk,
          ownChatOf('p:bob')!,
          _f({'u': 'u-i', 'm': 'no'}),
        ),
        isFalse,
      );
      expect(refusals().map((r) => (r['c'], r['u'], r['x'])), [
        for (final c in ['p:quiet', 'p:hid', 'p:dev:k1', 'p:blocked'])
          (c, uid(c), kAnswerNotInbox),
      ]);
    }, skip: skip);

    test('a refused answer leaves no key: my computer\'s try again goes once '
        'the chat is in the inbox', () async {
      devPhone();
      expect(await answer('p:quiet', {'u': 'u-again', 'm': 'later'}), isFalse);
      expect(await rows('u-again'), isEmpty);
      await s.insert('support_chats', {
        'halo_id': 'quiet',
        'first_at': 7,
        'state': 'open',
      });
      expect(await answer('p:quiet', {'u': 'u-again', 'm': 'later'}), isTrue);
      expect((await rows('u-again')).single['plaintext'], 'later');
    }, skip: skip);

    test('never a voice note, a file on the files service, a poll, an '
        'introduction, a preview picture or a group word', () async {
      devPhone();
      await inbox('answered', 'open');
      for (final j in <Map<String, Object?>>[
        {'u': 'u-3', 'm': 'note', 'vo': 1, 'mid': 'm1', 'ci': 0, 'ct': 1},
        {'u': 'u-1', 'm': 'a note', 'f': 'AAAA', 'fn': 'x.opus', 'vo': 1},
        {
          'u': 'u-2',
          'm': '',
          'fn': 'x.zip',
          'bl': {'h': 'f1'},
        },
        {'u': 'u-5', 'm': 'poll', 'pl': {}},
        {
          'u': 'u-6',
          'm': 'meet',
          'in': {'h': 'x'},
        },
        {
          'u': 'u-7',
          'm': 'pic link',
          'pv': {'url': 'u', 'img': 'AAAA'},
        },
        {'u': 'u-8', 'm': 'group', 'g': 'g1'},
        {'u': 'u-9', 'm': 'ask', 'nd': {}},
        {
          'u': 'u-10',
          'm': 'both',
          'r': {'u': 'x', 'e': '1'},
        },
      ]) {
        expect(await answer('p:answered', j), isFalse, reason: '${j['u']}');
        expect(await rows(j['u'] as String), isEmpty);
      }
      expect(io.sent, isEmpty);
    }, skip: skip);

    test('a file from his computer in his inbox is kept as his own, sent '
        'from here, and takes a waiting chat on', () async {
      devPhone();
      await inbox('waiting', 'open', accepted: 0);
      final pdf = utf8.encode('%PDF-1.4 the form');
      expect(
        await answer('p:waiting', {
          'u': 'u-doc',
          'm': 'the form',
          'f': base64Encode(pdf),
          'fn': 'form.pdf',
          'w': 1,
          'h': 'desk',
        }),
        isTrue,
      );
      final r = (await rows('u-doc')).single;
      expect(r['direction'], 'out');
      expect(r['plaintext'], 'the form');
      expect(r['file_name'], 'form.pdf');
      expect(r['sent'], 0);
      expect(await File(r['file_path'] as String).readAsBytes(), pdf);
      expect(p.basename(r['file_path'] as String), startsWith('in_'));
      final c = await s.query('contacts', where: "halo_id = 'waiting'");
      expect(c.single['accepted'], 1);
    }, skip: skip);

    test('a device no longer on my list hands nothing', () async {
      devPhone();
      await inbox('answered', 'open');
      expect(
        await answer(
          'p:answered',
          {'u': 'u-x', 'm': 'from a removed desk'},
          from: (id: 4, key: 'old-key', reg: 1),
        ),
        isFalse,
      );
      expect(
        await answer(
          'p:answered',
          {'u': 'u-y', 'm': 'from no desk'},
          from: (id: 9, key: 'k', reg: 1),
        ),
        isFalse,
      );
      expect(await rows('u-x'), isEmpty);
      expect(await rows('u-y'), isEmpty);
      expect(refusals(), isEmpty);
    }, skip: skip);

    test(
      '120 answers an hour from one computer; past that none goes, it '
      'hears so, and the phone shows a notice',
      () async {
        devPhone();
        await inbox('answered', 'open');
        await s.insert('own_devices', {
          'uid': 'desk-1',
          'name': 'Desk',
          'kind': 'computer',
          'linked_at': 1,
        });
        await s.insert('own_device_keys', {
          'uid': 'desk-1',
          'ident': 0,
          'dev_id': 4,
          'key': 'k',
          'reg': 1,
        });
        var now = 1_800_000_000_000;
        answerClock = () => now;
        for (var i = 0; i < 120; i++) {
          expect(
            await answer('p:answered', {'u': 'u-c$i', 'm': 'answer $i'}),
            isTrue,
            reason: '$i',
          );
          now += 1000;
        }
        expect(
          await answer('p:answered', {'u': 'u-over', 'm': 'over'}),
          isFalse,
        );
        expect(await rows('u-over'), isEmpty);
        expect(refusals().single['x'], kAnswerTooMany);
        final marks = await s.query(
          'dev_marks',
          where: "kind = 'alarm:many_answers'",
        );
        expect(marks.single['key'], 'desk-1');
        // an hour after the first, one goes again
        now = 1_800_000_000_000 + 3600 * 1000 + 1;
        expect(
          await answer('p:answered', {'u': 'u-next', 'm': 'next'}),
          isTrue,
        );
        // the sends it started end before the rows close
        await Future<void>.delayed(const Duration(milliseconds: 300));
      },
      skip: skip,
      timeout: const Timeout(Duration(minutes: 3)),
    );

    test('an answer that comes while the decoy is open waits, and goes once '
        'it closes', () async {
      devPhone();
      await inbox('waiting', 'open', accepted: 0);
      app.quietMarkedForTest = true;
      expect(await answer('p:waiting', {'u': 'u-d', 'm': 'later'}), isTrue);
      expect(await rows('u-d'), isEmpty);
      expect(await s.query('own_answers_held'), hasLength(1));
      app.quietMarkedForTest = false;
      await app.drainOutbox();
      await heldGone();
      expect((await rows('u-d')).single['direction'], 'out');
      expect(await s.query('own_answers_held'), isEmpty);
      expect(
        (await wired('waiting')).where((j) => j['u'] == 'u-d').single['m'],
        'later',
      );
    }, skip: skip);

    test('an answer sent again goes once: after a take-back, from another '
        'wrap, or in the decoy, where it counts once too', () async {
      devPhone();
      await inbox('answered', 'open');
      final j = {'u': 'u-once', 'm': 'only once'};
      expect(await answer('p:answered', j), isTrue);
      expect(await answer('p:answered', {'m': '', 'un': 'u-once'}), isTrue);
      expect(await rows('u-once'), isEmpty);
      // the same frame again, and the same words wrapped anew
      expect(await answer('p:answered', j), isTrue);
      expect(await answer('p:answered', {...j, 'w': 7}), isTrue);
      expect(await rows('u-once'), isEmpty);
      expect(
        (await wired('answered')).where((x) => x['u'] == 'u-once'),
        hasLength(1),
      );
      // in the decoy a resend is no second answer
      app.quietMarkedForTest = true;
      var now = 1_800_000_000_000;
      answerClock = () => now++;
      final d = {'u': 'u-dc', 'm': 'held'};
      expect(await answer('p:answered', d), isTrue);
      expect(await answer('p:answered', d), isTrue);
      expect(await s.query('own_answers_held'), hasLength(1));
      final count = await s.query(
        'signal_meta',
        where: "k = 'own_answers:4:k'",
      );
      expect(jsonDecode(count.single['v'] as String), hasLength(1));
      app.quietMarkedForTest = false;
    }, skip: skip);

    test('an edit sent again late undoes no later one', () async {
      devPhone();
      await inbox('answered', 'open');
      expect(await answer('p:answered', {'u': 'u-e', 'm': 'zero'}), isTrue);
      final one = {
        'm': '',
        'ed': {'u': 'u-e', 'm': 'one'},
      };
      expect(await answer('p:answered', one), isTrue);
      expect(
        await answer('p:answered', {
          'm': '',
          'ed': {'u': 'u-e', 'm': 'two'},
        }),
        isTrue,
      );
      expect(await answer('p:answered', one), isTrue);
      expect((await rows('u-e')).single['plaintext'], 'two');
    }, skip: skip);

    test('a take-back or an edit that comes before its words waits for '
        'them', () async {
      devPhone();
      await inbox('answered', 'open');
      expect(await answer('p:answered', {'m': '', 'un': 'u-early'}), isTrue);
      expect(
        await answer('p:answered', {'u': 'u-early', 'm': 'taken back'}),
        isTrue,
      );
      expect(await rows('u-early'), isEmpty);
      expect(
        await answer('p:answered', {
          'm': '',
          'ed': {'u': 'u-ed', 'm': 'as edited'},
        }),
        isTrue,
      );
      expect(await answer('p:answered', {'u': 'u-ed', 'm': 'first'}), isTrue);
      expect((await rows('u-ed')).single['plaintext'], 'as edited');
      final w = await wired('answered');
      expect(w.where((x) => x['u'] == 'u-early'), isEmpty);
      expect(w.singleWhere((x) => x['u'] == 'u-ed')['m'], 'as edited');
    }, skip: skip);

    test('a held answer goes in order, only from a device still listed, '
        'and leaves the hold once it went', () async {
      devPhone();
      await inbox('answered', 'open');
      app.quietMarkedForTest = true;
      for (final u in ['u-h1', 'u-h2']) {
        expect(await answer('p:answered', {'u': u, 'm': u}), isTrue);
      }
      expect(
        await answer(
          'p:answered',
          {'u': 'u-gone', 'm': 'from a desk removed since'},
          from: (id: 5, key: 'k5', reg: 1),
        ),
        isFalse,
      );
      // as if the decoy had taken it from a desk listed then
      await s.insert('own_answers_held', {
        'uid': 'held-gone',
        'chat': 'p:answered',
        'frame': _f({'u': 'u-gone', 'm': 'from a desk removed since'}),
        'dev': 5,
        'dkey': 'k5',
      });
      app.quietMarkedForTest = false;
      await app.drainOutbox();
      await heldGone();
      expect(await rows('u-gone'), isEmpty);
      final sent = [
        for (final x in await wired('answered'))
          if (x['u'] != null) x['u'],
      ];
      expect(sent, ['u-h1', 'u-h2']);
      expect(await s.query('own_answers_held'), isEmpty);
    }, skip: skip);

    test('a timed answer lives an hour at least, and its clock here starts '
        'once the chat is opened on the phone', () async {
      devPhone();
      await inbox('answered', 'open');
      expect(
        await answer('p:answered', {'u': 'u-t5', 'm': 'gone soon', 'b': 5}),
        isFalse,
      );
      expect(await rows('u-t5'), isEmpty);
      expect(
        await answer('p:answered', {'u': 'u-t1', 'm': 'an hour', 'b': 3600}),
        isTrue,
      );
      await Future<void>.delayed(const Duration(milliseconds: 60));
      final r = (await rows('u-t1')).single;
      expect(r['burn_secs'], 3600);
      expect(r['burn_at'], kAnswerUnseenBurn);
      expect((await wired('answered')).single['b'], 3600);
      // not gone out yet: its clock waits for it to go
      await s.update('messages', {'sent': 0}, where: "msg_uid = 'u-t1'");
      await app.answersSeen('answered');
      expect((await rows('u-t1')).single['burn_at'], kAnswerUnseenBurn);
      await s.update('messages', {'sent': 1}, where: "msg_uid = 'u-t1'");
      await app.answersSeen('answered');
      final lit = (await rows('u-t1')).single['burn_at'] as int;
      final now = DateTime.now().millisecondsSinceEpoch;
      expect(lit, inInclusiveRange(now + 3590 * 1000, now + 3600 * 1000));
    }, skip: skip);

    test('with no device listed a chat open asks nothing, and the last '
        'removal starts every waiting clock', () async {
      devPhone();
      await inbox('answered', 'open');
      expect(
        await answer('p:answered', {'u': 'u-t2', 'm': 'an hour', 'b': 3600}),
        isTrue,
      );
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect((await rows('u-t2')).single['burn_at'], kAnswerUnseenBurn);
      // a device still listed: the removal of another starts nothing
      await app.answersUnseenGo();
      expect((await rows('u-t2')).single['burn_at'], kAnswerUnseenBurn);
      told.listed = const [];
      await app.answersSeen('answered');
      expect((await rows('u-t2')).single['burn_at'], kAnswerUnseenBurn);
      await app.answersUnseenGo();
      final lit = (await rows('u-t2')).single['burn_at'] as int;
      final now = DateTime.now().millisecondsSinceEpoch;
      expect(lit, inInclusiveRange(now + 3590 * 1000, now + 3600 * 1000));
    }, skip: skip);

    test('a timed answer a missed removal left unstarted starts once the '
        'decoy closes with no device listed', () async {
      devPhone();
      await inbox('answered', 'open');
      expect(
        await answer('p:answered', {'u': 'u-t3', 'm': 'an hour', 'b': 3600}),
        isTrue,
      );
      await Future<void>.delayed(const Duration(milliseconds: 60));
      // a device still listed: it waits for the chat to be opened
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect((await rows('u-t3')).single['burn_at'], kAnswerUnseenBurn);
      told.listed = const [];
      app.quietMarkedForTest = true;
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect((await rows('u-t3')).single['burn_at'], kAnswerUnseenBurn);
      app.quietMarkedForTest = false;
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 60));
      final lit = (await rows('u-t3')).single['burn_at'] as int;
      final now = DateTime.now().millisecondsSinceEpoch;
      expect(lit, inInclusiveRange(now + 3590 * 1000, now + 3600 * 1000));
    }, skip: skip);

    test('a device lifts no block on his phone', () async {
      devPhone();
      await inbox('blocked', 'open');
      await s.update('contacts', {'blocked': 1}, where: "halo_id = 'blocked'");
      await op('contact', 'p:blocked', {
        'r': {'blocked': 0},
      });
      final c = await s.query('contacts', where: "halo_id = 'blocked'");
      expect(c.single['blocked'], 1);
    }, skip: skip);
  });

  group('a computer linked to his phone', () {
    test('an answer in an inbox chat goes to the phone, nothing sealed here, '
        'and its row waits for the phone', () async {
      devDesk();
      await inbox('waiting', 'open', accepted: 0);
      const f = 'halo/1:{"m":"hello","w":1,"u":"u-p1","h":"me"}';
      Object? thrown;
      try {
        await signalSeal('waiting', f);
      } catch (e) {
        thrown = e;
      }
      expect(thrown, isA<DeviceHanded>());
      expect(deviceSealOutcome(thrown!), 'parked');
      expect(told.answers, [('p:waiting', f)]);
    }, skip: skip);

    test('without the phone\'s word, a file, or a typing frame: nothing goes, '
        'and the chat says the phone answers it', () async {
      devDesk(answers: false);
      await inbox('answered', 'open');
      Future<Object?> seal(String f, {bool settled = false}) async {
        try {
          await signalSeal('answered', f, onlySettled: settled);
        } catch (e) {
          return e;
        }
        return null;
      }

      const text = 'halo/1:{"m":"hi","u":"u-1"}';
      expect(await seal(text), isA<DeviceCannotReach>());
      devAnswersForTest = true;
      expect(
        await seal('halo/1:{"m":"","u":"u-2","f":"AAAA","fn":"a.pdf"}'),
        isA<DeviceCannotReach>(),
      );
      expect(await seal(text, settled: true), isA<DeviceCannotReach>());
      expect(told.answers, isEmpty);
      // an ordinary chat is no inbox chat: it is not handed
      expect(await app.answersViaPhone('bob'), isFalse);
      expect(await app.answersViaPhone('answered'), isTrue);
    }, skip: skip);

    test('the phone\'s copy says it went; its word that it did not marks the '
        'row not sent', () async {
      devDesk();
      await inbox('answered', 'open');
      for (final u in ['u-s', 'u-n']) {
        await s.insert('messages', {
          'peer_id': 'answered',
          'direction': 'out',
          'plaintext': 'from here',
          'sent_at': 1,
          'msg_uid': u,
          'sent': 0,
        });
      }
      expect(
        await copy('p:answered', _f({'u': 'u-s', 'm': 'from here'})),
        isTrue,
      );
      expect((await rows('u-s')).single['sent'], 1);
      expect(
        await op('answer', 'p:answered', {'u': 'u-n', 'x': 'inbox'}),
        isTrue,
      );
      expect((await rows('u-n')).single['sent'], kNotSent);
      // a word on a row that went, or another chat's, changes nothing
      expect(await op('answer', 'p:answered', {'u': 'u-s'}), isFalse);
      expect(await op('answer', 'p:bob', {'u': 'u-n'}), isFalse);
    }, skip: skip);

    test('a picture the phone refused goes whole when tried again: none of '
        'its slices count as landed', () async {
      devDesk();
      await inbox('answered', 'open');
      await s.insert('messages', {
        'peer_id': 'answered',
        'direction': 'out',
        'plaintext': '',
        'sent_at': 1,
        'msg_uid': 'u-pr',
        'sent': 0,
      });
      chunkDone['u-pr'] = {0, 2};
      chunkDoneAt['u-pr'] = 1;
      expect(
        await op('answer', 'p:answered', {'u': 'u-pr', 'x': 'many'}),
        isTrue,
      );
      expect(chunkDone.containsKey('u-pr'), isFalse);
      expect(chunkDoneAt.containsKey('u-pr'), isFalse);
    }, skip: skip);

    test(
      'the phone\'s profile says whether it sends answers from here',
      () async {
        linkedRoleForTest = true;
        devInboxForTest = true;
        await inbox('answered', 'open');
        await op('profile', null, {
          'h': 'brave-otter-mild',
          'dv': true,
          'oa': true,
        });
        expect(await app.answersViaPhone('answered'), isTrue);
        await op('profile', null, {'h': 'brave-otter-mild', 'dv': true});
        expect(await app.answersViaPhone('answered'), isFalse);
      },
      skip: skip,
    );
  });

  test('anyone else\'s phone keeps no inbox: rows of one take no waiting chat '
      'on, and words in one go only as in any chat of mine', () async {
    await inbox('waiting', 'open', accepted: 0);
    expect(await answer('p:waiting', {'u': 'u-o', 'm': 'no'}), isFalse);
    expect(await rows('u-o'), isEmpty);
    final c = await s.query('contacts', where: "halo_id = 'waiting'");
    expect(c.single['accepted'], 0);
  }, skip: skip);

  test('his phone tells my devices it sends their answers', () async {
    devPhone();
    await ownTellMeForTest();
    final me = told.ops.where((o) => o.$1 == 'profile').single.$3;
    expect(me['oa'], isTrue);
  }, skip: skip);

  group('any phone of mine passes on', () {
    // a contact who wrote back, on an older Kryfo: a computer cannot reach
    // them itself
    const old = 'old-friend';

    test('a computer\'s words to someone it cannot reach go as mine, its '
        'words alone, and take no chat on as the inbox does', () async {
      expect(
        await answer('p:$old', {
          'u': 'u-po1',
          'm': 'see you at six',
          'w': 1,
          'h': 'desk-made-up',
          'x': 'x-desk',
          'pw': 9,
          'cp': 'dv',
          'b': 3600,
        }),
        isTrue,
      );
      final r = (await rows('u-po1')).single;
      expect(r['direction'], 'out');
      expect(r['plaintext'], 'see you at six');
      expect(r['burn_at'], kAnswerUnseenBurn);
      final w = [
        for (final j in await wired(old))
          if (j['u'] != null) j,
      ];
      expect(w.single['m'], 'see you at six');
      expect(w.single['h'], 'me');
      expect(w.single.containsKey('pw'), isFalse);
      expect(w.single.containsKey('cp'), isFalse);
      expect(w.single['x'], isNot('x-desk'));
      expect(await s.query('support_chats'), isEmpty);
      // an edit and a take-back of its words go too
      expect(
        await answer('p:$old', {
          'ed': {'u': 'u-po1', 'm': 'see you at seven'},
        }),
        isTrue,
      );
      expect((await rows('u-po1')).single['plaintext'], 'see you at seven');
      expect(await answer('p:$old', {'un': 'u-po1'}), isTrue);
      expect(await rows('u-po1'), isEmpty);
      expect(refusals(), isEmpty);
    }, skip: skip);

    test('never screenshots blocked, one who never wrote back, a request, a '
        'hidden chat, someone blocked, a group, the developer chat, another '
        'identity, a device off my list', () async {
      await person('asked', accepted: 0);
      await person('blocked');
      await s.update('contacts', {'blocked': 1}, where: "halo_id = 'blocked'");
      await person('dev:k1');
      const chats = [
        'p:carol',
        'p:quiet',
        'p:asked',
        'p:hid',
        'p:blocked',
        'p:dev:k1',
      ];
      for (final c in chats) {
        final u = 'u-${c.substring(2).replaceAll(':', '-')}';
        expect(await answer(c, {'u': u, 'm': 'no'}), isFalse, reason: c);
        expect(await rows(u), isEmpty, reason: c);
      }
      expect(await answer('g:g1', {'u': 'u-g', 'm': 'no'}), isFalse);
      expect(
        await ownApplyForTest.answer(
          1,
          desk,
          ownChatOf('p:$old')!,
          _f({'u': 'u-i', 'm': 'no'}),
        ),
        isFalse,
      );
      expect(
        await answer(
          'p:$old',
          {'u': 'u-gone', 'm': 'no'},
          from: (id: 5, key: 'k5', reg: 1),
        ),
        isFalse,
      );
      // a listed id on another key is no device of mine either
      expect(
        await answer(
          'p:$old',
          {'u': 'u-key', 'm': 'no'},
          from: (id: 4, key: 'k-other', reg: 1),
        ),
        isFalse,
      );
      for (final u in ['u-g', 'u-i', 'u-gone', 'u-key']) {
        expect(await rows(u), isEmpty, reason: u);
      }
      expect(io.sent, isEmpty);
      expect(refusals().map((r) => r['c']), chats);
      expect(refusals().map((r) => r['x']).toSet(), {kAnswerNotInbox});
    }, skip: skip);

    test('a computer\'s clear for both goes as mine, only to someone whose '
        'app takes it, with my phone\'s own newest of theirs, and my phone '
        'keeps its copy', () async {
      await s.insert('messages', {
        'peer_id': old,
        'direction': 'in',
        'plaintext': 'hi',
        'sent_at': 5,
        'written_at': 5,
        'msg_uid': 'u-keep',
      });
      expect(
        await answer('p:$old', {
          'cl': {'i': 'c-no'},
        }),
        isFalse,
      );
      await s.update('contacts', {'caps': 'ty,cc'}, where: "halo_id = '$old'");
      expect(
        await answer('p:$old', {
          'm': '',
          'w': 1,
          'h': 'desk-made-up',
          'cl': {'i': 'c-po1', 'o': 'desk-row'},
        }),
        isTrue,
      );
      final w = [
        for (final j in await wired(old))
          if (j['cl'] != null) j,
      ];
      expect(w.single['cl']['o'], 'u-keep');
      expect(w.single['h'], 'me');
      expect(await rows('u-keep'), hasLength(1));
      // never in a hidden chat, to someone blocked or the developer chat
      await person('blocked', caps: 'cc');
      await s.update('contacts', {'blocked': 1}, where: "halo_id = 'blocked'");
      await s.update('contacts', {'caps': 'cc'}, where: "halo_id = 'hid'");
      await person('dev:k1', caps: 'cc');
      for (final c in ['p:hid', 'p:blocked', 'p:dev:k1']) {
        expect(
          await answer(c, {
            'cl': {'i': 'c-x'},
          }),
          isFalse,
          reason: c,
        );
      }
      // a computer removed since, or never mine, sends none
      for (final from in const [
        (id: 4, key: 'old-key', reg: 1),
        (id: 9, key: 'k', reg: 1),
      ]) {
        expect(
          await answer('p:$old', {
            'm': '',
            'w': 2,
            'cl': {'i': 'c-gone${from.id}'},
          }, from: from),
          isFalse,
        );
      }
      expect([
        for (final (_, c) in io.sent)
          if (c.contains('"cl"')) c,
      ], hasLength(1));
      // a copy of a clear my computer made is never filed here as words
      expect(
        await copy(
          'p:$old',
          _f({
            'm': '',
            'w': 9,
            'cl': {'i': 'c-po1'},
          }),
        ),
        isFalse,
      );
      expect(
        await s.query('messages', where: 'peer_id = ?', whereArgs: [old]),
        hasLength(1),
      );
    }, skip: skip);

    test('never a voice note, a file on the files service, a poll or a timer '
        'under an hour', () async {
      for (final j in <Map<String, Object?>>[
        {'u': 'u-1', 'm': 'a note', 'f': 'AAAA', 'fn': 'x.opus', 'vo': 1},
        {
          'u': 'u-2',
          'm': '',
          'fn': 'x.zip',
          'bl': {'h': 'f1'},
        },
        {'u': 'u-3', 'm': 'note', 'vo': 1, 'mid': 'm1', 'ci': 0, 'ct': 1},
        {'u': 'u-4', 'm': 'hi', 'st': 'fokia:1'},
        {'u': 'u-5', 'm': 'poll', 'pl': {}},
        {'u': 'u-6', 'm': 'short', 'b': 30},
        {'u': 'u-7', 'm': '', 'i': 'AAAA', 'b': 30},
      ]) {
        expect(await answer('p:$old', j), isFalse, reason: '${j['u']}');
        expect(await rows(j['u'] as String), isEmpty);
      }
      expect(io.sent, isEmpty);
    }, skip: skip);

    test('past 120 an hour none goes, and the computer hears so', () async {
      final now = 1_800_000_000_000;
      answerClock = () => now;
      await s.insert('signal_meta', {
        'k': 'own_answers:4:k',
        'v': jsonEncode([for (var i = 0; i < 120; i++) now - i]),
      });
      expect(await answer('p:$old', {'u': 'u-over', 'm': 'over'}), isFalse);
      expect(await rows('u-over'), isEmpty);
      expect(refusals().single['x'], kAnswerTooMany);
    }, skip: skip);

    test('held while the decoy is open; a computer removed meanwhile hands '
        'nothing when it closes, one still listed does', () async {
      app.quietMarkedForTest = true;
      expect(await answer('p:$old', {'u': 'u-h1', 'm': 'later'}), isTrue);
      expect(await rows('u-h1'), isEmpty);
      app.quietMarkedForTest = false;
      told.listed = const [];
      await app.drainOutbox();
      await heldGone();
      expect(await rows('u-h1'), isEmpty);
      expect(await s.query('own_answers_held'), isEmpty);
      told.listed = const [(id: 4, key: 'k', reg: 1)];
      app.quietMarkedForTest = true;
      expect(await answer('p:bob', {'u': 'u-h2', 'm': 'later'}), isTrue);
      app.quietMarkedForTest = false;
      await app.drainOutbox();
      await heldGone();
      expect((await rows('u-h2')).single['direction'], 'out');
      expect(io.sent.where((x) => x.$2.contains('u-h1')), isEmpty);
    }, skip: skip);

    test('a computer\'s picture in slices is gathered, looked at and kept '
        'as mine; another device\'s slice does not join it; it counts '
        'once', () async {
      final jpeg = [0xFF, 0xD8, 0xFF, 0xE0, ...List.filled(20, 7)];
      Map<String, Object?> sl(int i, List<int> d) => {
        'u': 'u-pic',
        'm': 'look',
        'i': base64Encode(d),
        'mid': 'u-pic',
        'ci': i,
        'ct': 2,
        'cr': 1,
        'b': 3600,
        'w': 1,
        'h': 'desk',
      };
      expect(await answer('p:$old', sl(0, jpeg.sublist(0, 12))), isTrue);
      expect(await rows('u-pic'), isEmpty);
      const other = (id: 5, key: 'k5', reg: 1);
      told.listed = const [desk, other];
      expect(
        await answer('p:$old', sl(1, jpeg.sublist(12)), from: other),
        isFalse,
      );
      expect(await rows('u-pic'), isEmpty);
      expect(await answer('p:$old', sl(1, jpeg.sublist(12))), isTrue);
      final r = (await rows('u-pic')).single;
      expect(r['direction'], 'out');
      expect(r['plaintext'], 'look');
      expect(r['sent'], 0);
      expect(r['burn_at'], kAnswerUnseenBurn);
      expect(await File(r['media_path'] as String).readAsBytes(), jpeg);
      expect(p.basename(r['media_path'] as String), startsWith('in_'));
      expect(await s.query('media_chunks'), isEmpty);
      final n = await s.query('signal_meta', where: "k = 'own_answers:4:k'");
      expect(jsonDecode(n.single['v'] as String) as List, hasLength(1));
      // sent again: nothing more
      expect(await answer('p:$old', sl(1, jpeg.sublist(12))), isTrue);
      expect(await rows('u-pic'), hasLength(1));
      expect(refusals(), isEmpty);
    }, skip: skip);

    test('refused, with one word back: a picture that is no jpeg, png or '
        'gif, a sticker of a pack this phone lacks, any picture where words '
        'are refused', () async {
      expect(
        await answer('p:$old', {
          'u': 'u-svg',
          'i': base64Encode(utf8.encode('<svg>a picture</svg>')),
        }),
        isFalse,
      );
      expect(await rows('u-svg'), isEmpty);
      expect(
        await answer('p:$old', {'u': 'u-st', 'm': '', 'st': 'zz:9:1'}),
        isFalse,
      );
      expect(await rows('u-st'), isEmpty);
      for (final (i, d) in ['AAAA', 'AAAB'].indexed) {
        expect(
          await answer('p:carol', {
            'u': 'u-c',
            'i': d,
            'mid': 'u-c',
            'ci': i,
            'ct': 2,
          }),
          isFalse,
        );
      }
      expect(await rows('u-c'), isEmpty);
      expect(await s.query('media_chunks'), isEmpty);
      expect(refusals(), [
        {'c': 'p:$old', 'u': 'u-svg', 'x': kAnswerNotInbox},
        {'c': 'p:$old', 'u': 'u-st', 'x': kAnswerNotInbox},
        {'c': 'p:carol', 'u': 'u-c', 'x': kAnswerNotInbox},
      ]);
      expect(io.sent, isEmpty);
    }, skip: skip);

    test('a computer half sends four at most, the fifth refused before it '
        'counts; what waits unfinished keeps the contacts\' ceiling', () async {
      Map<String, Object?> first(String u) => {
        'u': u,
        'i': base64Encode([0xFF, 0xD8, 0xFF, 0xE0]),
        'mid': u,
        'ci': 0,
        'ct': 2,
      };
      // a contact's files left unfinished, the oldest long ago
      // one commit for the lot: a file db syncs each one on its own
      await s.transaction((_) async {
        for (var i = 0; i < 500; i++) {
          await s.insert('media_chunks', {
            'media_id': 'old-$i',
            'idx': 0,
            'slice': 'AAAA',
            'total': 2,
            'at': i,
            'sender': 'bob',
          });
        }
      });
      for (var i = 0; i < 4; i++) {
        expect(await answer('p:$old', first('u-half$i')), isTrue);
      }
      expect(await answer('p:$old', first('u-half4')), isFalse);
      expect(refusals().single['u'], 'u-half4');
      expect(refusals().single['x'], kAnswerTooMany);
      final n = await s.query('signal_meta', where: "k = 'own_answers:4:k'");
      expect(jsonDecode(n.single['v'] as String) as List, hasLength(4));
      final ids = {
        for (final r in await s.query('media_chunks', columns: ['media_id']))
          r['media_id'],
      };
      expect(ids.length, 500);
      for (var i = 0; i < 4; i++) {
        expect(ids, contains('u-half$i'));
        expect(ids, isNot(contains('old-$i')));
      }
      expect(ids, isNot(contains('u-half4')));
      // another device has its own four
      const other = (id: 5, key: 'k5', reg: 1);
      told.listed = const [desk, other];
      expect(await answer('p:$old', first('u-else'), from: other), isTrue);
    }, skip: skip);

    test('a picture that comes while the decoy is open waits, and is kept '
        'once the pin opens the everyday side', () async {
      final jpeg = [0xFF, 0xD8, 0xFF, 0xE0, ...List.filled(8, 1)];
      app.quietMarkedForTest = true;
      expect(
        await answer('p:$old', {'u': 'u-held', 'i': base64Encode(jpeg)}),
        isTrue,
      );
      expect(await rows('u-held'), isEmpty);
      expect(await s.query('own_answers_held'), hasLength(1));
      app.quietMarkedForTest = false;
      await app.drainOutbox();
      await heldGone();
      expect(await rows('u-held'), hasLength(1));
      expect(await s.query('own_answers_held'), isEmpty);
    }, skip: skip);

    test('while the decoy is open a picture is held whole or refused, '
        'never left waiting, and words keep their room', () async {
      Map<String, Object?> sl(String u, int i) => {
        'u': u,
        'i': base64Encode([0xFF, 0xD8, 0xFF, 0xE0]),
        'mid': u,
        'ci': i,
        'ct': 100,
      };
      Future<void> fill(int to) async {
        final n = (await s.query('own_answers_held')).length;
        await s.transaction((_) async {
          for (var i = n; i < to; i++) {
            await s.insert('own_answers_held', {
              'uid': 'w$to-$i',
              'chat': 'p:bob',
              'frame': '{}',
              'dev': 4,
              'dkey': 'k',
            });
          }
        });
      }

      app.quietMarkedForTest = true;
      // 400 held: 100 slices more would leave words too little room
      await fill(400);
      expect(await answer('p:$old', sl('u-big', 0)), isFalse);
      expect(refusals().single['u'], 'u-big');
      expect(refusals().single['x'], kAnswerNotInbox);
      expect(
        await s.query('signal_meta', where: "k = 'own_answers:4:k'"),
        isEmpty,
      );
      expect(await s.query('own_answers_held'), hasLength(400));
      // room for it whole: held, until words fill the hold anyway
      await s.delete('own_answers_held', where: "uid LIKE 'w400-3%'");
      expect(await answer('p:$old', sl('u-fits', 0)), isTrue);
      expect(await answer('p:$old', sl('u-fits', 1)), isTrue);
      await fill(512);
      expect(await answer('p:$old', sl('u-fits', 2)), isFalse);
      expect(refusals().map((r) => r['u']), ['u-big', 'u-fits']);
      final held = [
        for (final r in await s.query('own_answers_held'))
          if (r['frame'] != '{}') r,
      ];
      expect(held, isEmpty);
      // refused stays refused while the decoy is open, though room came
      expect(await answer('p:$old', sl('u-fits', 3)), isFalse);
      expect(await s.query('own_answers_held'), hasLength(510));
      expect(refusals(), hasLength(2));
      app.quietMarkedForTest = false;
    }, skip: skip);

    // a slice of [u] in [ct] parts, of a small jpeg
    Map<String, Object?> part(String u, int i, {int ct = 2}) {
      final jpeg = [0xFF, 0xD8, 0xFF, 0xE0, ...List.filled(ct * 4, 7)];
      return {
        'u': u,
        'i': base64Encode(jpeg.sublist(i * 4, i == ct - 1 ? null : i * 4 + 4)),
        'mid': u,
        'ci': i,
        'ct': ct,
      };
    }

    List<String?> heard(String u) => [
      for (final r in refusals())
        if (r['u'] == u) r['x'] as String?,
    ];

    test('a try again after a refusal goes, and each refused try hears '
        'once', () async {
      for (var i = 0; i < 4; i++) {
        expect(await answer('p:$old', part('u-r$i', 0)), isTrue);
      }
      expect(await answer('p:$old', part('u-r4', 0)), isFalse);
      // the rest of that try: refused with no more words
      expect(await answer('p:$old', part('u-r4', 1)), isFalse);
      expect(heard('u-r4'), [kAnswerTooMany]);
      // tried again while the four still go: refused, and told again
      expect(await answer('p:$old', part('u-r4', 0)), isFalse);
      expect(heard('u-r4'), [kAnswerTooMany, kAnswerTooMany]);
      // one of the four done: the try again goes whole
      expect(await answer('p:$old', part('u-r0', 1)), isTrue);
      expect(await rows('u-r0'), hasLength(1));
      expect(await answer('p:$old', part('u-r4', 0)), isTrue);
      expect(await answer('p:$old', part('u-r4', 1)), isTrue);
      expect(await rows('u-r4'), hasLength(1));
    }, skip: skip);

    test('a try again whose slice 1 comes before slice 0 goes; within two '
        'minutes of a refusal a later slice is still its rest', () async {
      var now = 1_800_000_000_000;
      answerClock = () => now;
      for (var i = 0; i < 4; i++) {
        expect(await answer('p:$old', part('u-o$i', 0)), isTrue);
      }
      expect(await answer('p:$old', part('u-o4', 0)), isFalse);
      now += 60000;
      expect(await answer('p:$old', part('u-o4', 1)), isFalse);
      expect(await answer('p:$old', part('u-o0', 1)), isTrue);
      // the refused try's last slice a minute ago: past the gap, a new try
      now += 3 * 60000;
      expect(await answer('p:$old', part('u-o4', 1)), isTrue);
      expect(await answer('p:$old', part('u-o4', 0)), isTrue);
      expect(await rows('u-o4'), hasLength(1));
      expect(heard('u-o4'), [kAnswerTooMany]);
    }, skip: skip);

    test(
      'a try again that never sends slice 0 hears its refusal too',
      () async {
        var now = 1_800_000_000_000;
        answerClock = () => now;
        for (var i = 0; i < 4; i++) {
          expect(await answer('p:$old', part('u-v$i', 0)), isTrue);
        }
        expect(await answer('p:$old', part('u-v4', 0, ct: 3)), isFalse);
        now += 3 * 60000;
        // resumed from the slices it thought landed: 1 and 2 alone
        expect(await answer('p:$old', part('u-v4', 1, ct: 3)), isFalse);
        expect(await answer('p:$old', part('u-v4', 2, ct: 3)), isFalse);
        expect(heard('u-v4'), [kAnswerTooMany, kAnswerTooMany]);
      },
      skip: skip,
    );

    test('a picture dropped behind the decoy goes when tried again after '
        'it', () async {
      app.quietMarkedForTest = true;
      expect(await answer('p:$old', part('u-g', 0, ct: 3)), isTrue);
      expect(await answer('p:$old', part('u-g', 1, ct: 3)), isTrue);
      await s.transaction((_) async {
        for (var i = 2; i < 520; i++) {
          await s.insert('own_answers_held', {
            'uid': 'w$i',
            'chat': 'p:bob',
            'frame': '{}',
            'dev': 4,
            'dkey': 'k',
          });
        }
      });
      expect(await answer('p:$old', part('u-g', 2, ct: 3)), isFalse);
      expect(heard('u-g'), [kAnswerNotInbox]);
      await s.delete('own_answers_held', where: "frame = '{}'");
      app.quietMarkedForTest = false;
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 120));
      expect(await rows('u-g'), isEmpty);
      // the same frames again: gathered, not taken for seen
      for (var i = 0; i < 3; i++) {
        expect(await answer('p:$old', part('u-g', i, ct: 3)), isTrue);
      }
      expect(await rows('u-g'), hasLength(1));
    }, skip: skip);

    test('a computer\'s half sent one a trim takes is told, and a try '
        'again goes', () async {
      // half gathered from my computer, the oldest unfinished file here
      await s.insert('media_chunks', {
        'media_id': 'u-lost',
        'idx': 0,
        'slice': '/9j/4A==',
        'total': 2,
        'at': 0,
        'sender': 'oa:4:k',
      });
      await s.insert('signal_meta', {
        'k': 'own_media_open:u-lost',
        'v': 'p:$old',
      });
      await s.transaction((_) async {
        for (var i = 0; i < 500; i++) {
          await s.insert('media_chunks', {
            'media_id': 'c-$i',
            'idx': 0,
            'slice': 'AAAA',
            'total': 2,
            'at': 10 + i,
            'sender': 'bob',
          });
        }
      });
      expect(await answer('p:$old', part('u-next', 0)), isTrue);
      expect(
        await s.query('media_chunks', where: "media_id = 'u-lost'"),
        isEmpty,
      );
      expect(heard('u-lost'), [kAnswerNotInbox]);
      expect(await answer('p:$old', part('u-lost', 0)), isTrue);
      expect(await answer('p:$old', part('u-lost', 1)), isTrue);
      expect(await rows('u-lost'), hasLength(1));
      expect(
        await s.query('signal_meta', where: "k LIKE 'own_media_open:%'"),
        hasLength(1),
      );
    }, skip: skip);

    test('a refusal drops only the refused computer\'s held slices', () async {
      app.quietMarkedForTest = true;
      expect(await answer('p:$old', part('u-own', 0)), isTrue);
      // another device's row of the same uid, as no path writes it now
      await s.insert('own_answers_held', {
        'uid': 'other-row',
        'chat': 'p:$old',
        'frame': _f(part('u-own', 1)),
        'dev': 5,
        'dkey': 'k5',
      });
      await s.transaction((_) async {
        for (var i = 0; i < 446; i++) {
          await s.insert('own_answers_held', {
            'uid': 'w$i',
            'chat': 'p:bob',
            'frame': '{}',
            'dev': 4,
            'dkey': 'k',
          });
        }
      });
      expect(await answer('p:$old', part('u-own', 1)), isFalse);
      final left = [
        for (final r in await s.query('own_answers_held'))
          if (r['frame'] != '{}') r['uid'],
      ];
      expect(left, ['other-row']);
      app.quietMarkedForTest = false;
    }, skip: skip);

    test('behind the decoy a computer half sends four at most too', () async {
      app.quietMarkedForTest = true;
      for (var i = 0; i < 4; i++) {
        expect(await answer('p:$old', part('u-d$i', 0)), isTrue);
      }
      expect(await answer('p:$old', part('u-d4', 0)), isFalse);
      expect(heard('u-d4'), [kAnswerTooMany]);
      // a whole one is no half sent one
      expect(
        await answer('p:$old', {
          'u': 'u-dw',
          'i': base64Encode([0xFF, 0xD8, 0xFF, 0xE0]),
        }),
        isTrue,
      );
      app.quietMarkedForTest = false;
    }, skip: skip);

    test('behind the decoy a held picture\'s later slices leave words their '
        'room', () async {
      app.quietMarkedForTest = true;
      expect(await answer('p:$old', part('u-w', 0, ct: 3)), isTrue);
      await s.transaction((_) async {
        for (var i = 1; i < 448; i++) {
          await s.insert('own_answers_held', {
            'uid': 'w$i',
            'chat': 'p:bob',
            'frame': '{}',
            'dev': 4,
            'dkey': 'k',
          });
        }
      });
      expect(await answer('p:$old', part('u-w', 1, ct: 3)), isFalse);
      expect(heard('u-w'), [kAnswerNotInbox]);
      expect(await answer('p:$old', {'u': 'u-words', 'm': 'still'}), isTrue);
      app.quietMarkedForTest = false;
    }, skip: skip);

    // the phone's own send runs as the outbox's does: tor up here
    void sends() {
      final was = appState.sendMode;
      appState.sendModeForTest = 'fast';
      addTearDown(() => appState.sendModeForTest = was);
    }

    test('a computer\'s real photo is cleaned on the phone\'s own send, its '
        'tags and place left behind', () async {
      sends();
      final raw = File('test/fixtures/gallery_gps.jpg').readAsBytesSync();
      const traces = ['samsung', 'SM-S918B', 'GPSLatitude', 'xmpmeta'];
      bool holds(List<int> b) {
        final t = latin1.decode(b, allowInvalid: true);
        return traces.any(t.contains) ||
            t.contains('\x01\x00\x02\x00\x02\x00\x00\x00N\x00');
      }

      expect(holds(raw), isTrue);
      expect(
        await answer('p:$old', {'u': 'u-real', 'i': base64Encode(raw)}),
        isTrue,
      );
      final f = File((await rows('u-real')).single['media_path'] as String);
      expect(p.basename(f.path), endsWith('.jpg'));
      for (var i = 0; i < 50 && holds(await f.readAsBytes()); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      final b = await f.readAsBytes();
      expect(holds(b), isFalse);
      expect(b.take(2), [0xFF, 0xD8]);
      expect(refusals(), isEmpty);
    }, skip: skip);

    test('a computer\'s gif is kept and sent as a gif', () async {
      sends();
      final gif = img.encodeGif(img.Image(width: 4, height: 4));
      expect(
        await answer('p:$old', {'u': 'u-gif', 'i': base64Encode(gif)}),
        isTrue,
      );
      final path = (await rows('u-gif')).single['media_path'] as String;
      expect(p.basename(path), endsWith('.gif'));
      // the send reads 'gf' from the name
      expect(quietMedia(path), isTrue);
      expect(await cleanSavedPhoto(path), isNotNull);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect((await File(path).readAsBytes()).take(3), utf8.encode('GIF'));
    }, skip: skip);

    test('my phone tells my devices it passes on', () async {
      await ownTellMeForTest();
      final me = told.ops.where((o) => o.$1 == 'profile').single.$3;
      expect(me['po'], isTrue);
      expect(me['om'], isTrue);
      expect(me.containsKey('oa'), isFalse);
    }, skip: skip);
  });

  group('a computer whose phone passes on', () {
    const old = 'old-friend';
    void desk({bool passes = true}) {
      linkedRoleForTest = true;
      passOnForTest = passes;
    }

    Future<Object?> seal(String to, String f, {bool settled = false}) async {
      try {
        await signalSeal(to, f, onlySettled: settled);
      } catch (e) {
        return e;
      }
      return null;
    }

    test('words it cannot send itself go to the phone as they came, and the '
        'row stays the phone\'s', () async {
      desk();
      const f = 'halo/1:{"m":"hello","w":1,"u":"u-c1","h":"me"}';
      final e = await seal(old, f);
      expect(e, isA<DeviceHanded>());
      expect(deviceSealOutcome(e!), 'parked');
      expect(told.answers, [('p:$old', f)]);
      expect(await ownHandedUids(s), {'u-c1'});
      // a reaction goes too, and is no row of the outbox's
      const r = 'halo/1:{"r":{"u":"u-c1","e":"x"}}';
      expect(await seal(old, r), isA<DeviceHanded>());
      expect(await ownHandedUids(s), {'u-c1'});
    }, skip: skip);

    test(
      'without the phone\'s word, a file, a typing frame, screenshots '
      'blocked, one who never wrote back, an inbox chat: nothing handed',
      () async {
        desk(passes: false);
        const text = 'halo/1:{"m":"hi","u":"u-1"}';
        expect(await seal(old, text), isA<DeviceCannotReach>());
        passOnForTest = true;
        expect(
          await seal(old, 'halo/1:{"m":"","u":"u-2","f":"AAAA","fn":"a.pdf"}'),
          isA<DeviceCannotReach>(),
        );
        expect(await seal(old, text, settled: true), isA<DeviceCannotReach>());
        expect(await seal('carol', text), isA<DeviceCannotReach>());
        expect(await seal('quiet', text), isA<DeviceCannotReach>());
        devInboxForTest = true;
        await inbox('answered', 'open');
        expect(await seal('answered', text), isA<DeviceCannotReach>());
        expect(await app.passesOnHere('answered'), isFalse);
        expect(told.answers, isEmpty);
        expect(await ownHandedUids(s), isEmpty);
      },
      skip: skip,
    );

    test(
      'the outbox hands a row the phone never had, and never sends a '
      'handed one again; the phone\'s copy or its refusal let it go',
      () async {
        desk();
        io = _SealIo();
        app = await start();
        Future<void> row(String u) => s.insert('messages', {
          'peer_id': old,
          'direction': 'out',
          'plaintext': 'from here $u',
          'sent_at': 1,
          'msg_uid': u,
          'sent': 0,
        });
        await row('u-new');
        await row('u-had');
        await s.insert('signal_meta', {
          'k': '${kOwnHandedMeta}u-had',
          'v': '${DateTime.now().millisecondsSinceEpoch}',
        });
        await app.drainOutbox();
        await Future<void>.delayed(const Duration(milliseconds: 120));
        final handed = [for (final (_, f) in told.answers) f];
        expect(handed.where((f) => f.contains('u-new')), hasLength(1));
        expect(handed.where((f) => f.contains('u-had')), isEmpty);
        expect(await ownHandedUids(s), {'u-new', 'u-had'});
        // handed is not sent: the phone's copy says that
        expect((await rows('u-new')).single['sent'], 0);
        // a second pass hands it no more
        await app.drainOutbox();
        await Future<void>.delayed(const Duration(milliseconds: 120));
        expect(told.answers, hasLength(1));
        // the phone's copy: it went
        expect(await copy('p:$old', _f({'u': 'u-new', 'm': 'x'})), isTrue);
        expect((await rows('u-new')).single['sent'], 1);
        // its refusal: not sent, and a tap tries again as things stand then
        expect(
          await op('answer', 'p:$old', {'u': 'u-had', 'x': 'inbox'}),
          isTrue,
        );
        expect((await rows('u-had')).single['sent'], kNotSent);
        expect(await ownHandedUids(s), isEmpty);
      },
      skip: skip,
    );

    test(
      'a picture, a sticker and a file go to a phone that takes them, '
      'as they came; never to one that does not, never a voice note',
      () async {
        desk();
        const pic =
            'halo/1:{"m":"","w":1,"u":"u-p1","i":"AAAA","mid":"u-p1",'
            '"ci":0,"ct":2,"h":"me"}';
        expect(await seal(old, pic), isA<DeviceCannotReach>());
        expect(told.answers, isEmpty);
        mediaOnForTest = true;
        expect(await seal(old, pic), isA<DeviceHanded>());
        expect(told.answers.single, ('p:$old', pic));
        expect(await ownHandedUids(s), {'u-p1'});
        const st = 'halo/1:{"m":"","u":"u-s1","st":"fokia:3:1"}';
        expect(await seal(old, st), isA<DeviceHanded>());
        const voice =
            'halo/1:{"m":"","u":"u-v1","f":"AAAA","fn":"v.opus","vo":1}';
        expect(await seal(old, voice), isA<DeviceCannotReach>());
        expect(told.answers, hasLength(2));
        // his inbox too, when his phone takes them
        devInboxForTest = true;
        devAnswersForTest = true;
        await inbox('answered', 'open');
        expect(await seal('answered', pic), isA<DeviceHanded>());
      },
      skip: skip,
    );

    test('no file goes through the files service from here in a chat the '
        'phone sends for: it goes whole to the phone', () async {
      await person('dropper', caps: 'dv,pq,ty,fb');
      expect(await app.dropsFor('dropper'), isTrue);
      desk();
      expect(await app.handsToPhone('dropper'), isTrue);
      expect(await app.dropsFor('dropper'), isFalse);
      desk(passes: false);
      expect(await app.handsToPhone('dropper'), isFalse);
    }, skip: skip);

    test('a picture sent from here ends parked, every slice handed as the '
        'real wrap made it, the row waiting for the phone\'s copy', () async {
      desk();
      mediaOnForTest = true;
      appState.sendModeForTest = 'fast';
      final f = File(p.join(docs.path, 'note.pdf'))
        ..writeAsBytesSync(List.filled(20000, 65));
      final r = await sendChunkedMediaTo(
        peerId: old,
        peerOnion: '',
        backPaired: true,
        needPow: false,
        path: f.path,
        msgUid: 'u-send',
        fileName: 'note.pdf',
        sender: const SenderInfo(
          haloId: 'me',
          edPub: 'e',
          onion: 'o',
          xPub: 'x',
        ),
        progressKey: old,
      );
      expect(r, 'parked');
      expect(told.answers, hasLength(2));
      for (final (_, w) in told.answers) {
        expect(w, contains('"fn":"note.pdf"'));
      }
      expect(await ownHandedUids(s), {'u-send'});
    }, skip: skip);

    test('the phone\'s profile says whether it takes pictures and files; '
        'one before it never does', () async {
      linkedRoleForTest = true;
      await op('profile', null, {'h': 'brave-otter-mild', 'om': true});
      expect(app.phoneTakesMedia, isTrue);
      await op('profile', null, {'h': 'brave-otter-mild'});
      expect(app.phoneTakesMedia, isFalse);
    }, skip: skip);

    test(
      'a handed row the phone never speaks of is let go after 30 days',
      () async {
        desk();
        final now = 1_800_000_000_000;
        answerClock = () => now;
        await s.insert('signal_meta', {
          'k': '${kOwnHandedMeta}u-old',
          'v': '${now - const Duration(days: 31).inMilliseconds}',
        });
        await s.insert('signal_meta', {
          'k': '${kOwnHandedMeta}u-young',
          'v': '${now - const Duration(days: 2).inMilliseconds}',
        });
        expect(await ownHandedUids(s), {'u-young'});
      },
      skip: skip,
    );

    test('the phone\'s profile says whether it passes on; a 0.6.1 phone '
        'never does', () async {
      linkedRoleForTest = true;
      await op('profile', null, {'h': 'brave-otter-mild', 'po': true});
      expect(await app.passesOnHere(old), isTrue);
      expect(await app.passesOnHere('carol'), isFalse);
      expect(await app.passesOnHere('quiet'), isFalse);
      await op('profile', null, {'h': 'brave-otter-mild'});
      expect(await app.passesOnHere(old), isFalse);
    }, skip: skip);
  });

  group('a group photo from my phone', () {
    tearDown(() => ownGroupPhotoTake = null);
    final photo = Uint8List.fromList([for (var i = 0; i < 20000; i++) i % 251]);
    final h = sha256.convert(photo).toString();

    test('my phone tells it to my devices in pieces, a removal in one '
        'word, and nothing of a group it does not hold', () async {
      expect(await app.ownGroupPhotoTell('g1', 7, photo), isTrue);
      final ps = [
        for (final o in told.ops)
          if (o.$1 == 'gph') o,
      ];
      expect(ps, hasLength(3));
      expect(ps.every((o) => o.$2 == 'g:g1'), isTrue);
      expect([for (final o in ps) o.$3['i']], [0, 1, 2]);
      expect(ps.first.$3['h'], h);
      expect(ps.first.$3['n'], 3);
      final back = <int>[
        for (final o in ps) ...base64Decode(o.$3['d'] as String),
      ];
      expect(back, photo);
      told.ops.clear();
      expect(await app.ownGroupPhotoTell('g1', 8, null), isTrue);
      expect(told.ops.single.$3, {'v': 8, 'x': 1});
      told.ops.clear();
      expect(await app.ownGroupPhotoTell('nowhere', 9, photo), isFalse);
      expect(told.ops, isEmpty);
    }, skip: skip);

    test('a device joins the pieces, checks the hash and keeps only a newer '
        'one; never on the phone, never of a group it does not hold', () async {
      final kept = <(String, int, Uint8List?)>[];
      ownGroupPhotoTake = (g, v, b) async {
        kept.add((g, v, b));
        return true;
      };
      Map<String, Object?> piece(int i, {int v = 7}) => {
        'v': v,
        'h': h,
        'n': 3,
        'i': i,
        'd': base64Encode(
          photo.sublist(i * 8192, i == 2 ? photo.length : (i + 1) * 8192),
        ),
      };
      // the phone takes none
      expect(await op('gph', 'g:g1', piece(0)), isFalse);
      linkedRoleForTest = true;
      expect(await op('gph', 'g:g1', piece(2)), isTrue);
      expect(await op('gph', 'g:g1', piece(0)), isTrue);
      expect(kept, isEmpty);
      expect(await op('gph', 'g:g1', piece(1)), isTrue);
      expect(kept.single.$1, 'g1');
      expect(kept.single.$2, 7);
      expect(kept.single.$3, photo);
      // the same version again: nothing new
      expect(await op('gph', 'g:g1', piece(0)), isTrue);
      expect(kept, hasLength(1));
      // pieces that do not hash to what they say: kept nowhere
      expect(
        await op('gph', 'g:g1', {
          'v': 9,
          'h': '0' * 64,
          'n': 1,
          'i': 0,
          'd': 'AAAA',
        }),
        isFalse,
      );
      expect(kept, hasLength(1));
      expect(await op('gph', 'g:g1', {'v': 10, 'x': 1}), isTrue);
      expect(kept.last.$3, isNull);
      expect(await op('gph', 'g:g1', {'v': 6, 'x': 1}), isTrue);
      expect(kept, hasLength(2));
      expect(await op('gph', 'g:nowhere', {'v': 11, 'x': 1}), isFalse);
    }, skip: skip);
  });

  group('a computer\'s group message', () {
    late _DeskIo desk;

    Future<void> deskUp() async {
      linkedRoleForTest = true;
      desk = _DeskIo();
      io = desk;
      app = await start();
    }

    Future<Map<String, Object?>> row(String uid) async =>
        (await rows(uid)).single;

    test('every copy waiting for a relay: not sent, its clock not started, '
        'and sent once a relay takes one', () async {
      await deskUp();
      desk.how
        ..['bob'] = const DeviceQueued()
        ..['hid'] = const DeviceQueued()
        ..['old-friend'] = const DeviceQueued();
      expect(
        await app.sendToGroup('g1', 'at six', msgUid: 'gu-1', burnSeconds: 60),
        isTrue,
      );
      expect((await row('gu-1'))['sent'], 0);
      expect((await row('gu-1'))['burn_at'], isNull);
      expect(await ownHandedUids(s), isEmpty);
      // nobody missed it: no owed resend of its own
      expect(await s.query('group_media_owed'), isEmpty);
      await deviceRelayedForTest('gu-1');
      expect((await row('gu-1'))['sent'], 1);
      expect((await row('gu-1'))['burn_at'], isNotNull);
    }, skip: skip);

    test('one member\'s copy taken by a relay: sent at once', () async {
      await deskUp();
      desk.how
        ..['bob'] = const DeviceQueued()
        ..['hid'] = const DeviceCannotReach('hid');
      expect(await app.sendToGroup('g1', 'hi', msgUid: 'gu-2'), isTrue);
      expect((await row('gu-2'))['sent'], 1);
      expect(await ownHandedUids(s), isEmpty);
    }, skip: skip);

    test('the outbox leaves one waiting for a relay unsent, its copies '
        'not doubled by a resend', () async {
      await deskUp();
      for (final m in ['bob', 'hid', 'old-friend']) {
        desk.how[m] = const DeviceQueued();
      }
      expect(await app.sendToGroup('g1', 'later', msgUid: 'gu-3'), isTrue);
      await s.update(
        'messages',
        {'sent_at': 1},
        where: 'msg_uid = ?',
        whereArgs: ['gu-3'],
      );
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 120));
      expect((await row('gu-3'))['sent'], 0);
    }, skip: skip);

    test('handed to the phone: waits for the phone\'s copy, handed once, '
        'the outbox leaves it, the phone\'s copy says it went', () async {
      await deskUp();
      for (final m in ['bob', 'hid', 'old-friend']) {
        desk.how[m] = DeviceCannotReach(m);
      }
      expect(await app.sendToGroup('g1', 'through it', msgUid: 'gu-4'), isTrue);
      expect((await row('gu-4'))['sent'], 0);
      expect(await ownHandedUids(s), {'gu-4'});
      await ownGroupFlushForTest();
      final handed = [
        for (final c in told.copies)
          if (c.$2.contains('gu-4')) c,
      ];
      expect(handed, hasLength(1));
      expect(handed.single.$1, 'g:g1');
      expect(handed.single.$3.toSet(), {'bob', 'hid', 'old-friend'});
      // a pass of the outbox hands it no second time
      await s.update(
        'messages',
        {'sent_at': 1},
        where: 'msg_uid = ?',
        whereArgs: ['gu-4'],
      );
      final seals = desk.sealed.length;
      await app.drainOutbox();
      await Future<void>.delayed(const Duration(milliseconds: 120));
      await ownGroupFlushForTest();
      expect(desk.sealed, hasLength(seals));
      expect(told.copies.where((c) => c.$2.contains('gu-4')), hasLength(1));
      expect((await row('gu-4'))['sent'], 0);
      // the phone sent it: its copy comes back
      expect(
        await copy('g:g1', _f({'u': 'gu-4', 'm': 'through it', 'g': 'g1'})),
        isTrue,
      );
      expect((await row('gu-4'))['sent'], 1);
      expect(await ownHandedUids(s), isEmpty);
    }, skip: skip);

    test('only a text waits for the relay: a group\'s words, poll or '
        'sticker, never a file, a slice or a control', () {
      String f(Map<String, Object?> j) => _f(j);
      expect(deviceTextFrameForTest(f({'u': 'a', 'm': 'x'})), isTrue);
      expect(
        deviceTextFrameForTest(f({'u': 'a', 'm': 'x', 'g': 'g1'})),
        isTrue,
      );
      expect(
        deviceTextFrameForTest(f({'u': 'a', 'pl': [], 'g': 'g1'})),
        isTrue,
      );
      expect(
        deviceTextFrameForTest(f({'u': 'a', 'st': 'p:1:0', 'g': 'g1'})),
        isTrue,
      );
      for (final j in <Map<String, Object?>>[
        {'u': 'a', 'i': 'AAAA', 'g': 'g1'},
        {'u': 'a', 'f': 'AAAA', 'fn': 'a.pdf', 'g': 'g1'},
        {'u': 'a', 'bl': {}, 'g': 'g1'},
        {'u': 'a', 'mid': 'a', 'ci': 0, 'g': 'g1'},
        {
          'gc': {'t': 'rename'},
          'g': 'g1',
        },
        {
          'r': {'u': 'a', 'e': 'x'},
          'g': 'g1',
        },
        {'un': 'a', 'g': 'g1'},
      ]) {
        expect(deviceTextFrameForTest(f(j)), isFalse, reason: '$j');
      }
    });
  });
}
