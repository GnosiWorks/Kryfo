// SPDX-License-Identifier: GPL-3.0-or-later
// people search goes over tor or not at all on private. with tor not up a
// plain line takes the place of the wait or the error and leads to the qr
// and link ways in; tor coming up asks again. a slow but working tor says
// it is still reaching the registry, and a ready one searches as before.
// fast runs no tor: there the registry is asked straight, as the messages
// go, tor up or not. nothing in the app or the engine reaches the registry
// any other way
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        HaloDb,
        HaloEngine,
        appState,
        handleFetchForTest,
        handleHaloUriAdded,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute;
import 'package:kryfo/screens/search_screen.dart';
import 'package:kryfo/search.dart' show SearchKind;
import 'package:kryfo/session.dart';
import 'package:kryfo/widgets/halo_bar.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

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

// the registry over tor: every ask is counted, and answered when told
class _Engine implements HaloEngine {
  final asks = <String>[];
  Completer<String>? held;
  @override
  Future<String> searchPost(String url, String body) {
    asks.add(url);
    final h = held;
    if (h != null) return h.future;
    return Future.value(
      '{"results":[{"handle":"wren","name":"Wren"}],"exact":null}',
    );
  }

  @override
  Future<String> torGetJson(String url) async {
    asks.add(url);
    return 'error: status 404';
  }

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('engine: ${i.memberName}');
}

Widget _host() => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: const SearchScreen(),
);

void main() {
  late _Engine engine;
  late Directory docs;

  setUp(() {
    // a debug build first looks for a canned answer in its documents
    docs = Directory.systemTemp.createTempSync('people_needs_tor');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    engine = _Engine();
    useEngineForTest(engine);
    final db = _Db();
    useDatabasesForTest(db, Session(db));
    appState.sendModeForTest = 'private';
  });

  tearDown(() {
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

  // [route]: the engine's verdict on the send route, tor's own on onion
  void tor(bool up, {bool? route}) {
    appState.setTorStatusForTest(up ? TorStatus.reachable : TorStatus.starting);
    appState.setRouteOKForTest(route ?? up);
  }

  Future<void> open(WidgetTester t) async {
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    m.setMockMethodCallHandler(SystemChannels.textInput, (_) async => null);
    addTearDown(() {
      m.setMockMethodCallHandler(SystemChannels.platform, null);
      m.setMockMethodCallHandler(SystemChannels.textInput, null);
    });
    await t.pumpWidget(_host());
    await t.pump(const Duration(seconds: 1));
  }

  // file reads finish outside the test's clock
  Future<void> rest(WidgetTester t, [int beats = 4]) async {
    for (var i = 0; i < beats; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  // typed with an @: asked of the registry once the typing rests
  Future<void> ask(WidgetTester t) async {
    await t.enterText(find.byType(TextField), '@wren');
    await t.pump(const Duration(milliseconds: 700));
    await rest(t);
  }

  // a loaded machine can need more beats than rest gives before the ask lands
  Future<void> asked(WidgetTester t) async {
    for (var i = 0; i < 100 && engine.asks.isEmpty; i++) {
      await rest(t, 1);
    }
    await rest(t);
  }

  Future<void> close(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
  }

  testWidgets('tor not up: a plain line, and nothing goes out', (t) async {
    tor(false);
    await open(t);
    await ask(t);
    expect(find.text(l10n.handleSearchNeedsTor), findsOneWidget);
    expect(find.byType(HaloBar), findsNothing);
    expect(find.text(l10n.searchPeopleOffline), findsNothing);
    expect(engine.asks, isEmpty);
    await close(t);
  });

  testWidgets('the line leads to the qr and link ways in', (t) async {
    tor(false);
    await open(t);
    await ask(t);
    await t.tap(find.text(l10n.handleSearchNeedsTor));
    await t.pump();
    await t.pump(const Duration(seconds: 1));
    expect(find.text(l10n.appAddSomeone), findsOneWidget);
    await close(t);
  });

  testWidgets('tor coming up asks again, over tor', (t) async {
    tor(false);
    await open(t);
    await ask(t);
    expect(engine.asks, isEmpty);
    tor(true);
    await t.pump();
    await rest(t);
    expect(engine.asks, hasLength(1));
    expect(find.text(l10n.handleSearchNeedsTor), findsNothing);
    expect(find.text('@wren'), findsWidgets);
    await close(t);
  });

  testWidgets('a slow tor says it is still reaching the registry', (t) async {
    tor(true);
    engine.held = Completer<String>();
    await open(t);
    await ask(t);
    expect(find.byType(HaloBar), findsOneWidget);
    expect(find.text(l10n.handleStillReaching), findsNothing);
    await t.pump(const Duration(seconds: 10));
    await t.pump(const Duration(milliseconds: 300));
    expect(find.text(l10n.handleStillReaching), findsOneWidget);
    expect(find.text(l10n.handleSearchNeedsTor), findsNothing);
    engine.held!.complete('{"results":[{"handle":"wren","name":"Wren"}]}');
    await rest(t);
    expect(find.text(l10n.handleStillReaching), findsNothing);
    expect(find.text('@wren'), findsWidgets);
    await close(t);
  });

  for (final mode in ['balanced', 'fast']) {
    testWidgets(
      'a slow search on $mode keeps the bar and says nothing of tor',
      (t) async {
        appState.sendModeForTest = mode;
        tor(true);
        engine.held = Completer<String>();
        await open(t);
        await ask(t);
        await t.pump(const Duration(seconds: 10));
        await t.pump(const Duration(milliseconds: 300));
        expect(find.byType(HaloBar), findsOneWidget);
        expect(find.text(l10n.handleStillReaching), findsNothing);
        engine.held!.complete('{"results":[{"handle":"wren","name":"Wren"}]}');
        await rest(t);
        expect(find.text('@wren'), findsWidgets);
        await close(t);
      },
    );
  }

  testWidgets('tor ready: it searches as before', (t) async {
    tor(true);
    await open(t);
    await ask(t);
    await asked(t);
    expect(engine.asks.single, endsWith('/handle/search'));
    expect(find.text(l10n.handleSearchNeedsTor), findsNothing);
    expect(find.text('@wren'), findsWidgets);
    await close(t);
  });

  for (final mode in ['private', 'balanced', 'fast']) {
    final onTor = mode == 'private';
    group('on $mode', () {
      setUp(() => appState.sendModeForTest = mode);

      testWidgets(
        onTor
            ? 'tor down shows the plain line'
            : 'tor down searches straight, as the messages go',
        (t) async {
          // off onion the route's relays can be up with tor still starting
          tor(false, route: !onTor);
          await open(t);
          await ask(t);
          if (onTor) {
            expect(find.text(l10n.handleSearchNeedsTor), findsOneWidget);
            expect(engine.asks, isEmpty);
          } else {
            await asked(t);
            expect(engine.asks.single, endsWith('/handle/search'));
            expect(find.text(l10n.handleSearchNeedsTor), findsNothing);
            expect(find.text('@wren'), findsWidgets);
          }
          await close(t);
        },
      );

      testWidgets('tor up searches, the direct route up or not', (t) async {
        // off onion tor carries the search while the direct route is down
        tor(true, route: mode == 'private');
        await open(t);
        await ask(t);
        await asked(t);
        expect(engine.asks.single, endsWith('/handle/search'));
        expect(find.text(l10n.handleSearchNeedsTor), findsNothing);
        expect(find.text('@wren'), findsWidgets);
        await close(t);
      });

      test(
        onTor
            ? 'adding by a handle with tor down says the line'
            : 'adding by a handle with tor down asks the registry straight',
        () async {
          tor(false, route: !onTor);
          handleFetchForTest = engine.torGetJson;
          addTearDown(() => handleFetchForTest = null);
          final (line, added) = await handleHaloUriAdded('@wren');
          expect(added, isFalse);
          if (onTor) {
            expect(line, l10n.handleSearchNeedsTor);
            expect(engine.asks, isEmpty);
          } else {
            expect(line, isNot(l10n.handleSearchNeedsTor));
            expect(engine.asks.single, contains('wren'));
          }
        },
      );
    });
  }

  test('nothing reaches the registry but through the engine', () {
    // no http of its own anywhere in the app: every request is the engine's
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final src = f.readAsStringSync();
      expect(src, isNot(contains('HttpClient(')), reason: f.path);
      expect(src, isNot(contains("import 'package:http/")), reason: f.path);
    }
    // people search asks through the engine's search post only, a circuit
    // per search, the decoy on its own lane
    final search = File('lib/screens/search_screen.dart').readAsStringSync();
    final post = search.substring(
      search.indexOf('Future<String> _peoplePost('),
      search.indexOf('void _openPerson('),
    );
    expect(post, contains('return registryPost(url, body);'));
    expect(RegExp(r'engine\.\w+\(').allMatches(post), isEmpty);
    final main = File('lib/app/links.dart').readAsStringSync();
    final lane = main.substring(
      main.indexOf('Future<String> registryPost('),
      main.indexOf('/// find by @name: one exact lookup'),
    );
    expect(lane, contains(': engine.searchPost(url, body);'));
    expect(lane, contains('? engine.decoyTorPost(url, body)'));
    // find by @name's old read by url, for a registry without the exact
    // field, goes the way a handle's lookup goes
    expect(
      lane,
      contains(
        'return sessionQuiet ? engine.decoyTorGetJson(url) : '
        'engine.torGetJson(url);',
      ),
    );
    // and someone's @name hint: a circuit of its own on private, the
    // registry's onion over tor on fast
    expect(lane, contains("return engine.searchPost(url, '');"));
    expect(lane, contains('return engine.torGetJson(\n    url.replaceFirst('));
    expect(RegExp(r'engine\.\w+\(').allMatches(lane).length, 6);
    // a handle's lookup goes the same way
    expect(
      main,
      contains(
        'sessionQuiet ? engine.decoyTorGetJson : _torGetJsonOnIsolate,\n'
        '      idOf:',
      ),
    );
    // in the engine the badge calls take the services client, built from
    // tor's socks port whatever the route. the registry and search take it
    // on private and a direct one on fast only (registryClientOf)
    String fn(String src, String head) {
      final at = src.indexOf(head);
      expect(at, isNonNegative, reason: head);
      return src.substring(at, src.indexOf('\n}\n', at));
    }

    final nostr = File('../engine/nostr.go').readAsStringSync();
    expect(nostr, contains('return torPostOn(url, body, servicesClient) }'));
    final get = fn(nostr, 'func torGetJSON(');
    expect(get, contains('if registryURL(url) {'));
    expect(
      get,
      contains('torGetJSONOn(url, registryClientOf(servicesClient))'),
    );
    expect(get, contains('return torGetJSONOn(url, servicesClient)'));
    for (final head in ['func torPostOn(', 'func torGetJSONOn(']) {
      final body = fn(nostr, head);
      expect(body, contains('clientOf(ctx)'), reason: head);
      expect(body, isNot(contains('torNostrClientFor')), reason: head);
      expect(body, isNot(contains('directNostrClient')), reason: head);
    }
    final handle = File('../engine/handle.go').readAsStringSync();
    final reg = fn(handle, 'var handleHTTP = func()');
    expect(reg, contains('ownHandleClient(ctx)'));
    expect(reg, isNot(contains('torNostrClientFor')));
    final services = File('../engine/services.go').readAsStringSync();
    expect(
      fn(services, 'func servicesClient('),
      contains('servicesClientOf(ctx, servicesTorClient)'),
    );
    expect(
      fn(services, 'func servicesTorClient('),
      contains('servicesTorClientAs(laneServices, laneName(laneServices))'),
    );
    // the decoy's lookups on the same tor client, under their own name
    final quiet = File('../engine/quiet.go').readAsStringSync();
    final decoy = fn(quiet, 'func decoyClient(');
    expect(decoy, contains('servicesTorClientAs(decoyLane())'));
    expect(decoy, contains('registryClientOf('));
    // the route decides only off private: private takes tor's client, never
    // a direct one. the direct one is bound to the route taken before the
    // mode is read
    final route = fn(services, 'func registryClientOf(');
    expect(route, contains('if !modeNeedsTor() {'));
    expect(
      route.indexOf('routeC := routeEnded()'),
      allOf(isNonNegative, lessThan(route.indexOf('if !modeNeedsTor() {'))),
    );
    expect(route, contains('routeBound{registryDirect(), routeC}'));
    expect(route, contains('return of(ctx)'));
    expect(fn(services, 'func searchClient('), contains('registryClientOf('));
    // the own handle on its lane, each search on a socks name of its own
    final own = fn(services, 'func ownHandleClient(');
    expect(
      own,
      contains('servicesTorClientAs(laneOwnHandle, laneName(laneOwnHandle))'),
    );
    expect(own, contains('registryClientOf('));
    final perSearch = fn(services, 'func searchTorClient(');
    expect(perSearch, contains('freshSocksName()'));
    expect(perSearch, contains('torDialerAs('));
    expect(perSearch, contains('DisableKeepAlives = true'));
    expect(perSearch, isNot(contains('torNostrClientFor')));
    expect(perSearch, isNot(contains('directNostrClient')));
    expect(services, contains('return torPostOn(url, body, searchClient) }'));
    // built by the one tor client builder, beside the route's clients
    expect(
      fn(services, 'func servicesTorClientAs('),
      contains('return cachedTorClient("tor:"+lane, '),
    );
    final client = fn(
      File('../engine/nostr.go').readAsStringSync(),
      'func cachedTorClient(',
    );
    expect(client, contains('torDialerAs('));
    expect(client, contains('torLaneClient('));
    expect(client, contains('return nil, fmt.Errorf("tor not started")'));
    // no mode decides anything in it, and nothing plain is built
    for (final bad in [
      'directNostrClient',
      'modeNeedsTor',
      'currentMode',
      'torNostrClientFor',
      'http.DefaultClient',
      'net.Dialer',
    ]) {
      expect(client, isNot(contains(bad)), reason: bad);
    }
    // and no other engine code hands the services lane a route's client
    for (final f in Directory('../engine').listSync()) {
      if (f is! File ||
          !f.path.endsWith('.go') ||
          f.path.endsWith('_test.go')) {
        continue;
      }
      final src = f.readAsStringSync();
      expect(
        src,
        isNot(contains('torNostrClientFor(laneServices)')),
        reason: f.path,
      );
    }
  });
}
