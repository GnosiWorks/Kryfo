// SPDX-License-Identifier: GPL-3.0-or-later
// what the developer chat's screen tests share: a card made the way an
// invite carries one, a phone's database kept in maps, and home, a screen
// or a sheet pumped in a language at a font size
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/back_on_top.dart' show pageRoutes, routeStack;
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart';
import 'package:kryfo/devchat/dev_key.dart';
import 'package:kryfo/devchat/support.dart' show SupportChats;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        HaloDb,
        appState,
        haloUriV3,
        kNotSent,
        useDatabasesForTest,
        AppStateRefresh;
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/search.dart' show SearchKind;
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/row_gate.dart'
    show kRevealMost, kRevealSettle, kRevealStep;
import 'signal_kit.dart';

import 'mem_db.dart';

// a card as a v3 invite carries it, read by the app's own parser
DevKey devCard(String keyId, {DevKeyStatus status = DevKeyStatus.current}) {
  final pair = testKeyPair();
  final bundle = base64Encode(
    utf8.encode(
      jsonEncode({'identityKey': base64Encode(pair.publicKey.serialize())}),
    ),
  );
  final link = haloUriV3(
    'quiet-amber-lake',
    '',
    Uri.encodeQueryComponent(bundle),
    'ab' * 32,
  );
  return DevKey.fromLink(link, keyId: keyId, status: status)!;
}

// the everyday or a decoy's database, as the session reaches it
class DevTestDb implements HaloDb {
  // the request cap on the rows there are, through the count the
  // stand-in gives
  @override
  Future<int> requestsFrom(String peerId) => countMessagesFrom(peerId);
  @override
  Future<bool> takeRequestSlot(String peerId, {int? cap}) async =>
      cap == null || await countMessagesFrom(peerId) < cap;
  @override
  Future<void> giveRequestSlot(String peerId, {String? uid}) async {}
  @override
  Future<bool> turnedAway(String peerId) async => false;
  @override
  Future<bool> countedRequest(String peerId) async => false;
  // nobody verified under another key: nothing is held
  @override
  Future<bool> keyHeld(String haloId) async => false;
  @override
  Future<Set<String>> heldPeers() async => const {};
  @override
  Future<Set<String>> blockedIds() async => {
    for (final r in mem.rows('contacts'))
      if (r['blocked'] == 1) r['halo_id'] as String,
  };

  DevTestDb(this.mem, [this.container = HaloContainer.everyday]);

  // keys "this isn't them" blocked, read off the rows as the app writes them
  @override
  Future<bool> keyBlocked(String keyHex) async => mem
      .rows('blocked_keys')
      .any((r) => r['x'] == keyHex.trim().toLowerCase());
  @override
  Future<bool> tombed(String name) async =>
      mem.rows('name_tombs').any((r) => r['name'] == name);
  @override
  Future<void> clearTomb(String name) async =>
      mem.delete('name_tombs', where: 'name = ?', whereArgs: [name]);
  @override
  Future<List<({String x, int at})>> blockedKeys() async => [
    for (final r in mem.rows('blocked_keys'))
      (x: r['x'] as String, at: r['at'] as int),
  ];

  final MemDb mem;
  @override
  final HaloContainer container;

  @override
  DevChat get devChat => DevChat(() async => mem, shred: (_) async {});

  @override
  SupportChats get support => SupportChats(() async => mem);

  // nothing here came in and went
  @override
  Future<bool> goneFrom(String peer, String msgUid) async => false;

  @override
  Future<List<Map<String, Object?>>> contacts() =>
      mem.query('contacts', where: 'accepted = ?', whereArgs: [1]);

  @override
  Future<Map<String, Map<String, Object?>>> lastMessages() async {
    final out = <String, Map<String, Object?>>{};
    for (final r in mem.rows('messages')) {
      if (r['group_id'] != null) continue;
      final id = r['peer_id'] as String;
      if ((out[id]?['id'] as int? ?? 0) < (r['id'] as int)) out[id] = r;
    }
    return out;
  }

  @override
  Future<int> pendingRequestCount() async => 0;

  @override
  Future<({Map<String, bool> people, Set<String> groups})> heldChats() async =>
      (people: <String, bool>{}, groups: <String>{});

  // the words of the match, each somewhere in an accepted chat's message
  @override
  Future<List<Map<String, Object?>>> searchMessages(
    String? match,
    SearchKind kind, {
    int limit = 300,
  }) async {
    final words = RegExp(
      r'[\p{L}\p{N}]+',
      unicode: true,
    ).allMatches(match ?? '').map((m) => m[0]!.toLowerCase()).toList();
    final ok = {
      for (final c in mem.rows('contacts'))
        if (c['accepted'] == 1) c['halo_id'],
    };
    return [
      for (final r in mem.rows('messages').reversed)
        if (r['group_id'] == null &&
            ok.contains(r['peer_id']) &&
            words.every(
              (w) =>
                  (r['plaintext'] as String? ?? '').toLowerCase().contains(w),
            ))
          r,
    ];
  }

  @override
  Future<String?> contactXPub(String haloId) async {
    final r = await mem.query(
      'contacts',
      columns: ['xpub'],
      where: 'halo_id = ?',
      whereArgs: [haloId],
    );
    return r.isEmpty ? null : r.first['xpub'] as String?;
  }

  // no block here ever held
  @override
  Future<List<(int, int?)>> blockSpansOf(String haloId) async => const [];
  @override
  Future<void> noteBlockedDrop(String haloId, String uid) async {}
  @override
  Future<bool> droppedWhileBlocked(String haloId, String uid) async => false;

  // a row of ours a block kept from going
  @override
  Future<bool> heldBack(String msgUid) async => mem
      .rows('messages')
      .any((r) => r['msg_uid'] == msgUid && r['sent'] == kNotSent);

  @override
  Future<bool?> voiceDisguiseOf(String chatId, {bool group = false}) async {
    for (final r in mem.rows(group ? 'groups' : 'contacts')) {
      if (r[group ? 'group_id' : 'halo_id'] != chatId) continue;
      final v = r['voice_disguise'];
      return v is int ? v == 1 : null;
    }
    return null;
  }

  @override
  Future<void> setVoiceDisguise(String chatId, bool on, {bool group = false}) =>
      mem.update(
        group ? 'groups' : 'contacts',
        {'voice_disguise': on ? 1 : 0},
        where: group ? 'group_id = ?' : 'halo_id = ?',
        whereArgs: [chatId],
      );

  // a reload from a row held: its threads come in the order they came, so
  // what came from that row on
  @override
  Future<List<Map<String, Object?>>> messagesFrom(
    String peerId, {
    required int rowid,
    int? at,
  }) => messagesAfter(peerId, rowid - 1);

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

late MemDb devMem;

// a phone's database as a fresh install makes it, or as an update finds it
// with its chats already there: either way the row is seeded after them
Future<void> devWorld({
  List<(String, int, bool)> chats = const [],
  HaloContainer container = HaloContainer.everyday,
}) async {
  devMem = MemDb(except: {'devchat'});
  for (final (id, seen, pinned) in chats) {
    await devMem.insert('contacts', {
      'halo_id': id,
      'onion': '',
      'xpub': 'x-$id',
      'first_seen': 1,
      'last_seen': seen,
      'accepted': 1,
      'pinned': pinned ? 1 : 0,
    });
  }
  await devChatTables(devMem, now: 1);
  final db = DevTestDb(devMem, container);
  if (container.quiet) {
    // the everyday one under it has the developer's own identity
    final everyday = MemDb(except: {'devchat'});
    await devChatTables(everyday);
    useDatabasesForTest(DevTestDb(everyday), Session(db));
  } else {
    useDatabasesForTest(db, Session(db));
  }
  await appState.refreshContacts();
}

DevChat get devTestChat => DevChat(() async => devMem, shred: (_) async {});

Widget devHome({List<GroupSummary> groups = const []}) => ListenableBuilder(
  listenable: appState,
  builder: (_, _) => HomeScreen(
    haloId: 'neon-tiger-saturn',
    contacts: appState.contacts,
    devRow: appState.devRow,
    groups: groups,
    onAddContact: () {},
    onNewGroup: () {},
    onNewRoom: () {},
    onOpenDev: () {},
    onOpenSettingsDirect: () {},
    onOpenChat: (_) {},
    onOpenGroup: (_) {},
  ),
);

Widget devApp(
  Widget home, {
  bool still = false,
  Locale? locale,
  double scale = 1,
  bool routes = false,
}) => MaterialApp(
  // the app's own route watchers, for a test that reads them
  navigatorObservers: routes ? [pageRoutes, routeStack] : const [],
  locale: locale ?? l10nLocale,
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(
      ctx,
    ).copyWith(disableAnimations: still, textScaler: TextScaler.linear(scale)),
    child: child!,
  ),
  home: home,
);

Future<void> devOpen(
  WidgetTester t,
  Widget home, {
  bool still = false,
  Locale locale = const Locale('en'),
  double scale = 1,
  Size size = const Size(1000, 1800),
  double ratio = 2,
  bool routes = false,
}) async {
  t.view.physicalSize = size;
  t.view.devicePixelRatio = ratio;
  addTearDown(t.view.reset);
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  setL10nLocale(locale);
  await t.pumpWidget(
    devApp(home, still: still, locale: locale, scale: scale, routes: routes),
  );
  await t.pump(const Duration(seconds: 1));
  // a chat's first rows come in a few a frame (row_gate.dart)
  for (var i = 0; i < kRevealMost ~/ kRevealStep + kRevealSettle + 1; i++) {
    await t.pump(const Duration(milliseconds: 16));
  }
}

// the rows' timers and entrances run out before the next test
Future<void> devClose(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 2));
}
