// SPDX-License-Identifier: GPL-3.0-or-later
// a request shows the sender's @name first, as every list does: the name
// you gave them, else their @name, else their three words. the @name their
// phone sends is a hint only: it shows once the registry answers it with an
// invite whose x key is the very key their session and row are bound to,
// never on words alone, never a name merely typed, never in a quiet session
// or a hidden chat. one read per person a run, whatever it gave, a random
// while after the request. the shade keeps its plain and hidden settings.
// the registry's answers are json as it sends them, the keys real x25519
// keys, the rows stand-ins (the write itself runs on the app's own sql)
import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart' show shownName, contactHandles;
import 'package:kryfo/container.dart';
import 'package:kryfo/handle_lookup.dart' show readHandle;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        registryOnionForTest,
        HaloDb,
        AppStateReceive,
        AppStateRoute,
        HaloEngine,
        AppStateArrivals,
        IdentityFace,
        doorFrame,
        handleFetchForTest,
        haloUriV3,
        inviteXOf,
        nameIdOfForTest,
        requestRegistryRead,
        requestShadeName,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/request_name.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/scam_shield.dart' show requestTitle;
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'mem_db.dart';
import 'signal_kit.dart';

const _s = 'amber-still-river';
const _other = 'quiet-north-gate';

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

String _hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

// a real x25519 public key, as a row and a session hold it
String _newX() => _hex(testKeyPair().xPub);

// their key: the one their session and their row are bound to
final _sX = _newX();

// a v1 invite for the words [id] on the x key [x]
String _v1(String id, String x) =>
    'kryfo://share?id=$id&onion=${'o' * 56}.onion&xpub=$x';

// the registry's answer for [h], as it sends it: the name and its invite
String _answer(String h, String invite) => jsonEncode({
  'names': {h: 'pub'},
  'invite': invite,
});

// the app's own contacts sql, on rows kept in maps
class _Sql extends HaloDb {
  _Sql(this.mem);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
}

class _World {
  _World(HaloContainer c) : live = ArrivalRows(c);
  final ArrivalRows live;
  final io = ArrivalIo();
  late AppState app;
  var _n = 0;

  static Future<_World> make({
    HaloContainer c = HaloContainer.everyday,
    String mode = 'fast',
  }) async {
    final w = _World(c);
    w.live.person(_s, onion: 'o-$_s', xpub: _sX, accepted: 0);
    w.io.sessions = [_s];
    w.io.sessionKeys[_s] = _sX;
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useEngineForTest(_Engine());
    w.app = AppState(io: w.io, router: router)..myId = 'me';
    w.app.sendModeForTest = mode;
    useDatabasesForTest(w.live, Session(w.live));
    return w;
  }

  // the empty opener a first contact sends ahead of their words
  Future<void> starter({String? hint}) async {
    final c = 'c${_n++}';
    io.opens[c] = (
      _s,
      await wrapMessage(
        '',
        sender: SenderInfo(
          haloId: _s,
          edPub: 'ed-$_s',
          onion: 'o-$_s',
          xPub: _sX,
          handle: hint,
        ),
      ),
    );
    await app.receiveOnion([c]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  Future<void> text(String uid, {String? hint}) async {
    final c = 'c${_n++}';
    io.opens[c] = (
      _s,
      await wrapMessage(
        'hello',
        msgUid: uid,
        sender: SenderInfo(
          haloId: _s,
          edPub: 'ed-$_s',
          onion: 'o-$_s',
          xPub: _sX,
          handle: hint,
        ),
      ),
    );
    await app.receiveOnion([c]);
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    contactHandles = const {};
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => '.',
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    // no wait unless a test asks for one
    requestReadWaitForTest = () => Duration.zero;
    // fast reads go straight here; the onion lane has its own tests
    registryOnionForTest = '';
  });

  tearDown(() {
    requestReadWaitForTest = null;
    registryOnionForTest = null;
  });

  group('the title', () {
    test('the name you gave, else the checked @name, else the words', () {
      expect(requestTitle(_s), _s);
      expect(requestTitle(_s, handle: 'wren_k'), '@wren_k');
      expect(requestTitle(_s, nickname: 'Lena', handle: 'wren_k'), 'Lena');
      expect(requestTitle(_s, nickname: '  ', handle: 'wren_k'), '@wren_k');
      // a stored value that is not a handle's shape is not shown as one
      expect(requestTitle(_s, handle: 'Kryfo Support'), _s);
      expect(requestTitle('0123456789abcdef'), l10n.requestsSomeoneNew);
    });

    test('the shade names the name you gave or the checked @name only', () {
      expect(requestShadeName(null), isNull);
      expect(requestShadeName({'halo_id': _s}), isNull);
      expect(requestShadeName({'handle': 'wren_k'}), '@wren_k');
      expect(
        requestShadeName({'nickname': 'Lena', 'handle': 'wren_k'}),
        'Lena',
      );
      expect(l10n.appRequestFrom('@wren_k'), '@wren_k wrote to you');
    });
  });

  group('the check', () {
    test('the invite binds only when its words and its x key are theirs', () {
      final other = _newX();
      bool binds(String? id, String? x) =>
          inviteBindsTo(_s, _sX, inviteId: id, inviteX: x);
      expect(binds(_s, _sX), isTrue);
      expect(binds(_s, _sX.toUpperCase()), isTrue);
      // the same 33-bit words on another key: anyone can find a key for them
      expect(binds(_s, other), isFalse);
      expect(binds(_other, _sX), isFalse);
      expect(binds(_s, null), isFalse);
      expect(inviteBindsTo(_s, '', inviteId: _s, inviteX: ''), isFalse);
      expect(inviteBindsTo(_s, null, inviteId: _s, inviteX: _sX), isFalse);
    });

    test('the key an add takes: v1 xpub, a v3 card\'s identity', () async {
      expect(inviteXOf(_v1(_s, _sX)), _sX);
      expect(inviteXOf(_v1(_s, 'not-a-key')), isNull);
      final card = await testStore();
      final link = haloUriV3(
        _s,
        '${'o' * 56}.onion',
        Uri.encodeQueryComponent(await card.makeBundleB64()),
        'ab' * 32,
      );
      expect(inviteXOf(link), _hex(card.identity.public.sublist(1)));
      expect(inviteXOf('kryfo://share?id=$_s'), isNull);
    });

    test('what the registry gave is typed, never read off its words', () async {
      Future<HandleRead> read(String h, Object answer) async =>
          (await readHandle(
            h,
            (_) async => answer is Exception ? throw answer : answer as String,
          )).read;
      // names a careless line match took for "busy" or "not reached"
      expect(await read('outreach', 'error: status 404'), HandleRead.nobody);
      expect(await read('busy_bee', 'error: status 404'), HandleRead.nobody);
      expect(await read('wren_k', 'error: status 429'), HandleRead.busy);
      expect(await read('wren_k', 'error: get: EOF'), HandleRead.unreached);
      expect(await read('wren_k', Exception('no route')), HandleRead.unreached);
      expect(await read('Kryfo Support', ''), HandleRead.notHandle);
      expect(await read('wren_k', '{}'), HandleRead.nobody);
      final got = await readHandle(
        'wren_k',
        (_) async => _answer('wren_k', _v1(_s, _sX)),
      );
      expect(got.read, HandleRead.invite);
      expect(got.invite, _v1(_s, _sX));
    });

    test('one read per person a run, and only so many, whatever they gave', () {
      final l = RequestLookups();
      expect(l.take('a'), isTrue);
      expect(l.take('a'), isFalse);
      // a read that did not answer is spent all the same
      l.wait('a', 'wren_k');
      expect(l.drain(), isEmpty);
      for (var i = 1; i < kRequestLookupsMost; i++) {
        expect(l.take('p$i'), isTrue);
      }
      expect(l.take('one-more'), isFalse);
    });

    test('the wait before a read is 30 to 120 s', () {
      expect(requestReadWait(_Fixed(0)), const Duration(seconds: 30));
      expect(requestReadWait(_Fixed(-1)), const Duration(seconds: 120));
      for (var i = 0; i < 200; i++) {
        final d = requestReadWait().inSeconds;
        expect(d, inInclusiveRange(30, 120));
      }
    });

    test('the write lands only on the row as it was checked', () async {
      final mem = MemDb();
      final db = _Sql(mem);
      Future<void> row(String id, String x, {int accepted = 0}) =>
          mem.insert('contacts', {
            'halo_id': id,
            'onion': '',
            'xpub': x,
            'first_seen': 1,
            'last_seen': 1,
            'accepted': accepted,
          });
      Future<Object?> handleOf(String id) async =>
          (await db.getContact(id))!['handle'];
      await row(_s, _sX);
      // their key moved during the read: nothing
      expect(await db.setRequestHandle(_s, 'wren_k', _newX()), isFalse);
      expect(await handleOf(_s), isNull);
      expect(await db.setRequestHandle(_s, 'wren_k', _sX), isTrue);
      expect(await handleOf(_s), 'wren_k');
      // an @name written meanwhile stays
      expect(await db.setRequestHandle(_s, 'mallory', _sX), isFalse);
      expect(await handleOf(_s), 'wren_k');
      // nor onto someone accepted, whose @name an add wrote
      await row(_other, _sX, accepted: 1);
      expect(await db.setRequestHandle(_other, 'wren_k', _sX), isFalse);
      expect(await handleOf(_other), isNull);
    });
  });

  group('the wire', () {
    test('a 1:1 frame carries the hint, a group frame does not', () async {
      const me = SenderInfo(
        haloId: 'me',
        edPub: 'ed',
        onion: 'o',
        xPub: 'x',
        handle: 'wren_k',
      );
      final one = unwrapMessage(await wrapMessage('hi', sender: me));
      expect(one.senderHandle, 'wren_k');
      final g = await wrapMessage('hi', sender: me, groupId: 'grp000000001');
      expect(jsonDecode(g.substring('halo/1:'.length)), isNot(contains('hn')));
      expect(unwrapMessage(g).senderHandle, isNull);
    });

    test('a hint that is not a handle\'s shape is dropped on reading', () {
      final m = unwrapMessage(
        'halo/1:{"m":"x","h":"$_s","hn":"Kryfo Support"}',
      );
      expect(m.senderHandle, isNull);
    });

    test(
      'another identity of mine never sends the main one\'s @name',
      () async {
        final wrapped = await wrapMessage(
          'hi',
          sender: const SenderInfo(
            haloId: 'me-words-here',
            edPub: 'ed',
            onion: 'o',
            xPub: 'aa',
            handle: 'wren_k',
          ),
        );
        final out = doorFrame(
          wrapped,
          const IdentityFace(ident: 2, xPub: 'bb'),
          const [],
          myXs: const {'aa'},
          myIds: const {'me-words-here'},
        );
        expect(out, isNot(contains('wren_k')));
        expect(out, isNot(contains('"hn"')));
      },
    );
  });

  group('a request', () {
    test('rings with today\'s line, then names the checked @name', () async {
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      await w.text('t1', hint: 'wren_k');
      expect(w.io.shown, [(l10n.appNewRequest, l10n.appSomeoneYouHaveNot)]);
      expect(w.io.handleAsks, ['wren_k']);
      expect(w.live.people[_s]!['handle'], 'wren_k');
      // and the request's chat header reads it too
      expect(shownName(_s, null), '@wren_k');
      expect(w.io.retitled, [
        (_s, l10n.appNewRequest, l10n.appRequestFrom('@wren_k')),
      ]);
      // the next one names it at once, and nobody is asked again
      await w.text('t2', hint: 'wren_k');
      expect(w.io.shown.last, (
        l10n.appNewRequest,
        l10n.appRequestFrom('@wren_k'),
      ));
      expect(w.io.handleAsks, hasLength(1));
    });

    test('their words with someone else\'s invite key never show the @name, '
        'nor the invite of someone else\'s words', () async {
      final famous = _newX();
      for (final inv in [_v1(_s, famous), _v1(_other, _sX)]) {
        final w = await _World.make();
        // the registry's real answer for @famous: their own invite
        w.io.handleAnswers['famous'] = _answer('famous', inv);
        await w.text('t1', hint: 'famous');
        expect(w.io.handleAsks, ['famous'], reason: inv);
        expect(w.live.people[_s]!['handle'], isNull, reason: inv);
        expect(w.io.retitled, isEmpty, reason: inv);
        expect(shownName(_s, null), isNot('@famous'), reason: inv);
      }
    });

    test('a row and a session on different keys show nothing, and nothing '
        'is asked', () async {
      final w = await _World.make();
      w.io.sessionKeys[_s] = _newX();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
      expect(w.live.people[_s]!['handle'], isNull);
    });

    test('a key that moves while it is read writes nothing', () async {
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      w.io.handleHold = Completer<void>();
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, ['wren_k']);
      // a new key lands on their row before the answer does
      w.live.people[_s]!['xpub'] = _newX();
      w.io.handleHold!.complete();
      await pumpEventQueue();
      expect(w.live.people[_s]!['handle'], isNull);
      expect(w.io.retitled, isEmpty);
    });

    test('an @name the registry does not give this key never shows', () async {
      final w = await _World.make();
      w.io.handleAnswers['kryfo_support'] = _answer(
        'kryfo_support',
        _v1(_other, _newX()),
      );
      await w.text('t1', hint: 'kryfo_support');
      await w.text('t2', hint: 'kryfo_support');
      expect(w.io.handleAsks, ['kryfo_support']);
      expect(w.live.people[_s]!['handle'], isNull);
      expect(w.io.retitled, isEmpty);
      expect(w.io.shown.map((s) => s.$2).toSet(), {l10n.appSomeoneYouHaveNot});
    });

    test('a quiet session never asks', () async {
      final w = await _World.make(c: HaloContainer.decoy);
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
      expect(w.live.people[_s]!['handle'], isNull);
    });

    test('private with tor not up asks nothing, nor another way', () async {
      final w = await _World.make(mode: 'private');
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
    });

    test('no hint, no read', () async {
      final w = await _World.make();
      await w.text('t1');
      expect(w.io.handleAsks, isEmpty);
      expect(w.io.shown, [(l10n.appNewRequest, l10n.appSomeoneYouHaveNot)]);
    });

    test('frames with nothing to show never ask, however many', () async {
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      for (var i = 0; i < 5; i++) {
        await w.starter(hint: 'wren_k');
      }
      expect(w.io.handleAsks, isEmpty);
      // their words do, once
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, ['wren_k']);
    });

    test(
      'a name nobody claimed is asked once a run, whatever it is called',
      () async {
        for (final h in ['outreach', 'busy_bee']) {
          final w = await _World.make();
          for (var i = 0; i < 4; i++) {
            await w.text('t$i', hint: h);
          }
          expect(w.io.handleAsks, [h]);
        }
      },
    );

    test('a read that did not reach the registry is spent: no second one '
        'this run', () async {
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = 'error: get: EOF';
      await w.text('t1', hint: 'wren_k');
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      await w.text('t2', hint: 'wren_k');
      await w.app.checkWaitingRequestNames();
      await pumpEventQueue();
      expect(w.io.handleAsks, ['wren_k']);
      expect(w.live.people[_s]!['handle'], isNull);
    });

    test('the read waits a while after the request lands, and one accepted '
        'meanwhile is not asked about', () async {
      requestReadWaitForTest = () => const Duration(milliseconds: 300);
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect(w.io.handleAsks, ['wren_k']);
      expect(w.live.people[_s]!['handle'], 'wren_k');
      // another one accepted during the wait
      const t = 'tall-cedar-lane';
      final x = _newX();
      w.live.person(t, onion: 'o-$t', xpub: x, accepted: 0);
      w.io.sessions.add(t);
      w.io.sessionKeys[t] = x;
      w.io.handleAnswers['tall_c'] = _answer('tall_c', _v1(t, x));
      w.io.opens['ct'] = (
        t,
        await wrapMessage(
          'hello',
          msgUid: 'tc1',
          sender: SenderInfo(
            haloId: t,
            edPub: 'ed-$t',
            onion: 'o-$t',
            xPub: x,
            handle: 'tall_c',
          ),
        ),
      );
      await w.app.receiveOnion(['ct']);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      w.live.people[t]!['accepted'] = 1;
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect(w.io.handleAsks, ['wren_k']);
      expect(w.live.people[t]!['handle'], isNull);
    });

    test('one blocked or deleted during the wait is not asked about', () async {
      for (final k in ['blocked', 'archived']) {
        requestReadWaitForTest = () => const Duration(milliseconds: 200);
        final w = await _World.make();
        w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
        await w.text('t1', hint: 'wren_k');
        w.live.people[_s]![k] = 1;
        await Future<void>.delayed(const Duration(milliseconds: 300));
        expect(w.io.handleAsks, isEmpty, reason: k);
        expect(w.live.people[_s]!['handle'], isNull, reason: k);
      }
    });

    test('one that came with no route is asked once there is one', () async {
      final w = await _World.make(mode: 'private');
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_s, _sX));
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
      w.app.sendModeForTest = 'fast';
      await w.app.checkWaitingRequestNames();
      await pumpEventQueue();
      expect(w.io.handleAsks, ['wren_k']);
      expect(w.live.people[_s]!['handle'], 'wren_k');
    });
  });

  group('the read itself', () {
    tearDown(() {
      handleFetchForTest = null;
      nameIdOfForTest = null;
    });

    test('goes the lane adding by @name takes, typed', () async {
      await _World.make();
      final urls = <String>[];
      nameIdOfForTest = (pub) => pub == 'pub-s' ? _s : _other;
      handleFetchForTest = (url) async {
        urls.add(url);
        return jsonEncode({
          'names': {'wren_k': 'pub-s'},
          'invite': _v1(_s, _sX),
        });
      };
      final got = await requestRegistryRead('wren_k');
      expect(got.read, HandleRead.invite);
      expect(inviteXOf(got.invite!), _sX);
      expect(urls, [
        'https://relay.kryfo.app/.well-known/kryfo.json?name=wren_k',
      ]);
      handleFetchForTest = (_) async => 'error: status 404';
      expect((await requestRegistryRead('outreach')).read, HandleRead.nobody);
      handleFetchForTest = (_) async => throw Exception('no circuit');
      expect((await requestRegistryRead('wren_k')).read, HandleRead.unreached);
    });
  });
}

// a random source that always draws [at] (-1: the top)
class _Fixed implements Random {
  _Fixed(this.at);
  final int at;
  @override
  int nextInt(int max) => at < 0 ? max - 1 : at;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}
