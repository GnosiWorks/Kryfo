// SPDX-License-Identifier: GPL-3.0-or-later
// a held message's reaction bar and action card stay inside the screen's
// safe part on a small phone, its top and bottom message alike, and draw
// no text in the fallback style. with KRYFO_SHOTS set, the screens are
// kept as pngs
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide Curve;
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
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
        AppStateRoute,
        AppStateRefresh;
import 'package:kryfo/reactions/reaction_bar.dart' show ReactionPicker;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/widgets/menu_backdrop.dart';
import 'package:kryfo/widgets/message_menu.dart';
import 'package:kryfo/widgets/once_told.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'fallback_text.dart';
import 'mem_db.dart';

const _peer = 'amber-slow-river';

class _Db extends DevTestDb {
  _Db(super.mem);

  bool keyMoved = false;
  final reactions = <String, List<MapEntry<String, String>>>{};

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
  Future<bool> isMuted(String haloId) async => _flag(haloId, 'muted');
  @override
  Future<bool> isVerified(String haloId) async => _flag(haloId, 'verified');
  @override
  Future<bool> keyChanged(String haloId) async => keyMoved;
  @override
  Future<void> setKeyChanged(String haloId, bool changed) async =>
      keyMoved = changed;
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
  }) async => _thread(peerId);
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
  Future<void> queueFrame(
    String msgUid,
    String kind,
    String peerId,
    String body,
  ) async {}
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
  Future<({bool sent, bool delivered})> sendState(String msgUid) async =>
      (sent: _row(msgUid)?['sent'] == 1, delivered: false);
}

// the relay: nothing is answered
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

  Future<void> world({bool fileFirst = false}) async {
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
    final doc = File('${docs.path}/plan.txt')..writeAsStringSync('plan');
    final now = DateTime.now().millisecondsSinceEpoch;
    final lines = [
      ('in', 'did you see the lighthouse photos'),
      ('out', 'yes, the wide lens ones are great'),
      ('in', 'the one at dusk is my favourite'),
      ('out', 'same, the light on the water'),
      ('in', 'printing it for the hallway'),
      ('out', 'send me the big file?'),
      ('in', 'are you there'),
    ];
    // the file, empty words, first or last
    if (fileFirst) {
      lines.insert(0, ('in', ''));
    } else {
      lines.add(('in', ''));
    }
    for (final (i, (dir, text)) in lines.indexed) {
      await mem.insert('messages', {
        'peer_id': _peer,
        'direction': dir,
        'plaintext': text,
        'msg_uid': 'u-$i',
        'sent': 1,
        'sent_at': now - 600000 + i * 60000,
        if (text.isEmpty) 'file_path': doc.path,
        if (text.isEmpty) 'file_name': 'plan.txt',
      });
    }
    useDatabasesForTest(_Db(mem), Session(_Db(mem)));
    await appState.refreshContacts();
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(_Engine());
    lockState.openForTest();
    OnceTold.forgetForTest();
    docs = Directory.systemTemp.createTempSync('menu_bounds');
    _mock('plugins.flutter.io/path_provider', (_) async => docs.path);
    _mock('com.llfbandit.record/messages', (_) async => null);
    await world();
  });

  tearDown(() {
    _mock('plugins.flutter.io/path_provider', null);
    _mock('com.llfbandit.record/messages', null);
    docs.deleteSync(recursive: true);
  });

  Widget chat() => const ChatScreen(
    peerHaloId: _peer,
    peerOnion: '',
    peerXPub:
        'abababababababababababababababababababababababababababababababab',
    avatarSeed: _peer,
  );

  // the whole screen, overlays included
  Future<void> keep(WidgetTester t, String name) async {
    final shots = Platform.environment['KRYFO_SHOTS'];
    if (shots == null) return;
    final layer = t.binding.renderViews.first.debugLayer! as OffsetLayer;
    final size = t.view.physicalSize;
    await t.runAsync(() async {
      final img = await layer.toImage(Offset.zero & size, pixelRatio: 1);
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      Directory(shots).createSync(recursive: true);
      File('$shots/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }

  // the app's latin fonts and its icons, the emoji font for the bar
  Future<void> fonts(WidgetTester t) async {
    WidgetsApp.debugAllowBannerOverride = false;
    addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
    await t.runAsync(() async {
      final flutter = '${Platform.environment['HOME']}/flutter';
      final families = {
        'Fraunces': ['assets/fonts/Fraunces.ttf'],
        'Instrument Sans': ['assets/fonts/InstrumentSans.ttf'],
        'JetBrains Mono': ['assets/fonts/JetBrainsMono.ttf'],
        'MaterialIcons': [
          '$flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
        ],
        'Noto Sans Arabic': [
          '$flutter/engine/src/flutter/txt/third_party/fonts/NotoColorEmoji.ttf',
        ],
      };
      for (final e in families.entries) {
        final l = FontLoader(e.key);
        for (final f in e.value) {
          if (!File(f).existsSync()) continue;
          l.addFont(File(f).readAsBytes().then((b) => ByteData.sublistView(b)));
        }
        await l.load();
      }
    });
  }

  // a small phone, 320 x 568, its status bar and gesture bar in
  Future<void> small(WidgetTester t) async {
    t.view.padding = const FakeViewPadding(top: 72, bottom: 72);
    t.view.viewPadding = const FakeViewPadding(top: 72, bottom: 72);
    addTearDown(t.view.resetPadding);
    addTearDown(t.view.resetViewPadding);
    await devOpen(t, chat(), size: const Size(960, 1704), ratio: 3);
  }

  Future<void> hold(WidgetTester t, Finder bubble) async {
    await t.longPress(bubble);
    await t.pump();
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(MenuBackdrop), findsOneWidget);
  }

  void inside(WidgetTester t, String where) {
    final mq = MediaQuery.of(t.element(find.byType(ChatScreen)));
    final top = mq.viewPadding.top;
    final bottom =
        mq.size.height -
        [
          mq.padding.bottom,
          mq.viewPadding.bottom,
          mq.viewInsets.bottom,
        ].reduce((a, b) => a > b ? a : b);
    for (final f in [
      find.byType(MessageMenuCard),
      find.byType(ReactionPicker),
    ]) {
      if (f.evaluate().isEmpty) continue;
      final r = t.getRect(f);
      expect(r.top, greaterThanOrEqualTo(top), reason: '$where $f top');
      expect(r.bottom, lessThanOrEqualTo(bottom), reason: '$where $f bottom');
      expect(r.left, greaterThanOrEqualTo(0), reason: '$where $f left');
      expect(
        r.right,
        lessThanOrEqualTo(mq.size.width),
        reason: '$where $f right',
      );
    }
    // the first row, copy, is on the screen
    expect(find.text(l10n.fileOpenWith), findsOneWidget);
  }

  testWidgets('small phone: the file at the top keeps its menu on screen, '
      'its note in the house style', (t) async {
    await world(fileFirst: true);
    await fonts(t);
    await small(t);
    // up to the oldest, which sits under the chat's bar
    await t.fling(find.text('are you there'), const Offset(0, 3000), 3000);
    await t.pump(const Duration(seconds: 2));
    await hold(t, find.textContaining('plan', findRichText: true).first);
    await keep(t, 'top');
    inside(t, 'top');
    expectHouseText('top');
    await devClose(t);
  });

  testWidgets('small phone: the file at the bottom keeps its menu on screen, '
      'its note in the house style', (t) async {
    await fonts(t);
    await small(t);
    await hold(t, find.textContaining('plan', findRichText: true).first);
    await keep(t, 'bottom');
    inside(t, 'bottom');
    expectHouseText('bottom');
    await devClose(t);
  });
}
