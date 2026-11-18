// SPDX-License-Identifier: GPL-3.0-or-later
// the first-time hints from the 0.6.2 board: the pill over the reaction bar
// and the formatting tip over the composer. shown once each, never under
// reduced motion for the pill. with KRYFO_SHOTS set, the screens are kept
// as pngs
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide Curve;
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart' show containerKeys;
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/format/format_toolbar.dart';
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
import 'package:kryfo/reactions/react_hint.dart';
import 'package:kryfo/reactions/reaction_bar.dart' show ReactionPicker;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/menu_backdrop.dart';
import 'package:kryfo/widgets/once_told.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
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
  late _Db db;
  late Directory docs;

  Future<void> world() async {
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
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final (i, (dir, text)) in [
      ('out', 'morning'),
      ('in', 'did you see the lighthouse photos'),
      ('out', 'yes, the wide lens ones are great'),
      ('in', 'the one at dusk is my favourite'),
      ('out', 'same, the light on the water'),
      ('in', 'printing it for the hallway'),
      ('out', 'send me the big file?'),
      ('in', 'after lunch'),
      ('in', 'are you there'),
    ].indexed) {
      await mem.insert('messages', {
        'peer_id': _peer,
        'direction': dir,
        'plaintext': text,
        'msg_uid': 'u-$i',
        'sent': 1,
        'sent_at': now - 600000 + i * 60000,
      });
    }
    db = _Db(mem);
    useDatabasesForTest(db, Session(db));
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
    docs = Directory.systemTemp.createTempSync('first_hints');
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

  Finder bubble(String text) =>
      find.textContaining(text, findRichText: true).first;

  Future<void> openMenu(WidgetTester t, String text) async {
    await t.longPress(bubble(text));
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.byType(MenuBackdrop), findsOneWidget);
  }

  Future<void> focusComposer(WidgetTester t) async {
    await t.tap(find.byType(TextField).last);
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
  }

  // the whole screen, overlays included
  Future<void> keep(WidgetTester t, String name) async {
    final shots = Platform.environment['KRYFO_SHOTS'];
    if (shots == null) return;
    final layer = t.binding.renderViews.first.debugLayer! as OffsetLayer;
    // the view's layer is in physical pixels: half of them is 540 x 1170
    final size = t.view.physicalSize;
    await t.runAsync(() async {
      final img = await layer.toImage(Offset.zero & size, pixelRatio: 0.5);
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      Directory(shots).createSync(recursive: true);
      File('$shots/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }

  // the app's latin fonts and its icons. an english shot needs no arabic,
  // so the emoji font stands in that fallback's place: the test engine
  // draws a glyph only from a family the style names
  Future<void> loadFonts(WidgetTester t) => t.runAsync(() async {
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

  Future<void> fonts(WidgetTester t) {
    // no debug banner on a shot
    WidgetsApp.debugAllowBannerOverride = false;
    addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
    return loadFonts(t);
  }

  Finder pill() => find.text(l10n.reactHoldPill);
  Finder tip() => find.byType(FormatTip);
  Future<bool?> told(String k) async =>
      (await SharedPreferences.getInstance()).getBool(k);
  Future<void> closeMenu(WidgetTester t) async {
    await t.binding.handlePopRoute();
    await t.pump();
    await t.pump(const Duration(milliseconds: 500));
    expect(find.byType(MenuBackdrop), findsNothing);
  }

  testWidgets('the pill shows over the bar the first time, then never', (
    t,
  ) async {
    await devOpen(t, chat(), size: const Size(1080, 2340), ratio: 3);
    // the newest sits low: the card goes over its bar, no pill, not spent
    await openMenu(t, 'are you there');
    expect(pill(), findsNothing);
    expect(await told('react_hold_told'), isNot(isTrue));
    await closeMenu(t);
    await openMenu(t, 'the one at dusk');
    expect(pill(), findsOneWidget);
    expect(await told('react_hold_told'), isTrue);
    // over the bar, 8 px above it
    final r = t.getRect(find.byKey(const ValueKey('react-hint-pill')));
    final bar = t.getRect(find.byType(ReactionPicker));
    expect(r.height, 24);
    expect(r.bottom, closeTo(bar.top - 8, 1));
    expect(r.center.dx, closeTo(bar.center.dx, 1));
    // it fades by itself at 2.6 s, the menu still open
    await t.pump(const Duration(milliseconds: 2600));
    final o = t.widget<Opacity>(
      find.ancestor(of: pill(), matching: find.byType(Opacity)).first,
    );
    expect(o.opacity, 0);
    await closeMenu(t);
    await openMenu(t, 'the one at dusk');
    expect(pill(), findsNothing);
    await closeMenu(t);
    await devClose(t);
  });

  testWidgets('asking does not spend the pill, only showing it', (t) async {
    await t.runAsync(() => OnceTold.warm(kReactHoldTold));
    bool ask() =>
        reactHintNow(still: false, barTop: 400, safeTop: 30, cardAbove: false);
    expect(ask(), isTrue);
    expect(ask(), isTrue);
    expect(await told('react_hold_told'), isNot(isTrue));
    reactHintSeen();
    expect(ask(), isFalse);
    await t.runAsync(() => Future<void>.delayed(Duration.zero));
    expect(await told('react_hold_told'), isTrue);
  });

  testWidgets('reduced motion: no pill, and it is not spent', (t) async {
    await devOpen(
      t,
      chat(),
      still: true,
      size: const Size(1080, 2340),
      ratio: 3,
    );
    await openMenu(t, 'the one at dusk');
    expect(pill(), findsNothing);
    expect(await told('react_hold_told'), isNot(isTrue));
    await closeMenu(t);
    await devClose(t);
  });

  testWidgets('the tip shows when the composer first takes the keyboard', (
    t,
  ) async {
    await devOpen(t, chat(), size: const Size(1080, 2340), ratio: 3);
    await focusComposer(t);
    expect(tip(), findsOneWidget);
    expect(
      find.textContaining(l10n.fmtTipLead, findRichText: true),
      findsOneWidget,
    );
    expect(await told('format_tip_told'), isTrue);
    // over the composer, 12 px in from the edges
    final r = t.getRect(tip());
    expect(r.left, 12);
    expect(r.right, 360 - 12);
    expect(r.bottom, lessThan(t.getRect(find.byType(TextField).last).top));
    await t.tap(find.text(l10n.homeMergedGotIt));
    await t.pump();
    await t.pump(const Duration(milliseconds: 200));
    expect(tip(), findsNothing);
    // once: the keyboard down and up again brings nothing
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pump();
    await focusComposer(t);
    expect(tip(), findsNothing);
    await devClose(t);
  });

  for (final still in [false, true]) {
    testWidgets('the tip goes by itself after 6 s'
        '${still ? ', reduced motion' : ''}', (t) async {
      await devOpen(
        t,
        chat(),
        still: still,
        size: const Size(1080, 2340),
        ratio: 3,
      );
      await focusComposer(t);
      expect(tip(), findsOneWidget);
      await t.pump(const Duration(seconds: 5));
      expect(tip(), findsOneWidget);
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(milliseconds: 200));
      expect(tip(), findsNothing);
      await devClose(t);
    });
  }

  testWidgets('words selected: the tip makes way for the bar', (t) async {
    await devOpen(t, chat(), size: const Size(1080, 2340), ratio: 3);
    await focusComposer(t);
    expect(tip(), findsOneWidget);
    final field = find.byType(TextField).last;
    await t.enterText(field, 'the wide lens');
    t.widget<TextField>(field).controller!.selection = const TextSelection(
      baseOffset: 4,
      extentOffset: 13,
    );
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(tip(), findsNothing);
    expect(find.byType(FormatBar), findsOneWidget);
    await devClose(t);
  });

  test('both are kept per identity', () {
    expect(containerKeys, containsAll(['react_hold_told', 'format_tip_told']));
  });

  // phone light and dark: the hold menu as it first opens, and the
  // composer as it first takes the keyboard
  for (final light in [true, false]) {
    final mode = light ? 'light' : 'dark';
    testWidgets('shot: react hint, $mode', (t) async {
      await fonts(t);
      HaloColors.setLight(light);
      addTearDown(() => HaloColors.setLight(false));
      await devOpen(t, chat(), size: const Size(1080, 2340), ratio: 3);
      await openMenu(t, 'lighthouse');
      await t.pump(const Duration(milliseconds: 600));
      await keep(t, 'react_hint_$mode');
      await t.pump(const Duration(seconds: 3));
      await devClose(t);
    });
    testWidgets('shot: format tip, $mode', (t) async {
      await fonts(t);
      HaloColors.setLight(light);
      addTearDown(() => HaloColors.setLight(false));
      await devOpen(t, chat(), size: const Size(1080, 2340), ratio: 3);
      // an empty composer, as a chat first opens
      await t.enterText(find.byType(TextField).last, '');
      await t.pump();
      await t.pump(const Duration(milliseconds: 500));
      await keep(t, 'format_tip_$mode');
      await t.pump(const Duration(seconds: 7));
      await devClose(t);
    });
  }
}
