// SPDX-License-Identifier: GPL-3.0-or-later
// find in a long chat full of very long messages: each arrow press brings
// in a window around the next hit, never the whole chat, never looks
// through every message again, and a run of presses stays quick
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        ChatHit,
        HaloEngine,
        appState,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateRefresh;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'mem_db.dart';

const _peer = 'amber-slow-river';
const _base = 1700000000000;
const _count = 12000;
// every 40th message holds the word; every third of the rest is a long one
// that does not
const _every = 40;
final _long = List.filled(
  400,
  'a long paragraph about the harbour and the boats ',
).join();

class _Db extends DevTestDb {
  _Db(super.mem);

  // what each load asked for, and the most rows one load handed back
  final asks = <String>[];
  int most = 0;

  // a long chat, made once: row i is at index i - 1
  static final _rows = [
    for (var i = 1; i <= _count; i++)
      {
        'id': i,
        'rowid': i,
        'peer_id': _peer,
        'direction': i.isEven ? 'out' : 'in',
        'plaintext': i % _every == 0
            ? 'a pelican, $i'
            : i % 3 == 0
            ? _long
            : 'line $i',
        'msg_uid': 'u$i',
        'sent': 1,
        'sent_at': _base + i,
        'written_at': _base + i,
      },
  ];

  List<Map<String, Object?>> _slice(String ask, int from, int to) {
    final a = from.clamp(0, _count);
    final b = to.clamp(a, _count);
    asks.add(ask);
    if (b - a > most) most = b - a;
    return _rows.sublist(a, b);
  }

  List<Map<String, Object?>> get _thread => _rows;

  Map<String, Object?>? _contact(String id) {
    for (final r in mem.rows('contacts')) {
      if (r['halo_id'] == id) return r;
    }
    return null;
  }

  @override
  Future<Map<String, Object?>?> getContact(String haloId) async =>
      _contact(haloId);
  @override
  Future<bool> isAccepted(String haloId) async => true;
  @override
  Future<bool> isBackPaired(String peerId) async => true;
  @override
  Future<bool> isBlocked(String haloId) async => false;
  @override
  Future<bool> isMuted(String haloId) async => false;
  @override
  Future<bool> isVerified(String haloId) async => false;
  @override
  Future<bool> keyChanged(String haloId) async => false;
  @override
  Future<String?> getAtmosphere(String peerId) async => null;
  @override
  Future<void> clearUnread(String peerId) async {}
  @override
  Future<void> dropHeld(String peerId) async {}
  @override
  Future<int> countMessagesFrom(String peerId, {bool inGroups = false}) async =>
      _thread.length;
  @override
  Future<int> countMessagesTo(String peerId) async => 0;
  @override
  Future<List<Map<String, Object?>>> vouchesFor(String haloId) async => [];
  @override
  Future<Map<String, Object?>?> shieldFor(String haloId) async => null;
  @override
  Future<void> purgeExpiredBurns({
    Future<Set<String>> Function()? blocked,
  }) async {}
  @override
  Future<List<Map<String, Object?>>> messagesFor(String peerId) async =>
      _slice('all', 0, _count);

  @override
  Future<List<Map<String, Object?>>> messagesPage(
    String peerId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) async {
    final end = (beforeRowid ?? _count + 1) - 1;
    return _slice('page', end - limit, end);
  }

  @override
  Future<List<Map<String, Object?>>> messagesFrom(
    String peerId, {
    required int rowid,
    int? at,
  }) async => _slice('from $rowid', rowid - 1, _count);

  @override
  Future<List<Map<String, Object?>>> messagesBetween(
    String peerId, {
    required int fromId,
    required int fromAt,
    required int toId,
    required int toAt,
  }) async => _slice('between $fromId $toId', fromId - 1, toId);

  @override
  Future<List<Map<String, Object?>>> messagesAfterAt(
    String peerId, {
    required int id,
    required int at,
    int limit = 60,
  }) async => _slice('after $id', id, id + limit);

  @override
  Future<List<Map<String, Object?>>> messagesAfter(
    String peerId,
    int afterRowid,
  ) async => _slice('since $afterRowid', afterRowid, _count);

  @override
  Future<Map<String, Object?>?> messageIn(String peerId, String msgUid) async {
    final i = int.tryParse(msgUid.substring(1));
    return i == null || i < 1 || i > _count ? null : _rows[i - 1];
  }

  // what the index answers, and how often it was asked
  int indexAsks = 0;
  @override
  Future<List<ChatHit>> chatHits(
    String match, {
    String? peerId,
    String? groupId,
    bool wordsOnly = false,
  }) async {
    indexAsks++;
    return [
      for (var i = _every; i <= _count; i += _every) (id: i, at: _base + i),
    ];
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
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async => {};
  @override
  Future<List<Map<String, Object?>>> pinnedIn({
    String? peerId,
    String? groupId,
  }) async => [];
  @override
  Future<bool> messageExists(String msgUid) async => true;
}

class _Engine implements HaloEngine {
  @override
  String myEdPubkey() => 'ed-me';
  @override
  String myXPubkey() => 'x-me';
  @override
  void nostrSubscribeBg(int ident, String peerXPubHex, {bool fresh = false}) {}
  @override
  void nostrUnsubscribeBg(int ident, String peerXPubHex) {}
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('engine: ${i.memberName}');
}

void _mock(String channel, Future<Object?> Function(MethodCall c)? h) =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(MethodChannel(channel), h);

void main() {
  late _Db db;
  late Directory docs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(_Engine());
    lockState.openForTest();
    docs = Directory.systemTemp.createTempSync('chat_find_long');
    _mock('plugins.flutter.io/path_provider', (_) async => docs.path);
    _mock('com.llfbandit.record/messages', (_) async => null);
    final mem = MemDb();
    await devChatTables(mem, now: 1);
    await mem.insert('contacts', {
      'halo_id': _peer,
      'onion': '',
      'xpub': 'ab' * 32,
      'first_seen': 1,
      'last_seen': 1,
      'accepted': 1,
      'back_paired': 1,
    });
    db = _Db(mem);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
  });

  tearDown(() {
    _mock('plugins.flutter.io/path_provider', null);
    _mock('com.llfbandit.record/messages', null);
    docs.deleteSync(recursive: true);
  });

  // frames, with real time between them for work done off the screen
  Future<void> frames(WidgetTester t, [int n = 20]) async {
    for (var i = 0; i < n; i++) {
      await t.pump(const Duration(milliseconds: 30));
      if (i % 5 == 0) {
        await t.runAsync(() => Future<void>.delayed(Duration.zero));
      }
    }
  }

  testWidgets('thirty presses of the arrow through a chat of long messages: '
      'a window each, no search again, quick', (t) async {
    await t.pumpWidget(
      devApp(
        const ChatScreen(
          peerHaloId: _peer,
          peerOnion: '',
          peerXPub:
              'abababababababababababababababababababababababababababababababab',
          avatarSeed: _peer,
        ),
      ),
    );
    await frames(t, 40);
    await t.tap(find.byTooltip(l10n.chatSearchThisChat));
    await frames(t);
    await t.enterText(find.byType(TextField).first, 'pelican');
    for (var i = 0; i < 20 && db.indexAsks == 0; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await t.pump(const Duration(milliseconds: 200));
    }
    await frames(t, 40);
    final n = _count ~/ _every;
    expect(find.textContaining('$n of $n', findRichText: true), findsOneWidget);
    final asked = db.indexAsks;
    db.asks.clear();
    db.most = 0;
    final clock = Stopwatch()..start();
    var slowest = Duration.zero;
    for (var i = 1; i <= 30; i++) {
      final step = Stopwatch()..start();
      await t.tap(find.bySemanticsLabel(l10n.chatPreviousMatch));
      await frames(t);
      if (step.elapsed > slowest) slowest = step.elapsed;
      expect(
        find.textContaining('${n - i} of $n', findRichText: true),
        findsOneWidget,
      );
    }
    clock.stop();
    // ignore: avoid_print
    print(
      '30 steps ${clock.elapsedMilliseconds} ms, slowest '
      '${slowest.inMilliseconds} ms',
    );
    // the hit 30 back is far above the newest page: windows came in
    expect(db.asks.where((a) => a.startsWith('between')), isNotEmpty);
    expect(db.asks, isNot(contains('all')));
    expect(db.most, lessThanOrEqualTo(100));
    // the steps never asked the index or looked through the bodies again
    expect(db.indexAsks, asked);
    // a freeze would show here: a press took 1.8-2.4 s at the most on the
    // test host, before and after, in debug and under load
    expect(slowest, lessThan(const Duration(seconds: 5)));
    expect(clock.elapsed, lessThan(const Duration(seconds: 60)));
    expect(t.takeException(), isNull);
    await frames(t, 60);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });
}
