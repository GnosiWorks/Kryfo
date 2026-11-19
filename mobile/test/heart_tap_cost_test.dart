// SPDX-License-Identifier: GPL-3.0-or-later
// a double tap heart on a long chat redraws the bubble it lands on, not
// every bubble on screen, and reads no page of the chat again
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        HaloEngine,
        appState,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRefresh,
        AppStateRoute;
import 'package:kryfo/reactions/reaction_fx.dart' show reactionPulse;
import 'package:kryfo/reactions/reaction_kinds.dart' show ReactionGlyph;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/widgets/react_taps.dart' show kDoubleTapReaction;

import 'dev_chat_fakes.dart';
import 'mem_db.dart';

const _peer = 'amber-slow-river';
const _base = 1700000000000;
const _count = 120;

class _Db extends DevTestDb {
  _Db(super.mem);

  var pageReads = 0;
  final added = <String>[];
  final removed = <String>[];
  final queued = <String>[];

  static final _rows = [
    for (var i = 1; i <= _count; i++)
      {
        'id': i,
        'rowid': i,
        'peer_id': _peer,
        'direction': i % 3 == 0 ? 'out' : 'in',
        'plaintext': 'line number $i',
        'msg_uid': 'u$i',
        'sent': 1,
        'delivered': 1,
        'sent_at': _base + i * 60000,
        'written_at': _base + i * 60000,
      },
  ];

  final _reactions = <String, List<MapEntry<String, String>>>{};

  List<Map<String, Object?>> _slice(int from, int to) {
    pageReads++;
    final a = from.clamp(0, _count);
    return _rows.sublist(a, to.clamp(a, _count));
  }

  @override
  Future<Map<String, Object?>?> getContact(String haloId) async {
    for (final r in mem.rows('contacts')) {
      if (r['halo_id'] == haloId) return r;
    }
    return null;
  }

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
  Future<List<Map<String, Object?>>> vouchesFor(String haloId) async => [];
  @override
  Future<Map<String, Object?>?> shieldFor(String haloId) async => null;
  @override
  Future<int> countMessagesFrom(String peerId, {bool inGroups = false}) async =>
      _count;
  @override
  Future<int> countMessagesTo(String peerId) async => 0;
  @override
  Future<void> purgeExpiredBurns({
    Future<Set<String>> Function()? blocked,
  }) async {}
  @override
  Future<List<Map<String, Object?>>> messagesFor(String peerId) async =>
      _slice(0, _count);
  @override
  Future<List<Map<String, Object?>>> messagesPage(
    String peerId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) async {
    final end = (beforeRowid ?? _count + 1) - 1;
    return _slice(end - limit, end);
  }

  @override
  Future<List<Map<String, Object?>>> messagesFrom(
    String peerId, {
    required int rowid,
    int? at,
  }) async => _slice(rowid - 1, _count);
  @override
  Future<List<Map<String, Object?>>> messagesAfter(
    String peerId,
    int afterRowid,
  ) async => _slice(afterRowid, _count);
  @override
  Future<Map<String, Object?>?> messageIn(String peerId, String msgUid) async {
    final i = int.tryParse(msgUid.substring(1));
    return i == null || i < 1 || i > _count ? null : _rows[i - 1];
  }

  @override
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async => {
    for (final u in msgUids)
      if (_reactions[u] != null) u: _reactions[u]!,
  };
  @override
  Future<List<Map<String, Object?>>> pinnedIn({
    String? peerId,
    String? groupId,
  }) async => [];
  @override
  Future<bool> messageExists(String msgUid) async => true;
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
  Future<void> queueFrame(
    String msgUid,
    String kind,
    String peerId,
    String body,
  ) async => queued.add('$msgUid $kind');
  @override
  Future<bool> heldBack(String msgUid) async => false;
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

String _frames(List<int> us) {
  final s = [...us]..sort();
  final sum = us.fold(0, (a, b) => a + b);
  return 'max=${s.last}us p90=${s[(s.length * 0.9).floor()]}us sum=${sum}us '
      'over8ms=${us.where((u) => u > 8000).length}';
}

void main() {
  late _Db db;

  setUp(() async {
    setL10nLocale(const Locale('en'));
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(_Engine());
    lockState.openForTest();
    reactionPulse.clear();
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

  // rebuilds per widget type while [body] runs
  Future<Map<String, int>> counting(Future<void> Function() body) async {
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

  Future<void> open(WidgetTester t) async {
    t.view.physicalSize = const Size(1080, 2340);
    t.view.devicePixelRatio = 2.75;
    addTearDown(t.view.reset);
    await t.runAsync(() async {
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
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    for (var i = 0; i < 30; i++) {
      await t.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> doubleTap(WidgetTester t, Finder f) async {
    await t.tap(f, warnIfMissed: false);
    await t.pump(const Duration(milliseconds: 80));
    await t.tap(f, warnIfMissed: false);
  }

  // 1.5 s of 16 ms frames: the slowest frame and all of them, in us
  final frames = <List<int>>[];
  Future<void> settle(WidgetTester t) async {
    final run = <int>[];
    for (var i = 0; i < 94; i++) {
      final w = Stopwatch()..start();
      await t.pump(const Duration(milliseconds: 16));
      run.add(w.elapsedMicroseconds);
    }
    frames.add(run);
  }

  testWidgets('a heart redraws its own bubble, and reads no page again', (
    t,
  ) async {
    await open(t);
    final target = find.textContaining('line number $_count');
    expect(target, findsOneWidget);
    final shown = find
        .byWidgetPredicate((w) => w.runtimeType.toString() == '_Bubble')
        .evaluate()
        .length;
    expect(shown, greaterThan(4));

    final chip = find.byWidgetPredicate(
      (w) => w is ReactionGlyph && w.emoji == kDoubleTapReaction,
    );

    // on and off once, so the first pass pays no warm-up
    Future<(Map<String, int>, int)> heart() async {
      final reads = db.pageReads;
      final seen = await counting(() async {
        await doubleTap(t, target);
        await settle(t);
      });
      return (seen, db.pageReads - reads);
    }

    await heart();
    await heart();
    db.added.clear();
    db.removed.clear();
    db.queued.clear();
    frames.clear();
    final ons = <int>[];
    final offs = <int>[];
    var reads = 0;
    for (var round = 0; round < 3; round++) {
      final (on, onReads) = await heart();
      // the chip is on the bubble, drawn there alone
      expect(chip, findsOneWidget);
      final (off, offReads) = await heart();
      expect(chip, findsNothing);
      _say(
        'round $round shown=$shown\n'
        '  on: reads=$onReads bubbles=${on['_Bubble']} '
        'all=${on.values.fold(0, (a, b) => a + b)} '
        '${_frames(frames[frames.length - 2])}\n'
        '  off: reads=$offReads bubbles=${off['_Bubble']} '
        'all=${off.values.fold(0, (a, b) => a + b)} '
        '${_frames(frames.last)}',
      );
      ons.add(on['_Bubble'] ?? 0);
      offs.add(off['_Bubble'] ?? 0);
      reads += onReads + offReads;
    }
    _say('all: ${_frames([for (final f in frames) ...f])}');
    // the touched bubble alone, a few times over: a whole thread is ten
    // or more each time
    expect(ons, everyElement(inInclusiveRange(1, 3)));
    expect(offs, everyElement(inInclusiveRange(1, 2)));
    expect(reads, 0);
    // still written and queued each time, on and off
    expect(db.added, List.filled(3, 'u$_count $kDoubleTapReaction'));
    expect(db.removed, List.filled(3, 'u$_count'));
    expect(db.queued, [
      for (var i = 0; i < 3; i++) ...['u$_count reaction', 'u$_count reaction'],
    ]);
  });

  testWidgets('a heart on the next bubble inside the ring takes the ring '
      'off the first', (t) async {
    await open(t);
    final a = find.textContaining('line number $_count');
    final b = find.textContaining('line number ${_count - 1}');
    expect(a, findsOneWidget);
    expect(b, findsOneWidget);
    final bubbles = find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == '_Bubble',
    );
    int ringing() => bubbles
        .evaluate()
        .where((e) => (e.widget as dynamic).ripple == true)
        .length;
    await doubleTap(t, a);
    await t.pump(const Duration(milliseconds: 16));
    await t.pump(const Duration(milliseconds: 16));
    expect(ringing(), 1);
    await t.pump(const Duration(milliseconds: 200));
    await doubleTap(t, b);
    await t.pump(const Duration(milliseconds: 16));
    await t.pump(const Duration(milliseconds: 16));
    // the first one's ring went with the second one's
    expect(ringing(), 1);
    await settle(t);
    expect(ringing(), 0);
    expect(db.added, [
      'u$_count $kDoubleTapReaction',
      'u${_count - 1} $kDoubleTapReaction',
    ]);
    expect(
      find.byWidgetPredicate(
        (w) => w is ReactionGlyph && w.emoji == kDoubleTapReaction,
      ),
      findsNWidgets(2),
    );
  });
}

// numbers for the notes, with HEART_BENCH=1
void _say(String s) {
  // ignore: avoid_print
  if (Platform.environment['HEART_BENCH'] == '1') print(s);
}
