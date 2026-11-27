// SPDX-License-Identifier: GPL-3.0-or-later
// search finds a chat by its title, not only by its messages: a person's
// three words with or without their dashes and in part, the name given
// them, a group's name, and on the developer's phone the inbox's chats,
// which are kept out of the contacts. an inbox chat opens as the inbox
// opens it
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart';
import 'package:kryfo/devchat/dev_chat.dart';
import 'package:kryfo/devchat/dev_key.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        AppStateDevchat,
        AppStateInbox,
        AppStateRefresh,
        GroupPreview,
        appState,
        useDatabasesForTest;
import 'package:kryfo/screens/chat_door.dart' show chatPageForTest;
import 'package:kryfo/screens/search_screen.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'mem_db.dart';

// a contact with no name, one with a name, one archived with a name
const _plain = 'storm-owl-flint';
const _named = 'cedar-tolerate-cup';
const _archived = 'river-stone-bell';
// the inbox: one waiting for an answer, one answered and named
const _waits = 'slow-amber-fox';
const _answered = 'tall-quiet-pine';
const _group = 'group-one';

class _Db extends DevTestDb {
  _Db(super.mem);
  @override
  Future<Map<String, Object?>?> getContact(String haloId) async {
    for (final r in mem.rows('contacts')) {
      if (r['halo_id'] == haloId) return r;
    }
    return null;
  }
}

Future<void> _world({required bool dev}) async {
  final mem = MemDb();
  final db = _Db(mem);
  await devChatTables(mem, now: 1);
  for (final (id, accepted, nick, archived) in const [
    (_plain, 1, null, 0),
    (_named, 1, 'Anna', 0),
    (_archived, 1, 'Mia', 1),
    (_waits, 0, null, 0),
    (_answered, 1, 'Lena', 0),
  ]) {
    await mem.insert('contacts', {
      'halo_id': id,
      'onion': '',
      'xpub': 'x-$id',
      'first_seen': 1,
      'last_seen': 1,
      'accepted': accepted,
      'unread': 0,
      'nickname': nick,
      'archived': archived,
    });
  }
  for (final id in [_waits, _answered]) {
    await mem.insert('support_chats', {
      'halo_id': id,
      'first_at': 1,
      'state': 'open',
    });
    await mem.insert('messages', {
      'peer_id': id,
      'direction': 'in',
      'plaintext': 'help please',
      'sent_at': 1,
    });
  }
  final key = devCard('m1');
  useDevKeysForTest([key]);
  appState.myXPub = dev ? key.xPub : '';
  useDatabasesForTest(db, Session(db));
  await appState.refreshContacts();
  appState.groups = [
    GroupPreview(
      groupId: _group,
      name: 'Hiking crew',
      memberCount: 3,
      isAdmin: false,
      createdAt: DateTime(2026),
    ),
  ];
}

Future<void> _type(WidgetTester t, String q) async {
  await t.enterText(find.byType(TextField), q);
  await t.pump(const Duration(milliseconds: 400));
  await t.pump(const Duration(seconds: 1));
}

// the tap's reads, then the page's way in
Future<void> _opened(WidgetTester t) async {
  for (var i = 0; i < 5; i++) {
    await t.pump();
  }
  await t.pump(const Duration(seconds: 1));
}

// a row the search found, not the field's own text
Finder _title(String name) => find.descendant(
  of: find.byType(ListView),
  matching: find.textContaining(name, findRichText: true),
);

void main() {
  group('nameMatches', () {
    test('the three words with or without dashes, and in part', () {
      for (final q in [
        'storm-owl-flint',
        'storm owl flint',
        'stormowlflint',
        'Storm Owl',
        'owl-fli',
        'owl fli',
        'stor owl',
        'flint storm',
        'OWL',
        '  storm-owl  ',
      ]) {
        expect(nameMatches(q, _plain), isTrue, reason: q);
      }
    });

    test('a name with spaces, accents folded', () {
      expect(nameMatches('hikingcrew', 'Hiking crew'), isTrue);
      expect(nameMatches('hik cr', 'Hiking crew'), isTrue);
      expect(nameMatches('jose', 'José María'), isTrue);
    });

    test('misses what is not there', () {
      expect(nameMatches('storm-owl-flirt', _plain), isFalse);
      expect(nameMatches('day', _plain), isFalse);
      expect(nameMatches('storm zebra', _plain), isFalse);
      expect(nameMatches('---', _plain), isFalse);
      // a word typed has to start one of the name's words
      expect(nameMatches('torm lint', _plain), isFalse);
      expect(nameMatches('is it', 'Kristina'), isFalse);
      expect(nameMatches('', _plain), isFalse);
    });

    test('contactMatches takes the words and the name the same way', () {
      expect(contactMatches('cedar tolerate', _named, 'Anna'), isTrue);
      expect(contactMatches('toleratec', _named, 'Anna'), isTrue);
      expect(contactMatches('an', _named, 'Anna'), isTrue);
      expect(contactMatches('anna cedar', _named, 'Anna'), isFalse);
    });
  });

  group('home search', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({});
      chatPageForTest = ({groupId, peer, uid}) =>
          Scaffold(body: Center(child: Text('chat ${groupId ?? peer}')));
    });

    tearDown(() {
      chatPageForTest = null;
      useDevKeysForTest(null);
      appState.myXPub = '';
      appState.contacts = [];
      appState.groups = [];
      appState.devRow = null;
    });

    testWidgets('finds a chat by its three words, typed any way', (t) async {
      await _world(dev: false);
      await devOpen(t, const SearchScreen());
      for (final q in ['storm-owl-flint', 'storm owl flint', 'stormowl']) {
        await _type(t, q);
        expect(find.text(l10n.searchChats), findsOneWidget, reason: q);
        expect(_title('storm'), findsWidgets, reason: q);
      }
      await t.tap(_title('storm').first);
      await _opened(t);
      expect(find.text('chat $_plain'), findsOneWidget);
      await devClose(t);
    });

    testWidgets('finds a contact by the name given them, and a group by its '
        'name', (t) async {
      await _world(dev: false);
      await devOpen(t, const SearchScreen());
      await _type(t, 'ann');
      expect(_title('Anna'), findsOneWidget);
      await _type(t, 'hiking cr');
      expect(_title('Hiking'), findsOneWidget);
      await devClose(t);
    });

    testWidgets('an archived chat is found by its words, the name given '
        'it, and opens', (t) async {
      await _world(dev: false);
      expect(
        appState.contacts.singleWhere((c) => c.haloId == _archived).archived,
        isTrue,
      );
      await devOpen(t, const SearchScreen());
      await _type(t, 'mia');
      expect(_title('Mia'), findsOneWidget);
      for (final q in ['river stone', 'riverstonebell', 'stone-bell']) {
        await _type(t, q);
        expect(_title('Mia'), findsOneWidget, reason: q);
      }
      await t.tap(_title('Mia').first);
      await _opened(t);
      expect(find.text('chat $_archived'), findsOneWidget);
      await devClose(t);
    });

    testWidgets('an archived developer chat is found by his name and says '
        'it is archived', (t) async {
      await _world(dev: false);
      final key = devCard('m1');
      appState.devRow = DevRow(
        keyId: key.keyId,
        chatId: key.chatId,
        archived: true,
      );
      await devOpen(t, const SearchScreen());
      await _type(t, l10n.devName);
      expect(_title(l10n.devRowTitle), findsOneWidget);
      expect(find.text(l10n.homeArchived), findsOneWidget);
      expect(find.text(l10n.devPinned), findsNothing);
      await devClose(t);
    });

    testWidgets('his phone: the inbox chats are found by their words and '
        'their name, and open as the inbox opens them', (t) async {
      await _world(dev: true);
      expect(appState.devInbox, isTrue);
      // kept out of the contacts, as on home
      expect(appState.contacts.map((c) => c.haloId), isNot(contains(_waits)));
      await devOpen(t, const SearchScreen());
      await _type(t, 'slow amber');
      expect(_title('slow-amber-fox'), findsOneWidget);
      expect(find.text(l10n.supportTitle), findsOneWidget);
      await _type(t, 'lena');
      expect(_title('Lena'), findsOneWidget);
      await _type(t, 'tall-quiet');
      expect(_title('Lena'), findsOneWidget);
      await _type(t, 'slow-amber-fox');
      await t.tap(_title('slow-amber-fox').first);
      await _opened(t);
      expect(find.text('chat $_waits'), findsOneWidget);
      await devClose(t);
    });

    testWidgets('anyone else\'s phone has no inbox to find', (t) async {
      await _world(dev: false);
      expect(appState.devInbox, isFalse);
      await devOpen(t, const SearchScreen());
      await _type(t, 'slow amber');
      expect(_title('slow-amber-fox'), findsNothing);
      await devClose(t);
    });
  });
}
