// SPDX-License-Identifier: GPL-3.0-or-later
// a request shows the sender's @name first, as every list does: the name
// you gave them, else their @name, else their three words. the @name their
// phone sends is a hint only: it shows once the registry answers it with an
// invite whose id is the very key that wrote, never a name merely typed,
// never in a quiet session or a hidden chat. the shade keeps its plain and
// hidden settings. the registry and the rows are stand-ins
import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart' show shownName, contactHandles;
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateReceive,
        AppStateRoute,
        HaloEngine,
        AppStateArrivals,
        AppStateDoor,
        IdentityFace,
        doorFrame,
        handleFetchForTest,
        nameIdOfForTest,
        requestHandleOf,
        requestShadeName,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/request_name.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/scam_shield.dart' show requestTitle;
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';

const _s = 'amber-still-river';
const _other = 'quiet-north-gate';

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

// the registry's answer for [h]: claimed by the key whose words are [id]
String _answer(String h, String id) => jsonEncode({
  'names': {h: 'pub-$id'},
  'invite': 'kryfo://share?id=$id&onion=o.onion&xpub=00',
});

Future<String?> _check(String id, String hint, Map<String, String> reg) async =>
    (await checkedHandle(
      id,
      hint,
      fetch: (url) async {
        final h = Uri.parse(url).queryParameters['name']!;
        return reg[h] ?? 'error: status 404';
      },
      idOf: (pub) => pub.replaceFirst('pub-', ''),
      idOfInvite: (inv) => Uri.parse(inv).queryParameters['id'],
    )).handle;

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
    w.live.person(_s, onion: 'o-$_s', xpub: 'x-$_s', accepted: 0);
    w.io.sessions = [_s];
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
          xPub: 'x-$_s',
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
          xPub: 'x-$_s',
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
    test(
      'a hint shows when the registry\'s invite is the writer\'s own',
      () async {
        expect(
          await _check(_s, 'wren_k', {'wren_k': _answer('wren_k', _s)}),
          'wren_k',
        );
      },
    );

    test('someone saying @kryfo_support gets their three words', () async {
      // the registry answers the name with someone else's key and invite
      final reg = {'kryfo_support': _answer('kryfo_support', _other)};
      expect(await _check(_s, 'kryfo_support', reg), isNull);
      // and an invite naming the writer under another key's claim
      final mixed = jsonEncode({
        'names': {'kryfo_support': 'pub-$_other'},
        'invite': 'kryfo://share?id=$_s&onion=o.onion&xpub=00',
      });
      expect(
        await _check(_s, 'kryfo_support', {'kryfo_support': mixed}),
        isNull,
      );
    });

    test('nobody claimed it, the registry fails, or it is no handle', () async {
      expect(await _check(_s, 'wren_k', {}), isNull);
      final unreached = await checkedHandle(
        _s,
        'wren_k',
        fetch: (_) async => throw Exception('no route'),
        idOf: (p) => p,
        idOfInvite: (_) => _s,
      );
      expect(unreached.handle, isNull);
      // asking again later may answer
      expect(unreached.settled, isFalse);
      var asked = 0;
      expect(
        (await checkedHandle(
          _s,
          'Kryfo Support',
          fetch: (_) async {
            asked++;
            return '';
          },
          idOf: (p) => p,
          idOfInvite: (_) => _s,
        )).handle,
        isNull,
      );
      expect(asked, 0);
    });

    test('one read per person a run, and only so many', () {
      final l = RequestLookups();
      expect(l.take('a'), isTrue);
      expect(l.take('a'), isFalse);
      for (var i = 1; i < kRequestLookupsMost; i++) {
        expect(l.take('p$i'), isTrue);
      }
      expect(l.take('one-more'), isFalse);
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
      w.io.handleAnswers[_s] = 'wren_k';
      await w.text('t1', hint: 'wren_k');
      expect(w.io.shown, [(l10n.appNewRequest, l10n.appSomeoneYouHaveNot)]);
      expect(w.io.handleAsks, [(_s, 'wren_k')]);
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

    test('an @name the registry does not give this key never shows', () async {
      final w = await _World.make();
      // the stand-in answers as checkedHandle does for someone else's claim
      w.io.handleAnswers[_s] = null;
      await w.text('t1', hint: 'kryfo_support');
      await w.text('t2', hint: 'kryfo_support');
      expect(w.io.handleAsks, [(_s, 'kryfo_support')]);
      expect(w.live.people[_s]!['handle'], isNull);
      expect(w.io.retitled, isEmpty);
      expect(w.io.shown.map((s) => s.$2).toSet(), {l10n.appSomeoneYouHaveNot});
    });

    test('a quiet session never asks', () async {
      final w = await _World.make(c: HaloContainer.decoy);
      w.io.handleAnswers[_s] = 'wren_k';
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
      expect(w.live.people[_s]!['handle'], isNull);
    });

    test('private with tor not up asks nothing, nor another way', () async {
      final w = await _World.make(mode: 'private');
      w.io.handleAnswers[_s] = 'wren_k';
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
    });

    test('no hint, no read', () async {
      final w = await _World.make();
      await w.text('t1');
      expect(w.io.handleAsks, isEmpty);
      expect(w.io.shown, [(l10n.appNewRequest, l10n.appSomeoneYouHaveNot)]);
    });

    test('their opener asks, and the request its words rang is named once '
        'the read comes back', () async {
      final w = await _World.make();
      w.io.handleAnswers[_s] = 'wren_k';
      w.io.handleHold = Completer<void>();
      await w.starter(hint: 'wren_k');
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, [(_s, 'wren_k')]);
      expect(w.io.shown, [(l10n.appNewRequest, l10n.appSomeoneYouHaveNot)]);
      w.io.handleHold!.complete();
      for (var i = 0; i < 5; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect(w.io.retitled, [
        (_s, l10n.appNewRequest, l10n.appRequestFrom('@wren_k')),
      ]);
    });

    test('a read that did not reach the registry is asked again', () async {
      final w = await _World.make();
      w.io.handleUnreached.add(_s);
      await w.text('t1', hint: 'wren_k');
      w.io.handleUnreached.clear();
      w.io.handleAnswers[_s] = 'wren_k';
      await w.text('t2', hint: 'wren_k');
      expect(w.io.handleAsks, hasLength(2));
      expect(w.live.people[_s]!['handle'], 'wren_k');
    });

    test('one that came with no route is asked once there is one', () async {
      final w = await _World.make(mode: 'private');
      w.io.handleAnswers[_s] = 'wren_k';
      await w.text('t1', hint: 'wren_k');
      expect(w.io.handleAsks, isEmpty);
      w.app.sendModeForTest = 'fast';
      await w.app.checkWaitingRequestNames();
      for (var i = 0; i < 5; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect(w.io.handleAsks, [(_s, 'wren_k')]);
      expect(w.live.people[_s]!['handle'], 'wren_k');
    });
  });

  group('the read itself', () {
    tearDown(() {
      handleFetchForTest = null;
      nameIdOfForTest = null;
    });

    test(
      'goes the lane adding by @name takes, and checks the invite\'s id',
      () async {
        await _World.make();
        final urls = <String>[];
        String reg(String id) => jsonEncode({
          'names': {'wren_k': 'pub-$id'},
          'invite': 'kryfo://share?id=$id&onion=o.onion&xpub=00',
        });
        nameIdOfForTest = (pub) => pub.replaceFirst('pub-', '');
        handleFetchForTest = (url) async {
          urls.add(url);
          return reg(_s);
        };
        expect((await requestHandleOf(_s, 'wren_k')).handle, 'wren_k');
        expect(urls, [
          'https://relay.kryfo.app/.well-known/kryfo.json?name=wren_k',
        ]);
        // the registry gives the name to someone else's key
        handleFetchForTest = (_) async => reg(_other);
        final not = await requestHandleOf(_s, 'wren_k');
        expect(not.handle, isNull);
        expect(not.settled, isTrue);
        handleFetchForTest = (_) async => throw Exception('no circuit');
        expect((await requestHandleOf(_s, 'wren_k')).settled, isFalse);
      },
    );
  });

  group('the hint goes on requests only', () {
    Future<String> wire(_World w, String peer) async => w.app.handleHintOnWire(
      peer,
      await wrapMessage(
        'hi',
        sender: const SenderInfo(
          haloId: 'me',
          edPub: 'ed',
          onion: 'o',
          xPub: 'x',
          handle: 'wren_k',
        ),
      ),
    );

    test('to someone who has not answered: it goes', () async {
      final w = await _World.make();
      w.live.person(_other, backPaired: 0);
      expect(unwrapMessage(await wire(w, _other)).senderHandle, 'wren_k');
    });

    test(
      'once they accepted, added me back, asked first or wrote: never',
      () async {
        final w = await _World.make();
        // an accept's ack marks them back-paired
        w.live.person('back-paired-one', backPaired: 1);
        w.live.person('asked-me-first', backPaired: 0);
        w.live.people['asked-me-first']!['they_asked'] = 1;
        w.live.person('wrote-to-me', backPaired: 0);
        w.live.msgs.add({
          'peer_id': 'wrote-to-me',
          'direction': 'in',
          'group_id': null,
          'msg_uid': 'in1',
        });
        for (final p in ['back-paired-one', 'asked-me-first', 'wrote-to-me']) {
          final out = await wire(w, p);
          expect(out, isNot(contains('"hn"')), reason: p);
          expect(unwrapMessage(out).message, 'hi', reason: p);
        }
      },
    );

    test('a frame without it is left as it came', () async {
      final w = await _World.make();
      w.live.person(_other, backPaired: 0);
      final f = await wrapMessage('hi', sender: asSender('me'));
      expect(await w.app.handleHintOnWire(_other, f), f);
    });
  });
}
