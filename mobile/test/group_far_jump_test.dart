// SPDX-License-Identifier: GPL-3.0-or-later
// a group of 50,000 messages opened on one far up (a search hit from home),
// or reaching one through the earlier line: a window around it comes in,
// never the whole thread, and the reloads after stay in that window
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show AppStateMessages, ChatHit, HaloDb, appState, useDatabasesForTest;
import 'package:kryfo/polls.dart' show PollVote;
import 'package:kryfo/screens/group_chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pin_flow_fakes.dart' show app, phone;

const _group = 'g1';
const _count = 50000;
const _base = 1700000000000;

class _GroupDb implements HaloDb {
  // row i at index i - 1, written in order
  static final _rows = [
    for (var i = 1; i <= _count; i++)
      {
        'rowid': i,
        'id': i,
        'peer_id': 'amber',
        'group_id': _group,
        'direction': 'in',
        'plaintext': 'note $i',
        'msg_uid': 'uid$i',
        'sent': 1,
        'sent_at': _base + i,
        'written_at': _base + i,
      },
  ];

  // what each read asked for, and the most rows one read handed back
  final asks = <String>[];
  int most = 0;

  List<Map<String, Object?>> _slice(String ask, int from, int to) {
    final a = from.clamp(0, _count);
    final b = to.clamp(a, _count);
    asks.add(ask);
    if (b - a > most) most = b - a;
    return _rows.sublist(a, b);
  }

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
    final end = (beforeRowid ?? _count + 1) - 1;
    return _slice('page', end - limit, end);
  }

  @override
  Future<List<Map<String, Object?>>> loadGroupMessages(String groupId) async =>
      _slice('all', 0, _count);
  @override
  Future<List<Map<String, Object?>>> groupMessagesFrom(
    String groupId, {
    required int fromId,
    required int fromAt,
  }) async => _slice('from $fromId', fromId - 1, _count);
  @override
  Future<List<Map<String, Object?>>> groupMessagesBetween(
    String groupId, {
    required int fromId,
    required int fromAt,
    required int toId,
    required int toAt,
  }) async => _slice('between $fromId $toId', fromId - 1, toId);
  @override
  Future<List<Map<String, Object?>>> groupMessagesAfterAt(
    String groupId, {
    required int id,
    required int at,
    int limit = 60,
  }) async => _slice('after $id', id, id + limit);
  @override
  Future<List<Map<String, Object?>>> groupMessagesAfter(
    String groupId,
    int afterRowid,
  ) async => _slice('since $afterRowid', afterRowid, _count);
  @override
  Future<Map<String, Object?>?> groupMessageIn(
    String groupId,
    String msgUid,
  ) async {
    final i = int.tryParse(msgUid.substring(3));
    return i == null || i < 1 || i > _count ? null : _rows[i - 1];
  }

  @override
  Future<ChatHit?> chatStartAbove(
    int id, {
    String? peerId,
    String? groupId,
    int before = 30,
  }) async {
    if (id < 1 || id > _count) return null;
    final from = id - before < 1 ? 1 : id - before;
    return (id: from, at: _base + from);
  }

  @override
  Future<ChatHit?> chatEndBelow(
    int id, {
    String? peerId,
    String? groupId,
    int after = 60,
  }) async {
    if (id + after >= _count) return null;
    return (id: id + after, at: _base + id + after);
  }

  @override
  Future<bool> messageExists(String msgUid) async => true;
  @override
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async => {};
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  Future<void> frames(WidgetTester t, int n) async {
    for (var i = 0; i < n; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('opened on a far message, a window comes in around it, and a '
      'reload stays in it', (t) async {
    phone(t);
    final db = _GroupDb();
    useDatabasesForTest(db, Session(db));
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    // the test's own rows are made, and the screen's code warmed by one
    // open at the newest page, before the count starts
    expect(_GroupDb._rows, hasLength(_count));
    await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
    await frames(t, 20);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
    db.asks.clear();
    db.most = 0;
    final rss = ProcessInfo.currentRss;
    await t.pumpWidget(
      app(const GroupChatScreen(groupId: _group, jumpToUid: 'uid25000')),
    );
    await frames(t, 30);
    expect(db.asks, isNot(contains('all')));
    expect(db.asks, contains('between 24970 25060'));
    expect(db.most, lessThanOrEqualTo(100));
    expect(find.text('note 25000', findRichText: true), findsOneWidget);
    // a reaction or an edit reloads: the window's rows again, no more
    db.asks.clear();
    appState.chatChanged('group:$_group');
    await frames(t, 10);
    expect(db.asks, isNot(contains('all')));
    expect(db.most, lessThanOrEqualTo(100));
    // a window's rows held, not fifty thousand. the rows read are the
    // measure (above); the process size only catches a gross jump, it
    // moves with whatever else the host runs
    final grew = ProcessInfo.currentRss - rss;
    // ignore: avoid_print
    print('far jump: process grew ${grew >> 20} MB');
    expect(grew, lessThan(256 << 20));
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });

  testWidgets('opened on one that is gone: the newest page, and it says so', (
    t,
  ) async {
    phone(t);
    final db = _GroupDb();
    useDatabasesForTest(db, Session(db));
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await t.pumpWidget(
      app(const GroupChatScreen(groupId: _group, jumpToUid: 'uid99999999')),
    );
    await frames(t, 20);
    expect(find.text('note $_count', findRichText: true), findsOneWidget);
    expect(find.text(l10n.chatMessageGone), findsOneWidget);
    expect(db.asks, isNot(contains('all')));
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 4));
  });
}
