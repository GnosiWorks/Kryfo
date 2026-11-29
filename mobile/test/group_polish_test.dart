// SPDX-License-Identifier: GPL-3.0-or-later
// a group opens finished: nothing wrong on screen while it loads, the header
// right from the first frame, faces as everywhere else, timed messages that
// come on when a time is picked, a composer that moves like the 1:1 one and
// a message menu that leaves instead of vanishing. its info page, a contact
// page and the safety number open in their real state, a member you know
// is one tap away, and a map link opens in a maps app without a preview
import 'dart:async';
import 'dart:io';

import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/msg_order.dart' show byWritten, rowWrittenAt;
import 'package:kryfo/widgets/send_hold.dart' show SendHold;
import 'package:kryfo/container.dart';
import 'package:kryfo/drafts.dart'
    show Draft, endProcessForTest, heldDraft, kDraftWait;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        wallKey,
        GroupPreview,
        HaloDb,
        HaloEngine,
        appState,
        linkedRoleForTest,
        ownPhoneIdForTest,
        deviceGroupWaitsForTest,
        themeRevision,
        useDatabasesForTest,
        useEngineForTest,
        AppStateMessages,
        AppStateRoute;
import 'package:kryfo/open_outside.dart';
import 'package:kryfo/polls.dart' show PollVote;
import 'package:kryfo/rooms.dart' show kRoomJoinWait;
import 'package:kryfo/screens/chat_screen.dart' show SearchHead;
import 'package:kryfo/screens/contact_screen.dart';
import 'package:kryfo/screens/group_chat_screen.dart';
import 'package:kryfo/screens/group_info_screen.dart';
import 'package:kryfo/screens/home_screen.dart' show ContactPreview;
import 'package:kryfo/screens/key_verification_screen.dart';
import 'package:kryfo/screens/search_screen.dart';
import 'package:kryfo/search.dart' show SearchKind;
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/voice_mask.dart' show LiveMask;
import 'package:kryfo/widgets/burn_fade.dart' show LeaveFold;
import 'package:kryfo/widgets/chat_parts.dart' show ReactionChip, kChipRoom;
import 'package:kryfo/widgets/empty_chat.dart';
import 'package:kryfo/widgets/halo_switch.dart';
import 'package:kryfo/widgets/kryfo_avatar.dart';
import 'package:kryfo/widgets/link_stub.dart';
import 'package:kryfo/widgets/place_stub.dart';
import 'package:kryfo/widgets/voice_mic.dart'
    show HoldToTalkMic, HoldToTalkMicState, MicGlyph;
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:kryfo/widgets/room_countdown.dart';
import 'package:kryfo/widgets/swipe_to_reply.dart';
import 'package:kryfo/widgets/voice_parts.dart' show VoiceRecordBar;
import 'package:shared_preferences/shared_preferences.dart';

import 'bars_check.dart';
import 'pin_flow_fakes.dart' show app, phone;

const _group = 'g1';
const _anna = 'thumb-behave-boring';
const _bo = 'river-stone-quiet';
// this phone's key in a room, and a joiner's
final _roomPub = 'ab' * 32;
final _joiner = 'cd' * 32;

// a phone's database with one group and the people in it. [gate] holds
// every first read of the group until it completes
class _Db implements HaloDb {
  _Db({
    this.rows = const [],
    this.members = const ['me', _anna],
    this.blocked = const {},
    this.room = false,
  });

  final List<Map<String, Object?>> rows;
  List<String> members;
  // a burner room this phone made, its link already handed out
  final bool room;
  // a room joined off a link, not let in yet: when the join went
  int? joiningAt;
  // the admin on record, and who ended the group
  String? adminId;
  String? endedBy;
  // this phone is a member, not the admin
  bool member = false;
  // when each knock again went
  final knocks = <int?>[];
  final Set<String> blocked;
  Completer<void>? gate;
  // holds the group's whole history, read for its photos
  Completer<void>? history;
  Completer<void>? muting;
  Completer<bool>? verified;

  Future<void> _wait() async {
    final g = gate;
    if (g != null) await g.future;
  }

  // a quiet one keeps a reaction from here on the phone
  HaloContainer box = HaloContainer.everyday;
  @override
  HaloContainer get container => box;

  // the drafts table, as the file keeps it across a process
  final kept = <String, Draft>{};
  @override
  bool get isOpen => true;
  @override
  Future<Draft?> draftOf(String chatId, {required bool group}) async =>
      kept[wallKey(chatId, group: group)];
  @override
  Future<void> putDraft(String chatId, Draft d, {required bool group}) async =>
      kept[wallKey(chatId, group: group)] = d;
  @override
  Future<void> dropDraftRow(String chatId, {required bool group}) async =>
      kept.remove(wallKey(chatId, group: group));

  @override
  Future<Map<String, Object?>?> getGroup(String groupId) async {
    await _wait();
    return {
      'group_id': _group,
      'name': 'Friends',
      'is_admin': joiningAt == null && !member ? 1 : 0,
      'admin_id': adminId,
      if (endedBy != null) ...{'ended_at': 1, 'ended_by': endedBy},
      if (room) ...{
        'joining_at': joiningAt,
        'room_pub': _roomPub,
        'room_priv': 'ef' * 32,
        'creator_pub': _joiner,
        'fc_pk': 'fc' * 32,
        'expires_at': DateTime.now()
            .add(const Duration(hours: 24))
            .millisecondsSinceEpoch,
        'room_seen': 1,
      },
    };
  }

  @override
  Future<bool> groupExists(String groupId) async => true;
  @override
  Future<List<Map<String, Object?>>> searchMessages(
    String? match,
    SearchKind kind, {
    int limit = 300,
  }) async => [];
  @override
  Future<int> nextRoomSeq(String groupId) async => knocks.length;
  // the keys a room listens to, noted before it does
  final listened = <String>{};
  @override
  Future<bool> noteRoomKeys(String groupId, Iterable<String> keys) async {
    listened.addAll(keys);
    return true;
  }

  @override
  Future<String?> getGroupAtmosphere(String groupId) async => null;
  @override
  Future<List<String>> getGroupMembers(String groupId) async {
    await _wait();
    return members;
  }

  @override
  Future<Set<String>> blockedIds() async => blocked;
  // a page as the database gives it: the newest [limit] before a row
  @override
  Future<List<Map<String, Object?>>> groupMessagesPage(
    String groupId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) async {
    final older = [
      for (final r in rows)
        if (beforeRowid == null || (r['rowid'] as int) < beforeRowid) r,
    ];
    return older.sublist(older.length > limit ? older.length - limit : 0);
  }

  // one row by its uid, as a kept quote older than the page reads it,
  // after [quoteGate] when a test holds it
  int quoteReads = 0;
  Completer<void>? quoteGate;
  @override
  Future<Map<String, Object?>?> groupMessageIn(
    String groupId,
    String msgUid,
  ) async {
    quoteReads++;
    final gate = quoteGate;
    if (gate != null) await gate.future;
    for (final r in rows) {
      if (r['msg_uid'] == msgUid && r['group_id'] == groupId) return r;
    }
    return null;
  }

  // the pages held from their oldest, as a reload keeps them
  @override
  Future<List<Map<String, Object?>>> groupMessagesFrom(
    String groupId, {
    required int fromId,
    required int fromAt,
  }) async => [
    for (final r in await loadGroupMessages(groupId))
      if (byWritten(
            rowWrittenAt(r),
            ((r['rowid'] ?? r['id']) as num).toInt(),
            fromAt,
            fromId,
          ) >=
          0)
        r,
  ];

  // the shared page's read: the thread newest first
  @override
  Future<List<Map<String, Object?>>> groupMediaFor(String groupId) async =>
      (await loadGroupMessages(groupId)).reversed.toList();

  @override
  Future<List<Map<String, Object?>>> loadGroupMessages(String groupId) async {
    await _wait();
    final h = history;
    if (h != null) await h.future;
    return [...rows];
  }

  @override
  Future<List<Map<String, Object?>>> groupMessagesAfter(
    String groupId,
    int afterRowid,
  ) async => [
    for (final r in rows)
      if ((r['rowid'] as int) > afterRowid) r,
  ];
  // who reacted to what, '' for this phone
  final reactions = <String, List<MapEntry<String, String>>>{};
  @override
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async => {
    for (final u in msgUids)
      if (reactions[u] case final r?) u: List.of(r),
  };
  @override
  Future<void> addReaction(
    String msgUid,
    String reactor,
    String emoji, {
    int? at,
  }) async {
    final r = reactions.putIfAbsent(msgUid, () => []);
    r.removeWhere((e) => e.key == reactor);
    r.add(MapEntry(reactor, emoji));
  }

  @override
  Future<void> removeReaction(String msgUid, String reactor) async =>
      reactions[msgUid]?.removeWhere((e) => e.key == reactor);
  @override
  Future<Map<String, Map<String, PollVote>>> pollVotesFor(
    List<String> uids,
  ) async => {};
  @override
  Future<Map<String, ({int have, int of, int gaveUp})>> groupFileReach(
    String groupId,
  ) async => {};
  @override
  Future<List<Map<String, Object?>>> pinnedIn({
    String? peerId,
    String? groupId,
  }) async => [];
  @override
  Future<Map<String, Object?>?> shieldFor(String haloId) async => null;
  @override
  Future<bool> isAccepted(String haloId) async => true;
  // the list read again once the group is marked read: the one it had
  @override
  Future<List<Map<String, Object?>>> loadGroups() async => [];
  @override
  Future<void> markRoomSeen(String groupId) async {}
  @override
  Future<void> setRoomJoining(String groupId, int? at) async {
    joiningAt = at;
  }

  // a knock again: [shut] as a vault shut under it
  bool shut = false;
  @override
  Future<bool> restartRoomJoining(String groupId, int at) async {
    if (shut) throw StateError('shut');
    if (joiningAt == null) return false;
    knocks.add(at);
    joiningAt = at;
    return true;
  }

  @override
  Future<bool> failRoomJoining(String groupId, int at) async {
    if (joiningAt != at) return false;
    joiningAt = at - kRoomJoinWait.inMilliseconds;
    return true;
  }

  @override
  Future<void> clearGroupUnread(String groupId) async {}
  @override
  Future<({bool sent, bool delivered})> sendState(String msgUid) async =>
      (sent: false, delivered: false);

  // a person's page
  @override
  Future<Map<String, Object?>?> getContact(String haloId) async {
    await _wait();
    return {
      'halo_id': haloId,
      'nickname': haloId == _anna ? 'Anna' : null,
      'xpub': 'ab' * 32,
      'accepted': 1,
    };
  }

  @override
  Future<List<Map<String, Object?>>> vouchesFor(String haloId) async => [];
  @override
  Future<List<Map<String, Object?>>> mediaFor(String peerId) async => [];
  @override
  Future<int?> firstMessageAt(String peerId) async => null;
  @override
  Future<void> setMuted(String haloId, bool muted) async {
    final m = muting;
    if (m != null) await m.future;
  }

  @override
  Future<bool> isVerified(String haloId) async {
    final v = verified;
    return v == null ? false : await v.future;
  }

  // the key held for them: the one the page was opened with
  @override
  Future<String?> heldKey(String haloId) async => 'cd' * 32;

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

// a knock again listens to the room's creator first, then knocks. the
// relays answer [answer]
class _RoomEngine implements HaloEngine {
  String answer = 'ok';
  final knocked = <String>[];
  @override
  void roomSubscribeBg(String priv, String peerPub) {}
  @override
  String myEdPubkey() => '';
  @override
  String myXPubkey() => '';
  @override
  Future<String> roomSendFirstContact(
    String priv,
    String peerPub,
    String fcPk,
    String msg,
  ) async {
    knocked.add(msg);
    return answer;
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

Map<String, Object?> _in(int rowid, String from, String text) => {
  'rowid': rowid,
  'id': rowid,
  'peer_id': from,
  'group_id': _group,
  'direction': 'in',
  'plaintext': text,
  'msg_uid': 'uid-$rowid',
  'sent': 1,
  'sent_at': DateTime.now()
      .subtract(Duration(minutes: 10 - rowid))
      .millisecondsSinceEpoch,
};

ContactPreview _contact(
  String id, {
  String? nick,
  int? face,
  bool blocked = false,
}) => ContactPreview(
  haloId: id,
  nickname: nick,
  avatarSeed: id,
  avatar: face,
  blocked: blocked,
);

_Db _use(WidgetTester t, _Db db) {
  phone(t);
  useDatabasesForTest(db, Session(db));
  appState.sendModeForTest = 'private';
  appState.setRouteOKForTest(true);
  appState.setTorStatusForTest(TorStatus.reachable);
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  return db;
}

Future<void> _close(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 2));
}

// the size the timed messages line has right now, 0 when it is not there
double _stripFactor(WidgetTester t) {
  final text = find.byKey(const ValueKey('ghost-strip'));
  if (text.evaluate().isEmpty) return 0;
  final size = find.ancestor(of: text, matching: find.byType(SizeTransition));
  return t.widget<SizeTransition>(size.first).sizeFactor.value;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    appState.groups = [];
    appState.contacts = [];
    // the menus close with the lock: it is down here
    lockState.openForTest();
  });

  tearDown(() {
    appState.groups = [];
    appState.contacts = [];
    appState.setTorStatusForTest(TorStatus.off);
  });

  // first in the file: the recorder's lock is shared, and a screen closed
  // without letting it go holds it for every test after
  group('the group mic with nobody to hear it', () {
    late Directory tmp;
    // what the recorder was asked, and the file it wrote
    late List<String> asked;
    String? recording;

    void mock(String channel, Future<Object?> Function(MethodCall)? h) =>
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(MethodChannel(channel), h);

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('group_alone_mic');
      asked = [];
      recording = null;
      mock('plugins.flutter.io/path_provider', (_) async => tmp.path);
      mock('com.llfbandit.record/messages', (c) async {
        asked.add(c.method);
        switch (c.method) {
          case 'create':
            final id = (c.arguments as Map)['recorderId'];
            mock('com.llfbandit.record/events/$id', (_) async => null);
          case 'hasPermission':
            return true;
          case 'start':
            recording = (c.arguments as Map)['path'] as String;
            File(recording!).writeAsBytesSync(List.filled(64, 1));
          case 'stop':
            return recording;
        }
        return null;
      });
    });

    tearDown(() {
      mock('plugins.flutter.io/path_provider', null);
      mock('com.llfbandit.record/messages', null);
      tmp.deleteSync(recursive: true);
    });

    // real file work runs outside the test's clock
    Future<void> settle(WidgetTester t) async {
      for (var i = 0; i < 20; i++) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await t.pump(const Duration(milliseconds: 50));
      }
    }

    // the shred runs in real time after the note is made: turns until the
    // name is gone, however slow the machine
    Future<void> shredded(WidgetTester t, String path) async {
      final clock = Stopwatch()..start();
      while (File(path).existsSync() &&
          clock.elapsed < const Duration(seconds: 20)) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await t.pump(const Duration(milliseconds: 20));
      }
    }

    Future<TestGesture> hold(WidgetTester t) async {
      final g = await t.startGesture(t.getCenter(find.byType(HoldToTalkMic)));
      await t.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await t.pump();
      return g;
    }

    testWidgets('in a room nobody joined, it never opens', (t) async {
      _use(t, _Db(room: true, members: [_roomPub]));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final g = await hold(t);
      await settle(t);
      expect(find.text(l10n.groupChatNobodyToReadIt), findsWidgets);
      expect(asked, isNot(contains('start')));
      expect(find.byType(VoiceRecordBar), findsNothing);
      await g.up();
      await settle(t);
      expect(recording, isNull);
      await t.pump(const Duration(seconds: 4));
      await _close(t);
      // the recorder lets go of the plugin's one lock before the next test
      await settle(t);
    });

    testWidgets('the last one gone while it records: the voice is '
        'shredded, not left behind', (t) async {
      // the disguise made as it records, held until the finger is up
      final made = Completer<LiveMask?>();
      HoldToTalkMicState.startLive = (_) => made.future;
      addTearDown(() => HoldToTalkMicState.startLive = LiveMask.start);
      final db = _use(t, _Db(room: true, members: [_roomPub, _joiner]));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // a recorder an earlier screen left is let go first
      await settle(t);
      final g = await hold(t);
      await settle(t);
      expect(find.byType(VoiceRecordBar), findsOneWidget);
      expect(File(recording!).existsSync(), isTrue);

      // the joiner leaves before the finger comes up
      db.members = [_roomPub];
      appState.chatChanged('group:$_group');
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupChatNobodyHereYet), findsOneWidget);
      await g.up();
      await settle(t);
      // the take waits for its disguise, then goes unsent
      expect(File(recording!).existsSync(), isTrue);
      made.complete(null);
      await shredded(t, recording!);
      expect(find.text(l10n.groupChatNobodyToReadIt), findsWidgets);
      expect(File(recording!).existsSync(), isFalse);
      expect(find.byType(EmptyChat), findsOneWidget);
      await t.pump(const Duration(seconds: 4));
      await _close(t);
      // the recorder lets go of the plugin's one lock before the next test
      await settle(t);
    });
  });

  group('group chat', () {
    testWidgets('a group that goes takes its unsent words, also from a '
        'screen of it still open', (t) async {
      _use(t, _Db(members: ['me', _anna]));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.enterText(find.byType(TextField), 'see you at nine');
      await t.pump();
      addTearDown(endProcessForTest);
      Object? kept() =>
          heldDraft(HaloContainer.everyday, _group, group: true)?.text;
      expect(kept(), 'see you at nine');
      await dropGroupDraft(_group);
      await t.pump();
      expect(kept(), isNull);
      // the screen closing does not write them back
      await _close(t);
      expect(kept(), isNull);
    });

    testWidgets('words and their quote come back after the app was '
        'stopped, and go once sent', (t) async {
      final db = _use(t, _Db(rows: [_in(1, _anna, 'dinner at eight?')]));
      addTearDown(endProcessForTest);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.byIcon(Icons.close_rounded), findsNothing);
      await t.enterText(find.byType(TextField), 'count me in');
      await t.pump();
      // written once typing rests
      expect(db.kept, isEmpty);
      await t.pump(kDraftWait);
      expect(db.kept['group:$_group']?.text, 'count me in');
      db.kept['group:$_group'] = const Draft(
        'count me in',
        replyTo: 'uid-1',
        at: 1,
      );
      // android stops the app: only the file is left
      await _close(t);
      endProcessForTest();
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final field = t.widget<TextField>(find.byType(TextField));
      expect(field.controller!.text, 'count me in');
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      // emptied as a send empties it: the row goes at once
      field.controller!.clear();
      await t.pump();
      expect(db.kept, isEmpty);
      await _close(t);
    });

    testWidgets('leaving writes the draft at once; a screen whose group '
        'the session now keeps elsewhere writes nothing', (t) async {
      final db = _use(t, _Db(members: ['me', _anna]));
      addTearDown(endProcessForTest);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.enterText(find.byType(TextField), 'on the way');
      await t.pump();
      expect(db.kept, isEmpty);
      await _close(t);
      expect(db.kept['group:$_group']?.text, 'on the way');
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // a lock or a hide: the group is another container's now
      db.box = HaloContainer.vault;
      await t.enterText(find.byType(TextField), 'typed after');
      await t.pump(kDraftWait);
      await _close(t);
      expect(db.kept['group:$_group']?.text, 'on the way');
      expect(heldDraft(HaloContainer.vault, _group, group: true), isNull);
    });

    // seventy lines, a minute apart: the page holds the newest sixty
    List<Map<String, Object?>> long() {
      final at = DateTime.now().millisecondsSinceEpoch - 3600000;
      return [
        for (var i = 1; i <= 70; i++)
          {..._in(i, _anna, 'line $i'), 'sent_at': at + i * 60000},
      ];
    }

    testWidgets('a kept quote older than the page comes back from its row, '
        'and stays kept', (t) async {
      final db = _use(t, _Db(rows: long()));
      addTearDown(endProcessForTest);
      db.kept['group:$_group'] = const Draft(
        'that one, yes',
        replyTo: 'uid-1',
        at: 1,
      );
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // the quote's words show once its spoilers are known: a frame later
      await t.pump();
      final field = t.widget<TextField>(find.byType(TextField));
      expect(field.controller!.text, 'that one, yes');
      expect(db.quoteReads, 1);
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      expect(find.text('line 1'), findsOneWidget);
      // left without a touch: the row keeps its quote
      await _close(t);
      expect(db.kept['group:$_group']?.replyTo, 'uid-1');
    });

    testWidgets('opening a group after a stop keeps a timed draft\'s clock', (
      t,
    ) async {
      final db = _use(t, _Db(members: ['me', _anna]));
      addTearDown(endProcessForTest);
      final at = DateTime.now().millisecondsSinceEpoch - 60000;
      db.kept['group:$_group'] = Draft('bring the map', at: at, burnSecs: 3600);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final field = t.widget<TextField>(find.byType(TextField));
      expect(field.controller!.text, 'bring the map');
      await t.pump(kDraftWait);
      await _close(t);
      expect(db.kept['group:$_group']?.burnSecs, 3600);
      expect(db.kept['group:$_group']?.at, at);
    });

    testWidgets('a kept quote of a blocked member\'s message stays in the '
        'draft out of sight, and shows again once they are unblocked', (
      t,
    ) async {
      final blocked = {_anna};
      final db = _use(t, _Db(rows: long(), blocked: blocked));
      addTearDown(endProcessForTest);
      db.kept['group:$_group'] = const Draft(
        'what she said',
        replyTo: 'uid-1',
        at: 1,
      );
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // read, and read again on each load while they stay blocked
      expect(db.quoteReads, isPositive);
      expect(find.byIcon(Icons.close_rounded), findsNothing);
      expect(find.text('line 1'), findsNothing);
      // a word more keeps it too
      await t.enterText(find.byType(TextField), 'what she said, yes');
      await t.pump(kDraftWait);
      expect(db.kept['group:$_group']?.replyTo, 'uid-1');
      await _close(t);
      expect(db.kept['group:$_group']?.text, 'what she said, yes');
      expect(db.kept['group:$_group']?.replyTo, 'uid-1');
      // unblocked: the next open shows it
      blocked.clear();
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      expect(find.text('line 1'), findsOneWidget);
      await _close(t);
      expect(db.kept['group:$_group']?.replyTo, 'uid-1');
    });

    testWidgets('a send before the kept quote is looked up answers no '
        'quote, and the lookup puts none back', (t) async {
      final db = _use(t, _Db(rows: long(), blocked: {_anna}));
      addTearDown(endProcessForTest);
      final gate = Completer<void>();
      db.quoteGate = gate;
      db.kept['group:$_group'] = const Draft(
        'what she said',
        replyTo: 'uid-1',
        at: 1,
      );
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(db.quoteReads, 1);
      final field = t.widget<TextField>(find.byType(TextField));
      expect(field.controller!.text, 'what she said');
      field.onSubmitted!(field.controller!.text);
      await t.pump(const Duration(milliseconds: 300));
      gate.complete();
      await t.pump(const Duration(seconds: 1));
      // the bubble sent quotes nothing, and no bar comes back
      expect(find.text('what she said'), findsOneWidget);
      expect(find.text(l10n.groupChatMessageUnavailable), findsNothing);
      expect(find.byIcon(Icons.close_rounded), findsNothing);
      await _close(t);
    });

    testWidgets('a reply picked while a blocked quote is looked up drops '
        'the kept one', (t) async {
      final at = DateTime.now().millisecondsSinceEpoch;
      final db = _use(
        t,
        _Db(
          rows: [
            ...long(),
            {..._in(71, _bo, 'from bo'), 'sent_at': at},
          ],
          members: ['me', _anna, _bo],
          blocked: {_anna},
        ),
      );
      addTearDown(endProcessForTest);
      final gate = Completer<void>();
      db.quoteGate = gate;
      db.kept['group:$_group'] = const Draft(
        'what she said',
        replyTo: 'uid-1',
        at: 1,
      );
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(db.quoteReads, 1);
      t
          .widget<SwipeToReply>(
            find.ancestor(
              of: find.text('from bo'),
              matching: find.byType(SwipeToReply),
            ),
          )
          .onReply();
      await t.pump(const Duration(milliseconds: 300));
      gate.complete();
      await t.pump(const Duration(seconds: 1));
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      // the bar closed: no quote is left, the blocked one neither
      await t.tap(find.byIcon(Icons.close_rounded));
      await t.pump(kDraftWait);
      await _close(t);
      expect(db.kept['group:$_group']?.text, 'what she said');
      expect(db.kept['group:$_group']?.replyTo, isNull);
    });

    testWidgets('a kept quote of a message gone from the group is let go', (
      t,
    ) async {
      final db = _use(t, _Db(rows: long()));
      addTearDown(endProcessForTest);
      db.kept['group:$_group'] = const Draft(
        'about that',
        replyTo: 'uid-gone',
        at: 1,
      );
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(db.quoteReads, 1);
      expect(find.byIcon(Icons.close_rounded), findsNothing);
      await _close(t);
      expect(db.kept['group:$_group']?.text, 'about that');
      expect(db.kept['group:$_group']?.replyTo, isNull);
    });

    for (final room in [true, false]) {
      testWidgets(
        room
            ? 'a burner room disguises the voice from the start'
            : 'a plain group keeps the voice as it is',
        (t) async {
          _use(t, _Db(room: room, members: ['me', _anna]));
          await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
          await t.pump(const Duration(seconds: 1));
          await t.pump(const Duration(milliseconds: 500));
          expect(t.widget<MicGlyph>(find.byType(MicGlyph)).disguise, room);
          expect(
            t.widget<HoldToTalkMic>(find.byType(HoldToTalkMic)).disguise,
            room,
          );
          await _close(t);
        },
      );
    }

    testWidgets('no empty state while it loads; an empty group gets one', (
      t,
    ) async {
      final db = _use(t, _Db())..gate = Completer<void>();
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(milliseconds: 500));
      expect(find.byType(EmptyChat), findsNothing);
      expect(find.text(l10n.groupChatGroupCreatedSayHi), findsNothing);
      expect(find.text(l10n.groupChatNoMessagesYet), findsNothing);

      db.gate!.complete();
      await t.pump();
      await t.pump(const Duration(milliseconds: 700));
      expect(find.byType(EmptyChat), findsOneWidget);
      expect(find.text(l10n.groupChatGroupCreatedSayHi), findsOneWidget);
      expect(find.text(l10n.groupChatEveryoneHereReads), findsOneWidget);
      await _close(t);
    });

    testWidgets('a room nobody joined says so, and holds what is typed', (
      t,
    ) async {
      final db = _use(t, _Db(room: true, members: [_roomPub]));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupChatNobodyHereYet), findsOneWidget);
      expect(find.text(l10n.groupChatShareTheRoomLink), findsOneWidget);
      expect(find.text(l10n.groupChatEveryoneHereReads), findsNothing);
      expect(find.text(l10n.chatSayHi), findsNothing);

      // nothing is sent, no bubble turns failed, the words stay put
      await t.enterText(find.byType(TextField), 'plan for tonight');
      await t.pump();
      await t.pump(const Duration(milliseconds: 250));
      await t.tap(find.bySemanticsLabel(l10n.commonSend));
      await t.pump();
      expect(find.text(l10n.groupChatNobodyToReadIt), findsOneWidget);
      expect(find.byType(EmptyChat), findsOneWidget);
      expect(
        t.widget<TextField>(find.byType(TextField)).controller!.text,
        'plan for tonight',
      );
      await t.pump(const Duration(seconds: 4));

      // someone joins: the room reads as one with people in it
      db.members = [_roomPub, _joiner];
      appState.chatChanged('group:$_group');
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.chatSayHi), findsOneWidget);
      expect(find.text(l10n.groupChatEveryoneHereReads), findsOneWidget);
      expect(find.text(l10n.groupChatNobodyHereYet), findsNothing);
      await t.enterText(find.byType(TextField), '');
      await _close(t);
    });

    testWidgets('a group everyone else left is not called new', (t) async {
      final was = appState.myId;
      appState.myId = 'me';
      addTearDown(() => appState.myId = was);
      _use(t, _Db(members: ['me']));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupChatNoMessagesYet), findsOneWidget);
      expect(find.text(l10n.groupChatNobodyToReadIt), findsOneWidget);
      expect(find.text(l10n.groupChatGroupCreatedSayHi), findsNothing);
      expect(find.text(l10n.groupChatEveryoneHereReads), findsNothing);
      await _close(t);
    });

    testWidgets('on a linked computer a group of only me and my phone has '
        'nobody to read it, as on the phone', (t) async {
      final was = appState.myId;
      appState.myId = 'desk-own-words';
      linkedRoleForTest = true;
      ownPhoneIdForTest = 'me';
      addTearDown(() {
        appState.myId = was;
        linkedRoleForTest = false;
        ownPhoneIdForTest = null;
      });
      _use(t, _Db(members: ['me']));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupChatNobodyToReadIt), findsOneWidget);
      expect(find.text(l10n.groupChatEveryoneHereReads), findsNothing);
      await _close(t);
    });

    testWidgets('on a linked computer my group words handed to the phone '
        'say so after 30 s; ones waiting for a relay say nothing', (t) async {
      linkedRoleForTest = true;
      ownPhoneIdForTest = 'me';
      deviceGroupWaitsForTest = (uids) async {
        final want = uids.toSet();
        return (
          relay: {'uid-1'}.intersection(want),
          phone: {'uid-3'}.intersection(want),
        );
      };
      addTearDown(() {
        linkedRoleForTest = false;
        ownPhoneIdForTest = null;
        deviceGroupWaitsForTest = null;
      });
      Map<String, Object?> mine(int rowid, String text, Duration ago) => {
        ..._in(rowid, 'me', text),
        'direction': 'out',
        'sent': 0,
        'sent_at': DateTime.now().subtract(ago).millisecondsSinceEpoch,
      };
      _use(
        t,
        _Db(
          rows: [
            // waits for a relay, long past a send's minute
            mine(1, 'by the relay', const Duration(minutes: 5)),
            // handed to the phone a moment ago
            mine(3, 'by the phone', const Duration(seconds: 10)),
          ],
        ),
      );
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final late = find.text(l10n.chatInboxSendsWhenPhoneOnline);
      expect(find.text('by the relay'), findsOneWidget);
      // the phone's is young: its clock only
      expect(late, findsNothing);
      await t.pump(const Duration(seconds: 10));
      expect(late, findsNothing);
      // past 30 s from when it was written
      await t.pump(const Duration(seconds: 12));
      await t.pump(const Duration(milliseconds: 400));
      expect(late, findsOneWidget);
      await _close(t);
    });

    testWidgets('the header is the chat list\'s from the first frame', (
      t,
    ) async {
      final db = _use(t, _Db())..gate = Completer<void>();
      appState.groups = [
        GroupPreview(
          groupId: _group,
          name: 'Hiking crew',
          memberCount: 4,
          isAdmin: false,
          createdAt: DateTime(2026),
        ),
      ];
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump();
      expect(find.text('Hiking crew'), findsOneWidget);
      expect(find.text('H'), findsOneWidget);
      expect(find.text(l10n.groupChatMembers(4)), findsOneWidget);
      expect(find.text('·'), findsNothing);
      db.gate!.complete();
      await _close(t);
    });

    testWidgets('a member shows the face they picked', (t) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello')]));
      appState.contacts = [_contact(_anna, nick: 'Anna', face: 7)];
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final faces = t
          .widgetList<KryfoAvatar>(find.byType(KryfoAvatar))
          .where((a) => a.seed == _anna);
      expect(faces, isNotEmpty);
      expect(faces.every((a) => a.choice == 7), isTrue);
      await _close(t);
    });

    testWidgets('a short reply under a long quote starts where its words '
        'start', (t) async {
      const long =
          'that would be something to have, given that people '
          'mostly install from the store';
      Map<String, Object?> reply(int id, String dir, String text) => {
        ..._in(id, dir == 'in' ? _anna : '', text),
        'direction': dir,
        'reply_to': 'uid-1',
      };
      _use(
        t,
        _Db(
          rows: [
            _in(1, _anna, long),
            reply(2, 'out', 'ok'),
            reply(3, 'in', 'Yeah'),
          ],
        ),
      );
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // the quotes' words show once their spoilers are known: a frame later
      await t.pump();
      for (final word in ['ok', 'Yeah']) {
        final w = t.getRect(find.text(word));
        final q = find
            .text(long)
            .evaluate()
            .map((e) => t.getRect(find.byWidget(e.widget)))
            .where((q) => q.bottom <= w.top + 1)
            .reduce((a, b) => a.bottom > b.bottom ? a : b);
        expect(w.left, lessThanOrEqualTo(q.left), reason: '$word $w under $q');
      }
      await _close(t);
    });

    testWidgets('a long name and a big font stay on the sender line', (
      t,
    ) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello')]));
      appState.contacts = [
        _contact(_anna, nick: 'Anna Maria Magdalena of the long valley road'),
      ];
      await t.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2)),
          child: app(const GroupChatScreen(groupId: _group)),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(t.takeException(), isNull);
      await _close(t);
    });

    testWidgets('picking a burn time turns timed messages on', (t) async {
      _use(t, _Db());
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(_stripFactor(t), 0);

      await t.longPress(find.byKey(const ValueKey('plus')));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text(l10n.chat5Minutes));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(_stripFactor(t), 1);
      await _close(t);
    });

    testWidgets('the timed line grows in, at once with reduced motion', (
      t,
    ) async {
      _use(t, _Db());
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // a hold on the + opens the picker; a time turns timed messages on
      await t.longPress(find.byKey(const ValueKey('plus')));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text(l10n.chat30Seconds));
      await t.pump();
      await t.pump(const Duration(milliseconds: 60));
      final f = _stripFactor(t);
      expect(f, greaterThan(0));
      expect(f, lessThan(1));
      await _close(t);

      // the flame was left on: start again from off
      FlutterSecureStorage.setMockInitialValues({});
      _use(t, _Db());
      await t.pumpWidget(
        app(const GroupChatScreen(groupId: _group), still: true),
      );
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.byKey(const ValueKey('plus')));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text(l10n.chat30Seconds));
      await t.pump(const Duration(milliseconds: 400));
      await t.pump(const Duration(milliseconds: 20));
      expect(_stripFactor(t), 1);
      await _close(t);
    });

    testWidgets('mic and send pop, and swap at once with reduced motion', (
      t,
    ) async {
      double sendScale() {
        // the send button, held for its quiet way too
        final send = find.byType(SendHold);
        final s = find.ancestor(
          of: send,
          matching: find.byType(ScaleTransition),
        );
        return t.widget<ScaleTransition>(s.first).scale.value;
      }

      _use(t, _Db());
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.enterText(find.byType(TextField), 'hi');
      await t.pump();
      await t.pump(const Duration(milliseconds: 60));
      expect(sendScale(), lessThan(1));
      await t.pump(const Duration(milliseconds: 300));
      expect(sendScale(), 1);
      await _close(t);

      _use(t, _Db());
      await t.pumpWidget(
        app(const GroupChatScreen(groupId: _group), still: true),
      );
      await t.pump(const Duration(seconds: 1));
      // the first half left a draft behind
      await t.enterText(find.byType(TextField), '');
      await t.pump(const Duration(seconds: 1));
      await t.enterText(find.byType(TextField), 'hi');
      await t.pump();
      await t.pump(const Duration(milliseconds: 20));
      expect(sendScale(), 1);
      await _close(t);
    });

    // a room always blocks: nothing leaves it, this phone's own included,
    // though its own may still be saved in here; a plain group keeps nothing
    for (final (room, out, kept) in [
      (true, false, true),
      (true, true, true),
      (false, false, false),
    ]) {
      testWidgets('${room ? 'a room' : 'a group'}: '
          '${out ? 'my own' : 'their'} message '
          '${kept ? 'is not copied or forwarded' : 'can be copied'}', (
        t,
      ) async {
        _use(
          t,
          _Db(
            room: room,
            members: room ? [_roomPub, _anna] : ['me', _anna],
            rows: [
              {..._in(1, _anna, 'hello there'), if (out) 'direction': 'out'},
            ],
          ),
        );
        await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
        await t.pump(const Duration(seconds: 1));
        await t.longPress(find.text('hello there'));
        await t.pump(const Duration(milliseconds: 500));
        final card = find.byKey(const ValueKey('group-menu-actions'));
        Finder inCard(String s) =>
            find.descendant(of: card, matching: find.text(s));
        expect(inCard(l10n.commonCopy), kept ? findsNothing : findsOneWidget);
        expect(
          inCard(l10n.groupChatForward),
          kept ? findsNothing : findsOneWidget,
        );
        expect(
          inCard(l10n.commonSave),
          kept && !out ? findsNothing : findsOneWidget,
        );
        expect(
          inCard(l10n.roomShotsMenuNote),
          kept && !out ? findsOneWidget : findsNothing,
        );
        await _close(t);
      });
    }

    testWidgets('the menu: reactions above, actions under, and it leaves', (
      t,
    ) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello there')]));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final bubble = t.getRect(find.text('hello there'));
      await t.longPress(find.text('hello there'));
      await t.pump(const Duration(milliseconds: 500));
      final bar = find.byKey(const ValueKey('group-menu-reactions'));
      final card = find.byKey(const ValueKey('group-menu-actions'));
      expect(t.getRect(bar).bottom, lessThanOrEqualTo(bubble.top));
      expect(t.getRect(card).top, greaterThanOrEqualTo(bubble.bottom));

      // a tap outside: it fades away, then it is gone
      await t.tapAt(const Offset(300, 650));
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      expect(bar, findsOneWidget);
      await t.pump(const Duration(milliseconds: 200));
      expect(bar, findsNothing);
      await _close(t);
    });

    // the group over a list, as the app opens it, with its menu up
    Future<void> menuOver(WidgetTester t, {bool still = false}) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello there')]));
      final group = MaterialPageRoute<void>(
        builder: (_) => const GroupChatScreen(groupId: _group),
      );
      await t.pumpWidget(
        app(
          Builder(
            builder: (c) => TextButton(
              onPressed: () => Navigator.push(c, group),
              child: const Text('list'),
            ),
          ),
          still: still,
        ),
      );
      await t.tap(find.text('list'));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.text('hello there'));
      await t.pump(const Duration(milliseconds: 500));
    }

    for (final still in [false, true]) {
      testWidgets('system back folds the menu first, then leaves the group'
          '${still ? ', reduced motion' : ''}', (t) async {
        await menuOver(t, still: still);
        final bar = find.byKey(const ValueKey('group-menu-reactions'));
        expect(bar, findsOneWidget);
        await t.binding.handlePopRoute();
        await t.pump();
        await t.pump(const Duration(milliseconds: 300));
        expect(bar, findsNothing);
        expect(find.byType(GroupChatScreen), findsOneWidget);
        await t.binding.handlePopRoute();
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        expect(find.byType(GroupChatScreen), findsNothing);
        expect(bar, findsNothing);
        await _close(t);
      });
    }

    testWidgets('the menu goes with its group when it is popped by code', (
      t,
    ) async {
      await menuOver(t);
      final bar = find.byKey(const ValueKey('group-menu-reactions'));
      expect(bar, findsOneWidget);
      Navigator.of(t.element(find.byType(GroupChatScreen))).pop();
      await t.pump();
      expect(bar, findsNothing);
      await t.pump(const Duration(seconds: 1));
      expect(find.text('list'), findsOneWidget);
      await _close(t);
    });

    testWidgets('a long message keeps its menu on the screen', (t) async {
      // tall with room only above it, taller than the screen, and scrolled
      // so its top is gone
      for (final (words, lift) in [(120, 0.0), (400, 0.0), (400, 300.0)]) {
        final long = List.filled(words, 'word').join(' ');
        _use(t, _Db(rows: [_in(1, _anna, long)]));
        await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
        await t.pump(const Duration(seconds: 1));
        final screen =
            Offset.zero & t.view.physicalSize / t.view.devicePixelRatio;
        if (lift > 0) {
          await t.drag(find.text(long), Offset(0, -lift));
          await t.pump(const Duration(seconds: 1));
        }
        final seen = t.getRect(find.text(long)).intersect(screen);
        await t.longPressAt(seen.center);
        await t.pump(const Duration(milliseconds: 500));
        final card = t.getRect(
          find.byKey(const ValueKey('group-menu-actions')),
        );
        final bar = t.getRect(
          find.byKey(const ValueKey('group-menu-reactions')),
        );
        expect(card.top, greaterThanOrEqualTo(0));
        expect(card.bottom, lessThanOrEqualTo(screen.bottom));
        expect(bar.top, greaterThanOrEqualTo(0));
        expect(bar.bottom, lessThanOrEqualTo(card.top));
        await _close(t);
      }
    });

    testWidgets('no menu once the lock is up as the keyboard goes', (t) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello there')]));
      lockState.openForTest(enabled: true);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.byType(TextField));
      t.view.viewInsets = const FakeViewPadding(bottom: 600);
      addTearDown(t.view.resetViewInsets);
      await t.pump();
      await t.longPress(find.text('hello there'));
      // the keyboard is on its way down when the lock goes up
      lockState.lock();
      final buzzed = <Object?>[];
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'HapticFeedback.vibrate') buzzed.add(call);
          return null;
        },
      );
      addTearDown(
        () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      t.view.resetViewInsets();
      for (var i = 0; i < 20; i++) {
        await t.pump(const Duration(milliseconds: 16));
        expect(
          find.byKey(const ValueKey('group-menu-reactions')),
          findsNothing,
        );
      }
      expect(buzzed, isEmpty, reason: 'the menu never started');
      lockState.openForTest();
      await _close(t);
    });

    testWidgets('reduced motion: the menu goes at once', (t) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello there')]));
      await t.pumpWidget(
        app(const GroupChatScreen(groupId: _group), still: true),
      );
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.text('hello there'));
      await t.pump(const Duration(milliseconds: 500));
      final bar = find.byKey(const ValueKey('group-menu-reactions'));
      expect(bar, findsOneWidget);
      await t.tapAt(const Offset(300, 650));
      await t.pump();
      expect(bar, findsNothing);
      await _close(t);
    });
  });

  group('reactions', () {
    // anna's message with her thumb on it, kept on this phone
    _Db thumbed(WidgetTester t) {
      final db = _use(t, _Db(rows: [_in(1, _anna, 'hello there')]))
        ..box = HaloContainer.decoy;
      db.reactions['uid-1'] = [const MapEntry(_anna, '👍')];
      return db;
    }

    testWidgets('a chip takes a tap: the same one from here, then off', (
      t,
    ) async {
      for (final (locale, scale) in [
        (const Locale('en'), 1.0),
        (const Locale('ar'), 1.0),
        (const Locale('en'), 1.3),
      ]) {
        setL10nLocale(locale);
        t.platformDispatcher.textScaleFactorTestValue = scale;
        final db = thumbed(t);
        await t.pumpWidget(
          app(const GroupChatScreen(groupId: _group), locale: locale),
        );
        await t.pump(const Duration(seconds: 1));
        final chip = find.byType(ReactionChip);
        final two = find.descendant(of: chip, matching: find.text('2'));
        expect(chip, findsOneWidget);
        expect(two, findsNothing);
        // on her side of the bubble, whichever way the page reads
        final rtl = locale.languageCode == 'ar';
        final words = t.getRect(find.text('hello there'));
        final at = t.getCenter(chip);
        expect(rtl ? at.dx > words.center.dx : at.dx < words.center.dx, true);
        expect(at.dy, greaterThan(words.bottom));

        await t.tap(chip);
        await t.pump();
        await t.pump(const Duration(milliseconds: 500));
        expect(two, findsOneWidget, reason: '$locale x$scale');
        expect(
          db.reactions['uid-1']!.any((e) => e.key == '' && e.value == '👍'),
          isTrue,
        );
        await t.tap(chip);
        await t.pump();
        await t.pump(const Duration(milliseconds: 500));
        expect(two, findsNothing);
        expect(db.reactions['uid-1']!.any((e) => e.key == ''), isFalse);
        expect(t.takeException(), isNull);
        await _close(t);
        t.platformDispatcher.clearTextScaleFactorTestValue();
        setL10nLocale(const Locale('en'));
      }
    });

    testWidgets('the first one eases its room open, at once when still', (
      t,
    ) async {
      for (final still in [false, true]) {
        final db = _use(t, _Db(rows: [_in(1, _anna, 'hello there')]));
        await t.pumpWidget(
          app(const GroupChatScreen(groupId: _group), still: still),
        );
        await t.pump(const Duration(seconds: 1));
        double row() => t
            .getSize(
              find
                  .ancestor(
                    of: find.text('hello there'),
                    matching: find.byType(LeaveFold),
                  )
                  .first,
            )
            .height;
        final before = row();
        db.reactions['uid-1'] = [const MapEntry(_anna, '👍')];
        appState.chatChanged('group:$_group');
        final seen = <double>[];
        for (var i = 0; i < 60; i++) {
          await t.pump(const Duration(milliseconds: 16));
          seen.add(row());
        }
        final after = row();
        expect(find.byType(ReactionChip), findsOneWidget);
        expect(after, closeTo(before + kChipRoom, 0.01));
        final between = seen.where((h) => h > before + 0.5 && h < after - 0.5);
        expect(between, still ? isEmpty : isNotEmpty, reason: 'still: $still');
        await _close(t);
      }
    });
  });

  group('a room not let in yet', () {
    // a room joined [ago] back, as the chat list has it
    _Db joined(WidgetTester t, Duration ago) {
      final at = DateTime.now().subtract(ago).millisecondsSinceEpoch;
      final db = _use(t, _Db(room: true, members: [_roomPub, _joiner]))
        ..joiningAt = at;
      appState.groups = [
        GroupPreview(
          groupId: _group,
          name: 'Friends',
          memberCount: 2,
          isAdmin: false,
          createdAt: DateTime(2026),
          expiresAt: DateTime.now()
              .add(const Duration(hours: 24))
              .millisecondsSinceEpoch,
          joiningAt: at,
        ),
      ];
      return db;
    }

    // how far the composer has grown in, 1 when it is all there
    double composer(WidgetTester t) => t
        .widget<SizeTransition>(
          find
              .ancestor(
                of: find.byType(TextField),
                matching: find.byType(SizeTransition),
              )
              .first,
        )
        .sizeFactor
        .value;

    testWidgets('it waits: no composer, no count, nothing to send', (t) async {
      joined(t, Duration.zero);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump();
      // from the first frame, as the chat list knew it
      expect(find.text(l10n.roomJoinWaitingToJoin), findsOneWidget);
      expect(find.byType(RoomCountdown), findsNothing);
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinWaitingFor('Friends')), findsOneWidget);
      expect(find.text(l10n.roomJoinWaitingLine), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(find.bySemanticsLabel(l10n.commonSend), findsNothing);
      expect(find.byType(HoldToTalkMic), findsNothing);
      expect(find.byType(RoomCountdown), findsNothing);
      expect(find.text(l10n.chatSayHi), findsNothing);
      // and no info page with a member list nobody has confirmed
      await t.tap(find.text('Friends'));
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(GroupInfoScreen), findsNothing);
      await _close(t);
    });

    testWidgets('the wait runs out: not answering, try again or leave', (
      t,
    ) async {
      // just before the end of the wait
      joined(t, kRoomJoinWait - const Duration(milliseconds: 300));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(milliseconds: 100));
      expect(find.text(l10n.roomJoinWaitingFor('Friends')), findsOneWidget);
      expect(find.text(l10n.roomJoinNoAnswer), findsNothing);
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 400)),
      );
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinNoAnswer), findsOneWidget);
      expect(find.text(l10n.roomJoinMayHaveEnded), findsOneWidget);
      expect(find.text(l10n.commonTryAgain), findsOneWidget);
      expect(find.text(l10n.groupInfoLeave), findsOneWidget);
      expect(find.text(l10n.roomJoinNotAnswering), findsOneWidget);
      expect(find.text(l10n.roomJoinWaitingFor('Friends')), findsNothing);
      expect(find.byType(TextField), findsNothing);
      await _close(t);
    });

    testWidgets('try again turns it back to waiting at once', (t) async {
      final engine = _RoomEngine();
      useEngineForTest(engine);
      final db = joined(t, const Duration(minutes: 5));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinNoAnswer), findsOneWidget);
      final before = DateTime.now().millisecondsSinceEpoch;
      await t.tap(find.text(l10n.commonTryAgain));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinWaitingFor('Friends')), findsOneWidget);
      expect(find.text(l10n.roomJoinNoAnswer), findsNothing);
      expect(db.knocks, hasLength(1));
      expect(db.knocks.single!, greaterThanOrEqualTo(before));
      expect(engine.knocked, hasLength(1));
      expect(find.byType(TextField), findsNothing);
      await _close(t);
    });

    testWidgets('a knock that does not go: not answering again at once', (
      t,
    ) async {
      final engine = _RoomEngine()..answer = 'error: no relay';
      useEngineForTest(engine);
      final db = joined(t, const Duration(minutes: 5));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text(l10n.commonTryAgain));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(engine.knocked, hasLength(1));
      expect(find.text(l10n.roomJoinNoAnswer), findsOneWidget);
      expect(find.text(l10n.commonTryAgain), findsOneWidget);
      expect(find.text(l10n.roomJoinWaitingFor('Friends')), findsNothing);
      expect(db.joiningAt, lessThan(db.knocks.single! - 1));
      await _close(t);
    });

    testWidgets('try again with the room shut under it is let go', (t) async {
      useEngineForTest(_RoomEngine());
      final db = joined(t, const Duration(minutes: 5))..shut = true;
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text(l10n.commonTryAgain));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(t.takeException(), isNull);
      expect(db.knocks, isEmpty);
      await _close(t);
    });

    testWidgets('no search or pins while it waits; they fade in when let in', (
      t,
    ) async {
      for (final still in [false, true]) {
        final db = joined(t, Duration.zero);
        await t.pumpWidget(
          app(const GroupChatScreen(groupId: _group), still: still),
        );
        await t.pump(const Duration(seconds: 1));
        final search = find.byTooltip(l10n.groupChatSearchThisChat);
        final pins = find.byTooltip(l10n.pinsPinnedMessages2);
        double shown() => t
            .widget<FadeTransition>(
              find
                  .ancestor(of: search, matching: find.byType(FadeTransition))
                  .first,
            )
            .opacity
            .value;
        await t.tap(search, warnIfMissed: false);
        await t.pump(const Duration(seconds: 1));
        expect(find.byType(SearchHead), findsNothing);
        await t.tap(pins, warnIfMissed: false);
        await t.pump(const Duration(seconds: 1));
        expect(find.text(l10n.pinsPinned), findsNothing);
        expect(shown(), 0);
        expect(find.text(l10n.roomJoinWaitingFor('Friends')), findsOneWidget);

        db.joiningAt = null;
        appState.chatChanged('group:$_group');
        await t.pump();
        await t.pump(const Duration(milliseconds: 60));
        final mid = shown();
        if (still) {
          expect(mid, 1);
        } else {
          expect(mid, greaterThan(0));
          expect(mid, lessThan(1));
        }
        await t.pump(const Duration(seconds: 1));
        expect(shown(), 1);
        await t.tap(search);
        await t.pump(const Duration(seconds: 1));
        expect(find.byType(SearchHead), findsOneWidget);
        await _close(t);
      }
    });

    testWidgets('search names it as waiting, not by a member count', (t) async {
      final m = t.binding.defaultBinaryMessenger;
      m.setMockMethodCallHandler(SystemChannels.textInput, (_) async => null);
      addTearDown(
        () => m.setMockMethodCallHandler(SystemChannels.textInput, null),
      );
      Future<void> look() async {
        await t.pumpWidget(app(const SearchScreen()));
        await t.pump(const Duration(seconds: 1));
        await t.enterText(find.byType(TextField), 'frie');
        await t.pump(const Duration(milliseconds: 200));
        await t.pump(const Duration(milliseconds: 500));
        expect(find.text(l10n.homeMembers(2)), findsNothing);
      }

      joined(t, Duration.zero);
      await look();
      expect(find.text(l10n.roomJoinWaitingToJoin), findsOneWidget);
      await _close(t);

      joined(t, const Duration(minutes: 5));
      await look();
      expect(find.text(l10n.roomJoinNotAnswering), findsOneWidget);
      await _close(t);
    });

    testWidgets('let in: the room comes alive in place, the composer grows '
        'in', (t) async {
      final db = joined(t, Duration.zero);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(TextField), findsNothing);
      db.joiningAt = null;
      appState.chatChanged('group:$_group');
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      final mid = composer(t);
      expect(mid, greaterThan(0));
      expect(mid, lessThan(1));
      await t.pump(const Duration(seconds: 1));
      expect(composer(t), 1);
      expect(find.text(l10n.chatSayHi), findsOneWidget);
      expect(find.text(l10n.roomJoinWaitingFor('Friends')), findsNothing);
      expect(find.byType(RoomCountdown), findsOneWidget);
      await _close(t);

      // with reduced motion it shows at once
      final db2 = joined(t, Duration.zero);
      await t.pumpWidget(
        app(const GroupChatScreen(groupId: _group), still: true),
      );
      await t.pump(const Duration(seconds: 1));
      db2.joiningAt = null;
      appState.chatChanged('group:$_group');
      await t.pump();
      await t.pump(const Duration(milliseconds: 20));
      expect(composer(t), 1);
      await _close(t);
    });
  });

  group('group info', () {
    testWidgets('draws at once with the tile, and no spinner', (t) async {
      final db = _use(t, _Db())..gate = Completer<void>();
      appState.groups = [
        GroupPreview(
          groupId: _group,
          name: 'Hiking crew',
          memberCount: 4,
          isAdmin: true,
          createdAt: DateTime(2026),
        ),
      ];
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump();
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(
        find.byWidgetPredicate((w) => w is Hero && w.tag == 'group-$_group'),
        findsOneWidget,
      );
      expect(find.text('Hiking crew'), findsOneWidget);
      expect(find.text(l10n.groupInfo1Member(4)), findsOneWidget);
      db.gate!.complete();
      await _close(t);
    });

    testWidgets('shared media is counted on the page, as on a contact\'s', (
      t,
    ) async {
      _use(
        t,
        _Db(
          rows: [
            {..._in(1, _anna, ''), 'media_path': '/nowhere/a.jpg'},
            _in(2, _anna, 'words'),
          ],
        ),
      );
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.contactSharedMedia('1')), findsOneWidget);
      expect(find.text(l10n.contactNothingSharedYet), findsNothing);
      await _close(t);
    });

    testWidgets('the members come in while the history is still read', (
      t,
    ) async {
      final db = _use(t, _Db())..history = Completer<void>();
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // the shared section holds its place while it is read: the members
      // sit lower until it is
      await t.scrollUntilVisible(
        find.text('Anna'),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Anna'), findsOneWidget);
      db.history!.complete();
      await _close(t);
    });

    // it shows in the thread alone, where reading it starts its clock
    testWidgets('a timed photo nobody has read stays out of the shared '
        'media', (t) async {
      final soon = DateTime.now().millisecondsSinceEpoch + 60000;
      _use(
        t,
        _Db(
          rows: [
            {..._in(1, _anna, ''), 'media_path': '/nowhere/a.jpg'},
            {
              ..._in(2, _anna, ''),
              'media_path': '/nowhere/b.jpg',
              'burn_secs': 30,
            },
            {
              ..._in(3, _anna, ''),
              'media_path': '/nowhere/c.jpg',
              'burn_secs': 30,
              'burn_at': soon,
            },
          ],
        ),
      );
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.contactSharedMedia('2')), findsOneWidget);
      await _close(t);
    });

    testWidgets('a blocked member\'s photos stay out of sight', (t) async {
      _use(
        t,
        _Db(
          members: const ['me', _anna, _bo],
          blocked: const {_bo},
          rows: [
            {..._in(1, _anna, ''), 'media_path': '/nowhere/a.jpg'},
            {..._in(2, _bo, ''), 'media_path': '/nowhere/b.jpg'},
            {..._in(3, _bo, ''), 'media_path': '/nowhere/c.jpg'},
          ],
        ),
      );
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.contactSharedMedia('1')), findsOneWidget);
      await _close(t);
    });

    testWidgets('add waits for the members, so no one is offered twice', (
      t,
    ) async {
      final db = _use(t, _Db())..gate = Completer<void>();
      appState.groups = [
        GroupPreview(
          groupId: _group,
          name: 'Friends',
          memberCount: 2,
          isAdmin: true,
          createdAt: DateTime(2026),
        ),
      ];
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump();
      final add = find.text(l10n.commonAdd);
      await t.scrollUntilVisible(
        add,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pump(const Duration(milliseconds: 300));
      await t.tap(add);
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.text('Anna'), findsNothing);
      db.gate!.complete();
      await _close(t);
    });

    testWidgets('a member you know: your name for them, and a tap opens them', (
      t,
    ) async {
      _use(t, _Db());
      appState.contacts = [_contact(_anna, nick: 'Anna', face: 3)];
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // the shared section holds its place while it is read: the members
      // sit lower until it is
      await t.scrollUntilVisible(
        find.text('Anna'),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Anna'), findsOneWidget);
      expect(find.text(_anna), findsOneWidget);
      await t.ensureVisible(find.text('Anna'));
      await t.pump(const Duration(milliseconds: 300));
      await t.tap(find.text('Anna'));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(ContactScreen), findsOneWidget);
      await _close(t);
    });

    testWidgets('a roster change from elsewhere shows while it is open', (
      t,
    ) async {
      final db = _use(t, _Db());
      appState.contacts = [
        _contact(_anna, nick: 'Anna'),
        _contact(_bo, nick: 'Bo'),
      ];
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text('Bo'), findsNothing);
      db.members = const ['me', _anna, _bo];
      // another app change reads nothing again
      appState.chatChanged(_anna);
      await t.pump(const Duration(seconds: 1));
      expect(find.text('Bo'), findsNothing);
      appState.chatChanged('group:$_group');
      await t.pump(const Duration(seconds: 1));
      await t.scrollUntilVisible(
        find.text('Bo'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Bo'), findsOneWidget);
      await _close(t);
    });

    Future<void> hidePage(WidgetTester t, {required bool room}) async {
      final db = _use(t, _Db(room: room))..gate = Completer<void>();
      lockState.inVault = true;
      addTearDown(() => lockState.inVault = false);
      appState.groups = [
        GroupPreview(
          groupId: _group,
          name: 'Friends',
          memberCount: 2,
          isAdmin: true,
          createdAt: DateTime(2026),
          expiresAt: room
              ? DateTime.now()
                    .add(const Duration(hours: 24))
                    .millisecondsSinceEpoch
              : null,
        ),
      ];
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump();
      await t.scrollUntilVisible(
        find.text(l10n.groupInfoMembers2),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pump(const Duration(milliseconds: 300));
      expect(find.text(l10n.groupHide), room ? findsNothing : findsOneWidget);
      db.gate!.complete();
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupHide), room ? findsNothing : findsOneWidget);
      await _close(t);
    }

    testWidgets('a group hides while hidden chats are open', (t) async {
      await hidePage(t, room: false);
    });

    testWidgets('a room never offers to hide, not even before its read', (
      t,
    ) async {
      await hidePage(t, room: true);
    });

    testWidgets('adding: names, no one blocked, and the count on the button', (
      t,
    ) async {
      _use(t, _Db(members: const ['me']));
      appState.contacts = [
        _contact(_anna, nick: 'Anna'),
        _contact(_bo, blocked: true),
      ];
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final add = find.text(l10n.commonAdd);
      await t.scrollUntilVisible(
        add,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pump(const Duration(milliseconds: 300));
      await t.tap(add);
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.text('Anna'), findsOneWidget);
      expect(find.text(_bo), findsNothing);
      await t.tap(find.text('Anna'));
      await t.pump(const Duration(milliseconds: 400));
      expect(find.bySemanticsLabel(l10n.groupInfoAdd('1')), findsOneWidget);
      await _close(t);
    });
  });

  group('contact page', () {
    testWidgets('opens with the name you gave them, nothing wrong meanwhile', (
      t,
    ) async {
      final db = _use(t, _Db())..gate = Completer<void>();
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      await t.pumpWidget(
        app(
          const ContactScreen(haloId: _anna, avatarSeed: _anna, peerXPub: ''),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(find.text('Anna'), findsWidgets);
      expect(find.text(l10n.contactNothingSharedYet), findsNothing);
      db.gate!.complete();
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.contactNothingSharedYet), findsOneWidget);
      await _close(t);
    });

    testWidgets('mute is a switch that moves on the tap', (t) async {
      final db = _use(t, _Db())..muting = Completer<void>();
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      await t.pumpWidget(
        app(
          const ContactScreen(haloId: _anna, avatarSeed: _anna, peerXPub: ''),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      final row = find.text(l10n.contactMute);
      // the who-they-are card sits above it: scrolled to, not only shown
      await t.scrollUntilVisible(
        row,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pump(const Duration(milliseconds: 300));
      HaloSwitch muteSwitch() => t.widget<HaloSwitch>(
        find.descendant(
          of: find.ancestor(of: row, matching: find.byType(InkWell)).first,
          matching: find.byType(HaloSwitch),
        ),
      );
      expect(muteSwitch().value, isFalse);
      await t.tap(row);
      await t.pump();
      // the write has not landed yet
      expect(muteSwitch().value, isTrue);
      db.muting = null;
      await _close(t);
    });
  });

  testWidgets('the safety number opens in the state the contact page knew', (
    t,
  ) async {
    final db = _use(t, _Db())..verified = Completer<bool>();
    await t.pumpWidget(
      app(
        KeyVerificationScreen(
          peerHaloId: _anna,
          peerName: 'Anna',
          myXpub: 'ab' * 32,
          peerXpub: 'cd' * 32,
          initialVerified: true,
        ),
      ),
    );
    await t.pump();
    expect(find.text(l10n.keyVerificationVerified), findsOneWidget);
    db.verified!.complete(true);
    await _close(t);
  });

  group('cross-overs', () {
    testWidgets('the first message crosses over from the empty state', (
      t,
    ) async {
      final rows = <Map<String, Object?>>[];
      _use(t, _Db(rows: rows));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(EmptyChat), findsOneWidget);
      rows.add(_in(1, _anna, 'first one'));
      appState.chatChanged('group:$_group');
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      // both for a moment: the empty state on its way out
      expect(find.byType(EmptyChat), findsOneWidget);
      expect(find.text('first one'), findsOneWidget);
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(EmptyChat), findsNothing);
      expect(find.text('first one'), findsOneWidget);
      await _close(t);
    });

    testWidgets('reduced motion: the first message shows at once', (t) async {
      final rows = <Map<String, Object?>>[];
      _use(t, _Db(rows: rows));
      await t.pumpWidget(
        app(const GroupChatScreen(groupId: _group), still: true),
      );
      await t.pump(const Duration(seconds: 1));
      rows.add(_in(1, _anna, 'first one'));
      appState.chatChanged('group:$_group');
      await t.pump();
      await t.pump(const Duration(milliseconds: 20));
      expect(find.byType(EmptyChat), findsNothing);
      expect(find.text('first one'), findsOneWidget);
      await _close(t);
    });

    testWidgets('search and the head cross over, at once when still', (
      t,
    ) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello')]));
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.byTooltip(l10n.groupChatSearchThisChat));
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      expect(find.byType(SearchHead), findsOneWidget);
      expect(find.text('Friends'), findsOneWidget);
      await t.pump(const Duration(seconds: 1));
      expect(find.text('Friends'), findsNothing);
      await _close(t);

      _use(t, _Db(rows: [_in(1, _anna, 'hello')]));
      await t.pumpWidget(
        app(const GroupChatScreen(groupId: _group), still: true),
      );
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.byTooltip(l10n.groupChatSearchThisChat));
      await t.pump();
      await t.pump(const Duration(milliseconds: 20));
      expect(find.byType(SearchHead), findsOneWidget);
      expect(find.text('Friends'), findsNothing);
      await _close(t);
    });

    testWidgets('let in, the waiting line rises into the clock', (t) async {
      final at = DateTime.now().millisecondsSinceEpoch;
      final db = _use(t, _Db(room: true, members: [_roomPub, _joiner]))
        ..joiningAt = at;
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinWaitingToJoin), findsOneWidget);
      db.joiningAt = null;
      appState.chatChanged('group:$_group');
      await t.pump();
      await t.pump(const Duration(milliseconds: 60));
      // the line on its way out as the clock comes in
      expect(find.text(l10n.roomJoinWaitingToJoin), findsOneWidget);
      expect(find.byType(RoomCountdown), findsOneWidget);
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinWaitingToJoin), findsNothing);
      expect(find.byType(RoomCountdown), findsOneWidget);
      await _close(t);
    });

    testWidgets('a long name does not squeeze out of the mention list', (
      t,
    ) async {
      _use(t, _Db(rows: [_in(1, _anna, 'hello')]));
      appState.contacts = [_contact(_anna, nick: 'Anna Maria Magdalena')];
      await t.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(2.0)),
          child: app(const GroupChatScreen(groupId: _group)),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      await t.enterText(find.byType(TextField), '@');
      await t.pump(const Duration(seconds: 1));
      expect(t.takeException(), isNull);
      // the name keeps more of the row than the three words beside it
      final name = find.text('Anna Maria Magdalena').last;
      expect(
        t.getSize(name).width,
        greaterThan(t.getSize(find.text(_anna).last).width),
      );
      await _close(t);
    });
  });

  testWidgets('the safety number button\'s words rise into verified', (
    t,
  ) async {
    final db = _use(t, _Db())..verified = Completer<bool>();
    t.view.physicalSize = const Size(1080, 7000);
    await t.pumpWidget(
      app(
        KeyVerificationScreen(
          peerHaloId: _anna,
          peerName: 'Anna',
          myXpub: 'ab' * 32,
          peerXpub: 'cd' * 32,
        ),
      ),
    );
    await t.pump(const Duration(seconds: 2));
    expect(find.text(l10n.keyVerificationMarkAsVerified), findsOneWidget);
    db.verified!.complete(true);
    await t.pump();
    await t.pump(const Duration(milliseconds: 60));
    // both for a moment, the new words rising over the old
    expect(find.text(l10n.keyVerificationMarkAsVerified), findsOneWidget);
    expect(find.text(l10n.keyVerificationVerified), findsOneWidget);
    await t.pump(const Duration(seconds: 1));
    expect(find.text(l10n.keyVerificationMarkAsVerified), findsNothing);
    await _close(t);
  });

  group('map links', () {
    // a link inside the place's name is part of the place, not a web link
    const geo = 'geo:0,0?q=48.858093,2.294694(see%20https://x.example/a)';
    final place = Uri.parse(
      'geo:48.858093,2.294694?q=48.858093,2.294694(see%20https%3A%2F%2Fx.example%2Fa)',
    );

    tearDown(() => openOutsideForTest = null);

    testWidgets('a map link opens in a maps app', (t) async {
      final asked = <Uri>[];
      openOutsideForTest = (u) async {
        asked.add(u);
        return true;
      };
      _use(t, _Db(rows: [_in(1, _anna, 'meet me $geo')]));
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(PlaceStub), findsOneWidget);
      expect(find.byType(LinkStub), findsNothing);
      await t.tap(find.byType(PlaceStub));
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(asked, [place]);
      expect(find.text(l10n.linkNoAppOpens), findsNothing);
      await _close(t);
    });

    testWidgets('a map link no app takes says so', (t) async {
      openOutsideForTest = (u) async => false;
      _use(t, _Db(rows: [_in(1, _anna, geo)]));
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.byType(PlaceStub));
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(find.text(l10n.linkNoAppOpens), findsOneWidget);
      await t.pump(const Duration(seconds: 5));
      await _close(t);
    });

    testWidgets('a typed map link offers no preview', (t) async {
      _use(t, _Db());
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      // a web link does, so the strip is there to offer it
      await t.enterText(find.byType(TextField), 'https://x.example/a');
      await t.pump(const Duration(milliseconds: 400));
      expect(find.text(l10n.previewStripAddPreview), findsOneWidget);
      await t.enterText(find.byType(TextField), geo);
      await t.pump(const Duration(milliseconds: 400));
      expect(find.text(l10n.previewStripAddPreview), findsNothing);
      await _close(t);
    });
  });

  group('an ended group', () {
    // this phone as the admin's key on record
    void me(WidgetTester t) {
      appState.myId = 'me';
      addTearDown(() => appState.myId = '');
    }

    testWidgets('its admin finds End group, asked first, with Cancel', (
      t,
    ) async {
      me(t);
      _use(t, _Db()..adminId = 'me');
      // the admin's page runs past a phone's height: all of it in view
      t.view.physicalSize = const Size(1080, 4500);
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      final row = find.text(l10n.groupInfoEndGroup);
      await t.scrollUntilVisible(row, 200);
      await t.tap(row);
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupInfoEndThisGroup), findsOneWidget);
      expect(find.text(l10n.groupInfoEndGroupLine), findsOneWidget);
      expect(find.text(l10n.groupInfoEndGroupDetail), findsOneWidget);
      expect(find.text(l10n.groupInfoEndGroup), findsNWidgets(2));
      await t.tap(find.text(l10n.commonCancel));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupInfoEndThisGroup), findsNothing);
      // still running: its leave is a leave
      expect(find.text(l10n.groupInfoLeaveGroup2), findsOneWidget);
      await _close(t);
    });

    for (final (why, db) in [
      (
        'a member',
        () => _Db()
          ..member = true
          ..adminId = _anna,
      ),
      ('a group with no admin on record', () => _Db()),
      ('an admin under another key', () => _Db()..adminId = 'old-key'),
      ('a burner room', () => _Db(room: true)..adminId = 'me'),
    ]) {
      testWidgets('no End group for $why', (t) async {
        me(t);
        _use(t, db());
        await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
        await t.pump(const Duration(seconds: 1));
        expect(find.text(l10n.groupInfoEndGroup), findsNothing);
        await _close(t);
      });
    }

    testWidgets('its info page keeps the line and a delete, nothing else to '
        'change', (t) async {
      me(t);
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      _use(
        t,
        _Db()
          ..member = true
          ..adminId = _anna
          ..endedBy = _anna,
      );
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupEndedBy('Anna')), findsOneWidget);
      // with translation on the page runs a row longer while it folds
      await t.scrollUntilVisible(find.text(l10n.groupInfoDeleteGroup), 200);
      expect(find.text(l10n.groupInfoDeleteGroup), findsOneWidget);
      expect(find.text(l10n.groupInfoLeaveGroup2), findsNothing);
      expect(find.text(l10n.chatClearChatTitle), findsNothing);
      expect(find.text(l10n.groupInfoEndGroup), findsNothing);
      expect(find.text(l10n.groupInfoWallpaper), findsNothing);
      expect(find.text(l10n.commonAdd), findsNothing);
      await t.tap(find.text(l10n.groupInfoDeleteGroup));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupInfoDeleteThisGroup), findsOneWidget);
      expect(find.text(l10n.groupInfoDeleteGroupLine), findsOneWidget);
      await _close(t);
    });

    testWidgets('its info page shows no one: no members, no count', (t) async {
      me(t);
      appState.contacts = [_contact(_anna, nick: 'Anna')];
      final db = _use(
        t,
        _Db()
          ..member = true
          ..adminId = _anna,
      );
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      // running: the members and their count are there
      expect(find.text(l10n.groupInfo1Member(2)), findsOneWidget);
      // the shared section holds its place while it is read: the members
      // sit lower until it is
      await t.scrollUntilVisible(
        find.text('Anna'),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(l10n.groupInfoMembers2), findsOneWidget);
      expect(find.text('Anna'), findsOneWidget);
      // ended: opened again, the line and a delete alone
      db.endedBy = _anna;
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupInfoMembers2), findsNothing);
      expect(find.text('Anna'), findsNothing);
      expect(find.text(l10n.groupInfo1Member(2)), findsNothing);
      expect(find.byType(MembersCard), findsNothing);
      expect(find.text(l10n.groupEndedBy('Anna')), findsOneWidget);
      await t.scrollUntilVisible(find.text(l10n.groupInfoDeleteGroup), 200);
      expect(find.text(l10n.groupInfoDeleteGroup), findsOneWidget);
      await _close(t);
    });

    testWidgets('the one its admin ended here says so', (t) async {
      me(t);
      _use(
        t,
        _Db()
          ..adminId = 'me'
          ..endedBy = 'me',
      );
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupEndedYou), findsOneWidget);
      expect(find.text(l10n.groupInfoEndGroup), findsNothing);
      await _close(t);
    });

    for (final still in [false, true]) {
      testWidgets('its chat is the line and the ended bar, no composer'
          '${still ? ', at once with reduced motion' : ''}', (t) async {
        me(t);
        appState.contacts = [_contact(_anna, nick: 'Anna')];
        _use(
          t,
          _Db()
            ..member = true
            ..adminId = _anna
            ..endedBy = _anna,
        );
        await t.pumpWidget(
          app(const GroupChatScreen(groupId: _group), still: still),
        );
        await t.pump(const Duration(milliseconds: 50));
        await t.pump(Duration(milliseconds: still ? 50 : 1000));
        expect(find.byType(GroupEndedBar), findsOneWidget);
        expect(find.text(l10n.groupEndedBar), findsOneWidget);
        expect(find.text(l10n.groupEndedBy('Anna')), findsOneWidget);
        expect(find.byType(TextField), findsNothing);
        // and no count under its name
        expect(find.text(l10n.groupChatMembers(2)), findsNothing);
        await _close(t);
      });
    }

    testWidgets('its bar takes a theme switch, const as it is', (t) async {
      addTearDown(() => HaloColors.setLight(false));
      await t.pumpWidget(
        ListenableBuilder(
          listenable: themeRevision,
          builder: (_, _) => app(const Scaffold(body: GroupEndedBar())),
        ),
      );
      Color ink() =>
          t.widget<Text>(find.text(l10n.groupEndedBar)).style!.color!;
      for (final light in [true, false]) {
        HaloColors.setLight(light);
        themeRevision.value++;
        await t.pump();
        expect(ink(), HaloColors.text, reason: '$light');
      }
    });

    testWidgets('its bar reads right to left', (t) async {
      me(t);
      _use(
        t,
        _Db()
          ..member = true
          ..adminId = _anna
          ..endedBy = _anna,
      );
      await t.pumpWidget(
        app(const GroupChatScreen(groupId: _group), locale: const Locale('ar')),
      );
      await t.pump(const Duration(seconds: 1));
      expect(
        Directionality.of(t.element(find.byType(GroupEndedBar))),
        TextDirection.rtl,
      );
      expect(t.takeException(), isNull);
      await _close(t);
    });
  });

  // a cutout, a gesture or button bar, a keyboard: nothing under them, and
  // the composer sits as far above each as above the others
  testWidgets('the group clears the bars and the keyboard', (t) async {
    final gaps = <double>[];
    for (final (nav, kb, top) in [
      (gestureBar, 0.0, cutoutTop),
      (buttonBar, 0.0, cutoutTop),
      (gestureBar, keyboardUp, cutoutTop),
      // android 15 and 16
      (gestureThin, 0.0, statusLow),
      (buttonBar, 0.0, statusTall),
      (buttonBar, keyboardUp, statusTall),
    ]) {
      _use(t, _Db(rows: [_in(1, _anna, 'hello')]));
      barsPhone(t, nav: nav, keyboard: kb, status: top);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await t.pump(const Duration(seconds: 1));
      expect(find.text('hello'), findsOneWidget);
      expectClearOfBars(t, reason: 'nav $nav keyboard $kb top $top');
      gaps.add(gapAboveBottom(t, find.byType(TextField).last));
      final head = t.getRect(find.byTooltip(l10n.commonBack).first);
      expect(head.top, greaterThanOrEqualTo(top));
      expect(head.top, lessThan(top + 24), reason: 'padded twice');
      await _close(t);
    }
    expect(gaps.first, greaterThanOrEqualTo(0));
    for (final g in gaps) {
      expect(g, closeTo(gaps.first, 0.5), reason: 'gaps $gaps');
    }
  });
}
