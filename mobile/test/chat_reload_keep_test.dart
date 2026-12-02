// SPDX-License-Identifier: GPL-3.0-or-later
// a receipt, a reaction or an edit reloads the open chat. someone reading
// back stays where they are, with the pages they scrolled in still there.
// a new message from them leaves the place too, and the jump button counts
// only what came in, never the pages scrolled in.
// the chat's own screen over rows kept in maps
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart' hide Curve;
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/dates.dart' show hourMinute;
import 'package:kryfo/album.dart' show AlbumTag;
import 'package:kryfo/widgets/album_grid.dart' show AlbumGrid;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        ChatHit,
        HaloEngine,
        appState,
        currentChatPeer,
        makePreKeyBundleB64,
        processPeerBundle,
        useDatabasesForTest,
        useEngineForTest,
        AppStateMessages,
        AppStateRoute,
        AppStateRefresh;
import 'package:kryfo/notifications.dart' show showMessageNotification;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart' show HaloColors;
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/widgets/chat_parts.dart'
    show JumpDownButton, UnreadDivider;
import 'signal_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'mem_db.dart';

const _peer = 'amber-long-thread';
const _rows = 400;
// a one-pixel png
const _dot =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==';

class _Db extends DevTestDb {
  _Db(super.mem);

  // pages fetched above the newest one
  int olderPages = 0;
  // reads of the newest page, as a chat opens
  int newestPages = 0;
  // reads of their muted flag alone: only an open chat asks for it
  int mutedReads = 0;
  // reads of every row held (a full reload), and how many each brought
  int fullReads = 0;
  int lastFull = 0;
  // the reactions on each row
  final reactions = <String, Map<String, String>>{};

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
  Future<bool> isMuted(String haloId) async {
    mutedReads++;
    return _flag(haloId, 'muted');
  }

  @override
  Future<bool> isVerified(String haloId) async => _flag(haloId, 'verified');

  @override
  Future<bool> keyChanged(String haloId) async => false;
  // verified under a key they no longer hold
  bool held = false;
  @override
  Future<bool> keyHeld(String haloId) async => held;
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
  }) async {
    if (beforeRowid != null) olderPages++;
    if (beforeRowid == null) newestPages++;
    final all = [
      for (final r in _thread(peerId))
        if (beforeRowid == null || (r['id'] as int) < beforeRowid) r,
    ];
    return all.sublist(all.length > limit ? all.length - limit : 0);
  }

  @override
  Future<List<Map<String, Object?>>> messagesAfter(
    String peerId,
    int afterRowid,
  ) async => [
    for (final r in _thread(peerId))
      if ((r['id'] as int) > afterRowid) r,
  ];
  // a window around one far up, as the index reads it
  @override
  Future<Map<String, Object?>?> messageIn(String peerId, String msgUid) async {
    final r = _row(msgUid);
    return r == null ? null : {...r, 'rowid': r['id']};
  }

  @override
  Future<ChatHit?> chatStartAbove(
    int id, {
    String? peerId,
    String? groupId,
    int before = 30,
  }) async {
    final ids = [for (final r in _thread(peerId!)) r['id'] as int];
    final i = ids.indexOf(id);
    if (i < 0) return null;
    final from = ids[i - before < 0 ? 0 : i - before];
    return (id: from, at: from);
  }

  @override
  Future<ChatHit?> chatEndBelow(
    int id, {
    String? peerId,
    String? groupId,
    int after = 60,
  }) async {
    final ids = [for (final r in _thread(peerId!)) r['id'] as int];
    final i = ids.indexOf(id);
    if (i < 0 || i + after >= ids.length) return null;
    return (id: ids[i + after], at: ids[i + after]);
  }

  @override
  Future<List<Map<String, Object?>>> messagesBetween(
    String peerId, {
    required int fromId,
    required int fromAt,
    required int toId,
    required int toAt,
  }) async {
    final rows = [
      for (final r in _thread(peerId))
        if ((r['id'] as int) >= fromId && (r['id'] as int) <= toId) r,
    ];
    fullReads++;
    lastFull = rows.length;
    return rows;
  }

  // the window's next page down
  @override
  Future<List<Map<String, Object?>>> messagesAfterAt(
    String peerId, {
    required int id,
    required int at,
    int limit = 60,
  }) async {
    final rows = [
      for (final r in _thread(peerId))
        if ((r['id'] as int) > id) r,
    ];
    return rows.length > limit ? rows.sublist(0, limit) : rows;
  }

  @override
  Future<List<Map<String, Object?>>> messagesFrom(
    String peerId, {
    required int rowid,
    int? at,
  }) async {
    final rows = [
      for (final r in _thread(peerId))
        if ((r['id'] as int) >= rowid) r,
    ];
    fullReads++;
    lastFull = rows.length;
    return rows;
  }

  @override
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async => {
    for (final u in msgUids)
      if (reactions[u] != null) u: reactions[u]!.entries.toList(),
  };
  @override
  Future<List<Map<String, Object?>>> pinnedIn({
    String? peerId,
    String? groupId,
  }) async => [];
  @override
  Future<bool> messageExists(String msgUid) async => _row(msgUid) != null;
  @override
  Future<void> setPowNonce(String msgUid, int nonce) async {}
  @override
  Future<int?> powNonceOf(String msgUid) async => null;
  @override
  Future<void> markSent(String msgUid) => mem.update(
    'messages',
    {'sent': 1},
    where: 'msg_uid = ?',
    whereArgs: [msgUid],
  );
  @override
  Future<bool> isSent(String msgUid) async => _row(msgUid)?['sent'] == 1;
  @override
  Future<({bool sent, bool delivered})> sendState(String msgUid) async =>
      (sent: _row(msgUid)?['sent'] == 1, delivered: false);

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
  }) async {
    await mem.insert('messages', {
      'peer_id': peerId,
      'direction': direction,
      'plaintext': plaintext,
      'sent_at': sentAt ?? DateTime.now().millisecondsSinceEpoch,
      'msg_uid': msgUid,
      'reply_to': replyTo,
      'sent': sent,
    });
  }
}

// android's shade, noting what is up
class _Shade extends AndroidFlutterLocalNotificationsPlugin {
  final up = <int>[];
  @override
  Future<void> show({
    required int id,
    String? title,
    String? body,
    AndroidNotificationDetails? notificationDetails,
    String? payload,
  }) async => up.add(id);
  @override
  Future<void> cancel({required int id, String? tag}) async => up.remove(id);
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
  late _Db db;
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
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(_Engine());
    docs = Directory.systemTemp.createTempSync('reload_keep');
    _mock('plugins.flutter.io/path_provider', (_) async => docs.path);
    _mock('com.llfbandit.record/messages', (_) async => null);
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
    final start = DateTime.now().millisecondsSinceEpoch - _rows * 60000;
    for (var i = 0; i < _rows; i++) {
      await mem.insert('messages', {
        'peer_id': _peer,
        'direction': i.isEven ? 'in' : 'out',
        'plaintext': 'note $i',
        'sent_at': start + i * 60000,
        'msg_uid': 'uid$i',
        'sent': 1,
      });
    }
    db = _Db(mem);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
  });

  tearDown(() {
    _mock('plugins.flutter.io/path_provider', null);
    _mock('com.llfbandit.record/messages', null);
    docs.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester t, [int beats = 6]) async {
    for (var i = 0; i < beats; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  // the thread itself: the one list that grows upward
  ScrollPosition thread(WidgetTester t) => t
      .stateList<ScrollableState>(find.byType(Scrollable))
      .firstWhere((s) => s.axisDirection == AxisDirection.up)
      .position;

  List<int> shown() => [
    for (var i = 0; i < _rows; i++)
      if (find
          .text('note $i', findRichText: true)
          .hitTestable()
          .evaluate()
          .isNotEmpty)
        i,
  ];

  Widget chat({String? jumpTo}) => ChatScreen(
    peerHaloId: _peer,
    peerOnion: '',
    peerXPub: 'ab' * 32,
    avatarSeed: _peer,
    jumpToUid: jumpTo,
  );

  // what the jump button says came in
  int badge(WidgetTester t) =>
      t.widget<JumpDownButton>(find.byType(JumpDownButton)).count;
  bool button(WidgetTester t) =>
      t.widget<JumpDownButton>(find.byType(JumpDownButton)).shown;

  // a message from them lands, as the receiver writes it
  Future<void> arrive(WidgetTester t, int n) async {
    await mem.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': 'new $n',
      'sent_at': DateTime.now().millisecondsSinceEpoch,
      'msg_uid': 'new$n',
      'sent': 1,
    });
    appState.chatChanged(_peer);
    await settle(t);
  }

  bool seen(String text) =>
      find.text(text, findRichText: true).hitTestable().evaluate().isNotEmpty;

  testWidgets('a chat opening reads its thread once, and again only when '
      'it changes', (t) async {
    lockState.openForTest();
    await devOpen(t, chat());
    await settle(t);
    // the unread count it clears tells the app, which tells the chat: the
    // thread did not change, so nothing is read again
    expect(db.newestPages, 1);
    expect(db.fullReads, 0);
    expect(seen('note 399'), isTrue);
    await arrive(t, 1);
    expect(seen('new 1'), isTrue);
    await devClose(t);
  });

  testWidgets('a chat opening reads their row once, not a flag at a time', (
    t,
  ) async {
    lockState.openForTest();
    await mem.update(
      'contacts',
      {'verified': 1, 'muted': 1},
      where: 'halo_id = ?',
      whereArgs: [_peer],
    );
    await devOpen(t, chat());
    await settle(t);
    // the muted flag came with their row
    expect(db.mutedReads, 0);
    // and the thread still shows
    expect(find.text('note 399', findRichText: true), findsOneWidget);
    await devClose(t);
  });

  testWidgets('back in front, it shows what came while it was away and '
      'takes down what rang', (t) async {
    lockState.openForTest();
    final shade = _Shade();
    FlutterLocalNotificationsPlatform.instance = shade;
    await devOpen(t, chat());
    await settle(t);
    // the chat is up to date with every note so far
    await arrive(t, 1);
    expect(seen('new 1'), isTrue);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    // written, and rung, with no note to the open chat
    await mem.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': 'while away',
      'sent_at': DateTime.now().millisecondsSinceEpoch,
      'msg_uid': 'away1',
      'sent': 1,
    });
    await t.runAsync(
      () => showMessageNotification(
        title: _peer,
        body: 'while away',
        chat: _peer,
        tag: 'a1b2c3',
        msgUid: 'away1',
      ),
    );
    expect(shade.up, hasLength(1));
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settle(t);
    expect(seen('while away'), isTrue);
    expect(shade.up, isEmpty);
    await devClose(t);
  });

  testWidgets('with the keyboard up, the message menu opens once it has '
      'gone, above where it was', (t) async {
    lockState.openForTest();
    await devOpen(t, chat());
    await settle(t);
    await t.tap(find.byType(TextField));
    await t.pump();
    // the keyboard: up while the composer has focus
    t.view.viewInsets = const FakeViewPadding(bottom: 900);
    addTearDown(t.view.resetViewInsets);
    void follow() {
      if (FocusManager.instance.primaryFocus?.context?.widget
          is! EditableText) {
        t.view.resetViewInsets();
      }
    }

    FocusManager.instance.addListener(follow);
    addTearDown(() => FocusManager.instance.removeListener(follow));
    await t.pump();
    await t.longPress(find.text('note 399', findRichText: true));
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 50));
    }
    final edit = find.text(l10n.commonEdit);
    expect(edit, findsOneWidget);
    // the menu sits wholly above whatever keyboard is up by then
    final keyTop =
        (t.view.physicalSize.height - t.view.viewInsets.bottom) /
        t.view.devicePixelRatio;
    expect(t.getRect(edit).bottom, lessThanOrEqualTo(keyTop));
    expect(t.view.viewInsets.bottom, 0);
    await t.tapAt(const Offset(5, 5));
    await settle(t);
    await devClose(t);
  });

  testWidgets('a photo and a file that came in say when, and the photo '
      'says what it is', (t) async {
    final sem = t.ensureSemantics();
    final png = File('${docs.path}/in_photo.png')
      ..writeAsBytesSync(base64Decode(_dot));
    final doc = File('${docs.path}/notes.pdf')..writeAsBytesSync([1, 2, 3]);
    // hours from the thread's own minutes, so no other row shares them
    final at = DateTime.now().millisecondsSinceEpoch + 3 * 3600000;
    await mem.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': '',
      'sent_at': at - 120000,
      'msg_uid': 'photo1',
      'media_path': png.path,
      'sent': 1,
    });
    await mem.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': '',
      'sent_at': at - 60000,
      'msg_uid': 'file1',
      'file_path': doc.path,
      'file_name': 'notes.pdf',
      'sent': 1,
    });
    await devOpen(t, chat());
    await settle(t);
    String hm(int ms) => hourMinute(DateTime.fromMillisecondsSinceEpoch(ms));
    expect(find.text(hm(at - 120000)), findsOneWidget);
    expect(find.text(hm(at - 60000)), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(l10n.appPhoto)), findsOneWidget);
    await devClose(t);
    sem.dispose();
  });

  testWidgets('a photo with a caption has flatter corners, the picture\'s '
      'meeting the card\'s', (t) async {
    final png = File('${docs.path}/captioned.png')
      ..writeAsBytesSync(base64Decode(_dot));
    final at = DateTime.now().millisecondsSinceEpoch + 3 * 3600000;
    for (final (uid, dir, text) in [
      ('cap-in', 'in', 'their caption'),
      ('cap-out', 'out', 'my caption'),
    ]) {
      await mem.insert('messages', {
        'peer_id': _peer,
        'direction': dir,
        'plaintext': text,
        'sent_at': at + (dir == 'out' ? 60000 : 0),
        'msg_uid': uid,
        'media_path': png.path,
        'sent': 1,
      });
    }
    // two albums with a caption: one led by a photo, one by a video
    final clip = File('${docs.path}/lead.mp4')..writeAsBytesSync([0, 0, 0, 1]);
    for (final (id, lead, text) in [
      ('a1b2c3d4e5f60718', 'photo', 'album caption'),
      ('b1b2c3d4e5f60718', 'video', 'video album caption'),
    ]) {
      for (var i = 0; i < 2; i++) {
        final video = lead == 'video' && i == 0;
        await mem.insert('messages', {
          'peer_id': _peer,
          'direction': 'in',
          'plaintext': i == 0 ? text : '',
          'sent_at': at - 600000 + (lead == 'video' ? 60000 : 0) + i,
          'msg_uid': '$id-$i',
          'media_path': video
              ? null
              : (File(
                  '${docs.path}/$id-$i.png',
                )..writeAsBytesSync(base64Decode(_dot))).path,
          'file_path': video ? clip.path : null,
          'file_name': video ? 'lead.mp4' : null,
          'sent': 1,
          ...AlbumTag(id, 2, i).toRow(),
        });
      }
    }
    // tall enough to build all four
    await devOpen(t, chat(), size: const Size(1000, 6000));
    await settle(t);
    expect(kCaptionCorner, lessThan(14));
    // the album's grid takes the card's corners
    final grids = t.widgetList<AlbumGrid>(find.byType(AlbumGrid)).toList();
    expect(grids, hasLength(2));
    for (final g in grids) {
      expect(g.captioned, isTrue);
      expect(g.radius, kCaptionCorner);
    }
    for (final text in ['album caption', 'video album caption']) {
      final card = t
          .widgetList<Container>(
            find.ancestor(
              of: find.text(text, findRichText: true),
              matching: find.byType(Container),
            ),
          )
          .map((c) => c.decoration)
          .whereType<BoxDecoration>()
          .firstWhere((b) => b.borderRadius is BorderRadiusDirectional);
      final r = card.borderRadius! as BorderRadiusDirectional;
      expect(r.topStart, const Radius.circular(kCaptionCorner), reason: text);
      expect(r.topEnd, const Radius.circular(kCaptionCorner), reason: text);
    }
    for (final (text, out) in [
      ('their caption', false),
      ('my caption', true),
    ]) {
      final card = t
          .widgetList<Container>(
            find.ancestor(
              of: find.text(text, findRichText: true),
              matching: find.byType(Container),
            ),
          )
          .map((c) => c.decoration)
          .whereType<BoxDecoration>()
          .firstWhere((b) => b.color == HaloColors.surface2);
      final r = card.borderRadius! as BorderRadiusDirectional;
      const c = Radius.circular(kCaptionCorner);
      expect(r.topStart, c, reason: text);
      expect(r.topEnd, c, reason: text);
      // the tail of the last in a run stays where it was
      expect(out ? r.bottomStart : r.bottomEnd, c, reason: text);
      expect(
        (out ? r.bottomEnd : r.bottomStart).x,
        anyOf(4, kCaptionCorner),
        reason: text,
      );
    }
    // the picture's top corners are the card's
    final clips = t
        .widgetList<ClipRRect>(find.byType(ClipRRect))
        .map((c) => c.borderRadius)
        .whereType<BorderRadius>()
        .where((b) => b.bottomLeft == Radius.zero && b.topLeft.x > 0);
    expect(clips, isNotEmpty);
    for (final b in clips) {
      expect(b.topLeft, const Radius.circular(kCaptionCorner));
      expect(b.topRight, const Radius.circular(kCaptionCorner));
    }
    await devClose(t);
  });

  testWidgets('a forward to the chat it is in lands in its own composer, '
      'with no second copy on top, and the chat stays the one read', (t) async {
    lockState.openForTest();
    await devOpen(t, chat());
    await settle(t);
    await t.longPress(find.text('note 399', findRichText: true));
    await settle(t);
    await t.tap(find.text(l10n.chatForward));
    await settle(t);
    // the sheet's row for this very chat, over the header's name
    await t.tap(find.text(_peer).last);
    await settle(t, 20);
    expect(find.byType(ChatScreen, skipOffstage: false), findsOneWidget);
    expect(
      t.widget<TextField>(find.byType(TextField).last).controller!.text,
      'note 399',
    );
    expect(currentChatPeer, _peer);
    await devClose(t);
  });

  testWidgets('a link edited to another link no longer shows the old '
      'page\'s title', (t) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    Future<void> linked(String uid, String text, String title, int at) =>
        mem.insert('messages', {
          'peer_id': _peer,
          'direction': 'out',
          'plaintext': text,
          'sent_at': at,
          'msg_uid': uid,
          'sent': 1,
          'preview': jsonEncode({
            'url': 'https://a.example/one',
            'title': title,
            'by': 'sender',
          }),
        });
    await linked('kept', 'see https://a.example/one', 'Still this page', now);
    await linked('moved', 'see https://b.example/two', 'An old page', now + 1);
    await devOpen(t, chat());
    await settle(t);
    expect(find.textContaining('Still this page'), findsOneWidget);
    expect(find.textContaining('An old page'), findsNothing);
    await devClose(t);
  });

  testWidgets('the header opens on the name given them, never on their '
      'three words first', (t) async {
    await mem.update(
      'contacts',
      {'nickname': 'Mira'},
      where: 'halo_id = ?',
      whereArgs: [_peer],
    );
    t.view.physicalSize = const Size(1000, 1800);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      devApp(
        ChatScreen(
          peerHaloId: _peer,
          peerOnion: '',
          peerXPub: 'ab' * 32,
          avatarSeed: _peer,
          nickname: 'Mira',
        ),
        still: true,
      ),
    );
    // the name line: the three words stay only as the small line under it
    for (var i = 0; i < 12; i++) {
      expect(find.byKey(const ValueKey<String>('Mira')), findsOneWidget);
      expect(find.byKey(const ValueKey<String>(_peer)), findsNothing);
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await t.pump(const Duration(milliseconds: 16));
    }
    await devClose(t);
  });

  testWidgets('the new messages line stays above the first new one as '
      'older pages come in', (t) async {
    // read up to the newest, then left
    await devOpen(t, chat());
    await settle(t);
    await devClose(t);
    for (var n = 1; n <= 2; n++) {
      await mem.insert('messages', {
        'peer_id': _peer,
        'direction': 'in',
        'plaintext': 'new $n',
        'sent_at': DateTime.now().millisecondsSinceEpoch + n,
        'msg_uid': 'new$n',
        'sent': 1,
      });
    }
    await devOpen(t, chat());
    await settle(t);
    // the row the line is drawn in
    Finder lineRow() => find
        .ancestor(
          of: find.byType(UnreadDivider),
          matching: find.byType(RepaintBoundary),
        )
        .first;
    bool aboveFirstNew() =>
        find.byType(UnreadDivider).evaluate().length == 1 &&
        find
            .descendant(
              of: lineRow(),
              matching: find.text('new 1', findRichText: true),
            )
            .evaluate()
            .isNotEmpty;
    expect(aboveFirstNew(), isTrue);
    for (var i = 0; i < 2; i++) {
      thread(t).jumpTo(thread(t).maxScrollExtent);
      await settle(t);
    }
    expect(db.olderPages, greaterThan(0));
    thread(t).jumpTo(0);
    await settle(t);
    expect(aboveFirstNew(), isTrue);
    await devClose(t);
  });

  testWidgets('a reload with nothing new keeps the place and the pages', (
    t,
  ) async {
    await devOpen(t, chat());
    await settle(t);
    expect(shown(), contains(_rows - 1));
    // up to the top of the first page: the next one comes in
    for (var i = 0; i < 2; i++) {
      thread(t).jumpTo(thread(t).maxScrollExtent);
      await settle(t);
    }
    final reading = shown();
    // reading what only the second page brought
    expect(reading, isNotEmpty);
    expect(reading.first, lessThan(_rows - 60));
    final at = thread(t).pixels;
    expect(at, greaterThan(0));
    final paged = db.olderPages;
    expect(paged, greaterThan(0));

    // a receipt for one of ours lands: the rev moves, no row is new
    await mem.update(
      'messages',
      {'delivered': 1},
      where: 'msg_uid = ?',
      whereArgs: ['uid${_rows - 1}'],
    );
    appState.chatChanged(_peer);
    await settle(t);
    expect(thread(t).pixels, at);
    expect(shown(), reading);
    // the page scrolled in was kept, not dropped and fetched again
    expect(db.olderPages, paged);
    await devClose(t);
  });

  testWidgets('a reload at the newest message stays at the newest', (t) async {
    await devOpen(t, chat());
    await settle(t);
    expect(thread(t).pixels, 0);
    appState.chatChanged(_peer);
    await settle(t);
    expect(thread(t).pixels, 0);
    expect(shown(), contains(_rows - 1));
    await devClose(t);
  });

  testWidgets('a new message while reading back leaves the place, and the '
      'jump button counts it', (t) async {
    await devOpen(t, chat());
    await settle(t);
    for (var i = 0; i < 2; i++) {
      thread(t).jumpTo(thread(t).maxScrollExtent);
      await settle(t);
    }
    expect(db.olderPages, greaterThan(0));
    final reading = shown();
    expect(reading.first, lessThan(_rows - 60));
    // the pages scrolled in are not new
    expect(badge(t), 0);

    await arrive(t, 1);
    await arrive(t, 2);
    expect(thread(t).pixels, greaterThan(240));
    expect(shown(), reading);
    expect(seen('new 2'), isFalse);
    expect(badge(t), 2);
    expect(button(t), isTrue);

    // the button takes them down, and the count goes
    await t.tap(find.byType(JumpDownButton));
    await settle(t, 12);
    expect(thread(t).pixels, 0);
    expect(seen('new 2'), isTrue);
    expect(badge(t), 0);
    await devClose(t);
  });

  testWidgets('a new message at the newest is followed', (t) async {
    await devOpen(t, chat());
    await settle(t);
    expect(thread(t).pixels, 0);
    await arrive(t, 1);
    expect(thread(t).pixels, 0);
    expect(seen('new 1'), isTrue);
    expect(badge(t), 0);
    await devClose(t);
  });

  testWidgets('a new message just above the newest, where no jump button '
      'shows, is followed', (t) async {
    await devOpen(t, chat());
    await settle(t);
    thread(t).jumpTo(150);
    await settle(t);
    expect(button(t), isFalse);
    for (var n = 1; n <= 3; n++) {
      await arrive(t, n);
      expect(thread(t).pixels, 0);
      expect(seen('new $n'), isTrue);
      expect(button(t), isFalse);
      expect(badge(t), 0);
    }
    await devClose(t);
  });

  testWidgets('a swipe to reply while reading back keeps the place as the '
      'quote and the keyboard come up', (t) async {
    lockState.openForTest();
    await devOpen(t, chat());
    await settle(t);
    thread(t).jumpTo(1500);
    await settle(t);
    final before = thread(t).pixels;
    final reading = shown();
    expect(reading, isNotEmpty);
    // the lowest thread row in view, so it stays in view over the keyboard
    final target = reading.where((i) => i < _rows - 20).last;
    await t.drag(
      find.text('note $target', findRichText: true),
      const Offset(140, 0),
    );
    await t.pump();
    // the keyboard follows the composer's focus, over a few frames
    expect(
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<EditableText>(),
      isNotNull,
    );
    for (final h in [120.0, 360.0, 600.0, 900.0]) {
      t.view.viewInsets = FakeViewPadding(bottom: h);
      await t.pump(const Duration(milliseconds: 16));
    }
    addTearDown(t.view.resetViewInsets);
    await settle(t);
    expect(find.byType(EditableText), findsWidgets);
    expect(thread(t).pixels, closeTo(before, 1));
    expect(button(t), isTrue);
    // the bubble and its quote over the composer
    expect(
      find.text('note $target', findRichText: true).hitTestable(),
      findsNWidgets(2),
    );
    t.view.resetViewInsets();
    await settle(t);
    await devClose(t);
  });

  testWidgets('a new message in the middle of a fling leaves the rows where '
      'they were going', (t) async {
    await devOpen(t, chat());
    await settle(t);
    // the same fling twice, the second with a message landing on the way
    Future<(List<int>, double)> fling({bool withNew = false}) async {
      thread(t).jumpTo(1500);
      await settle(t);
      (thread(t) as ScrollPositionWithSingleContext).goBallistic(1200);
      await t.pump(const Duration(milliseconds: 50));
      await t.pump(const Duration(milliseconds: 50));
      expect(thread(t).isScrollingNotifier.value, isTrue);
      if (withNew) {
        await mem.insert('messages', {
          'peer_id': _peer,
          'direction': 'in',
          'plaintext': 'new 1',
          'sent_at': DateTime.now().millisecondsSinceEpoch,
          'msg_uid': 'new1',
          'sent': 1,
        });
        appState.chatChanged(_peer);
        // the row lands while the fling runs
        for (var i = 0; i < 6; i++) {
          await t.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await t.pump(const Duration(milliseconds: 16));
        }
        expect(thread(t).isScrollingNotifier.value, isTrue);
      }
      for (var i = 0; i < 40; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
      expect(thread(t).isScrollingNotifier.value, isFalse);
      final rows = shown();
      final at = find.text('note ${rows.first}', findRichText: true).first;
      return (rows, t.getTopLeft(at).dy);
    }

    final (going, top) = await fling();
    final (went, topAfter) = await fling(withNew: true);
    expect(went, going);
    expect(topAfter, moreOrLessEquals(top, epsilon: 1));
    expect(badge(t), 1);
    await devClose(t);
  });

  testWidgets('opened at an old message, the jump button counts nothing yet', (
    t,
  ) async {
    await devOpen(t, chat(jumpTo: 'uid40'));
    await settle(t, 12);
    expect(thread(t).pixels, greaterThan(240));
    expect(badge(t), 0);
    await arrive(t, 1);
    expect(badge(t), 1);
    await devClose(t);
  });

  testWidgets('a verified contact whose key moved gets no composer: the '
      'number to check or the new key to accept, until one is done', (t) async {
    lockState.openForTest();
    db.held = true;
    await devOpen(t, chat());
    await settle(t);
    expect(find.text(l10n.chatCheckTheNumber), findsOneWidget);
    expect(find.text(l10n.chatAcceptNewKey), findsOneWidget);
    expect(find.text(l10n.chatMessage), findsNothing);

    // checked somewhere else: the composer is back
    db.held = false;
    appState.keyChanged();
    await settle(t);
    expect(find.text(l10n.chatCheckTheNumber), findsNothing);
    expect(find.text(l10n.chatMessage), findsOneWidget);
  });

  // hunt D6: a receipt, a reaction or an edit names its row, and only that
  // row is read again. far back, the newest rows held go, so a reload reads
  // a window, not every row down to the newest
  Future<void> upPages(WidgetTester t, int n) async {
    for (var i = 0; i < n; i++) {
      thread(t).jumpTo(thread(t).maxScrollExtent);
      await settle(t);
    }
  }

  testWidgets('a reaction and an edit read their row only, in place', (
    t,
  ) async {
    await devOpen(t, chat());
    await settle(t);
    await upPages(t, 2);
    final reading = shown();
    final at = thread(t).pixels;
    final reads = db.fullReads;
    final mid = reading[reading.length ~/ 2];
    // they reacted to one in view and edited it
    db.reactions['uid$mid'] = {'them': '\u{1F44D}'};
    await mem.update(
      'messages',
      {'plaintext': 'note $mid, said better', 'edited': 1},
      where: 'msg_uid = ?',
      whereArgs: ['uid$mid'],
    );
    appState.chatRowsChanged(_peer, {'uid$mid'});
    await settle(t);
    expect(db.fullReads, reads, reason: 'no full reload');
    expect(seen('note $mid, said better'), isTrue);
    expect(find.text('\u{1F44D}', findRichText: true), findsWidgets);
    expect(thread(t).pixels, at);
    // a receipt for a row not held reads nothing at all
    appState.chatRowsChanged(_peer, {'nowhere'});
    await settle(t);
    expect(db.fullReads, reads);
    // a change that names no row still reads them all
    appState.chatChanged(_peer);
    await settle(t);
    expect(db.fullReads, reads + 1);
    // a row taken back since: the full read lets it go
    await mem.delete('messages', where: 'msg_uid = ?', whereArgs: ['uid$mid']);
    appState.chatRowsChanged(_peer, {'uid$mid'});
    await settle(t, 12);
    expect(db.fullReads, reads + 2);
    await devClose(t);
  });

  // opened at an old one, read down a page at a time: every step's rows in
  // view and how far the list sits
  Future<List<List<num>>> walkDown(WidgetTester t) async {
    final out = <List<num>>[];
    await devOpen(t, chat(jumpTo: 'uid40'));
    await settle(t, 12);
    out.add(shown());
    for (var i = 0; i < 14 && !seen('note ${_rows - 1}'); i++) {
      // a scroll near the bottom, whichever way it moves
      thread(t).jumpTo(thread(t).pixels > 0 ? 0 : 1);
      await settle(t);
      out.add([...shown(), thread(t).pixels.round()]);
    }
    // a change that names no row
    appState.chatChanged(_peer);
    await settle(t);
    out.add(shown());
    await arrive(t, 1);
    out.add([if (seen('new 1')) 1, badge(t)]);
    await devClose(t);
    return out;
  }

  testWidgets('read down from a jump, the far end goes, and nothing shows '
      'it', (t) async {
    chatHoldMost = 100000;
    addTearDown(() => chatHoldMost = 600);
    final whole = await walkDown(t);
    await mem.delete('messages', where: 'msg_uid = ?', whereArgs: ['new1']);
    chatHoldMost = 90;
    db.fullReads = 0;
    final trimmed = await walkDown(t);
    expect(trimmed, whole);
    expect(seen('new 1'), isFalse);
  });

  testWidgets('read down from a jump, a reload reads only the rows held', (
    t,
  ) async {
    chatHoldMost = 90;
    addTearDown(() => chatHoldMost = 600);
    await devOpen(t, chat(jumpTo: 'uid40'));
    await settle(t, 12);
    for (var i = 0; i < 4; i++) {
      thread(t).jumpTo(thread(t).pixels > 0 ? 0 : 1);
      await settle(t);
    }
    final reading = shown();
    final at = thread(t).pixels;
    appState.chatChanged(_peer);
    await settle(t);
    expect(db.lastFull, lessThanOrEqualTo(90 + 60));
    expect(shown(), reading);
    expect(thread(t).pixels, at);
    // and up again: the rows that went page in as before
    for (var i = 0; i < 3; i++) {
      thread(t).jumpTo(thread(t).maxScrollExtent);
      await settle(t);
    }
    expect(shown(), isNotEmpty);
    await devClose(t);
  });

  testWidgets('a jump to an old one with rows trimmed lands on it', (t) async {
    chatHoldMost = 90;
    addTearDown(() => chatHoldMost = 600);
    await devOpen(t, chat(jumpTo: 'uid40'));
    await settle(t, 12);
    expect(seen('note 40'), isTrue);
    expect(badge(t), 0);
    await devClose(t);
  });
}
