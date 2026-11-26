// SPDX-License-Identifier: GPL-3.0-or-later
// find by @name: the exact name goes in the search's body, and a registry
// that does not know the field yet is asked by url as before. search asks on
// @ and under People once the typing rests; a plain word under All waits for
// the tap. the tor line shows on private only. the registry's side is in
// server/handle/exact_test.go
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/find_name.dart';
import 'package:kryfo/handle_search.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        AppStateRoute,
        HaloDb,
        appState,
        handleFetchForTest,
        nameIdOfForTest,
        useDatabasesForTest;
import 'package:kryfo/screens/find_name_sheet.dart';
import 'package:kryfo/screens/search_screen.dart';
import 'package:kryfo/search.dart' show SearchKind;
import 'package:kryfo/session.dart';
import 'package:kryfo/widgets/halo_sheet.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

const _pub = '3f9ac21e7b4d0e65a1c88f2b9d47e3a0c5b61f08d2e94a7b3c1e6f5a0d9b8c27';
const _words = 'lantern-orbit-clay';
const _byUrl =
    '{"names":{"marek":"$_pub"},"invite":"kryfo://share?id=$_words&xpub=x"}';

class _Db implements HaloDb {
  @override
  HaloContainer get container => HaloContainer.everyday;
  @override
  Future<List<Map<String, Object?>>> contacts() async => [];
  @override
  Future<List<Map<String, Object?>>> searchMessages(
    String? match,
    SearchKind kind, {
    int limit = 300,
  }) async => [];
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the stand-in was asked for ${i.memberName}');
}

// a line as read, without the marks that keep a name left to right
Finder _t(String s) => find.byWidgetPredicate(
  (w) =>
      w is Text &&
      (w.data ?? '').replaceAll(RegExp('[\u2066-\u2069\u200e\u200f]'), '') == s,
);

void main() {
  group('lookup', () {
    test('names it asks for', () {
      expect(exactName('@Marek'), 'marek');
      expect(exactName(' marek_k '), 'marek_k');
      for (final bad in ['ma', '@ma', 'mar ek', 'mar-ek', 'x' * 21, '']) {
        expect(exactName(bad), isNull, reason: bad);
      }
      expect(tooShortToAsk('@ma'), isTrue);
      expect(tooShortToAsk('mar'), isFalse);
      expect(tooShortToAsk(''), isFalse);
    });

    test('in the body when the registry answers it, no url read', () async {
      final posts = <String>[];
      var gets = 0;
      final r = await lookupExact(
        '@marek',
        post: (url, body) async {
          posts.add(body);
          return '{"results":[],"exact":{"handle":"marek","fp":"3F9A C21E",'
              '"verified":true}}';
        },
        fetch: (_) async {
          gets++;
          return '';
        },
      );
      expect(posts, [
        jsonEncode({'exact': 'marek'}),
      ]);
      expect(gets, 0);
      expect(r.who?.handle, 'marek');
      expect(r.who?.fp, '3F9A C21E');
      expect(r.error, PeopleError.none);
    });

    test('nobody by that name', () async {
      final r = await lookupExact(
        'nobody_here',
        post: (_, _) async => '{"results":[],"exact":null}',
        fetch: (_) async => fail('no url read'),
      );
      expect(r.who, isNull);
      expect(r.error, PeopleError.none);
    });

    test('an old registry refuses the field: asked by url', () async {
      final urls = <String>[];
      final r = await lookupExact(
        'marek',
        post: (_, _) async => 'error: status 400',
        fetch: (url) async {
          urls.add(url);
          return _byUrl;
        },
        idOf: (pub) => pub == _pub ? _words : 'other',
      );
      expect(urls.single, endsWith('/.well-known/kryfo.json?name=marek'));
      expect(r.who?.handle, 'marek');
      expect(r.who?.fp, '3F9A C21E');
    });

    test('by url, an invite that is not the claimer\'s finds nobody', () async {
      final r = await lookupExact(
        'marek',
        post: (_, _) async => 'error: status 400',
        fetch: (_) async => _byUrl,
        idOf: (_) => 'someone-else-entirely',
      );
      expect(r.who, isNull);
    });

    test('busy and tor stay errors, nothing asked twice', () async {
      var gets = 0;
      Future<String> fetch(String _) async {
        gets++;
        return '';
      }

      final busy = await lookupExact(
        'marek',
        post: (_, _) async => 'error: status 429',
        fetch: fetch,
      );
      final tor = await lookupExact(
        'marek',
        post: (_, _) async => 'error: tor client: not started',
        fetch: fetch,
      );
      expect(busy.error, PeopleError.busy);
      expect(tor.error, PeopleError.offline);
      expect(gets, 0);
    });

    test('a card for another name is no card', () {
      expect(
        exactOf('{"exact":{"handle":"marek_k","fp":"x"}}', 'marek').who,
        isNull,
      );
      expect(exactOf('{"results":[]}', 'marek').answered, isFalse);
      expect(exactOf('{"exact":null}', 'marek').answered, isTrue);
    });

    test('search carries the exact name in its body', () async {
      String? sent;
      final r = await searchPeople('@marek', (url, body) async {
        sent = body;
        return '{"results":[{"handle":"marek_k","name":"Marek K"}],'
            '"exact":{"handle":"marek","fp":"3F9A C21E"}}';
      }, exact: 'marek');
      expect(jsonDecode(sent!), {'q': 'marek', 'exact': 'marek'});
      expect(r.exactAnswered, isTrue);
      expect(exactFirst(r.exact, r.people).map((p) => p.handle), [
        'marek',
        'marek_k',
      ]);
    });

    test('a listed exact name keeps its name and comes once', () {
      const listed = PublicHandle(handle: 'marek', name: 'Marek');
      final out = exactFirst(const PublicHandle(handle: 'marek'), const [
        PublicHandle(handle: 'amarek'),
        listed,
      ]);
      expect(out.map((p) => p.handle), ['marek', 'amarek']);
      expect(out.first.name, 'Marek');
    });
  });

  group('on screen', () {
    late List<String> bodies;
    late Directory docs;

    setUp(() {
      docs = Directory.systemTemp.createTempSync('find_name');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (_) async => docs.path,
          );
      SharedPreferences.setMockInitialValues({});
      final db = _Db();
      useDatabasesForTest(db, Session(db));
      bodies = [];
      peoplePostForTest = (url, body) async {
        bodies.add(body);
        final j = jsonDecode(body) as Map;
        return jsonEncode({
          'results': j.containsKey('q')
              ? [
                  {'handle': 'marek_k', 'name': 'Marek K'},
                ]
              : [],
          if (j.containsKey('exact'))
            'exact': j['exact'] == 'marek'
                ? {'handle': 'marek', 'fp': '3F9A C21E', 'verified': true}
                : null,
        });
      };
      handleFetchForTest = (_) async => fail('no url read');
      nameIdOfForTest = (_) => _words;
      appState.sendModeForTest = 'private';
      appState.setTorStatusForTest(TorStatus.reachable);
      appState.setRouteOKForTest(true);
    });

    tearDown(() {
      peoplePostForTest = null;
      handleFetchForTest = null;
      nameIdOfForTest = null;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            null,
          );
      docs.deleteSync(recursive: true);
      appState.setTorStatusForTest(TorStatus.off);
      appState.setRouteOKForTest(false);
      appState.sendModeForTest = 'balanced';
    });

    Future<void> open(WidgetTester t, Widget home) async {
      final m = t.binding.defaultBinaryMessenger;
      m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
      m.setMockMethodCallHandler(SystemChannels.textInput, (_) async => null);
      addTearDown(() {
        m.setMockMethodCallHandler(SystemChannels.platform, null);
        m.setMockMethodCallHandler(SystemChannels.textInput, null);
      });
      await t.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      );
      await t.pump(const Duration(seconds: 1));
    }

    Future<void> rest(WidgetTester t) async {
      for (var i = 0; i < 4; i++) {
        await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await t.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> close(WidgetTester t) async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
    }

    testWidgets('@name asks once the typing rests, exact on top', (t) async {
      await open(t, const SearchScreen());
      await t.enterText(find.byType(TextField), '@mar');
      await t.pump(const Duration(milliseconds: 200));
      await t.enterText(find.byType(TextField), '@marek');
      await t.pump(const Duration(milliseconds: 300));
      expect(bodies, isEmpty, reason: 'still typing');
      await t.pump(const Duration(milliseconds: 150));
      await rest(t);
      expect(bodies.map(jsonDecode), [
        {'q': 'marek', 'exact': 'marek'},
      ]);
      final top = t.getTopLeft(_t('@marek').first).dy;
      expect(top, lessThan(t.getTopLeft(_t('@marek_k')).dy));
      expect(find.text(l10n.searchPeopleLine), findsOneWidget);
      await close(t);
    });

    testWidgets('a plain word under All waits for the tap', (t) async {
      await open(t, const SearchScreen());
      await t.enterText(find.byType(TextField), 'marek');
      await t.pump(const Duration(seconds: 1));
      await rest(t);
      expect(bodies, isEmpty);
      expect(find.text(l10n.searchPeopleAsk('marek')), findsOneWidget);
      await t.tap(find.text(l10n.searchPeopleAsk('marek')));
      await rest(t);
      expect(bodies, hasLength(1));
      await close(t);
    });

    testWidgets('People asks a plain word on its own', (t) async {
      await open(t, const SearchScreen());
      await t.tap(find.text(l10n.searchPeople));
      await t.pump(const Duration(milliseconds: 300));
      await t.enterText(find.byType(TextField), 'marek');
      await t.pump(const Duration(milliseconds: 450));
      await rest(t);
      expect(bodies, hasLength(1));
      expect(_t('@marek_k'), findsOneWidget);
      await close(t);
    });

    testWidgets('too short: a line, nothing sent', (t) async {
      await open(t, const SearchScreen());
      await t.enterText(find.byType(TextField), '@ma');
      await t.pump(const Duration(seconds: 1));
      await rest(t);
      expect(bodies, isEmpty);
      expect(find.text(l10n.findNameShort), findsOneWidget);
      await close(t);
    });

    testWidgets('the tor line only on private', (t) async {
      appState.sendModeForTest = 'fast';
      await open(t, const SearchScreen());
      await t.enterText(find.byType(TextField), '@marek');
      await t.pump(const Duration(milliseconds: 450));
      await rest(t);
      expect(_t('@marek_k'), findsOneWidget);
      expect(find.text(l10n.searchPeopleLine), findsNothing);
      await close(t);
    });

    testWidgets('the find sheet shows the one name, with Add', (t) async {
      await open(
        t,
        Builder(
          builder: (c) => Scaffold(
            body: TextButton(
              onPressed: () => showHaloSheet<String>(
                c,
                builder: (_) => const FindNameSheet(),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await t.tap(find.text('open'));
      await t.pump(const Duration(seconds: 1));
      await t.enterText(find.byType(TextField), 'marek');
      await t.pump(const Duration(milliseconds: 450));
      await rest(t);
      expect(bodies.map(jsonDecode), [
        {'exact': 'marek'},
      ]);
      expect(_t('@marek'), findsWidgets);
      expect(find.text(l10n.peopleAdd), findsOneWidget);
      await t.enterText(find.byType(TextField), 'zqxwv');
      await t.pump(const Duration(milliseconds: 450));
      await rest(t);
      expect(_t(l10n.handleNobodyHasClaimed('@zqxwv')), findsOneWidget);
      await close(t);
    });
  });
}
