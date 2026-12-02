// SPDX-License-Identifier: GPL-3.0-or-later
// a group's photo on screen: the admin's "set a photo" row on the info page
// (none for a member, a room, an ended group or a linked computer), and
// the quiet line in the chat where it last changed. with KRYFO_SHOTS set,
// the phone shots are kept as pngs, light and dark. the database is a
// stand-in
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/chat_shots.dart' show kShotsByThem;
import 'package:kryfo/container.dart';
import 'package:kryfo/drafts.dart' show Draft;
import 'package:kryfo/group_shots.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        wallKey,
        linkedRoleForTest,
        HaloDb,
        appState,
        useDatabasesForTest,
        AppStateRoute;
import 'package:kryfo/message_envelope.dart' show GroupControl;
import 'package:kryfo/polls.dart' show PollVote;
import 'package:kryfo/rooms.dart' show kRoomJoinWait;
import 'package:kryfo/screens/group_chat_screen.dart';
import 'package:kryfo/screens/group_info_screen.dart';
import 'package:kryfo/screens/home_screen.dart' show ContactPreview;
import 'package:kryfo/search.dart' show SearchKind;
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

import 'narrow_settings.dart' show loadAppFonts;
import 'pin_flow_fakes.dart' show app, phone;

const _group = 'g1';
const _anna = 'thumb-behave-boring';
const _bo = 'river-stone-quiet';
final _roomPub = 'ab' * 32;
final _joiner = 'cd' * 32;

class _Db implements HaloDb {
  _Db({
    this.rows = const [],
    this.members = const ['me', _anna],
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
  final Set<String> blocked = const {};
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
      ...shots,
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

  @override
  Future<List<Map<String, Object?>>> loadGroupMessages(String groupId) async {
    await _wait();
    final h = history;
    if (h != null) await h.future;
    return [...rows];
  }

  // the shared page reads through the files index now, the same history
  @override
  Future<List<Map<String, Object?>>> groupMediaFor(String groupId) =>
      loadGroupMessages(groupId);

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

  // the group's block as its row holds it, and what each person's app can
  // do
  final shots = <String, Object?>{};
  final caps = <String, Set<String>>{};
  final queued = <String>[];
  @override
  Future<Map<String, Set<String>>> capsOfPeople(Iterable<String> ids) async => {
    for (final id in ids)
      if (caps[id] != null) id: caps[id]!,
  };
  @override
  Future<GroupShots> groupShotsOf(String groupId) async =>
      GroupShots.ofRow(await getGroup(groupId), quiet: box.quiet);
  @override
  Future<GroupShotsWord?> turnGroupShots(
    String groupId, {
    required bool on,
    required bool all,
  }) async {
    final put = groupShotsTurned(
      await groupShotsOf(groupId),
      on: on,
      all: all,
      now: DateTime.now().millisecondsSinceEpoch,
    );
    shots.addAll(put);
    return GroupShotsWord(on: on, all: on && all, at: put['shots_at'] as int);
  }

  @override
  Future<void> queueGroupCtl(
    String groupId,
    Iterable<String> members,
    GroupControl ctl, {
    required int now,
  }) async => queued.add(ctl.type);
  @override
  Future<void> queueGroupWrapped(
    String groupId,
    Iterable<String> members,
    String wrapped, {
    required int now,
  }) async => queued.add('words');
  @override
  Future<String?> notifTagOf(String chat) async => null;

  // where the group's photo last changed, as the row keeps it
  ({int at, bool mine, bool removed})? photoLine;
  @override
  Future<({int at, bool mine, bool removed})?> groupPhotoLineOf(
    String groupId,
  ) async => photoLine;

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

Map<String, Object?> _in(int rowid, String from, String text) => {
  'rowid': rowid,
  'id': rowid,
  'peer_id': from,
  'group_id': _group,
  'direction': from == 'me' ? 'out' : 'in',
  'plaintext': text,
  'msg_uid': 'uid-$rowid',
  'sent': 1,
  'sent_at': DateTime.now()
      .subtract(Duration(minutes: 10 - rowid))
      .millisecondsSinceEpoch,
};

ContactPreview _contact(String id, {String? nick}) =>
    ContactPreview(haloId: id, nickname: nick, avatarSeed: id);

_Db _use(WidgetTester t, _Db db, {bool tall = true}) {
  phone(t);
  // tall enough that the whole info page is laid out
  if (tall) t.view.physicalSize = const Size(1080, 9000);
  useDatabasesForTest(db, Session(db));
  appState.myId = 'me';
  appState.sendModeForTest = 'private';
  appState.setRouteOKForTest(true);
  appState.setTorStatusForTest(TorStatus.reachable);
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  return db;
}

Future<void> _settle(WidgetTester t) async {
  for (var i = 0; i < 12; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _close(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 6));
}

// the admin's group, with anna and bo in it
_Db _mine({List<Map<String, Object?>> rows = const []}) =>
    _Db(members: const ['me', _anna, _bo], rows: [...rows])..adminId = 'me';

// anna's group, this phone a member
_Db _theirs({List<Map<String, Object?>> rows = const []}) =>
    _Db(members: const ['me', _anna, _bo], rows: [...rows])
      ..adminId = _anna
      ..member = true;

final _shots = Platform.environment['KRYFO_SHOTS'];

// the app's fonts and the icons' own, no debug banner: a shot reads as the
// phone shows it
Future<void> _shotFonts(WidgetTester t) async {
  await t.runAsync(() async {
    await loadAppFonts();
    final icons = File(
      '${Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/flutter'}'
      '/bin/cache/artifacts/material_fonts/'
      'MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) {
      await (FontLoader('MaterialIcons')..addFont(
            Future.value(ByteData.sublistView(icons.readAsBytesSync())),
          ))
          .load();
    }
  });
  WidgetsApp.debugAllowBannerOverride = false;
  addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
}

// the screen as a png, when shots are asked for
Future<void> _shoot(WidgetTester t, GlobalKey key, String name) async {
  final out = _shots;
  if (out == null) return;
  final b = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await t.runAsync(() async {
    final img = await b.toImage(pixelRatio: 1.5);
    final png = await img.toByteData(format: ui.ImageByteFormat.png);
    Directory(out).createSync(recursive: true);
    File('$out/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    appState.groups = [];
    appState.contacts = [];
    lockState.openForTest();
  });

  tearDown(() {
    appState.groups = [];
    appState.contacts = [];
    appState.setTorStatusForTest(TorStatus.off);
    HaloColors.setLight(false);
  });

  group('the info page', () {
    testWidgets('the admin has a row to set a photo, under the tile', (
      t,
    ) async {
      _use(t, _mine());
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await _settle(t);
      expect(find.text(l10n.photoSetTheirs), findsOneWidget);
      expect(find.text(l10n.groupPhotoRowHint), findsOneWidget);
      // the same sheet as the tile's tap
      await t.tap(find.text(l10n.photoSetTheirs));
      await _settle(t);
      expect(find.text(l10n.groupPhotoTitle), findsWidgets);
      expect(find.text(l10n.groupPhotoLine), findsOneWidget);
      await _close(t);
    });

    testWidgets('a member, an ended group and a linked computer have none', (
      t,
    ) async {
      _use(t, _theirs());
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await _settle(t);
      expect(find.text(l10n.photoSetTheirs), findsNothing);
      await _close(t);
      _use(t, _mine()..endedBy = 'me');
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await _settle(t);
      expect(find.text(l10n.photoSetTheirs), findsNothing);
      await _close(t);
      linkedRoleForTest = true;
      addTearDown(() => linkedRoleForTest = false);
      _use(t, _mine());
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await _settle(t);
      expect(find.text(l10n.photoSetTheirs), findsNothing);
      await _close(t);
    });

    testWidgets('a room has none', (t) async {
      _use(t, _Db(room: true));
      await t.pumpWidget(app(const GroupInfoScreen(groupId: _group)));
      await _settle(t);
      expect(find.text(l10n.photoSetTheirs), findsNothing);
      await _close(t);
    });
  });

  group('the chat', () {
    for (final (mine, removed) in [
      (false, false),
      (true, false),
      (false, true),
      (true, true),
    ]) {
      final text = removed
          ? (mine
                ? l10n.groupPhotoYouRemoved
                : l10n.groupPhotoTheyRemoved('Anna'))
          : (mine
                ? l10n.groupPhotoYouChanged
                : l10n.groupPhotoTheyChanged('Anna'));
      testWidgets('the line where it changed: "$text"', (t) async {
        final now = DateTime.now().millisecondsSinceEpoch;
        final db = mine
            ? _mine(rows: [_in(1, _anna, 'before'), _in(9, _anna, 'after')])
            : _theirs(rows: [_in(1, _anna, 'before'), _in(9, _anna, 'after')]);
        _use(t, db, tall: false);
        db.photoLine = (at: now - 5 * 60000, mine: mine, removed: removed);
        appState.contacts = [_contact(_anna, nick: 'Anna')];
        await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
        await _settle(t);
        final line = find.text(text);
        expect(line, findsOneWidget);
        expect(
          t.getRect(line).top,
          greaterThan(t.getRect(find.text('before')).bottom),
        );
        expect(
          t.getRect(line).bottom,
          lessThan(t.getRect(find.text('after')).top),
        );
        await _close(t);
      });
    }

    testWidgets('none where it never changed, nor in a room', (t) async {
      _use(t, _theirs(rows: [_in(1, _anna, 'before')]), tall: false);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await _settle(t);
      expect(find.byKey(const ValueKey('photo-line')), findsNothing);
      await _close(t);
    });

    testWidgets('after the screenshot line when it came later', (t) async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final db = _theirs(
        rows: [_in(1, _anna, 'before'), _in(9, _anna, 'after')],
      );
      db.shots.addAll({
        'shots_on': 1,
        'shots_all': 1,
        'shots_at': 5,
        'shots_line': kGroupLineStarted,
        'shots_by': kShotsByThem,
        'shots_when': now - 6 * 60000,
      });
      _use(t, db, tall: false);
      db.photoLine = (at: now - 5 * 60000, mine: false, removed: false);
      await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
      await _settle(t);
      final shots = find.byKey(const ValueKey('shots-line'));
      final photo = find.byKey(const ValueKey('photo-line'));
      expect(shots, findsOneWidget);
      expect(photo, findsOneWidget);
      expect(
        t.getRect(photo).top,
        greaterThanOrEqualTo(t.getRect(shots).bottom),
      );
      await _close(t);
    });
  });

  group('shots', () {
    for (final light in [true, false]) {
      final mode = light ? 'light' : 'dark';
      testWidgets('shot: the admin\'s info page, $mode', (t) async {
        await _shotFonts(t);
        HaloColors.setLight(light);
        _use(t, _mine(), tall: false);
        appState.contacts = [_contact(_anna, nick: 'Anna'), _contact(_bo)];
        final key = GlobalKey();
        await t.pumpWidget(
          app(const GroupInfoScreen(groupId: _group), shot: key),
        );
        await _settle(t);
        expect(t.takeException(), isNull);
        await _shoot(t, key, 'groupinfo_row_$mode');
        await _close(t);
      });

      testWidgets('shot: a member\'s chat after a new photo, $mode', (t) async {
        await _shotFonts(t);
        HaloColors.setLight(light);
        final now = DateTime.now().millisecondsSinceEpoch;
        final db = _use(
          t,
          _theirs(
            rows: [
              _in(1, _anna, 'Who is in for Saturday?'),
              _in(9, _anna, 'New photo from the lake'),
            ],
          ),
          tall: false,
        );
        db.photoLine = (at: now - 5 * 60000, mine: false, removed: false);
        appState.contacts = [_contact(_anna, nick: 'Anna'), _contact(_bo)];
        final key = GlobalKey();
        await t.pumpWidget(
          app(const GroupChatScreen(groupId: _group), shot: key),
        );
        await _settle(t);
        expect(t.takeException(), isNull);
        await _shoot(t, key, 'groupchat_line_$mode');
        await _close(t);
      });
    }
  });
}
