// SPDX-License-Identifier: GPL-3.0-or-later
// the pages around the chat list. an archived chat opens on a tap and comes
// back out on a swipe; a saved message opens the chat it was saved in, a
// group's too, and says so when that chat is gone; a request's answers fit
// in a long language on a small phone; notes wait for their first load and
// a held note can be copied or deleted; a held group or chat opens the
// house menu; a card over the list opens its height and folds away, at once
// with reduced motion; a chat's draft shows in its row. the database is a
// stand-in in memory.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/bridge_mode.dart' show BridgeStatus;
import 'package:kryfo/container.dart';
import 'package:kryfo/delivery_mode.dart' show DeliveryMode;
import 'package:kryfo/drafts.dart' show Draft, KeptDraft, draftsRevision;
import 'package:kryfo/home_drafts.dart';
import 'package:kryfo/miui_autostart.dart' show maybeShowBackgroundPrompt;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_guard.dart' show lockGuard;
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        HaloDb,
        HaloEngine,
        appState,
        useDatabasesForTest,
        useEngineForTest,
        linkedRoleForTest,
        phoneGroupsForTest,
        notifMediaLine,
        phoneAddsForTest,
        AppStateRoute,
        AppStateBridges,
        AppStateDelivery,
        AppStateRefresh;
import 'package:kryfo/rooms.dart' show kRoomJoinWait;
import 'package:kryfo/screens/archived_screen.dart';
import 'package:kryfo/screens/chat_door.dart';
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/screens/notes_screen.dart';
import 'package:kryfo/screens/requests_screen.dart';
import 'package:kryfo/screens/saved_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/store.dart' show playBuildForTest;
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/breathing_ring.dart';
import 'package:kryfo/widgets/count_badge.dart';
import 'package:kryfo/widgets/message_menu.dart' show MenuSheet;
import 'package:kryfo/widgets/supporter_mark.dart';
import 'package:kryfo/widgets/page_head.dart' show HeadLine;
import 'package:kryfo/widgets/room_countdown.dart';
import 'package:shared_preferences/shared_preferences.dart';

// only what these screens ask for; anything else fails on its type
class _Db implements HaloDb {
  List<Map<String, Object?>> people = [];
  List<Map<String, Object?>> requests = [];
  List<Map<String, Object?>> saved = [];
  List<Map<String, Object?>> notes = [];
  List<Map<String, Object?>> groups = [];
  List<KeptDraft> kept = [];
  final deleted = <String>[];

  @override
  Future<List<KeptDraft>> drafts() async => [...kept];

  @override
  HaloContainer get container => HaloContainer.everyday;
  @override
  Future<List<Map<String, Object?>>> contacts() async => [...people];
  @override
  Future<Map<String, Map<String, Object?>>> lastMessages() async => {};
  @override
  Future<List<Map<String, Object?>>> pendingRequests() async => [...requests];
  @override
  Future<int> pendingRequestCount() async => requests.length;
  @override
  Future<List<Map<String, Object?>>> requestsInbox() async => [...requests];
  @override
  Future<Map<String, Object?>?> shieldFor(String haloId) async => null;
  @override
  Future<List<Map<String, Object?>>> vouchesFor(String haloId) async => [];
  @override
  Future<List<Map<String, Object?>>> savedMessages() async => [...saved];
  @override
  Future<List<Map<String, Object?>>> loadGroups() async => [...groups];
  Map<String, Map<String, Object?>> groupLasts = {};
  @override
  Future<Map<String, Map<String, Object?>>> lastGroupMessages() async =>
      groupLasts;
  @override
  Future<List<String>> getGroupMembers(String groupId) async => ['a', 'b'];
  @override
  Future<bool> groupExists(String groupId) async =>
      groups.any((g) => g['group_id'] == groupId);
  @override
  Future<Map<String, Object?>?> getGroup(String groupId) async =>
      groups.where((g) => g['group_id'] == groupId).firstOrNull;
  @override
  Future<List<Map<String, Object?>>> messagesFor(String peerId) async =>
      peerId == kNotesPeerId ? [...notes] : [];
  @override
  Future<void> assignUidIfMissing(String peerId, int sentAt, String uid) async {
    notes = [
      for (final n in notes)
        if (n['sent_at'] == sentAt && n['msg_uid'] == null)
          {...n, 'msg_uid': uid}
        else
          n,
    ];
  }

  final edits = <(String, String)>[];
  @override
  Future<void> editMessage(
    String msgUid,
    String newText, {
    String? from,
  }) async {
    edits.add((msgUid, newText));
    notes = [
      for (final n in notes)
        if (n['msg_uid'] == msgUid) {...n, 'plaintext': newText} else n,
    ];
  }

  @override
  Future<void> deleteMessage(String msgUid, {String? from}) async {
    deleted.add(msgUid);
    notes.removeWhere((n) => n['msg_uid'] == msgUid);
  }

  // every note at once
  int wiped = 0;
  @override
  Future<int> deleteAllOf(String chatId) async {
    if (chatId != kNotesPeerId) return 0;
    wiped++;
    final n = notes.length;
    notes = [];
    return n;
  }

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the stand-in was asked for ${i.memberName}');
}

// the transport, as relay mode reads it: every relay failing, or not
class _Engine implements HaloEngine {
  bool relayDown = false;
  @override
  List? relayRows() => transportState()['relays'] as List?;
  @override
  Map<String, dynamic> transportState() => {
    'relays': [
      {'url': 'wss://relay.example', 'fails': relayDown ? 4 : 0},
    ],
  };
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('engine: ${i.memberName}');
}

Map<String, Object?> _person(String id) => {
  'halo_id': id,
  'nickname': null,
  'last_seen': 0,
  'blocked': 0,
  'onion': '',
  'xpub': 'x-$id',
};

final _theme = buildHaloTheme();

Widget framed(
  Widget home, {
  bool still = false,
  Locale locale = const Locale('en'),
}) => MaterialApp(
  locale: locale,
  theme: _theme,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: still),
    child: child!,
  ),
  home: home,
);

// what the phone was asked: haptics, the clipboard
final _asked = <MethodCall>[];

void phone(WidgetTester t, {Size size = const Size(500, 900)}) {
  t.view.physicalSize = size * 2;
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  _asked.clear();
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (c) async {
    _asked.add(c);
    return null;
  });
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
}

// the toast, and the page gone
Future<void> drain(WidgetTester t) async {
  await t.pump(const Duration(seconds: 4));
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 1));
}

ContactPreview _chat(String id, {bool archived = false}) =>
    ContactPreview(haloId: id, avatarSeed: id, archived: archived);

Widget _home({
  List<ContactPreview> contacts = const [],
  List<GroupSummary> groups = const [],
  VoidCallback? onNewGroup,
  VoidCallback? onNewRoom,
}) => HomeScreen(
  haloId: 'neon-tiger-saturn',
  contacts: contacts,
  groups: groups,
  onAddContact: () {},
  onNewGroup: onNewGroup ?? () {},
  onNewRoom: onNewRoom ?? () {},
  onOpenDev: () {},
  onOpenSettingsDirect: () {},
  onOpenChat: (_) {},
  onOpenGroup: (_) {},
);

// how far a card has opened: 1 is all of it
double opened(WidgetTester t, String text) => t
    .widget<SizeTransition>(
      find.ancestor(of: find.text(text), matching: find.byType(SizeTransition)),
    )
    .sizeFactor
    .value;

void main() {
  group('group row line', () {
    test('ours, theirs by name, a room key by its tag, nothing', () {
      expect(
        groupRowLine(body: 'hi', out: true, from: null, nicks: const {}),
        l10n.appYou('hi'),
      );
      expect(
        groupRowLine(
          body: 'hi',
          out: false,
          from: 'a-b-c',
          nicks: const {'a-b-c': 'Lena'},
        ),
        l10n.homeGroupLine('\u2068Lena\u2069', 'hi'),
      );
      // no name of ours: the three words they go by
      expect(
        groupRowLine(body: 'hi', out: false, from: 'a-b-c', nicks: const {}),
        contains('a-b-c'),
      );
      // a group that blocks: the words alone
      expect(
        groupRowLine(body: 'New', out: false, from: null, nicks: const {}),
        'New',
      );
      expect(
        groupRowLine(body: null, out: false, from: 'x', nicks: const {}),
        isNull,
      );
    });
  });

  late _Db db;
  late _Engine engine;

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({});
    db = _Db();
    engine = _Engine();
    useDatabasesForTest(db, Session(db));
    useEngineForTest(engine);
    chatPageForTest = ({String? groupId, String? peer, String? uid}) =>
        Scaffold(body: Text('chat $groupId $peer $uid'));
  });

  tearDown(() => chatPageForTest = null);

  group('drafts', () {
    setUp(() => lockState.openForTest(enabled: true));
    KeptDraft d(String chat, String text, {bool group = false}) =>
        (chat: chat, group: group, draft: Draft(text, at: 1));

    Future<void> shown(WidgetTester t) async {
      draftsRevision.value++;
      for (var i = 0; i < 4; i++) {
        await t.runAsync(() => Future<void>.delayed(Duration.zero));
        await t.pump(const Duration(milliseconds: 300));
      }
    }

    testWidgets('a chat with a draft shows it in place of its last message', (
      t,
    ) async {
      phone(t);
      db.kept = [
        d('wren-oak-lamp', '  \non my way\nsecond line'),
        d('g1', 'see you all', group: true),
        d('blocked-one', 'never shown'),
      ];
      await t.pumpWidget(
        framed(
          _home(
            contacts: [
              ContactPreview(
                haloId: 'wren-oak-lamp',
                avatarSeed: 'w',
                preview: 'last one',
              ),
              ContactPreview(
                haloId: 'mist-fox-pine',
                avatarSeed: 'm',
                preview: 'nothing typed here',
              ),
              ContactPreview(
                haloId: 'blocked-one',
                avatarSeed: 'b',
                blocked: true,
                preview: 'blocked words',
              ),
            ],
            groups: [
              GroupSummary(groupId: 'g1', name: 'Hikers', memberCount: 3),
            ],
          ),
        ),
      );
      await shown(t);
      expect(find.text(l10n.homeDraftLabel), findsNWidgets(2));
      expect(find.text('on my way'), findsOneWidget);
      expect(find.text('last one'), findsNothing);
      expect(find.text('see you all'), findsOneWidget);
      expect(find.text(l10n.homeMembers(3)), findsNothing);
      expect(find.text('nothing typed here'), findsOneWidget);
      // a blocked chat keeps its line
      expect(find.text('never shown'), findsNothing);
      expect(find.text('blocked words'), findsOneWidget);
      // sent or cleared: the last message is back
      db.kept = [];
      await shown(t);
      expect(find.text(l10n.homeDraftLabel), findsNothing);
      expect(find.text('last one'), findsOneWidget);
      expect(find.text(l10n.homeMembers(3)), findsOneWidget);
      await drain(t);
    });

    testWidgets('a draft says what it is to a screen reader, keeps its own '
        'direction, and fits at 1.5x text', (t) async {
      phone(t, size: const Size(320, 700));
      final sem = t.ensureSemantics();
      db.kept = [
        d('wren-oak-lamp', 'سأصل بعد قليل إن شاء الله يا صديقي العزيز'),
      ];
      await t.pumpWidget(
        framed(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 700),
              textScaler: TextScaler.linear(1.5),
            ),
            child: _home(
              contacts: [
                ContactPreview(haloId: 'wren-oak-lamp', avatarSeed: 'w'),
              ],
            ),
          ),
        ),
      );
      await shown(t);
      final words = 'سأصل بعد قليل إن شاء الله يا صديقي العزيز';
      expect(t.widget<Text>(find.text(words)).textDirection, TextDirection.rtl);
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics && w.properties.label == l10n.homeDraftA11y(words),
        ),
        findsOneWidget,
      );
      expect(t.takeException(), isNull);
      sem.dispose();
      await drain(t);
    });

    test('another session lets the old drafts go before it reads', () async {
      await HomeDrafts.reload(1, () async => [d('a', 'x')]);
      expect(HomeDrafts.shown.value.keys, ['p:a']);
      final slow = Completer<List<KeptDraft>>();
      final read = HomeDrafts.reload(2, () => slow.future);
      // the vault shut: nothing of the old session shows meanwhile
      expect(HomeDrafts.shown.value, isEmpty);
      slow.complete([d('b', 'y', group: true)]);
      await read;
      expect(HomeDrafts.shown.value.keys, ['g:b']);
      HomeDrafts.clear();
      expect(HomeDrafts.shown.value, isEmpty);
    });

    test('a lock or a wipe lets the drafts go; another session is told '
        'apart by itself, not by a number', () async {
      final one = Object();
      await HomeDrafts.reload(one, () async => [d('a', 'x')]);
      expect(HomeDrafts.shown.value, isNotEmpty);
      expect(HomeDrafts.unread, isFalse);
      lockGuard.locking();
      await Future<void>.delayed(Duration.zero);
      expect(HomeDrafts.shown.value, isEmpty);
      expect(HomeDrafts.unread, isTrue);
      lockState.openForTest(enabled: true);
      await HomeDrafts.reload(one, () async => [d('a', 'x')]);
      // a new session object empties the list before its own read
      final slow = Completer<List<KeptDraft>>();
      final read = HomeDrafts.reload(Object(), () => slow.future);
      expect(HomeDrafts.shown.value, isEmpty);
      slow.complete([]);
      await read;
      final wipe = File('lib/wipe.dart').readAsStringSync();
      expect(
        wipe.indexOf('HomeDrafts.clear()'),
        greaterThan(wipe.indexOf('forgetAllDrafts()')),
      );
    });

    test('a chat with a draft moves up by its time; pinned stay', () {
      final t0 = DateTime(2026, 11, 1, 12);
      ContactPreview at(String id, int min, {bool pinned = false}) =>
          ContactPreview(
            haloId: id,
            avatarSeed: id,
            when: t0.add(Duration(minutes: min)),
            pinned: pinned,
          );
      final list = [
        at('pin', 0, pinned: true),
        at('b', 50),
        at('c', 40),
        at('d', 30),
      ];
      ms(int min) => t0.add(Duration(minutes: min)).millisecondsSinceEpoch;
      List<String> ids(Map<String, int> drafts) => [
        for (final c in draftOrder(list, drafts)) c.haloId,
      ];
      expect(ids({}), ['pin', 'b', 'c', 'd']);
      // typed in d after b's last message: d goes to the top under the pin
      expect(ids({'p:d': ms(60)}), ['pin', 'd', 'b', 'c']);
      // between b and c
      expect(ids({'p:d': ms(45)}), ['pin', 'b', 'd', 'c']);
      // older than its own last message: stays
      expect(ids({'p:c': ms(10)}), ['pin', 'b', 'c', 'd']);
      // two drafts, newest first
      expect(ids({'p:d': ms(70), 'p:c': ms(80)}), ['pin', 'c', 'd', 'b']);
      // a pinned chat's draft does not move it
      expect(ids({'p:pin': ms(99)}), ['pin', 'b', 'c', 'd']);
    });

    test('a draft is one line, with no direction controls', () {
      expect(HomeDrafts.oneLine('\n  \n hi there \nmore'), 'hi there');
      expect(HomeDrafts.oneLine('a\u202eb'), 'ab');
      expect(HomeDrafts.oneLine('   '), '');
    });
  });

  group('archived', () {
    Widget list(List<String> opened, List<String> back) => framed(
      Scaffold(
        body: ArchivedList(
          archived: [_chat('wren-oak-lamp', archived: true)],
          onOpen: opened.add,
          onUnarchive: back.add,
        ),
      ),
    );

    testWidgets('a tap opens the chat', (t) async {
      phone(t);
      final opened = <String>[], back = <String>[];
      await t.pumpWidget(list(opened, back));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text('wren-oak-lamp'));
      await t.pump();
      expect(opened, ['wren-oak-lamp']);
      expect(back, isEmpty);
      await drain(t);
    });

    testWidgets('a swipe toward the start takes it back out', (t) async {
      phone(t);
      final opened = <String>[], back = <String>[];
      await t.pumpWidget(list(opened, back));
      await t.pump(const Duration(seconds: 1));
      await t.drag(find.text('wren-oak-lamp'), const Offset(-400, 0));
      await t.pumpAndSettle();
      expect(back, ['wren-oak-lamp']);
      expect(opened, isEmpty);
      await drain(t);
    });
  });

  testWidgets('a contact\'s badge still shows on the list', (t) async {
    phone(t);
    await t.pumpWidget(
      framed(
        _home(
          contacts: [
            ContactPreview(
              haloId: 'wren-oak-lamp',
              avatarSeed: 'wren-oak-lamp',
              supporterBadge: 'patron',
            ),
            _chat('slow-kite-moss'),
          ],
        ),
      ),
    );
    await t.pump(const Duration(seconds: 1));
    expect(find.text('wren-oak-lamp'), findsOneWidget);
    expect(find.text('slow-kite-moss'), findsOneWidget);
    expect(find.byType(SupporterMark), findsOneWidget);
    await drain(t);
  });

  testWidgets('home asks for the battery and the maker\'s switch, but not '
      'with google push, which wakes the phone itself', (t) async {
    phone(t);
    final asked = <String>[];
    homeBackgroundAsk = (_) async => asked.add('ask');
    addTearDown(() => homeBackgroundAsk = maybeShowBackgroundPrompt);
    final was = appState.deliveryMode;
    addTearDown(() => appState.deliveryModeForTest = was);
    for (final m in [DeliveryMode.google, DeliveryMode.always]) {
      appState.deliveryModeForTest = m;
      askBackgroundAgainForTest();
      await t.pumpWidget(
        framed(KeyedSubtree(key: ValueKey(m), child: _home())),
      );
      await t.pump(const Duration(seconds: 1));
    }
    expect(asked, ['ask']);
    await drain(t);
  });

  testWidgets('the google push card says on fast what our servers see, '
      'and on private google\'s line alone', (t) async {
    phone(t);
    playBuildForTest = true;
    addTearDown(() => playBuildForTest = null);
    appState.googleAvailableForTest = true;
    addTearDown(() => appState.googleAvailableForTest = false);
    appState.googleOfferForTest = 'due';
    addTearDown(() => appState.googleOfferForTest = '');
    addTearDown(() => appState.sendModeForTest = 'private');
    for (final (route, line) in [
      ('balanced', '${l10n.homeGoogleLine}\n${l10n.notificationsGoogleOnFast}'),
      ('private', l10n.homeGoogleLine),
    ]) {
      appState.sendModeForTest = route;
      await t.pumpWidget(
        framed(KeyedSubtree(key: ValueKey(route), child: _home())),
      );
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.homeGoogleTitle), findsOneWidget);
      expect(find.text(line), findsOneWidget);
    }
    await drain(t);
  });

  testWidgets('an empty home shows the groups row: a room needs no '
      'contacts, and + New is there to say why a group does', (t) async {
    phone(t);
    final asked = <String>[];
    await t.pumpWidget(
      framed(
        _home(
          onNewGroup: () => asked.add('group'),
          onNewRoom: () => asked.add('room'),
        ),
      ),
    );
    await t.pump(const Duration(seconds: 1));
    expect(find.text(l10n.homeNoKryfosYet), findsOneWidget);
    expect(find.text(l10n.homeGroups), findsOneWidget);
    await t.tap(find.text(l10n.homeRoom));
    await t.tap(find.text(l10n.homeNew));
    await t.pump();
    expect(asked, ['room', 'group']);
    // the same row once the first chat comes
    await t.pumpWidget(framed(_home(contacts: [_chat('wren-oak-lamp')])));
    await t.pump(const Duration(seconds: 1));
    expect(find.text(l10n.homeNoKryfosYet), findsNothing);
    expect(find.text(l10n.homeGroups), findsOneWidget);
    expect(find.text(l10n.homeRoom), findsOneWidget);
    await drain(t);
  });

  testWidgets('a linked computer shows the add button only once its phone '
      'said it adds for it, and then its header is a phone\'s', (t) async {
    phone(t);
    final add = find.bySemanticsLabel(l10n.homeAddAContact);
    final gear = find.bySemanticsLabel(l10n.commonSettings);
    await t.pumpWidget(framed(_home(contacts: [_chat('wren-oak-lamp')])));
    await t.pump(const Duration(seconds: 1));
    expect(add, findsOneWidget);
    // where a phone has its buttons
    final phoneGear = t.getTopLeft(gear);
    final phoneAdd = t.getTopLeft(add);
    linkedRoleForTest = true;
    phoneAddsForTest = false;
    addTearDown(() {
      linkedRoleForTest = false;
      phoneAddsForTest = false;
    });
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(framed(_home(contacts: [_chat('wren-oak-lamp')])));
    await t.pump(const Duration(seconds: 1));
    expect(add, findsNothing);
    // its phone's word comes while home is open: the button comes with it,
    // and the header is laid out as a phone's, nothing new in it
    phoneAddsForTest = true;
    await t.pump();
    expect(add, findsOneWidget);
    expect(t.getTopLeft(add), phoneAdd);
    expect(t.getTopLeft(gear), phoneGear);
    phoneAddsForTest = false;
    await t.pump();
    expect(add, findsNothing);
    await t.pump(const Duration(seconds: 5));
    await drain(t);
  });

  testWidgets('a linked computer keeps the groups row with room and + new, '
      'and a tap says groups are made on the phone', (t) async {
    phone(t);
    linkedRoleForTest = true;
    addTearDown(() => linkedRoleForTest = false);
    final asked = <String>[];
    Widget home(List<ContactPreview> contacts) => framed(
      _home(
        contacts: contacts,
        onNewGroup: () => asked.add('group'),
        onNewRoom: () => asked.add('room'),
      ),
    );
    // empty, and with a chat but no group: the heading stays for its buttons
    for (final contacts in [
      <ContactPreview>[],
      [_chat('wren-oak-lamp')],
    ]) {
      await t.pumpWidget(home(contacts));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.homeGroups), findsOneWidget);
      expect(find.text(l10n.homeRoom), findsOneWidget);
      expect(find.text(l10n.homeNew), findsOneWidget);
    }
    await t.tap(find.text(l10n.homeRoom));
    await t.pump();
    expect(find.text(l10n.linkedGroupOnPhone), findsOneWidget);
    await t.pump(const Duration(seconds: 5));
    await t.tap(find.text(l10n.homeNew));
    await t.pump();
    expect(find.text(l10n.linkedGroupOnPhone), findsOneWidget);
    expect(asked, isEmpty);
    await t.pump(const Duration(seconds: 5));
    // a phone that makes groups for it: + New opens the new group, the
    // room stays the phone's
    phoneGroupsForTest = true;
    addTearDown(() => phoneGroupsForTest = false);
    await t.tap(find.text(l10n.homeNew));
    await t.pump();
    expect(asked, ['group']);
    await t.tap(find.text(l10n.homeRoom));
    await t.pump();
    expect(find.text(l10n.linkedGroupOnPhone), findsOneWidget);
    expect(asked, ['group']);
    await t.pump(const Duration(seconds: 5));
    await drain(t);
  });

  testWidgets('an empty home at a large font scrolls, nothing cut', (t) async {
    phone(t, size: const Size(360, 640));
    await t.pumpWidget(
      MediaQuery(
        data: MediaQueryData.fromView(
          t.view,
        ).copyWith(textScaler: TextScaler.linear(2)),
        child: framed(_home()),
      ),
    );
    await t.pump(const Duration(seconds: 1));
    expect(t.takeException(), isNull);
    expect(find.text(l10n.homeGroups), findsOneWidget);
    await drain(t);
  });

  group('saved', () {
    testWidgets('a group message names its group and opens the group at it', (
      t,
    ) async {
      phone(t);
      db.groups = [
        {'group_id': 'g1', 'name': 'Hikers'},
      ];
      db.saved = [
        {
          'msg_uid': 'u1',
          'peer_id': 'slow-kite-moss',
          'group_id': 'g1',
          'plaintext': 'bring the map',
          'sent_at': DateTime(2026, 9, 27, 9).millisecondsSinceEpoch,
        },
      ];
      await t.pumpWidget(framed(const SavedScreen()));
      await t.pump(const Duration(seconds: 1));
      expect(find.text('slow-kite-moss · Hikers'), findsOneWidget);
      await t.tap(find.text('bring the map'));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.text('chat g1 slow-kite-moss u1'), findsOneWidget);
      await drain(t);
    });

    testWidgets('a chat that is gone says so instead of doing nothing', (
      t,
    ) async {
      phone(t);
      db.saved = [
        {
          'msg_uid': 'u2',
          'peer_id': 'grey-owl-dune',
          'plaintext': 'see you at noon',
          'sent_at': DateTime(2026, 9, 27, 9).millisecondsSinceEpoch,
        },
      ];
      await t.pumpWidget(framed(const SavedScreen()));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text('see you at noon'));
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(find.text(l10n.savedChatGone), findsOneWidget);
      await drain(t);
    });
  });

  group('requests', () {
    testWidgets('the answers fit a long language on a small phone', (t) async {
      phone(t, size: const Size(360, 740));
      db.requests = [_person('amber-fox-river')];
      await t.pumpWidget(
        framed(const RequestsScreen(), locale: const Locale('de')),
      );
      await t.pump(const Duration(seconds: 1));
      expect(t.takeException(), isNull);
      for (final a in [
        l10n.commonAccept,
        l10n.requestsDecline,
        l10n.commonBlock,
      ]) {
        expect(t.getRect(find.text(a)).right, lessThanOrEqualTo(360 - 16));
      }
      await drain(t);
    });
  });

  group('notes', () {
    Map<String, Object?> note(String text, {String? uid}) => {
      'rowid': 1,
      'plaintext': text,
      'sent_at': DateTime.now().millisecondsSinceEpoch,
      'msg_uid': uid,
    };

    testWidgets('nothing shows until they have loaded, then the notes', (
      t,
    ) async {
      phone(t);
      db.notes = [note('buy lemons')];
      await t.pumpWidget(framed(const NotesScreen()));
      expect(find.byType(BreathingRing), findsNothing);
      expect(find.text(l10n.notesAQuietPlace), findsNothing);
      await t.pump(const Duration(seconds: 1));
      expect(find.text('buy lemons'), findsOneWidget);
      expect(find.byType(BreathingRing), findsNothing);
      // the day reads as it does in a chat
      expect(find.text(l10n.chatToday), findsOneWidget);
      await drain(t);
    });

    // the list starts at the bottom: the line is there while older notes
    // run up under the bar, and goes at the top of them
    testWidgets('the bar\'s hairline shows while notes run under it', (
      t,
    ) async {
      phone(t);
      double line() {
        final box = t.widget<Container>(
          find.descendant(
            of: find.byType(HeadLine),
            matching: find.byType(Container),
          ),
        );
        return (box.color ?? const Color(0x00000000)).a;
      }

      db.notes = [
        for (var i = 0; i < 30; i++)
          {...note('note $i', uid: 'n$i'), 'rowid': i},
      ];
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      await t.pump(const Duration(seconds: 1));
      expect(line(), greaterThan(0.9));
      await t.fling(find.text('note 29'), const Offset(0, 6000), 4000);
      await t.pumpAndSettle();
      expect(find.text('note 0'), findsOneWidget);
      expect(line(), 0);
      await drain(t);
    });

    testWidgets('a few notes leave the bar plain', (t) async {
      phone(t);
      db.notes = [note('buy lemons', uid: 'n1')];
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      final box = t.widget<Container>(
        find.descendant(
          of: find.byType(HeadLine),
          matching: find.byType(Container),
        ),
      );
      expect(box.color!.a, 0);
      await drain(t);
    });

    testWidgets('held, a note can be copied, marked sensitive', (t) async {
      phone(t);
      const platform = MethodChannel('halo/platform');
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(platform, (
        c,
      ) async {
        _asked.add(c);
        return true;
      });
      addTearDown(
        () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          platform,
          null,
        ),
      );
      db.notes = [note('buy lemons', uid: 'n1')];
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.text('buy lemons'));
      await t.pump(const Duration(milliseconds: 600));
      expect(find.byType(MenuSheet), findsOneWidget);
      await t.tap(find.text(l10n.commonCopy));
      await t.pump(const Duration(milliseconds: 600));
      final copied = _asked.where((c) => c.method == 'copySensitive');
      expect(copied.single.arguments, {'text': 'buy lemons'});
      expect(find.text(l10n.commonCopied), findsOneWidget);
      await drain(t);
    });

    testWidgets('words can be edited; the note shows the new ones', (t) async {
      phone(t);
      db.notes = [note('buy lemons', uid: 'n1')];
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.text('buy lemons'));
      await t.pump(const Duration(milliseconds: 600));
      await t.tap(find.text(l10n.commonEdit));
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      await t.enterText(find.byType(TextField).last, 'buy limes');
      await t.tap(find.text(l10n.confirmSheetSave));
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      expect(db.edits, [('n1', 'buy limes')]);
      expect(find.text('buy limes'), findsOneWidget);
      expect(find.text('buy lemons'), findsNothing);
      await drain(t);
    });

    testWidgets('delete asks first, then the note folds away', (t) async {
      phone(t);
      // kept before notes had a uid: it is given one to go
      db.notes = [note('buy lemons')];
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.text('buy lemons'));
      await t.pump(const Duration(milliseconds: 600));
      await t.tap(find.text(l10n.commonDelete));
      // the menu goes down, then the question comes up
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.notesDeleteThisNote), findsOneWidget);
      expect(db.deleted, isEmpty);
      await t.tap(find.text(l10n.commonDelete).last);
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      expect(db.deleted, hasLength(1));
      expect(find.text('buy lemons'), findsNothing);
      expect(find.text(l10n.notesAQuietPlace), findsOneWidget);
      await drain(t);
    });

    testWidgets('notes say they can be held, until the first hold', (t) async {
      phone(t);
      db.notes = [note('buy lemons', uid: 'n1')];
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.notesHoldHint), findsOneWidget);
      await t.longPress(find.text('buy lemons'));
      await t.pump(const Duration(milliseconds: 600));
      await t.tapAt(const Offset(10, 10));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.notesHoldHint), findsNothing);
      // and stays told
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.notesHoldHint), findsNothing);
      await drain(t);
    });

    testWidgets('delete all is in the page menu, asks first, and empties the '
        'page', (t) async {
      phone(t);
      db.notes = [note('buy lemons', uid: 'n1'), note('call Ana', uid: 'n2')];
      await t.pumpWidget(framed(const NotesScreen()));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.byTooltip(l10n.notesMenu));
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      await t.tap(find.text(l10n.notesDeleteAll));
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.notesDeleteAllTitle), findsOneWidget);
      expect(db.wiped, 0);
      await t.tap(find.text(l10n.notesDeleteAllYes));
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(seconds: 1));
      expect(db.wiped, 1);
      expect(find.text('buy lemons'), findsNothing);
      expect(find.text('call Ana'), findsNothing);
      expect(find.text(l10n.notesAQuietPlace), findsOneWidget);
      // no notes, no menu
      expect(find.byTooltip(l10n.notesMenu), findsNothing);
      await drain(t);
    });
  });

  group('home', () {
    setUp(() => appState.sendModeForTest = 'balanced');

    testWidgets('a held group opens its menu, and leaving asks first', (
      t,
    ) async {
      phone(t);
      db.groups = [
        {'group_id': 'g1', 'name': 'Hikers', 'is_admin': 0},
      ];
      await t.pumpWidget(
        framed(
          _home(
            groups: const [
              GroupSummary(groupId: 'g1', name: 'Hikers', memberCount: 3),
            ],
          ),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.text('Hikers'));
      await t.pump(const Duration(milliseconds: 600));
      expect(find.byType(MenuSheet), findsOneWidget);
      await t.tap(find.text(l10n.groupInfoLeaveGroup2));
      await t.pump(const Duration(milliseconds: 600));
      expect(find.text(l10n.groupInfoLeaveGroup), findsOneWidget);
      expect(find.text(l10n.groupInfoLeaveGroupLine), findsOneWidget);
      await drain(t);
    });

    testWidgets('an ended group shows its line, and deleting it asks first', (
      t,
    ) async {
      phone(t);
      db.groups = [
        {'group_id': 'g1', 'name': 'Hikers', 'is_admin': 0},
      ];
      appState.contacts = [
        ContactPreview(
          haloId: 'wren-oak-lamp',
          nickname: 'Wren',
          avatarSeed: 'wren-oak-lamp',
        ),
      ];
      addTearDown(() => appState.contacts = []);
      await t.pumpWidget(
        framed(
          _home(
            groups: const [
              GroupSummary(
                groupId: 'g1',
                name: 'Hikers',
                memberCount: 3,
                endedBy: 'wren-oak-lamp',
              ),
            ],
          ),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.groupEndedBy('Wren')), findsOneWidget);
      expect(find.text(l10n.homeMembers(3)), findsNothing);
      await t.longPress(find.text('Hikers'));
      await t.pump(const Duration(milliseconds: 600));
      expect(find.text(l10n.groupInfoLeaveGroup2), findsNothing);
      await t.tap(find.text(l10n.groupInfoDeleteGroup));
      await t.pump(const Duration(milliseconds: 600));
      expect(find.text(l10n.groupInfoDeleteThisGroup), findsOneWidget);
      expect(find.text(l10n.groupInfoDeleteGroupLine), findsOneWidget);
      await drain(t);
    });

    testWidgets('a room not let in yet says so on its row, with no clock', (
      t,
    ) async {
      phone(t);
      final now = DateTime.now().millisecondsSinceEpoch;
      GroupSummary room(int joiningAt) => GroupSummary(
        groupId: 'r1',
        name: 'Friday',
        memberCount: 2,
        expiresAt: now + 3600000,
        joiningAt: joiningAt,
      );
      await t.pumpWidget(framed(_home(groups: [room(now)])));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinWaitingToJoin), findsOneWidget);
      expect(find.byType(RoomCountdown), findsNothing);
      // past the wait it says the room is not answering
      final long = now - kRoomJoinWait.inMilliseconds - 1;
      await t.pumpWidget(framed(_home(groups: [room(long)])));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.roomJoinNotAnswering), findsOneWidget);
      expect(find.text(l10n.roomJoinWaitingToJoin), findsNothing);
      expect(find.byType(RoomCountdown), findsNothing);
      // let in: the clock, as any room
      await t.pumpWidget(
        framed(
          _home(
            groups: [
              GroupSummary(
                groupId: 'r1',
                name: 'Friday',
                memberCount: 2,
                expiresAt: now + 3600000,
              ),
            ],
          ),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(RoomCountdown), findsOneWidget);
      expect(find.text(l10n.roomJoinNotAnswering), findsNothing);
      await drain(t);
    });

    test('a group\'s last line keeps a timed message and a blocking group '
        'to themselves', () async {
      db.groups = [
        {'group_id': 'g1', 'name': 'Hikers', 'is_admin': 0, 'created_at': 1},
        {
          'group_id': 'g2',
          'name': 'Quiet',
          'is_admin': 0,
          'created_at': 1,
          'room_pub': 'pub',
          'room_priv': 'priv',
          'unread': 2,
        },
        {'group_id': 'g3', 'name': 'Ours', 'is_admin': 1, 'created_at': 1},
        {
          'group_id': 'g4',
          'name': 'Read',
          'is_admin': 0,
          'created_at': 1,
          'room_pub': 'pub4',
        },
      ];
      Map<String, Object?> row(String g, String dir, {int? burn}) => {
        'group_id': g,
        'peer_id': 'wren-oak-lamp',
        'direction': dir,
        'plaintext': 'the secret',
        'sent_at': 1000,
        'burn_secs': burn,
        'burn_unseen': burn == null ? 0 : 1,
      };
      db.groupLasts = {
        'g1': row('g1', 'in', burn: 60),
        'g2': row('g2', 'in'),
        'g3': row('g3', 'out'),
        'g4': row('g4', 'in'),
      };
      await appState.refreshGroups();
      final g = {for (final x in appState.groups) x.groupId: x};
      expect(g['g1']!.lastBody, l10n.timedMessageLabel);
      expect(g['g1']!.lastFrom, 'wren-oak-lamp');
      expect(g['g1']!.lastAt, DateTime.fromMillisecondsSinceEpoch(1000));
      // a room always blocks
      expect(g['g2']!.shotsBlocking, isTrue);
      expect(g['g2']!.lastBody, l10n.notificationsNewMessage);
      expect(g['g2']!.lastFrom, isNull);
      // read: only that there was a message
      expect(g['g4']!.lastBody, l10n.homeGroupShotsLine);
      expect(g['g4']!.lastFrom, isNull);
      expect(g['g3']!.lastOut, isTrue);
      expect(g['g3']!.lastBody, 'the secret');
    });

    test('a row says a video or a photo, never its file name; a document '
        'keeps its name', () async {
      final names = {
        'v': 'video_20261119_101500.mp4',
        'p': 'photo_3d66aa9e.jpg',
        'h': 'IMG_0042.HEIC',
        'd': 'Lease-draft.docx',
      };
      db.groups = [
        for (final g in names.keys)
          {'group_id': g, 'name': g, 'is_admin': 1, 'created_at': 1},
      ];
      db.groupLasts = {
        for (final MapEntry(:key, :value) in names.entries)
          key: {
            'group_id': key,
            'peer_id': 'wren-oak-lamp',
            'direction': 'in',
            'plaintext': '',
            'media_path': '/m/$key',
            'file_name': value,
            'sent_at': 1000,
          },
      };
      await appState.refreshGroups();
      final g = {for (final x in appState.groups) x.groupId: x};
      expect(g['v']!.lastBody, l10n.chatVideo);
      expect(g['p']!.lastBody, l10n.appPhoto);
      expect(g['h']!.lastBody, l10n.appPhoto);
      expect(g['d']!.lastBody, 'Lease-draft.docx');
      // the notification says the same
      expect(notifMediaLine(names['v'], '/m/v'), l10n.chatVideo);
      expect(notifMediaLine(names['p'], '/m/p'), l10n.appPhoto);
      expect(notifMediaLine(names['d'], '/m/d'), 'Lease-draft.docx');
    });

    testWidgets('a group row says who wrote last, when, and an @ for a '
        'mention', (t) async {
      phone(t);
      final at = DateTime.now().subtract(const Duration(minutes: 5));
      Widget home({bool mentioned = false}) => framed(
        _home(
          groups: [
            GroupSummary(
              groupId: 'g1',
              name: 'Hikers',
              memberCount: 3,
              unread: 2,
              mentioned: mentioned,
              preview: groupRowLine(
                body: 'See you at nine',
                out: false,
                from: 'wren-oak-lamp',
                nicks: const {'wren-oak-lamp': 'Lena'},
              ),
              when: at,
            ),
            const GroupSummary(groupId: 'g2', name: 'New one', memberCount: 2),
          ],
        ),
      );
      await t.pumpWidget(home());
      await t.pump(const Duration(seconds: 1));
      expect(
        find.text(l10n.homeGroupLine('\u2068Lena\u2069', 'See you at nine')),
        findsOneWidget,
      );
      expect(find.text(l10n.homeM('5')), findsOneWidget);
      // no messages yet: still its members
      expect(find.text(l10n.homeMembers(2)), findsOneWidget);
      // the old words are gone, the @ stands by the count
      expect(find.text(l10n.homeMentionedYou), findsNothing);
      expect(find.byKey(const ValueKey('at')), findsNothing);
      // the count keeps its old gap, closer only beside the @
      double lead() => t.widget<CountBadge>(find.byType(CountBadge).first).lead;
      expect(lead(), 8);
      await t.pumpWidget(home(mentioned: true));
      await t.pump(const Duration(seconds: 1));
      expect(find.byKey(const ValueKey('at')), findsOneWidget);
      expect(lead(), 6);
      expect(find.text(l10n.homeMentionedYou), findsNothing);
      final sem = t.ensureSemantics();
      await t.pump();
      expect(
        find.bySemanticsLabel(RegExp(RegExp.escape(l10n.homeMentionedYou))),
        findsOneWidget,
      );
      sem.dispose();
      await drain(t);
    });

    testWidgets('a room keeps its countdown and gets the time', (t) async {
      phone(t);
      final now = DateTime.now();
      await t.pumpWidget(
        framed(
          _home(
            groups: [
              GroupSummary(
                groupId: 'r1',
                name: 'Friday',
                memberCount: 2,
                expiresAt: now.millisecondsSinceEpoch + 3600000,
                preview: 'You: hi',
                when: now.subtract(const Duration(hours: 2)),
              ),
            ],
          ),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(find.byType(RoomCountdown), findsOneWidget);
      expect(find.text('You: hi'), findsNothing);
      expect(find.text(l10n.homeH('2')), findsOneWidget);
      await drain(t);
    });

    testWidgets('right to left: the line and the @ mirror, at a large text '
        'size nothing overflows', (t) async {
      phone(t, size: const Size(360, 740));
      t.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      await t.pumpWidget(
        Builder(
          builder: (_) => framed(
            locale: const Locale('ar'),
            _home(
              groups: [
                GroupSummary(
                  groupId: 'g1',
                  name: 'رحلة الجبل مع الأصدقاء القدامى',
                  memberCount: 3,
                  unread: 120,
                  mentioned: true,
                  preview: groupRowLine(
                    body: 'Meet at the station at nine sharp please',
                    out: false,
                    from: 'wren-oak-lamp',
                    nicks: const {'wren-oak-lamp': 'ليلى'},
                  ),
                  when: DateTime.now().subtract(const Duration(days: 3)),
                ),
              ],
            ),
          ),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      expect(t.takeException(), isNull);
      final at = t.getRect(find.byKey(const ValueKey('at')));
      final name = t.getRect(find.text('رحلة الجبل مع الأصدقاء القدامى'));
      // the badges sit at the left end in right to left
      expect(at.right, lessThan(name.left));
      await drain(t);
    });

    testWidgets('a held chat opens the house menu, delete in its own group', (
      t,
    ) async {
      phone(t);
      await t.pumpWidget(framed(_home(contacts: [_chat('wren-oak-lamp')])));
      await t.pump(const Duration(seconds: 1));
      await t.longPress(find.text('wren-oak-lamp'));
      await t.pump(const Duration(milliseconds: 600));
      final menu = t.widget<MenuSheet>(find.byType(MenuSheet));
      expect(menu.groups.last.single.danger, isTrue);
      expect(menu.groups.last.single.label, l10n.homeDeleteChat);
      expect(find.text(l10n.homeMessagesAndContactGone), findsOneWidget);
      await drain(t);
    });

    Future<void> relay(WidgetTester t, {required bool down}) async {
      engine.relayDown = down;
      if (down) {
        // down for long enough that the card is due
        appState.sampleRelayHealth(
          now: DateTime.now().subtract(const Duration(minutes: 3)),
        );
      }
      appState.sampleRelayHealth();
    }

    testWidgets('a card opens its height as it comes and folds as it goes', (
      t,
    ) async {
      phone(t);
      await t.pumpWidget(framed(_home()));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.homeOursDownTitle), findsNothing);
      await relay(t, down: true);
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      final mid = opened(t, l10n.homeOursDownTitle);
      expect(mid, greaterThan(0));
      expect(mid, lessThan(1));
      await t.pump(const Duration(milliseconds: 400));
      expect(opened(t, l10n.homeOursDownTitle), 1);
      await relay(t, down: false);
      await t.pump();
      await t.pump(const Duration(milliseconds: 80));
      expect(opened(t, l10n.homeOursDownTitle), lessThan(1));
      await t.pump(const Duration(milliseconds: 400));
      expect(find.text(l10n.homeOursDownTitle), findsNothing);
      await drain(t);
    });

    testWidgets('a wi-fi that wants a sign-in says so, with the way there', (
      t,
    ) async {
      phone(t);
      final wifi = <String>[];
      final m = t.binding.defaultBinaryMessenger;
      const ch = MethodChannel('halo/platform');
      m.setMockMethodCallHandler(ch, (c) async {
        wifi.add(c.method);
        return true;
      });
      addTearDown(() => m.setMockMethodCallHandler(ch, null));
      appState.sendModeForTest = 'private';
      appState.setBridgeStatusForTest(
        const BridgeStatus(
          mode: 'auto',
          phase: 'captive',
          errorCode: 'limited',
        ),
      );
      addTearDown(() => appState.setBridgeStatusForTest(BridgeStatus.none));
      await t.pumpWidget(framed(_home()));
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.bridgesSignInToThisWifi), findsOneWidget);
      await t.tap(find.text(l10n.bridgesOpenWifiSettings));
      await t.pump(const Duration(seconds: 1));
      expect(wifi.where((m) => m == 'openWifiSettings'), hasLength(1));
      expect(find.text(l10n.bridgesTorIsBlockedOnThis), findsNothing);
      // signed in: the card goes
      appState.setBridgeStatusForTest(
        const BridgeStatus(
          mode: 'auto',
          phase: 'connected',
          method: 'direct',
          canSend: true,
        ),
      );
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.text(l10n.bridgesSignInToThisWifi), findsNothing);
      await drain(t);
    });

    testWidgets('reduced motion: the card shows and goes at once', (t) async {
      phone(t);
      await t.pumpWidget(framed(_home(), still: true));
      await t.pump(const Duration(seconds: 1));
      await relay(t, down: true);
      await t.pump();
      await t.pump();
      expect(opened(t, l10n.homeOursDownTitle), 1);
      await relay(t, down: false);
      await t.pump();
      await t.pump();
      expect(find.text(l10n.homeOursDownTitle), findsNothing);
      await drain(t);
    });
  });
}
