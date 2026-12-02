// SPDX-License-Identifier: GPL-3.0-or-later
// a voice note sent as a reply: the player and its transcript line start at
// the bubble's leading edge under the wider quote, in either direction, in
// dark and light. the chat's own screen over rows kept in maps
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart' hide Curve;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/album.dart' show AlbumTag;
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        HaloEngine,
        appState,
        makePreKeyBundleB64,
        processPeerBundle,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateRefresh;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/theme.dart' show HaloColors;
import 'package:kryfo/widgets/media_bubbles.dart' show VoiceBubble;
import 'signal_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'narrow_settings.dart' show loadAppFonts;
import 'mem_db.dart';

const _peer = 'amber-who-listens';

class _Db extends DevTestDb {
  _Db(super.mem);

  Map<String, Object?>? _contact(String id) {
    for (final r in mem.rows('contacts')) {
      if (r['halo_id'] == id) return r;
    }
    return null;
  }

  Map<String, Object?>? _row(String uid) {
    for (final r in mem.rows('messages')) {
      if (r['msg_uid'] == uid) return r;
    }
    return null;
  }

  List<Map<String, Object?>> _thread(String peer) => [
    for (final r in mem.rows('messages'))
      if (r['peer_id'] == peer && r['group_id'] == null)
        {...r, 'rowid': r['id']},
  ];

  bool _flag(String id, String col) => _contact(id)?[col] == 1;

  @override
  Future<Map<String, Object?>?> getContact(String haloId) async =>
      _contact(haloId);
  @override
  Future<bool> isAccepted(String haloId) async => _flag(haloId, 'accepted');
  @override
  Future<bool> isBackPaired(String peerId) async =>
      _flag(peerId, 'back_paired');
  @override
  Future<bool> isBlocked(String haloId) async => _flag(haloId, 'blocked');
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
      _thread(peerId).where((r) => r['direction'] == 'in').length;
  @override
  Future<int> countMessagesTo(String peerId) async =>
      _thread(peerId).where((r) => r['direction'] == 'out').length;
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
      _thread(peerId);
  @override
  Future<List<Map<String, Object?>>> messagesPage(
    String peerId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) async => [
    for (final r in _thread(peerId))
      if (beforeRowid == null || (r['id'] as int) < beforeRowid) r,
  ];
  @override
  Future<List<Map<String, Object?>>> messagesAfter(
    String peerId,
    int afterRowid,
  ) async => [
    for (final r in _thread(peerId))
      if ((r['id'] as int) > afterRowid) r,
  ];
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
  Future<bool> messageExists(String msgUid) async => _row(msgUid) != null;
  @override
  Future<bool> isSent(String msgUid) async => _row(msgUid)?['sent'] == 1;
  @override
  Future<({bool sent, bool delivered})> sendState(String msgUid) async => (
    sent: _row(msgUid)?['sent'] == 1,
    delivered: _row(msgUid)?['delivered'] == 1,
  );
  // as the app's: the clock of a timed message of ours, started if unset
  @override
  Future<int?> lightBurn(String msgUid) async {
    final r = _row(msgUid);
    if (r == null) return null;
    final lit = r['burn_at'] as int?;
    final secs = r['burn_secs'] as int?;
    if (lit != null || secs == null) return lit;
    final at = DateTime.now().millisecondsSinceEpoch + secs * 1000;
    await mem.update(
      'messages',
      {'burn_at': at},
      where: 'msg_uid = ?',
      whereArgs: [msgUid],
    );
    return at;
  }

  @override
  Future<void> saveMessage(
    String peerId,
    String direction,
    String plaintext, {
    int? burnAt,
    int? burnSecs,
    String? msgUid,
    String? replyTo,
    String? groupId,
    String? mediaPath,
    String? filePath,
    String? fileName,
    bool voiceDisguised = false,
    bool saved = false,
    int sent = 1,
    String? preview,
    bool secure = false,
    String? poll,
    String? sticker,
    int? sentAt,
    int? writtenAt,
    bool viaDev = false,
    AlbumTag? album,
    bool spoiler = false,
  }) async {}
}

// nothing is sent here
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
  late MemDb mem;
  late Directory docs;

  setUpAll(() async {
    final me = testKeyPair();
    await signalSession.bootstrap(
      database: MemDb(),
      xPubBytes: me.publicKey.serialize().sublist(1),
      xPrivBytes: me.privateKey.serialize(),
    );
    final pair = testKeyPair();
    final amber = SignalSession();
    await amber.bootstrap(
      database: MemDb(),
      xPubBytes: pair.publicKey.serialize().sublist(1),
      xPrivBytes: pair.privateKey.serialize(),
    );
    await processPeerBundle(_peer, await makePreKeyBundleB64(amber));
    await loadAppFonts();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(_Engine());
    docs = Directory.systemTemp.createTempSync('voice_reply');
    _mock('plugins.flutter.io/path_provider', (_) async => docs.path);
    _mock('com.llfbandit.record/messages', (_) async => null);
    // a voice bubble reads its length with a player this host has not
    _mock('com.ryanheise.just_audio.methods', (c) async {
      if (c.method == 'init') return Completer<Object?>().future;
      return <String, Object?>{};
    });
    final note = File('${docs.path}/note.wav')
      ..writeAsBytesSync(List.filled(4096, 7));
    mem = MemDb();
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
    // a fixed clock: the goldens show the same times on every run
    final at = DateTime(2026, 11, 20, 21, 4).millisecondsSinceEpoch;
    await mem.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext':
          'Are we still meeting at the old bridge on Saturday morning, '
          'or later in the afternoon',
      'sent_at': at,
      'msg_uid': 'in1',
      'sent': 1,
      'id': 1,
    });
    // ours, a reply to theirs, and a plain one under it
    for (final (id, uid, reply) in [(2, 'v1', 'in1'), (3, 'v2', null)]) {
      await mem.insert('messages', {
        'peer_id': _peer,
        'direction': 'out',
        'plaintext': '',
        'sent_at': at + id * 60000,
        'msg_uid': uid,
        'file_path': note.path,
        'file_name': 'voice.wav',
        'reply_to': reply,
        'sent': 1,
        'delivered': 1,
        'id': id,
      });
    }
    final db = _Db(mem);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
  });

  tearDown(() {
    HaloColors.setLight(false);
    _mock('plugins.flutter.io/path_provider', null);
    _mock('com.llfbandit.record/messages', null);
    _mock('com.ryanheise.just_audio.methods', null);
    docs.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester t, [int beats = 8]) async {
    for (var i = 0; i < beats; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Widget chat() => ChatScreen(
    peerHaloId: _peer,
    peerOnion: '',
    peerXPub: 'ab' * 32,
    avatarSeed: _peer,
  );

  for (final (name, light, locale) in [
    ('dark', false, const Locale('en')),
    ('light', true, const Locale('en')),
    ('ar', false, const Locale('ar')),
  ]) {
    testWidgets('$name: a voice reply starts at the bubble\'s leading edge, '
        'under the quote', (t) async {
      HaloColors.setLight(light);
      lockState.openForTest();
      await devOpen(
        t,
        chat(),
        still: true,
        locale: locale,
        size: const Size(780, 1400),
      );
      await settle(t);
      final voices = find.byType(VoiceBubble);
      expect(voices, findsNWidgets(2));
      // the quote: its one line, not their message above
      final quote = t.getRect(
        find.byWidgetPredicate(
          (w) =>
              w is Text &&
              w.maxLines == 1 &&
              (w.data ?? '').contains('Saturday'),
        ),
      );
      // the list runs newest first: the reply is the one right under the
      // quote
      final rects = [for (var i = 0; i < 2; i++) t.getRect(voices.at(i))]
        ..sort((a, b) => a.top.compareTo(b.top));
      final reply = rects.first;
      final plain = rects.last;
      expect(reply.top, greaterThan(quote.bottom));
      expect(reply.top - quote.bottom, lessThan(40));
      final rtl = locale.languageCode == 'ar';
      // the quote's text and the player share the leading edge, give or
      // take the quote's bar and inset
      if (rtl) {
        expect(
          (reply.right - quote.right).abs(),
          lessThan(16),
          reason: '$reply $quote',
        );
      } else {
        expect(
          (reply.left - quote.left).abs(),
          lessThan(16),
          reason: '$reply $quote',
        );
      }
      // and the plain one is as wide as its player, as before
      expect(plain.width, reply.width);
      await expectLater(
        find.byType(ChatScreen),
        matchesGoldenFile('goldens/voice_reply_$name.png'),
      );
      await devClose(t);
    });
  }
}
