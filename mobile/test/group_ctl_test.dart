// SPDX-License-Identifier: GPL-3.0-or-later
// group controls are queued per member and go in order, and what missed a
// member is owed. real database methods over rows in maps; signal and the
// wire are stand-ins
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/group_media_send.dart' show kGroupOwedTries;
import 'package:kryfo/main.dart'
    show
        AppState,
        GroupOnPhone,
        HaloDb,
        HaloEngine,
        groupUnsendRow,
        linkedRoleForTest,
        AppStateGroupShots,
        useDatabasesForTest,
        useEngineForTest,
        AppStateOutbox,
        AppStateGroupLanes,
        AppStateRoute,
        AppStateGroups,
        AppStateReceive,
        AppStateRooms;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/outbox.dart';
import 'package:kryfo/polls.dart' show PollSpec;
import 'package:kryfo/restore_undo.dart'
    show kTakenEdit, kTakenUnsend, noteTaken;
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kryfo/wipe.dart' show haloWiping;
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'mem_db.dart';
import 'source_body.dart';

class _Rows extends HaloDb {
  _Rows(this.mem, [super.container]);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
  // its or-clause is past what the map rows read
  @override
  Future<List<Map<String, Object?>>> unsentOutbox({
    Set<String> skip = const {},
  }) async => const [];
}

// signal and the wire: a member with no session has no stored bundle
// either, and a member's route can be down
class _Io extends ArrivalIo {
  final noSession = <String>{};
  final cut = <String>{};
  // an onion that does not answer
  final onionDown = <String>{};
  void Function(String to, String plain)? onSend;

  @override
  Future<String> onionSend(
    String onion,
    String cipher, {
    bool rest = false,
  }) async {
    if (onionDown.contains(onion)) return 'error: down';
    return super.onionSend(onion, cipher, rest: rest);
  }

  @override
  Future<bool> hasSession(String peer) async => !noSession.contains(peer);

  @override
  Future<String> relaySend(int ident, String xPub, String cipher) async {
    final to = cipher.split(' ')[1];
    if (cut.contains(to)) return 'error: down';
    onSend?.call(to, cipher.substring('to $to '.length));
    return super.relaySend(ident, xPub, cipher);
  }

  List<UnwrappedMessage> to(String member) => [
    for (final (_, c) in sent)
      if (c.startsWith('to $member '))
        unwrapMessage(c.substring('to $member '.length)),
  ];

  // what went to [member], in order: a control by its type, a take-back
  // by its uid, a message by its text
  List<String> got(String member) => [
    for (final m in to(member))
      m.unsend != null
          ? 'unsend:${m.unsend}'
          : m.groupControl == null
          ? m.message
          : 'ctl:${m.groupControl!.type}',
  ];
}

class _Engine implements HaloEngine {
  // what went to a room member's key: (to, frame)
  final roomSent = <(String, String)>[];
  @override
  String myXPubkey() => 'x-me';
  @override
  Future<String> roomSend(String priv, String peerPub, String msg) async {
    roomSent.add((peerPub, msg));
    return 'ok';
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

Future<void> _person(MemDb mem, String id) => mem.insert('contacts', {
  'halo_id': id,
  'onion': '',
  'xpub': 'x-$id',
  'first_seen': 1,
  'last_seen': 1,
  'accepted': 1,
  'back_paired': 1,
});

// a group someone else made, with me in it
Future<void> _theirGroup(MemDb mem, String id, List<String> members) async {
  await mem.insert('groups', {
    'group_id': id,
    'name': 'Friends',
    'created_at': 1,
    'is_admin': 0,
    'admin_id': 'someone-else',
  });
  for (final (i, m) in members.indexed) {
    await mem.insert('group_members', {
      'group_id': id,
      'halo_id': m,
      'joined_at': i,
    });
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;
  late MemDb mem;
  late _Rows db;
  late _Io io;
  late AppState app;
  late _Engine engine;

  Future<AppState> start() async {
    final d = _Rows(mem);
    db = d;
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useDatabasesForTest(d, Session(d));
    return AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
  }

  // the outbox's tick, and the passes it starts
  Future<void> tick(AppState a) async {
    await a.drainOutbox();
    await a.ctlPassForTest;
    await a.owedPassForTest;
    await a.ctlPassForTest;
  }

  // every wait is up
  Future<void> due({bool controls = true}) async {
    for (final t in ['group_ctl_out', 'group_media_owed']) {
      if (!controls && t == 'group_ctl_out') continue;
      for (final r in mem.rows(t)) {
        await mem.update(
          t,
          {'next_at': 0},
          where: t == 'group_ctl_out' ? 'id = ?' : 'msg_uid = ? AND member = ?',
          whereArgs: t == 'group_ctl_out'
              ? [r['id']]
              : [r['msg_uid'], r['member']],
        );
      }
    }
  }

  List<String> queued(String member) => [
    for (final r in mem.rows('group_ctl_out'))
      if (r['member'] == member) r['ctl'] as String,
  ];

  setUp(() async {
    docs = Directory.systemTemp.createTempSync('group_ctl');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    useEngineForTest(engine = _Engine());
    mem = MemDb();
    io = _Io();
    for (final p in ['bob', 'carol', 'dave']) {
      await _person(mem, p);
    }
    app = await start();
  });

  tearDown(() {
    haloWiping = false;
    docs.deleteSync(recursive: true);
  });

  group('the roster on an admin text', () {
    // the list on the text bob got with [uid]
    List<String>? rosterOn(String uid) {
      final m = io.to('bob').where((e) => e.msgUid == uid).single;
      expect(m.rosterParticipants == null, m.roster == null, reason: uid);
      return m.roster;
    }

    test(
      'rides once, then only when the members or their cards change',
      () async {
        final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
        await app.ctlPassForTest;
        await app.sendToGroup(g, 't1', msgUid: 't1');
        await app.sendToGroup(g, 't2', msgUid: 't2');
        expect(rosterOn('t1'), ['me', 'bob', 'carol']);
        expect(rosterOn('t2'), isNull);

        await app.addMembersToGroup(g, ['dave']);
        await app.ctlPassForTest;
        await app.sendToGroup(g, 't3', msgUid: 't3');
        await app.sendToGroup(g, 't4', msgUid: 't4');
        expect(rosterOn('t3'), ['me', 'bob', 'carol', 'dave']);
        expect(rosterOn('t4'), isNull);

        await app.removeMembersFromGroup(g, ['carol']);
        await app.ctlPassForTest;
        await app.sendToGroup(g, 't5', msgUid: 't5');
        await app.sendToGroup(g, 't6', msgUid: 't6');
        expect(rosterOn('t5'), ['me', 'bob', 'dave']);
        expect(rosterOn('t6'), isNull);

        // a member's card changed: their new onion goes on the next one
        await mem.update(
          'contacts',
          {'onion': 'o-dave-new'},
          where: 'halo_id = ?',
          whereArgs: ['dave'],
        );
        await app.sendToGroup(g, 't7', msgUid: 't7');
        await app.sendToGroup(g, 't8', msgUid: 't8');
        expect(rosterOn('t7'), ['me', 'bob', 'dave']);
        final m7 = io.to('bob').where((e) => e.msgUid == 't7').single;
        expect(
          m7.rosterParticipants!.firstWhere((p) => p['h'] == 'dave')['o'],
          'o-dave-new',
        );
        expect(rosterOn('t8'), isNull);
      },
    );

    test('a member whose session came up again gets it on the next', () async {
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      await app.sendToGroup(g, 't1', msgUid: 't1');
      await app.owedDueForTest('bob');
      await app.sendToGroup(g, 't2', msgUid: 't2');
      await app.sendToGroup(g, 't3', msgUid: 't3');
      expect(rosterOn('t2'), ['me', 'bob', 'carol']);
      expect(rosterOn('t3'), isNull);
    });

    test('one that reached nobody leaves it for the next', () async {
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      io.down = true;
      await app.sendToGroup(g, 't1', msgUid: 't1');
      io.down = false;
      await app.sendToGroup(g, 't2', msgUid: 't2');
      expect(rosterOn('t2'), ['me', 'bob', 'carol']);
    });

    test('a plain member sends none', () async {
      await _theirGroup(mem, 'g-theirs', ['someone-else', 'me', 'bob']);
      await app.sendToGroup('g-theirs', 't1', msgUid: 't1');
      expect(rosterOn('t1'), isNull);
    });
  });

  group('a member who has not added me back', () {
    // erin has my card on the relay only: what goes to her pair address is
    // parked there until she adds me. fay too, and her onion is down
    Future<void> notBack() async {
      for (final (p, onion) in [('erin', ''), ('fay', 'o-fay')]) {
        await mem.insert('contacts', {
          'halo_id': p,
          'onion': onion,
          'xpub': 'x-$p',
          'first_seen': 1,
          'last_seen': 1,
          'accepted': 1,
          'back_paired': 0,
        });
      }
      io.onionDown.add('o-fay');
    }

    int creates(String m) => io.got(m).where((x) => x == 'ctl:create').length;

    test('gets the create once, and the sends after it bring no more '
        'copies', () async {
      await notBack();
      final g = await app.createGroupAndAnnounce('Trip', [
        'bob',
        'erin',
        'fay',
      ]);
      await app.ctlPassForTest;
      expect(creates('bob'), 1);
      expect(creates('erin'), 1);
      expect(creates('fay'), 1);
      // still owed: she is not in the group until it opens there
      expect(queued('erin'), hasLength(1));
      expect(queued('fay'), hasLength(1));
      for (var i = 0; i < 10; i++) {
        await app.sendToGroup(g, 'm$i', msgUid: 'm$i');
      }
      await due(controls: false);
      await tick(app);
      await due(controls: false);
      await tick(app);
      expect(creates('erin'), 1);
      expect(creates('fay'), 1);
      expect(io.got('bob'), contains('m9'));
    });

    test(
      'its own schedule waits days for the next copy, not minutes',
      () async {
        await notBack();
        await app.createGroupAndAnnounce('Trip', ['bob', 'erin']);
        await app.ctlPassForTest;
        final row = mem.rows('group_ctl_out').single;
        expect(
          row['next_at'] as int,
          greaterThan(
            DateTime.now().millisecondsSinceEpoch +
                const Duration(days: 1).inMilliseconds,
          ),
        );
        // a tick before then sends nothing
        await tick(app);
        expect(creates('erin'), 1);
      },
    );

    test('a route that is down is tried again on its schedule', () async {
      await notBack();
      io.cut.add('erin');
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'erin']);
      await app.ctlPassForTest;
      expect(creates('erin'), 0);
      final row = mem.rows('group_ctl_out').single;
      expect(
        row['next_at'] as int,
        lessThan(
          DateTime.now().millisecondsSinceEpoch +
              const Duration(hours: 1).inMilliseconds,
        ),
      );
      // the route is back: the next try takes the create, once
      io.cut.clear();
      await app.sendToGroup(g, 'm1', msgUid: 'm1');
      expect(creates('erin'), 0);
      await due();
      await tick(app);
      await app.sendToGroup(g, 'm2', msgUid: 'm2');
      await due(controls: false);
      await tick(app);
      expect(creates('erin'), 1);
    });

    test('once she adds me back the create goes at once, then what she '
        'missed', () async {
      await notBack();
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'erin']);
      await app.ctlPassForTest;
      await app.sendToGroup(g, 'early', msgUid: 'e1');
      expect(io.got('erin'), ['ctl:create']);
      // her first frame: she has added me
      final hi = await wrapMessage('', sender: asSender('erin'));
      io.opens['c-hi'] = ('erin', hi);
      await app.receiveOnion(['c-hi']);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      await app.ctlPassForTest;
      await tick(app);
      expect(io.got('erin').where((x) => x == 'ctl:create'), hasLength(2));
      expect(io.got('erin'), contains('early'));
      expect(queued('erin'), isEmpty);
    });
  });

  group('a control', () {
    test('a group made with no route reaches its members once the route is '
        'back, after a restart too', () async {
      io.cut.addAll(['bob', 'carol']);
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      expect(io.got('bob'), isEmpty);
      expect(queued('bob'), hasLength(1));
      expect(queued('carol'), hasLength(1));
      final row = mem.rows('group_ctl_out').first;
      expect(row['tries'], 1);
      expect(
        row['next_at'] as int,
        greaterThan(DateTime.now().millisecondsSinceEpoch),
      );

      // before its wait is up nothing goes
      io.cut.clear();
      await tick(app);
      expect(io.got('bob'), isEmpty);

      // a restart: nothing in memory, the rows on disk
      app = await start();
      await due();
      await tick(app);
      for (final m in ['bob', 'carol']) {
        expect(io.got(m), ['ctl:create'], reason: m);
        final gc = io.to(m).single.groupControl!;
        expect(gc.members, ['me', 'bob', 'carol']);
        expect(gc.name, 'Trip');
        expect(gc.stamp, isNotNull);
      }
      expect(io.to('bob').single.groupId, g);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('a member gets them in the order they were made, each once the one '
        'before went', () async {
      io.cut.add('carol');
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.renameGroupAndAnnounce(g, 'Trip two');
      await app.addMembersToGroup(g, ['dave']);
      await app.ctlPassForTest;
      expect(io.got('bob'), ['ctl:create', 'ctl:rename', 'ctl:add']);
      expect(io.got('dave'), ['ctl:create']);
      expect(io.got('carol'), isEmpty);
      // only the first was tried: the rest wait behind it
      expect(
        [for (final r in mem.rows('group_ctl_out')) r['tries']],
        [1, 0, 0],
      );

      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol'), ['ctl:create', 'ctl:rename', 'ctl:add']);
      expect(io.got('bob'), ['ctl:create', 'ctl:rename', 'ctl:add']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('a newer roster is stamped above the one before', () async {
      final g = await app.createGroupAndAnnounce('Trip', ['bob']);
      await app.ctlPassForTest;
      await app.addMembersToGroup(g, ['carol']);
      await app.ctlPassForTest;
      final first = io.to('bob').first.groupControl!.stamp!;
      final second = io.to('carol').single.groupControl!.stamp!;
      expect(second, greaterThan(first));
      expect(io.to('carol').single.groupControl!.members, [
        'me',
        'bob',
        'carol',
      ]);
    });

    test('a remove reaches the member it takes out, once it can', () async {
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      io.cut.add('carol');
      await app.removeMembersFromGroup(g, ['carol']);
      await app.ctlPassForTest;
      expect(io.got('bob'), ['ctl:create', 'ctl:remove']);
      expect(io.got('carol'), ['ctl:create']);
      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol'), ['ctl:create', 'ctl:remove']);
      expect(io.to('carol').last.groupControl!.members, ['carol']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('one for a member no longer in the group is let go', () async {
      io.cut.add('carol');
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.renameGroupAndAnnounce(g, 'Trip two');
      await app.ctlPassForTest;
      // carol leaves before any of it got to her
      await db.removeGroupMember(g, 'carol');
      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol'), isEmpty);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('a member whose session heals gets what waited at once', () async {
      io.noSession.add('carol');
      await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      expect(io.got('carol'), isEmpty);
      // its wait is far off
      expect(
        mem.rows('group_ctl_out').single['next_at'] as int,
        greaterThan(DateTime.now().millisecondsSinceEpoch),
      );
      io.noSession.clear();
      await app.owedDueForTest('carol');
      await app.ctlPassForTest;
      expect(io.got('carol'), ['ctl:create']);
    });

    test('a try a send forces costs it none of its tries', () async {
      io.cut.add('carol');
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      expect(mem.rows('group_ctl_out').single['tries'], 1);
      // every send, and every owed pass after, tries carol's create first
      for (var i = 0; i < 4; i++) {
        await app.sendToGroup(g, 'm$i', msgUid: 'm$i');
      }
      await due(controls: false);
      await tick(app);
      expect(io.got('carol'), isEmpty);
      expect(mem.rows('group_ctl_out').single['tries'], 1);
    });

    test('a create past its tries is kept, and still goes before what '
        'follows it', () async {
      io.cut.add('carol');
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      await app.sendToGroup(g, 'early', msgUid: 'e1');
      // days of passes on its own schedule
      final id = mem.rows('group_ctl_out').single['id'];
      await mem.update(
        'group_ctl_out',
        {'tries': kGroupOwedTries},
        where: 'id = ?',
        whereArgs: [id],
      );
      await due();
      await tick(app);
      expect(queued('carol'), hasLength(1));
      expect(mem.rows('group_ctl_out').single['tries'], kGroupOwedTries);
      expect(io.got('carol'), isEmpty);

      // carol is back: our next send takes the create to her first
      io.cut.clear();
      expect(await app.sendToGroup(g, 'back', msgUid: 'b1'), isTrue);
      expect(io.got('carol'), ['ctl:create', 'back']);
      expect(queued('carol'), isEmpty);
      await due();
      await tick(app);
      expect(io.got('carol'), ['ctl:create', 'back', 'early']);
      expect(mem.rows('group_media_owed'), isEmpty);
    });

    test('any other control past its tries is let go', () async {
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      io.cut.add('carol');
      await app.renameGroupAndAnnounce(g, 'Trip two');
      await app.ctlPassForTest;
      final id = mem.rows('group_ctl_out').single['id'];
      await mem.update(
        'group_ctl_out',
        {'tries': kGroupOwedTries},
        where: 'id = ?',
        whereArgs: [id],
      );
      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol'), ['ctl:create']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('on a linked device a group is changed on the phone alone: a rename, '
        'add, remove, end, leave or screenshot switch is refused and nothing '
        'goes', () async {
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      linkedRoleForTest = true;
      addTearDown(() => linkedRoleForTest = false);
      final asks = <String, Future<Object?> Function()>{
        'rename': () => app.renameGroupAndAnnounce(g, 'Trip two'),
        'add': () => app.addMembersToGroup(g, ['dave']),
        'remove': () => app.removeMembersFromGroup(g, ['carol']),
        'end': () => app.endGroupAndAnnounce(g),
        'leave': () => app.leaveGroupAndAnnounce(g),
        'shots': () => app.setGroupShots(g, true),
      };
      for (final e in asks.entries) {
        await expectLater(
          e.value(),
          throwsA(isA<GroupOnPhone>()),
          reason: e.key,
        );
      }
      await tick(app);
      expect(io.got('bob'), ['ctl:create']);
      expect(io.got('carol'), ['ctl:create']);
      expect(io.got('dave'), isEmpty);
      expect(mem.rows('group_ctl_out'), isEmpty);
      expect((await db.getGroup(g))?['name'], 'Trip');
      expect(await db.getGroupMembers(g), ['me', 'bob', 'carol']);
      expect((await db.groupShotsOf(g)).on, isFalse);
      // the phone changes it
      linkedRoleForTest = false;
      await app.renameGroupAndAnnounce(g, 'Trip two');
      await tick(app);
      expect(io.got('bob'), ['ctl:create', 'ctl:rename']);
    });

    test('a quiet session queues nothing', () {
      final src = sourceOf('lib/app/state.dart');
      for (final fn in [
        'Future<String> createGroupAndAnnounce(',
        'Future<void> addMembersToGroup(',
        'Future<void> removeMembersFromGroup(',
        'Future<void> renameGroupAndAnnounce(',
        'Future<void> leaveGroupAndAnnounce(',
      ]) {
        final body = bodyOf(src, fn);
        expect(body, contains('sessionQuiet'), reason: fn);
        expect(body, contains('_queueControl('), reason: fn);
        expect(body, isNot(contains('_sendGroupEnvelope(')), reason: fn);
      }
    });
  });

  group('a message', () {
    test('to a member still waiting for the group goes after its create, '
        'never before', () async {
      io.cut.add('carol');
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await app.ctlPassForTest;
      expect(await app.sendToGroup(g, 'meet at 6', msgUid: 't1'), isTrue);
      expect(io.got('bob'), ['ctl:create', 'meet at 6']);
      expect(io.got('carol'), isEmpty);
      // sent, and owed to carol
      expect(mem.rows('messages').single['sent'], 1);
      expect(await db.groupFileReach(g), {'t1': (have: 1, of: 2, gaveUp: 0)});

      // the message's wait is up before the create's: the create still
      // goes first
      io.cut.clear();
      await due(controls: false);
      await tick(app);
      expect(io.got('carol'), ['ctl:create', 'meet at 6']);
      expect(io.got('bob'), ['ctl:create', 'meet at 6']);
      expect(mem.rows('group_media_owed'), isEmpty);
      expect(await db.groupFileReach(g), isEmpty);
    });

    test('right after the group is made goes to everyone at once', () async {
      final g = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      // the create may still be on its way
      expect(await app.sendToGroup(g, 'hi all', msgUid: 't2'), isTrue);
      await app.ctlPassForTest;
      expect(io.got('bob'), ['ctl:create', 'hi all']);
      expect(io.got('carol'), ['ctl:create', 'hi all']);
      expect(mem.rows('group_media_owed'), isEmpty);
    });

    test('a poll and a sticker a member missed reach it as they were, once '
        'its session heals', () async {
      await _theirGroup(mem, 'grp000000001', ['me', 'bob', 'carol']);
      io.noSession.add('carol');
      const poll = PollSpec(options: ['Yes', 'No']);
      expect(
        await app.sendToGroup(
          'grp000000001',
          'Lunch?',
          msgUid: 'p1',
          poll: poll,
        ),
        isTrue,
      );
      expect(
        await app.sendToGroup(
          'grp000000001',
          '🙂',
          msgUid: 's1',
          sticker: 'fokia:1:1',
        ),
        isTrue,
      );
      expect(io.got('carol'), isEmpty);
      expect(await db.groupFileReach('grp000000001'), {
        'p1': (have: 1, of: 2, gaveUp: 0),
        's1': (have: 1, of: 2, gaveUp: 0),
      });

      // still no session: kept, tried, and waits longer
      await due();
      await tick(app);
      expect(io.got('carol'), isEmpty);
      expect(
        [for (final r in mem.rows('group_media_owed')) r['tries']],
        [1, 1],
      );

      io.noSession.clear();
      await due();
      await tick(app);
      final got = {for (final m in io.to('carol')) m.msgUid: m};
      expect(PollSpec.parse(got['p1']!.poll)?.options, ['Yes', 'No']);
      expect(got['p1']!.message, 'Lunch?');
      expect(got['s1']!.sticker, 'fokia:1:1');
      // bob had them already
      expect(io.got('bob'), ['Lunch?', '🙂']);
      expect(mem.rows('group_media_owed'), isEmpty);
    });

    test(
      'one nobody took stays unsent for the outbox, and is owed to no one',
      () async {
        await _theirGroup(mem, 'grp000000001', ['me', 'bob', 'carol']);
        io.cut.addAll(['bob', 'carol']);
        expect(
          await app.sendToGroup('grp000000001', 'hello', msgUid: 'u1'),
          isFalse,
        );
        expect(mem.rows('messages').single['sent'], 0);
        expect(mem.rows('group_media_owed'), isEmpty);
      },
    );

    test('a member who left meanwhile is owed it no more', () async {
      await _theirGroup(mem, 'grp000000001', ['me', 'bob', 'carol']);
      io.cut.add('carol');
      await app.sendToGroup('grp000000001', 'hello', msgUid: 'u2');
      expect(mem.rows('group_media_owed'), hasLength(1));
      await db.removeGroupMember('grp000000001', 'carol');
      expect(mem.rows('group_media_owed'), isEmpty);
    });
  });

  group('an unsend', () {
    const g = 'grp000000001';

    // a message of mine in [group], as the screen keeps it
    Future<void> mine(MemDb m, String uid, {String group = g}) =>
        m.insert('messages', {
          'peer_id': 'me',
          'direction': 'out',
          'plaintext': 'oops',
          'sent_at': 1,
          'msg_uid': uid,
          'group_id': group,
          'sent': 1,
        });

    List<String> unsends(String member) => [
      for (final m in io.to(member))
        if (m.unsend != null) m.unsend!,
    ];

    setUp(() async {
      await _theirGroup(mem, g, ['me', 'bob', 'carol']);
      await mine(mem, 'u1');
    });

    test('reaches a member offline when it was made, after a restart and '
        'once their session heals', () async {
      io.noSession.add('carol');
      await app.unsendInGroup(g, 'u1');
      await app.ctlPassForTest;
      expect(mem.rows('messages'), isEmpty);
      expect(unsends('bob'), ['u1']);
      expect(unsends('carol'), isEmpty);
      expect(mem.rows('group_ctl_out').single['member'], 'carol');

      // a restart: nothing in memory, the row on disk, its wait not up
      app = await start();
      await tick(app);
      expect(unsends('carol'), isEmpty);

      io.noSession.clear();
      await app.owedDueForTest('carol');
      await app.ctlPassForTest;
      expect(unsends('carol'), ['u1']);
      expect(io.to('carol').single.groupId, g);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('goes behind what a member is still to get of the group', () async {
      io.cut.add('carol');
      final mg = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await mine(mem, 'u2', group: mg);
      await app.renameGroupAndAnnounce(mg, 'Trip two');
      await app.unsendInGroup(mg, 'u2');
      await app.ctlPassForTest;
      expect(io.got('bob'), ['ctl:create', 'ctl:rename', 'unsend:u2']);
      expect(io.got('carol'), isEmpty);
      expect(queued('carol'), hasLength(3));

      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol'), ['ctl:create', 'ctl:rename', 'unsend:u2']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('goes once to each, however often it is asked for or tried', () async {
      io.cut.addAll(['bob', 'carol']);
      await app.unsendInGroup(g, 'u1');
      await app.unsendInGroup(g, 'u1');
      await app.ctlPassForTest;
      expect(queued('bob'), hasLength(1));
      expect(queued('carol'), hasLength(1));

      io.cut.remove('bob');
      await app.owedDueForTest('bob');
      await app.ctlPassForTest;
      expect(unsends('bob'), ['u1']);
      // passes, heals, a restart and a message that forces the lanes
      expect(await app.sendToGroup(g, 'after', msgUid: 'a1'), isTrue);
      io.cut.clear();
      for (var i = 0; i < 2; i++) {
        await due();
        await tick(app);
        await app.owedDueForTest('bob');
        await app.owedDueForTest('carol');
        await app.ctlPassForTest;
        app = await start();
      }
      expect(unsends('bob'), ['u1']);
      expect(unsends('carol'), ['u1']);
      expect(io.got('carol'), ['unsend:u1', 'after']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('a member who left before it was made is not queued for; one who '
        'leaves while it waits still gets it', () async {
      await db.removeGroupMember(g, 'bob');
      io.cut.add('carol');
      await app.unsendInGroup(g, 'u1');
      await app.ctlPassForTest;
      expect(queued('bob'), isEmpty);
      expect(queued('carol'), hasLength(1));

      // the phones out there keep a group's messages after a leave, and
      // still act on a take-back
      final leave = await wrapMessage(
        '',
        groupId: g,
        groupControl: const GroupControl(type: 'leave'),
        sender: asSender('carol'),
      );
      io.opens['c-leave'] = ('carol', leave);
      await app.receiveOnion(['c-leave']);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(await db.getGroupMembers(g), ['me']);
      expect(queued('carol'), hasLength(1));

      io.cut.clear();
      await due();
      await tick(app);
      expect(unsends('bob'), isEmpty);
      expect(unsends('carol'), ['u1']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('a member taken out after it was made still gets it, then the '
        'remove', () async {
      final mg = await app.createGroupAndAnnounce('Trip', ['bob', 'carol']);
      await mine(mem, 'u3', group: mg);
      await app.ctlPassForTest;
      // carol has the group and the message, then is out of reach
      io.cut.add('carol');
      await app.unsendInGroup(mg, 'u3');
      await app.removeMembersFromGroup(mg, ['carol']);
      await app.ctlPassForTest;
      expect(io.got('bob'), ['ctl:create', 'unsend:u3', 'ctl:remove']);

      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol'), ['ctl:create', 'unsend:u3', 'ctl:remove']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('stays through the group\'s delete, its controls do not; a '
        'room\'s goes with it', () async {
      io.cut.add('carol');
      await app.unsendInGroup(g, 'u1');
      await db.queueGroupCtl(
        g,
        ['carol'],
        const GroupControl(type: 'rename', name: 'x'),
        now: 1,
      );
      await app.ctlPassForTest;
      expect(mem.rows('group_ctl_out'), hasLength(2));
      await db.deleteGroup(g);
      expect(queued('carol'), [jsonEncode(groupUnsendRow('u1'))]);
      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol'), ['unsend:u1']);
      expect(mem.rows('group_ctl_out'), isEmpty);

      // a room's keys go with it: nothing of it could go
      await mem.insert('groups', {
        'group_id': 'room00000001',
        'name': 'Room',
        'created_at': 1,
        'is_admin': 0,
        'admin_id': 'k-admin',
        'room_pub': 'k-me',
        'room_priv': 'p-me',
        'expires_at': 1 << 50,
      });
      await db.queueGroupUnsend('room00000001', ['k-bob'], 'r1', now: 1);
      await db.deleteGroup('room00000001');
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('a room\'s go to every member again once a day while it lives and '
        'they are younger than the relays keep them', () async {
      const room = 'room00000001';
      final now = DateTime.now().millisecondsSinceEpoch;
      await mem.insert('groups', {
        'group_id': room,
        'name': 'Room',
        'created_at': 1,
        'is_admin': 0,
        'admin_id': 'k-admin',
        'room_pub': 'k-me',
        'room_priv': 'p-me',
        'expires_at': now + const Duration(days: 3).inMilliseconds,
      });
      for (final m in ['k-me', 'k-bob', 'k-carol']) {
        await mem.insert('group_members', {
          'group_id': room,
          'halo_id': m,
          'joined_at': 0,
        });
      }
      // one who joined after it never saw what it took back
      await mem.insert('group_members', {
        'group_id': room,
        'halo_id': 'k-dave',
        'joined_at': now - 500,
      });
      final d = await db.open();
      await noteTaken(d, 'r1', kTakenUnsend, group: room, at: now - 1000);
      await noteTaken(d, 'r-old', kTakenUnsend, group: room, at: now - 1000);
      await d.update(
        'taken_out',
        {'at': now - const Duration(days: 17).inMilliseconds},
        where: 'msg_uid = ?',
        whereArgs: ['r-old'],
      );
      // an edit and a plain group's unsend have a heal of their own
      await noteTaken(d, 'r2', kTakenEdit, group: room, at: now - 1000);
      await noteTaken(d, 'g1', kTakenUnsend, group: g, at: now - 1000);

      expect(await app.roomUnsendsAgain(nowMs: now), 1);
      await app.ctlPassForTest;
      List<String> sent() => [
        for (final (to, f) in engine.roomSent)
          if (f.contains('r1')) to,
      ]..sort();
      expect(sent(), ['k-bob', 'k-carol']);
      expect(engine.roomSent.where((e) => e.$2.contains('r-old')), isEmpty);
      expect(engine.roomSent.where((e) => e.$2.contains('r2')), isEmpty);
      expect(io.got('bob'), isEmpty);
      // not again the same day, again the next
      expect(await app.roomUnsendsAgain(nowMs: now + 60000), 0);
      expect(
        await app.roomUnsendsAgain(
          nowMs: now + const Duration(days: 1).inMilliseconds,
        ),
        1,
      );
      // the test's clock ran a day ahead of the rows' waits
      await due();
      await app.ctlPassForTest;
      await tick(app);
      expect(sent(), ['k-bob', 'k-bob', 'k-carol', 'k-carol']);
      // an ended room sends none
      await mem.update(
        'groups',
        {'expires_at': now},
        where: 'group_id = ?',
        whereArgs: [room],
      );
      expect(
        await app.roomUnsendsAgain(
          nowMs: now + const Duration(days: 2).inMilliseconds,
        ),
        0,
      );
    });

    test('past its tries it is kept, not tried on its own schedule, and goes '
        'once their session heals', () async {
      io.noSession.add('carol');
      await app.unsendInGroup(g, 'u1');
      await app.ctlPassForTest;
      final id = mem.rows('group_ctl_out').single['id'];
      await mem.update(
        'group_ctl_out',
        {'tries': kGroupOwedTries},
        where: 'id = ?',
        whereArgs: [id],
      );
      io.noSession.clear();
      await due();
      await tick(app);
      expect(unsends('carol'), isEmpty);
      expect(mem.rows('group_ctl_out').single['tries'], kGroupOwedTries);

      await app.owedDueForTest('carol');
      await app.ctlPassForTest;
      expect(unsends('carol'), ['u1']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test(
      'taken back, then the group left at once: the member out of reach '
      'gets the take-back and then the leave, after a restart and a heal',
      () async {
        io.noSession.add('carol');
        await app.unsendInGroup(g, 'u1');
        await app.leaveGroupAndAnnounce(g);
        await app.ctlPassForTest;
        expect(io.got('bob'), ['unsend:u1', 'ctl:leave']);
        expect(io.got('carol'), isEmpty);
        expect(queued('carol'), hasLength(2));

        app = await start();
        await tick(app);
        expect(io.got('carol'), isEmpty);
        io.noSession.clear();
        await app.owedDueForTest('carol');
        await app.ctlPassForTest;
        expect(io.got('carol'), ['unsend:u1', 'ctl:leave']);
        expect(io.to('carol').first.groupId, g);
        expect(mem.rows('group_ctl_out'), isEmpty);
      },
    );

    test(
      'taken out of the group myself: what I took back still goes',
      () async {
        await _person(mem, 'someone-else');
        io.noSession.add('carol');
        await app.unsendInGroup(g, 'u1');
        await app.ctlPassForTest;
        // the admin speaks for the group while in it
        await mem.insert('group_members', {
          'group_id': g,
          'halo_id': 'someone-else',
          'joined_at': 9,
        });
        final out = await wrapMessage(
          '',
          groupId: g,
          groupControl: const GroupControl(type: 'remove', members: ['me']),
          sender: asSender('someone-else'),
        );
        io.opens['c-out'] = ('someone-else', out);
        await app.receiveOnion(['c-out']);
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(await db.groupExists(g), isFalse);
        expect(queued('carol'), hasLength(1));

        app = await start();
        io.noSession.clear();
        await app.owedDueForTest('carol');
        await app.ctlPassForTest;
        expect(unsends('carol'), ['u1']);
        expect(mem.rows('group_ctl_out'), isEmpty);
      },
    );

    test('a quiet session queues nothing and sends nothing', () async {
      // one queued in the everyday session waits through the quiet one
      io.cut.add('carol');
      await app.unsendInGroup(g, 'u1');
      await app.ctlPassForTest;
      io.cut.clear();
      final dmem = MemDb();
      final decoy = _Rows(dmem, HaloContainer.decoy);
      await _theirGroup(dmem, g, ['me-quiet', 'bob', 'carol']);
      await mine(dmem, 'u4');
      useDatabasesForTest(db, Session(decoy));
      final sent = io.sent.length;
      await app.unsendInGroup(g, 'u4');
      await due();
      await tick(app);
      await app.owedDueForTest('carol');
      await app.ctlPassForTest;
      expect(dmem.rows('messages'), isEmpty);
      expect(dmem.rows('group_ctl_out'), isEmpty);
      expect(io.sent.length, sent);
      expect(mem.rows('group_ctl_out').single['member'], 'carol');
    });

    test('nothing goes while a wipe runs', () async {
      haloWiping = true;
      await app.unsendInGroup(g, 'u1');
      await due();
      await tick(app);
      await app.owedDueForTest('carol');
      await app.ctlPassForTest;
      expect(io.sent, isEmpty);

      // one begun while bob's lane runs: what was on its way lands, the
      // next does not go
      haloWiping = false;
      await mine(mem, 'u6');
      await app.unsendInGroup(g, 'u6');
      await app.ctlPassForTest;
      expect(unsends('bob'), ['u1', 'u6']);
      io.cut.add('bob');
      await mine(mem, 'u7');
      await mine(mem, 'u8');
      await app.unsendInGroup(g, 'u7');
      await app.unsendInGroup(g, 'u8');
      await app.ctlPassForTest;
      io.cut.clear();
      io.onSend = (to, plain) => haloWiping = true;
      await app.owedDueForTest('bob');
      await app.ctlPassForTest;
      expect(unsends('bob'), ['u1', 'u6', 'u7']);
      expect(queued('bob'), hasLength(1));
    });

    test('a hidden group\'s goes from the vault, and waits there while it '
        'is shut', () async {
      const hidden = 'grp00000000h';
      final vmem = MemDb();
      final vault = _Rows(vmem, HaloContainer.vault);
      for (final p in ['bob', 'carol']) {
        await _person(vmem, p);
      }
      await _theirGroup(vmem, hidden, ['me', 'bob', 'carol']);
      await mine(vmem, 'u5', group: hidden);
      final open = await Session.withVault(db, vault);
      useDatabasesForTest(db, open);
      io.cut.add('carol');
      await app.unsendInGroup(hidden, 'u5');
      await app.ctlPassForTest;
      expect(unsends('bob'), ['u5']);
      expect(vmem.rows('group_ctl_out').single['member'], 'carol');
      expect(mem.rows('group_ctl_out'), isEmpty);

      // shut: a restart with the everyday session alone
      io.cut.clear();
      app = await start();
      for (final r in vmem.rows('group_ctl_out')) {
        await vmem.update(
          'group_ctl_out',
          {'next_at': 0},
          where: 'id = ?',
          whereArgs: [r['id']],
        );
      }
      await tick(app);
      await app.owedDueForTest('carol');
      await app.ctlPassForTest;
      expect(unsends('carol'), isEmpty);
      expect(vmem.rows('group_ctl_out'), hasLength(1));

      // open again
      useDatabasesForTest(db, await Session.withVault(db, vault));
      await app.owedDueForTest('carol');
      await app.ctlPassForTest;
      expect(unsends('carol'), ['u5']);
      expect(vmem.rows('group_ctl_out'), isEmpty);
      // and the rows move with the group when it is hidden or shown
      expect(
        sourceOf('lib/vault_life.dart'),
        contains("'group_ctl_out': 'group_id = ?1',"),
      );
    });
  });

  group('an edit or a reaction', () {
    const g = 'grp000000001';

    Future<void> mine(MemDb m, String uid, {String group = g}) =>
        m.insert('messages', {
          'peer_id': 'me',
          'direction': 'out',
          'plaintext': 'first words',
          'sent_at': 1,
          'msg_uid': uid,
          'group_id': group,
          'sent': 1,
        });

    // what of edits and reactions went to [member], in order
    List<String> words(String member) => [
      for (final m in io.to(member))
        if (m.edit != null)
          'edit:${m.edit!.targetUid}:${m.edit!.newText}'
        else if (m.reaction != null)
          'react:${m.reaction!.targetUid}:${m.reaction!.emoji}',
    ];

    setUp(() async {
      await _theirGroup(mem, g, ['me', 'bob', 'carol']);
      await mine(mem, 'u1');
    });

    test('an edit reaches a member offline when it was made, after a '
        'restart, and only the newest wording goes', () async {
      io.cut.add('carol');
      await app.editInGroup(g, 'u1', 'second words');
      await app.ctlPassForTest;
      await app.editInGroup(g, 'u1', 'third words');
      await app.ctlPassForTest;
      expect(words('bob'), ['edit:u1:second words', 'edit:u1:third words']);
      expect(words('carol'), isEmpty);
      expect(queued('carol'), hasLength(1));
      expect(io.to('bob').first.groupId, g);

      // a restart: nothing in memory, the row on disk
      io.cut.clear();
      app = await start();
      await due();
      await tick(app);
      expect(words('carol'), ['edit:u1:third words']);
      expect(io.to('carol').single.groupId, g);
      expect(words('bob'), hasLength(2));
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('a reaction too, and one taken off replaces the one before', () async {
      io.cut.add('carol');
      await app.reactInGroup(g, 'u1', 'x');
      await app.reactInGroup(g, 'u1', '');
      await app.ctlPassForTest;
      expect(words('carol'), isEmpty);
      expect(queued('carol'), hasLength(1));

      io.cut.clear();
      await due();
      await tick(app);
      expect(words('carol'), ['react:u1:']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('an edit and a reaction of one message wait side by side, behind '
        'what the member is still to get', () async {
      io.cut.add('carol');
      await db.queueGroupCtl(
        g,
        ['carol'],
        const GroupControl(type: 'rename', name: 'x'),
        now: 1,
      );
      await app.reactInGroup(g, 'u1', 'x');
      await app.editInGroup(g, 'u1', 'new words');
      await app.ctlPassForTest;
      expect(queued('carol'), hasLength(3));

      io.cut.clear();
      await due();
      await tick(app);
      expect(io.got('carol').first, 'ctl:rename');
      expect(words('carol'), ['react:u1:x', 'edit:u1:new words']);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test('taken back, what waits for it goes with it', () async {
      io.cut.add('carol');
      await app.reactInGroup(g, 'u1', 'x');
      await app.ctlPassForTest;
      await app.editInGroup(g, 'u1', 'new words');
      await app.ctlPassForTest;
      expect(words('bob'), ['react:u1:x', 'edit:u1:new words']);
      expect(queued('carol'), hasLength(2));
      await app.unsendInGroup(g, 'u1');
      await app.ctlPassForTest;
      expect(queued('carol'), [jsonEncode(groupUnsendRow('u1'))]);
    });

    test('a member no longer in the group, or a message no longer here, '
        'is let go', () async {
      await mine(mem, 'u2');
      io.cut.add('carol');
      await app.editInGroup(g, 'u1', 'new words');
      await app.reactInGroup(g, 'u2', 'x');
      await app.ctlPassForTest;
      expect(queued('carol'), hasLength(2));
      await db.deleteMessage('u2');
      await db.removeGroupMember(g, 'carol');
      io.cut.clear();
      await due();
      await tick(app);
      expect(words('carol'), isEmpty);
      expect(mem.rows('group_ctl_out'), isEmpty);
    });

    test(
      'a lane still waiting out its gap is not forced by a new one',
      () async {
        io.cut.add('carol');
        await db.queueGroupCtl(
          g,
          ['carol'],
          const GroupControl(type: 'rename', name: 'x'),
          now: 1,
        );
        await tick(app);
        expect(queued('carol'), hasLength(1));
        expect(mem.rows('group_ctl_out').single['tries'], 1);
        // the route is back, but the lane's gap is not up
        io.cut.clear();
        await app.editInGroup(g, 'u1', 'new words');
        await app.reactInGroup(g, 'u1', 'x');
        await app.ctlPassForTest;
        expect(io.got('carol'), isEmpty);
        expect(words('bob'), ['edit:u1:new words', 'react:u1:x']);
        await due();
        await tick(app);
        expect(io.got('carol').first, 'ctl:rename');
        expect(words('carol'), ['edit:u1:new words', 'react:u1:x']);
      },
    );

    test('a member taken out loses what waits of ours to change, not a '
        'take-back', () async {
      await mine(mem, 'u2');
      io.cut.add('carol');
      await app.editInGroup(g, 'u1', 'new words');
      await app.reactInGroup(g, 'u1', 'x');
      await app.unsendInGroup(g, 'u2');
      await app.ctlPassForTest;
      expect(queued('carol'), hasLength(3));
      await db.removeGroupMember(g, 'carol');
      expect(queued('carol'), [jsonEncode(groupUnsendRow('u2'))]);
    });

    test('a hidden group\'s waits in the vault, never here', () async {
      const hidden = 'grp00000000h';
      final vmem = MemDb();
      final vault = _Rows(vmem, HaloContainer.vault);
      for (final p in ['bob', 'carol']) {
        await _person(vmem, p);
      }
      await _theirGroup(vmem, hidden, ['me', 'bob', 'carol']);
      await mine(vmem, 'u5', group: hidden);
      useDatabasesForTest(db, await Session.withVault(db, vault));
      io.cut.add('carol');
      await app.editInGroup(hidden, 'u5', 'new words');
      await app.reactInGroup(hidden, 'u5', 'x');
      await app.ctlPassForTest;
      expect(words('bob'), ['edit:u5:new words', 'react:u5:x']);
      expect(vmem.rows('group_ctl_out'), hasLength(2));
      expect(mem.rows('group_ctl_out'), isEmpty);

      io.cut.clear();
      for (final r in vmem.rows('group_ctl_out')) {
        await vmem.update(
          'group_ctl_out',
          {'next_at': 0},
          where: 'id = ?',
          whereArgs: [r['id']],
        );
      }
      await tick(app);
      expect(words('carol'), ['edit:u5:new words', 'react:u5:x']);
      expect(vmem.rows('group_ctl_out'), isEmpty);
    });
  });

  group('a roster stamp, on disk', () {
    test('only a newer one is taken, the first one too', () async {
      expect(await db.takeRosterStamp('g1', 200), isTrue);
      expect(await db.takeRosterStamp('g1', 100), isFalse);
      expect(await db.takeRosterStamp('g1', 200), isFalse);
      expect(await db.takeRosterStamp('g1', 300), isTrue);
      expect(mem.rows('group_roster'), [
        {'group_id': 'g1', 'stamp': 300, 'gone': '', 'seq': 0},
      ]);
      // each group keeps its own
      expect(await db.takeRosterStamp('g2', 50), isTrue);
      expect(await db.takeRosterStamp('g1', 250), isFalse);
    });

    test('the keys gone are kept once each, beside the stamp', () async {
      expect(await db.rosterGone('g1'), isEmpty);
      await db.noteRosterGone('g1', ['k1']);
      expect(mem.rows('group_roster').single['stamp'], 0);
      await db.noteRosterGone('g1', ['k2', 'k1', '', 'a,b']);
      expect(await db.rosterGone('g1'), {'k1', 'k2'});
      expect(mem.rows('group_roster').single['gone'], 'k1,k2');
      // a stamp after them keeps them, and they keep the stamp
      expect(await db.takeRosterStamp('g1', 10), isTrue);
      await db.noteRosterGone('g1', ['k3']);
      expect(await db.rosterGone('g1'), {'k1', 'k2', 'k3'});
      expect(await db.takeRosterStamp('g1', 10), isFalse);
      // a roster of ours goes above the one taken
      expect(await db.nextRosterStamp('g1', 5), 11);
      expect(await db.rosterGone('g1'), {'k1', 'k2', 'k3'});
      expect(await db.rosterGone('g2'), isEmpty);
    });

    test(
      'a room frame\'s number counts up from one, each room its own',
      () async {
        await _theirGroup(mem, 'g1', ['me']);
        await _theirGroup(mem, 'g2', ['me']);
        expect(await db.nextRoomSeq('g1'), 1);
        expect(await db.nextRoomSeq('g1'), 2);
        expect(await db.nextRoomSeq('g2'), 1);
        // a roster taken and keys gone leave it where it was, and it them
        expect(await db.takeRosterStamp('g1', 10), isTrue);
        await db.noteRosterGone('g1', ['k1']);
        expect(await db.nextRoomSeq('g1'), 3);
        expect(await db.rosterGone('g1'), {'k1'});
        expect(await db.nextRosterStamp('g1', 5), 11);
      },
    );

    test('goes with the group', () async {
      await _theirGroup(mem, 'grp000000001', ['me', 'bob']);
      await db.nextRoomSeq('grp000000001');
      await db.noteRosterGone('grp000000001', ['k1']);
      expect(await db.takeRosterStamp('grp000000001', 10), isTrue);
      await db.deleteGroup('grp000000001');
      expect(mem.rows('group_roster'), isEmpty);
      expect(await db.takeRosterStamp('grp000000001', 1), isTrue);
      // no number for a room gone, and no row for it either
      await db.deleteGroup('grp000000001');
      await expectLater(db.nextRoomSeq('grp000000001'), throwsStateError);
      expect(mem.rows('group_roster'), isEmpty);
      // the same id made again counts from one
      await _theirGroup(mem, 'grp000000001', ['me', 'bob']);
      expect(await db.nextRoomSeq('grp000000001'), 1);
    });
  });

  test('the outbox sends a poll again as a poll', () async {
    final wrapped = await wrapRedelivery({
      'plaintext': 'Lunch?',
      'msg_uid': 'p1',
      'group_id': 'grp000000001',
      'poll': const PollSpec(options: ['Yes', 'No']).toRow(),
    }, sender: asSender('me'));
    expect(PollSpec.parse(unwrapMessage(wrapped).poll)?.options, ['Yes', 'No']);
  });

  test('made on create and on the upgrades to 60 and 61', () {
    final src = File('lib/app/database.dart').readAsStringSync();
    final version = RegExp(r'version: (\d+),').firstMatch(src)!.group(1)!;
    expect(int.parse(version), greaterThanOrEqualTo(61));
    final create = src.indexOf('onCreate: (db, _) async {');
    final upgrade = src.indexOf('onUpgrade: (db, oldV, newV) async {');
    expect(
      src.substring(create, upgrade),
      contains('await groupCtlTables(db);'),
    );
    expect(
      RegExp(
        r'if \(oldV < 60\) \{[^}]*await groupCtlTables\(db\);',
      ).hasMatch(src.substring(upgrade)),
      isTrue,
    );
    // the room frame number, on a roster table from 60
    expect(
      RegExp(
        r"if \(oldV < 61\) \{[^}]*ALTER TABLE group_roster ADD COLUMN seq ",
      ).hasMatch(src.substring(upgrade)),
      isTrue,
    );
    final db = MemDb();
    expect(db.has('group_ctl_out'), isTrue);
    expect(db.has('group_roster'), isTrue);
  });
}
