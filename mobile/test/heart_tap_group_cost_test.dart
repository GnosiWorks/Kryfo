// SPDX-License-Identifier: GPL-3.0-or-later
// a double tap heart in a group redraws the bubble it lands on, not every
// bubble on screen, and reads no page of the group again
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart' show HaloDb, useDatabasesForTest;
import 'package:kryfo/polls.dart' show PollVote;
import 'package:kryfo/reactions/reaction_fx.dart' show reactionPulse;
import 'package:kryfo/reactions/reaction_kinds.dart' show ReactionGlyph;
import 'package:kryfo/screens/group_chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/widgets/react_taps.dart' show kDoubleTapReaction;

import 'pin_flow_fakes.dart' show app, phone;

const _group = 'g1';
const _count = 40;

class _GroupDb implements HaloDb {
  var pageReads = 0;
  final added = <String>[];
  final removed = <String>[];
  final _reactions = <String, List<MapEntry<String, String>>>{};

  final rows = [
    for (var i = 1; i <= _count; i++)
      {
        'rowid': i,
        'id': i,
        'peer_id': i % 3 == 0 ? 'me' : 'amber',
        'group_id': _group,
        'direction': i % 3 == 0 ? 'out' : 'in',
        'plaintext': 'group line $i',
        'msg_uid': 'g$i',
        'sent': 1,
        'sent_at': 1700000000000 + i * 60000,
      },
  ];

  @override
  HaloContainer get container => HaloContainer.everyday;

  @override
  Future<Map<String, Object?>?> getGroup(String groupId) async => {
    'group_id': _group,
    'name': 'Friends',
    'is_admin': 0,
  };
  @override
  Future<String?> getGroupAtmosphere(String groupId) async => null;
  @override
  Future<List<String>> getGroupMembers(String groupId) async => ['amber'];
  @override
  Future<Set<String>> blockedIds() async => {};
  @override
  Future<List<Map<String, Object?>>> groupMessagesPage(
    String groupId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) async {
    pageReads++;
    return beforeRowid == null ? [...rows] : [];
  }

  @override
  Future<List<Map<String, Object?>>> loadGroupMessages(String groupId) async {
    pageReads++;
    return [...rows];
  }

  @override
  Future<List<Map<String, Object?>>> groupMessagesAfter(
    String groupId,
    int afterRowid,
  ) async {
    pageReads++;
    return [
      for (final r in rows)
        if ((r['rowid'] as int) > afterRowid) r,
    ];
  }

  @override
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async => {
    for (final u in msgUids)
      if (_reactions[u] != null) u: _reactions[u]!,
  };
  @override
  Future<void> addReaction(
    String msgUid,
    String reactor,
    String emoji, {
    int? at,
  }) async {
    added.add('$msgUid $emoji');
    _reactions[msgUid] = [MapEntry(reactor, emoji)];
  }

  @override
  Future<void> removeReaction(String msgUid, String reactor) async {
    removed.add(msgUid);
    _reactions.remove(msgUid);
  }

  @override
  Future<void> queueGroupFrame(
    String groupId,
    Iterable<String> members,
    Map<String, String> row, {
    required int now,
    bool note = true,
  }) async {}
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
  @override
  Future<void> markRoomSeen(String groupId) async {}
  @override
  Future<void> clearGroupUnread(String groupId) async {}
  @override
  Future<List<Map<String, Object?>>> loadGroups() async => [];
  @override
  Future<({bool sent, bool delivered})> sendState(String msgUid) async =>
      (sent: true, delivered: true);

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

Future<Map<String, int>> _counting(Future<void> Function() body) async {
  final seen = <String, int>{};
  final was = debugOnRebuildDirtyWidget;
  debugOnRebuildDirtyWidget = (e, _) {
    final k = e.widget.runtimeType.toString();
    seen[k] = (seen[k] ?? 0) + 1;
  };
  try {
    await body();
  } finally {
    debugOnRebuildDirtyWidget = was;
  }
  return seen;
}

void main() {
  testWidgets('a heart in a group redraws its own bubble alone', (t) async {
    setL10nLocale(const Locale('en'));
    FlutterSecureStorage.setMockInitialValues({});
    lockState.openForTest();
    reactionPulse.clear();
    phone(t);
    final db = _GroupDb();
    useDatabasesForTest(db, Session(db));
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
    for (var i = 0; i < 20; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    final target = find.textContaining('group line $_count');
    expect(target, findsOneWidget);
    final bubbles = find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == '_GroupBubble',
    );
    final shown = bubbles.evaluate().length;
    expect(shown, greaterThan(4));

    Future<Map<String, int>> heart() => _counting(() async {
      await t.tap(target, warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 80));
      await t.tap(target, warnIfMissed: false);
      for (var i = 0; i < 94; i++) {
        await t.pump(const Duration(milliseconds: 16));
      }
    });

    // on and off once, so the counts below pay no warm-up
    await heart();
    await heart();
    db.added.clear();
    db.removed.clear();
    final reads = db.pageReads;
    final chip = find.byWidgetPredicate(
      (w) => w is ReactionGlyph && w.emoji == kDoubleTapReaction,
    );
    final on = await heart();
    expect(chip, findsOneWidget);
    final off = await heart();
    expect(chip, findsNothing);
    _say(
      'group shown=$shown reads=${db.pageReads - reads} '
      'on=${on['_GroupBubble']} off=${off['_GroupBubble']} '
      'all on=${on.values.fold(0, (a, b) => a + b)} '
      'off=${off.values.fold(0, (a, b) => a + b)}',
    );
    // the touched bubble alone, a few times over: a whole thread is ten
    // or more each time
    expect(on['_GroupBubble'] ?? 0, inInclusiveRange(1, 3));
    expect(off['_GroupBubble'] ?? 0, inInclusiveRange(1, 2));
    expect(db.pageReads - reads, 0);
    expect(db.added, ['g$_count $kDoubleTapReaction']);
    expect(db.removed, ['g$_count']);
  });
}

// numbers for the notes, with HEART_BENCH=1
void _say(String s) {
  // ignore: avoid_print
  if (Platform.environment['HEART_BENCH'] == '1') print(s);
}
