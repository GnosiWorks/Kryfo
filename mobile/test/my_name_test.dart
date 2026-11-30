// SPDX-License-Identifier: GPL-3.0-or-later
// my @name to the people who know me, and theirs to me. it goes once to
// each accepted contact who added me back and to each member of my running
// groups, from the main identity of the everyday side only, and again when
// it changes or goes. what comes in is a hint: it shows once the registry
// gives it with an invite on the very key their row and their session are
// on, read a while later, one read at a time and far apart, capped per run.
// frames go through the real arrival and send paths; the name rows are the
// app's own sql on the host's sqlite; keys are real x25519 keys
import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart' show contactHandles, shownName;
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_frame.dart' show kDevNever;
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateNames,
        AppStateProfile,
        AppStateReceive,
        AppStateRoute,
        AppStateTyping,
        HaloEngine,
        requestRegistryRead,
        registryOnionForTest,
        releaseChat,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/my_name.dart';
import 'package:kryfo/request_name.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/typing.dart'
    show kCapNames, kCapRecording, kCapTyping, takesNames;
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';
import 'signal_kit.dart';
import 'sqlite_ffi.dart';

String _hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
String _newX() => _hex(testKeyPair().xPub);

const _f = 'plain-friend-here'; // accepted, added me back, takes names
const _na = 'new-friend-here'; // accepted, not added back
const _s = 'violin-current-cat'; // a stranger's request
const _b = 'blocked-one-here'; // blocked
const _o = 'old-phone-here'; // a version without names
const _m = 'member-only-here'; // in my group, no contact
const _r = 'room-key-member'; // in a room of mine

final _keys = {
  for (final id in [_f, _na, _s, _b, _o, _m, _r]) id: _newX(),
};

String _v1(String id, String x) =>
    'kryfo://share?id=$id&onion=${'o' * 56}.onion&xpub=$x';
String _answer(String h, String invite) => jsonEncode({
  'names': {h: 'pub'},
  'invite': invite,
});

class _Engine implements HaloEngine {
  // each registry call as it went: the engine call and its url
  final calls = <(String, String)>[];
  @override
  String myXPubkey() => 'x-me';
  @override
  Future<String> freshTorGetJson(String url) async {
    calls.add(('freshTorGetJson', url));
    return 'error: status 404';
  }

  @override
  Future<String> torGetJson(String url) async {
    calls.add(('torGetJson', url));
    return 'error: status 404';
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

final _engine = _Engine();

class _World {
  final live = ArrivalRows(HaloContainer.everyday);
  final decoy = ArrivalRows(HaloContainer.decoy);
  final io = ArrivalIo();
  late AppState app;
  var _next = 0;

  static Future<_World> make() async {
    final w = _World();
    final caps = '$kCapNames,$kCapTyping';
    for (final (id, acc, back) in [
      (_f, 1, 1),
      (_na, 1, 0),
      (_s, 0, 0),
      (_b, 1, 1),
      (_o, 1, 1),
      (_m, 0, 0),
    ]) {
      w.live.person(
        id,
        onion: 'o-$id',
        xpub: _keys[id]!,
        accepted: acc,
        backPaired: back,
      );
      w.live.people[id]!['caps'] = id == _o ? kCapTyping : caps;
      w.io.sessionKeys[id] = _keys[id]!;
    }
    w.live.people[_b]!['blocked'] = 1;
    w.live.group('g1', ['me', _f, _m]);
    w.decoy.person(_f, onion: 'o-$_f', xpub: _keys[_f]!);
    w.decoy.people[_f]!['caps'] = caps;
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useEngineForTest(_engine);
    w.app = AppState(io: w.io, router: router)..myId = 'me';
    w.app.sendModeForTest = 'private';
    w.app.setTorStatusForTest(TorStatus.reachable);
    w.app.setRouteOKForTest(true);
    w.app.inFrontForTest = true;
    w.app.namesLoadedForTest = true;
    useDatabasesForTest(w.live, Session(w.live));
    return w;
  }

  Future<void> from(String who, String frame) async {
    final c = 'n${_next++}';
    io.opens[c] = (who, frame);
    await app.receiveOnion([c]);
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  }

  Future<void> nameFrom(String who, String h, int ver, {String? group}) => from(
    who,
    group == null
        ? wrapNameFrame(NameFrame(h, ver), writtenAt: ver)
        : wrapGroupNameFrame(
            NameFrame(h, ver),
            groupId: group,
            writtenAt: ver,
            caps: [kCapNames],
          ),
  );

  Future<void> reads() async {
    for (var i = 0; i < 8; i++) {
      await app.nameReadsForTest();
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  }

  // what went out holding a name frame: to whom, the frame, its group
  List<(String, NameFrame, String?)> get nameSends => [
    for (final (to, c) in io.sent)
      if (unwrapMessage(c.substring(c.indexOf('halo/1:'))) case final e
          when e.name != null)
        (to, e.name!, e.groupId),
  ];

  // every owe due now (not missed: a missed one is spread again)
  Future<void> allDue() async => live.nameMem?.execute(
    'UPDATE name_peers SET next_at = ?',
    [DateTime.now().millisecondsSinceEpoch],
  );
}

int get _now => DateTime.now().millisecondsSinceEpoch;

// the people some sends went to, by their onion or their key
Set<String> _who(Iterable<(String, NameFrame, String?)> sends) => {
  for (final (to, _, _) in sends)
    for (final MapEntry(:key, :value) in _keys.entries)
      if (to.contains('o-$key') || to.contains(value)) key,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => '.',
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    lockState.openForTest();
    contactHandles = const {};
    requestReadWaitForTest = () => Duration.zero;
    // background reads at once unless a test says otherwise
    nameReadAtForTest = (now) => now;
  });

  tearDown(() {
    requestReadWaitForTest = null;
    nameReadAtForTest = null;
    for (final p in [_f, _na, _s, _b, _o, _m, _r]) {
      releaseChat(p);
    }
  });

  group('the frame', () {
    test('reads only a name or none, under a version', () {
      expect(NameFrame.fromWire({'h': 'wren_k', 'v': 5})?.handle, 'wren_k');
      expect(NameFrame.fromWire({'h': '', 'v': 5})?.gone, isTrue);
      for (final bad in [
        {'h': 'Wren K', 'v': 5},
        {'h': 'wren_k', 'v': 0},
        {'h': 'wren_k'},
        {'h': 7, 'v': 5},
        'wren_k',
        null,
      ]) {
        expect(NameFrame.fromWire(bad), isNull, reason: '$bad');
      }
    });

    test('a version takes only above the last and not far ahead', () {
      expect(nameVerTakes(6, 5, 10), isTrue);
      expect(nameVerTakes(5, 5, 10), isFalse);
      expect(nameVerTakes(4, 5, 10), isFalse);
      expect(
        nameVerTakes(10 + kNameAheadMost.inMilliseconds + 1, 5, 10),
        isFalse,
      );
    });

    test('goes to a contact who answered or a member of my group, on the '
        'main identity, to a phone that takes it, and nowhere else', () {
      NameTargetFacts f({
        bool dev = false,
        bool room = false,
        bool blocked = false,
        bool main = true,
        bool support = false,
        bool can = true,
        bool accepted = true,
        bool back = true,
        bool group = false,
      }) => NameTargetFacts(
        dev: dev,
        room: room,
        blocked: blocked,
        mainIdentity: main,
        support: support,
        peerCan: can,
        accepted: accepted,
        backPaired: back,
        viaGroup: group,
      );
      expect(nameGoesTo(f()), isTrue);
      expect(nameGoesTo(f(accepted: false, back: false, group: true)), isTrue);
      for (final no in [
        f(back: false),
        f(accepted: false),
        f(dev: true),
        f(room: true, group: true),
        f(blocked: true),
        f(main: false),
        f(main: false, group: true),
        f(support: true),
        f(can: false),
      ]) {
        expect(nameGoesTo(no), isFalse);
      }
    });

    test(
      'a phone that says nm or vr (0.6.4 on) takes it, an older one not',
      () {
        expect(takesNames({kCapNames}), isTrue);
        expect(takesNames({kCapRecording, kCapTyping}), isTrue);
        expect(takesNames({kCapTyping}), isFalse);
        expect(takesNames(const {}), isFalse);
      },
    );

    test('never goes to the dev chat', () {
      expect(kDevNever, contains(kNameWire));
    });
  });

  group('coming in', () {
    test(
      'a contact\'s name shows once the registry gives it on their key',
      () async {
        final w = await _World.make();
        w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_f, _keys[_f]!));
        await w.nameFrom(_f, 'wren_k', _now);
        await w.reads();
        expect(w.io.handleAsks, ['wren_k']);
        expect(w.live.people[_f]!['handle'], 'wren_k');
        expect(shownName(_f, null), '@wren_k');
        // nothing else is left: no message, no ring
        expect(w.live.msgs, isEmpty);
        expect(w.io.rang, isEmpty);
      },
      skip: skip,
    );

    test(
      'someone else\'s key, or someone else\'s words, show nothing',
      () async {
        for (final inv in [_v1(_f, _newX()), _v1(_na, _keys[_f]!)]) {
          final w = await _World.make();
          w.io.handleAnswers['famous'] = _answer('famous', inv);
          await w.nameFrom(_f, 'famous', _now);
          await w.reads();
          expect(w.io.handleAsks, ['famous'], reason: inv);
          expect(w.live.people[_f]!['handle'], isNull, reason: inv);
          // and it is not asked again
          await w.reads();
          expect(w.io.handleAsks, hasLength(1), reason: inv);
        }
      },
      skip: skip,
    );

    test('a stranger, someone blocked or another version\'s frame from a '
        'request takes nothing', () async {
      final w = await _World.make();
      for (final id in [_s, _b]) {
        w.io.handleAnswers['n_$id'.substring(0, 8)] = _answer(
          'x',
          _v1(id, _keys[id]!),
        );
        await w.nameFrom(id, 'name_${id.length}', _now);
      }
      await w.reads();
      expect(w.io.handleAsks, isEmpty);
      expect(w.live.calls.where((c) => c.startsWith('takeName')), isEmpty);
    }, skip: skip);

    test('a row and a session on different keys take nothing', () async {
      final w = await _World.make();
      w.io.sessionKeys[_f] = _newX();
      await w.nameFrom(_f, 'wren_k', _now);
      await w.reads();
      expect(w.live.calls.where((c) => c.startsWith('takeName')), isEmpty);
      expect(w.io.handleAsks, isEmpty);
    }, skip: skip);

    test(
      'a member of a running group: kept, read only once on screen',
      () async {
        final w = await _World.make();
        w.io.handleAnswers['nikos_k'] = _answer('nikos_k', _v1(_m, _keys[_m]!));
        await w.nameFrom(_m, 'nikos_k', _now, group: 'g1');
        await w.reads();
        expect(w.io.handleAsks, isEmpty);
        await w.app.askNamesOf('g1', [_m], opening: Object());
        await w.reads();
        expect(w.io.handleAsks, ['nikos_k']);
        expect(w.live.people[_m]!['handle'], 'nikos_k');
        expect(shownName(_m, null), '@nikos_k');
      },
      skip: skip,
    );

    test('a group I am not in, a group they are not in, a room or an ended '
        'group take nothing', () async {
      final w = await _World.make();
      w.live.group('g2', [_f, _m]);
      w.live.group('g3', ['me', _f]);
      w.live.group('g4', ['me', _m]);
      w.live.groupRows['g4']!['room_pub'] = 'p';
      w.live.groupRows['g4']!['room_priv'] = 'q';
      w.live.group('g5', ['me', _m]);
      w.live.groupRows['g5']!['ended_at'] = 1;
      await w.nameFrom(_m, 'nikos_k', _now, group: 'g2');
      await w.nameFrom(_m, 'nikos_k', _now, group: 'g3');
      await w.nameFrom(_m, 'nikos_k', _now, group: 'g4');
      await w.nameFrom(_m, 'nikos_k', _now, group: 'g5');
      expect(w.live.calls.where((c) => c.startsWith('takeName')), isEmpty);
    }, skip: skip);

    test('a release takes the name off at once, with no read', () async {
      final w = await _World.make();
      w.live.people[_f]!['handle'] = 'wren_k';
      await w.nameFrom(_f, '', _now);
      await w.reads();
      expect(w.live.people[_f]!['handle'], isNull);
      expect(w.io.handleAsks, isEmpty);
    }, skip: skip);

    test(
      'a new name: the old one goes at once, the new one after its read',
      () async {
        final w = await _World.make();
        w.live.people[_f]!['handle'] = 'wren_k';
        final hold = w.io.handleHold = Completer<void>();
        w.io.handleAnswers['wren_new'] = _answer(
          'wren_new',
          _v1(_f, _keys[_f]!),
        );
        await w.nameFrom(_f, 'wren_new', _now);
        expect(w.live.people[_f]!['handle'], isNull);
        hold.complete();
        await w.reads();
        expect(w.live.people[_f]!['handle'], 'wren_new');
      },
      skip: skip,
    );

    test('the name shown needs no read once it was checked on this key; '
        'a kept one, or one on a key that moved, is read again', () async {
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_f, _keys[_f]!));
      // kept from an add by @name: read once
      w.live.people[_f]!['handle'] = 'wren_k';
      await w.nameFrom(_f, 'wren_k', _now);
      await w.reads();
      expect(w.io.handleAsks, ['wren_k']);
      // checked on this key now: the same name again needs nothing
      await w.nameFrom(_f, 'wren_k', _now + 1);
      await w.reads();
      expect(w.io.handleAsks, hasLength(1));
      expect(w.live.people[_f]!['handle'], 'wren_k');
      // their key moved: read again, on the new key
      final moved = _newX();
      w.live.people[_f]!['xpub'] = moved;
      w.io.sessionKeys[_f] = moved;
      await w.nameFrom(_f, 'wren_k', _now + 2);
      await w.reads();
      // not shown on the new key until a read binds it (one read per
      // person a run: it waits for the next)
      expect(w.live.people[_f]!['handle'], isNull);
      expect((await w.live.namesToCheck()).map((n) => n.id), contains(_f));
      expect(w.io.handleAsks, hasLength(1));
    }, skip: skip);

    test('a background read waits its own random time (10 min to 6 h), not '
        'the delivery', () async {
      nameReadAtForTest = null;
      final r = Random(7);
      for (var i = 0; i < 2000; i++) {
        final d = nameReadAt(1000, r) - 1000;
        expect(d, greaterThanOrEqualTo(kNameReadFrom.inMilliseconds));
        expect(d, lessThan(kNameReadTo.inMilliseconds));
      }
      nameReadAtForTest = (now) =>
          now + const Duration(hours: 1).inMilliseconds;
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_f, _keys[_f]!));
      await w.nameFrom(_f, 'wren_k', _now);
      await w.reads();
      expect(w.io.handleAsks, isEmpty);
      expect(await w.live.nextNameRead(), greaterThan(_now + 3500000));
      // its time comes: read
      await w.live.setNameReadAt(_f, _now - 1000);
      await w.app.nameSweep();
      await w.reads();
      expect(w.io.handleAsks, ['wren_k']);
    }, skip: skip);

    test('reads whose time passed while the app was off get a new one: no '
        'burst at a start', () async {
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_f, _keys[_f]!));
      w.io.handleAnswers['other_k'] = _answer('other_k', _v1(_na, _keys[_na]!));
      nameReadAtForTest = (now) => now + 60000;
      await w.nameFrom(_f, 'wren_k', _now);
      await w.nameFrom(_na, 'other_k', _now);
      // both were due an hour ago, the app was not running
      for (final id in [_f, _na]) {
        await w.live.setNameReadAt(id, _now - 3600000);
      }
      nameReadAtForTest = (now) => now + 2 * 3600000;
      await w.app.nameSweep();
      await w.reads();
      expect(w.io.handleAsks, isEmpty);
      expect(await w.live.nextNameRead(), greaterThan(_now + 7000000));
    }, skip: skip);

    test('a name a screen asks for reads after the short wait, then the ask '
        'is spent; one that lands later waits for the next opening', () async {
      final w = await _World.make();
      w.io.handleAnswers['nikos_k'] = _answer('nikos_k', _v1(_m, _keys[_m]!));
      w.io.handleAnswers['nikos_n'] = _answer('nikos_n', _v1(_m, _keys[_m]!));
      final waits = <String>[];
      requestReadWaitForTest = () {
        waits.add('short');
        return Duration.zero;
      };
      await w.nameFrom(_m, 'nikos_k', _now, group: 'g1');
      await w.app.askNamesOf('g1', [_m], opening: Object());
      await w.reads();
      expect(w.io.handleAsks, ['nikos_k']);
      expect(waits, ['short']);
      // a new name after the screen opened: not read on its delivery
      await w.nameFrom(_m, 'nikos_n', _now + 1, group: 'g1');
      await w.reads();
      expect(w.io.handleAsks, hasLength(1));
    }, skip: skip);

    test('a screen asks once per opening: a reload after a new name reads '
        'nothing, the next opening does', () async {
      const x = 'other-member-here';
      final xk = _newX();
      final w = await _World.make();
      w.live.person(x, onion: 'o-$x', xpub: xk, accepted: 0, backPaired: 0);
      w.live.people[x]!['caps'] = kCapNames;
      w.io.sessionKeys[x] = xk;
      w.live.members['g1']!.add(x);
      w.io.handleAnswers['nikos_k'] = _answer('nikos_k', _v1(_m, _keys[_m]!));
      w.io.handleAnswers['xeni_k'] = _answer('xeni_k', _v1(x, xk));
      await w.nameFrom(_m, 'nikos_k', _now, group: 'g1');
      final opening = Object();
      await w.app.askNamesOf('g1', [_m, x], opening: opening);
      await w.reads();
      expect(w.io.handleAsks, ['nikos_k']);
      // a new name lands, then the screen reloads (a message, a reaction)
      await w.nameFrom(x, 'xeni_k', _now, group: 'g1');
      await w.app.askNamesOf('g1', [_m, x], opening: opening);
      await w.reads();
      expect(w.io.handleAsks, ['nikos_k']);
      // the screen opened again: now it is read
      await w.app.askNamesOf('g1', [_m, x], opening: Object());
      await w.reads();
      expect(w.io.handleAsks, ['nikos_k', 'xeni_k']);
    }, skip: skip);

    test(
      'a read spent this run does not wake the timer again and again',
      () async {
        final w = await _World.make();
        w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_f, _keys[_f]!));
        await w.nameFrom(_f, 'wren_k', _now);
        await w.reads();
        expect(w.io.handleAsks, ['wren_k']);
        // a new name from them, due at once, but their read this run is spent
        await w.nameFrom(_f, 'wren_n', _now + 1);
        await w.reads();
        bool asks(String c) => c == 'namesToCheck';
        final before = w.live.calls.where(asks).length;
        await Future<void>.delayed(const Duration(milliseconds: 3500));
        expect(w.live.calls.where(asks).length - before, lessThanOrEqualTo(1));
        expect(w.io.handleAsks, ['wren_k']);
      },
      skip: skip,
    );

    test('a background read goes at its time without a sweep', () async {
      nameReadAtForTest = (now) => now + 1500;
      final w = await _World.make();
      w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_f, _keys[_f]!));
      await w.nameFrom(_f, 'wren_k', _now);
      await w.reads();
      expect(w.io.handleAsks, isEmpty);
      await Future<void>.delayed(const Duration(milliseconds: 3500));
      await w.reads();
      expect(w.io.handleAsks, ['wren_k']);
    }, skip: skip);

    test(
      'a decoy, a room or a group not on the everyday side asks nothing',
      () async {
        final w = await _World.make();
        w.io.handleAnswers['nikos_k'] = _answer('nikos_k', _v1(_m, _keys[_m]!));
        await w.nameFrom(_m, 'nikos_k', _now, group: 'g1');
        // a hidden group's id is not in the everyday rows
        await w.app.askNamesOf('hidden-group', [_m], opening: Object());
        await w.reads();
        expect(w.io.handleAsks, isEmpty);
        w.live.group('g4', ['me', _m]);
        w.live.groupRows['g4']!['room_pub'] = 'p';
        await w.app.askNamesOf('g4', [_m], opening: Object());
        await w.reads();
        expect(w.io.handleAsks, isEmpty);
        useDatabasesForTest(w.live, Session(w.decoy));
        await w.app.askNamesOf('g1', [_m], opening: Object());
        // and back on the everyday side the decoy's ask is gone
        useDatabasesForTest(w.live, Session(w.live));
        await w.app.nameSweep();
        await w.reads();
        expect(w.io.handleAsks, isEmpty);
      },
      skip: skip,
    );

    test(
      'an older or the same version changes nothing, nor one far ahead',
      () async {
        final w = await _World.make();
        final v = _now;
        await w.nameFrom(_f, '', v);
        w.live.people[_f]!['handle'] = 'wren_k';
        await w.nameFrom(_f, '', v);
        await w.nameFrom(_f, '', v - 1);
        await w.nameFrom(_f, '', v + 2 * kNameAheadMost.inMilliseconds);
        expect(w.live.people[_f]!['handle'], 'wren_k');
      },
      skip: skip,
    );

    test('a decoy takes none', () async {
      final w = await _World.make();
      useDatabasesForTest(w.live, Session(w.decoy));
      await w.nameFrom(_f, 'wren_k', _now);
      await w.reads();
      expect(w.decoy.calls.where((c) => c.startsWith('takeName')), isEmpty);
      expect(w.live.calls.where((c) => c.startsWith('takeName')), isEmpty);
      expect(w.io.handleAsks, isEmpty);
    }, skip: skip);

    test(
      'a key that moves, or a block, while it is read writes nothing',
      () async {
        for (final move in [true, false]) {
          final w = await _World.make();
          w.io.handleAnswers['wren_k'] = _answer('wren_k', _v1(_f, _keys[_f]!));
          final hold = w.io.handleHold = Completer<void>();
          await w.nameFrom(_f, 'wren_k', _now);
          await Future<void>.delayed(const Duration(milliseconds: 30));
          expect(w.io.handleAsks, ['wren_k'], reason: '$move');
          move
              ? w.live.people[_f]!['xpub'] = _newX()
              : w.live.people[_f]!['blocked'] = 1;
          hold.complete();
          await w.reads();
          expect(w.live.people[_f]!['handle'], isNull, reason: '$move');
        }
      },
      skip: skip,
    );

    test('private reads each take a tor circuit of their own, fast the '
        'onion when there is one, else straight', () {
      expect(hintLaneFor(private: true, onion: ''), HintLane.fresh);
      expect(hintLaneFor(private: true, onion: 'abc'), HintLane.fresh);
      expect(hintLaneFor(private: false, onion: 'abc'), HintLane.onion);
      expect(hintLaneFor(private: false, onion: ''), HintLane.direct);
    });

    test('on private the read goes on a circuit of its own, '
        'on fast straight while the registry has no onion', () async {
      await _World.make();
      registryOnionForTest = '';
      _engine.calls.clear();
      await requestRegistryRead('wren_k', private: true);
      await requestRegistryRead('wren_k', private: false);
      const url = 'https://relay.kryfo.app/.well-known/kryfo.json?name=wren_k';
      expect(_engine.calls, [('freshTorGetJson', url), ('torGetJson', url)]);
      // with the registry's onion, fast reads there on a circuit of its own
      _engine.calls.clear();
      registryOnionForTest = '${'a' * 56}.onion';
      addTearDown(() => registryOnionForTest = null);
      await requestRegistryRead('wren_k', private: false);
      expect(_engine.calls, [
        (
          'freshTorGetJson',
          'http://${'a' * 56}.onion/.well-known/kryfo.json?name=wren_k',
        ),
      ]);
    }, skip: skip);

    test('reads go one at a time, each after its own wait', () async {
      final pace = RegistryPace();
      final order = <String>[];
      final a = pace
          .turn(const Duration(milliseconds: 120))
          .then((_) => order.add('a'));
      final b = pace
          .turn(const Duration(milliseconds: 10))
          .then((_) => order.add('b'));
      final t0 = _now;
      await Future.wait([a, b]);
      expect(order, ['a', 'b']);
      expect(_now - t0, greaterThanOrEqualTo(125));
    });
  });

  group('going out', () {
    Future<_World> named(String h) async {
      final w = await _World.make();
      await w.app.setMyHandle(h);
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      return w;
    }

    test('once to a contact who added me back and to a member of my group, '
        'to no one else', () async {
      final w = await named('marios_k');
      final sends = w.nameSends;
      bool to(String who, String id) =>
          who.contains('o-$id') || who.contains(_keys[id]!);
      expect(sends, hasLength(2));
      final direct = sends.where((s) => s.$3 == null).toList();
      final viaGroup = sends.where((s) => s.$3 == 'g1').toList();
      expect(direct, hasLength(1));
      expect(to(direct.single.$1, _f), isTrue);
      expect(viaGroup, hasLength(1));
      expect(to(viaGroup.single.$1, _m), isTrue);
      for (final (_, f, _) in sends) {
        expect(f.handle, 'marios_k');
      }
      // nothing to the request, the one not added back, the blocked, the
      // old version
      for (final id in [_s, _na, _b, _o]) {
        expect(sends.where((s) => to(s.$1, id)), isEmpty, reason: id);
      }
      // and not again
      final n = w.io.sent.length;
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      expect(w.io.sent.length, n);
    }, skip: skip);

    test('a new name goes again under a newer version, a release only to '
        'those who held one', () async {
      final w = await named('marios_k');
      final first = w.nameSends.first.$2.ver;
      w.io.sent.clear();
      await w.app.setMyHandle('marios_n');
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      final now = w.nameSends.where((s) => s.$2.handle == 'marios_n');
      expect(_who(now), {_f, _m});
      expect(now.every((s) => s.$2.ver > first), isTrue);
      // someone new after: they never held one, so no release goes to them
      final laterKey = _newX();
      w.live.person(
        'later-friend-here',
        onion: 'o-later-friend-here',
        xpub: laterKey,
      );
      w.live.people['later-friend-here']!['caps'] = kCapNames;
      w.io.sent.clear();
      await w.app.setMyHandle(null);
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      expect(_who(w.nameSends.where((s) => s.$2.gone)), {_f, _m});
      expect(
        w.nameSends.where(
          (s) => s.$1.contains('later-friend-here') || s.$1.contains(laterKey),
        ),
        isEmpty,
      );
    }, skip: skip);

    test('a room, an ended group or another identity get nothing', () async {
      final w = await _World.make();
      w.live.members['g1']!.remove(_m);
      w.live.group('g4', ['me', _m]);
      w.live.groupRows['g4']!['room_pub'] = 'p';
      w.live.group('g5', ['me', _m]);
      w.live.groupRows['g5']!['ended_at'] = 1;
      w.live.people[_f]!['ident'] = 3;
      await w.app.setMyHandle('marios_k');
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      expect(w.nameSends, isEmpty);
    }, skip: skip);

    test('nothing goes from a decoy, before the handle is read, or while '
        'the handle points at another phone', () async {
      final w = await _World.make();
      w.app.namesLoadedForTest = false;
      await w.app.setMyHandle('marios_k');
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      expect(w.nameSends, isEmpty);
      w.app.namesLoadedForTest = true;
      useDatabasesForTest(w.live, Session(w.decoy));
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      expect(w.nameSends, isEmpty);
    }, skip: skip);

    test('a send that fails goes again later, not at once', () async {
      final w = await _World.make();
      w.io.down = true;
      await w.app.setMyHandle('marios_k');
      await w.app.nameSweep();
      await w.allDue();
      await w.app.nameSendDue();
      final due = await w.live.nextNameDue();
      expect(due, isNotNull);
      expect(due!, greaterThan(_now + 60000));
    }, skip: skip);

    test('sends missed while the app was off are spread again, not sent '
        'together', () async {
      final w = await _World.make();
      await w.app.setMyHandle('marios_k');
      await w.app.nameSweep();
      await w.live.nameMem?.execute('UPDATE name_peers SET next_at = ?', [
        _now - 3600000,
      ]);
      await w.app.nameSendDue();
      expect(w.nameSends, isEmpty);
      final due = await w.live.nextNameDue();
      expect(due, isNotNull);
      expect(due!, greaterThan(_now + 30000));
    }, skip: skip);

    // owed first, then the world changes before it goes: nothing goes
    for (final (what, change) in <(String, void Function(_World))>[
      ('a block', (w) => w.live.people[_f]!['blocked'] = 1),
      ('another identity', (w) => w.live.people[_f]!['ident'] = 3),
      ('an answer taken back', (w) => w.live.people[_f]!['back_paired'] = 0),
    ]) {
      test('owed, then $what: the send-time check stops it', () async {
        final w = await _World.make();
        w.live.members['g1']!.remove(_f);
        await w.app.setMyHandle('marios_k');
        await w.app.nameSweep();
        change(w);
        await w.allDue();
        await w.app.nameSendDue();
        expect(_who(w.nameSends), isNot(contains(_f)), reason: what);
      }, skip: skip);
    }

    for (final (what, change) in <(String, void Function(_World))>[
      ('the member left', (w) => w.live.members['g1']!.remove(_m)),
      ('the group ended', (w) => w.live.groupRows['g1']!['ended_at'] = 1),
      ('the group is a room', (w) => w.live.groupRows['g1']!['room_pub'] = 'p'),
      (
        'the group went (hidden)',
        (w) {
          w.live.groupRows.remove('g1');
          w.live.members.remove('g1');
        },
      ),
    ]) {
      test('owed through a group, then $what: nothing goes', () async {
        final w = await _World.make();
        await w.app.setMyHandle('marios_k');
        await w.app.nameSweep();
        change(w);
        await w.allDue();
        await w.app.nameSendDue();
        expect(_who(w.nameSends), isNot(contains(_m)), reason: what);
      }, skip: skip);
    }

    test(
      'owed through a group, then blocked in hidden chats: nothing goes',
      () async {
        final w = await _World.make();
        await w.app.setMyHandle('marios_k');
        await w.app.nameSweep();
        final v = ArrivalRows(HaloContainer.vault);
        v.person(_m, onion: 'o-$_m', xpub: _keys[_m]!);
        v.people[_m]!['blocked'] = 1;
        useDatabasesForTest(w.live, await Session.withVault(w.live, v));
        await w.allDue();
        await w.app.nameSendDue();
        expect(_who(w.nameSends), isNot(contains(_m)));
      },
      skip: skip,
    );

    test('owed, then a decoy opens: nothing goes', () async {
      final w = await _World.make();
      await w.app.setMyHandle('marios_k');
      await w.app.nameSweep();
      useDatabasesForTest(w.live, Session(w.decoy));
      await w.allDue();
      await w.app.nameSendDue();
      expect(w.nameSends, isEmpty);
    }, skip: skip);

    test('a group gone from the everyday side leaves no id behind', () async {
      final w = await named('marios_k');
      // the member is still held by another chat of mine
      w.live.person(_m, onion: 'o-$_m', xpub: _keys[_m]!, accepted: 0);
      w.live.groupRows.remove('g1');
      w.live.members.remove('g1');
      await w.app.nameSweep();
      final r = await w.live.nameMem!.rawQuery(
        'SELECT via FROM name_peers WHERE via IS NOT NULL',
      );
      expect(r, isEmpty);
    }, skip: skip);
  });
}
