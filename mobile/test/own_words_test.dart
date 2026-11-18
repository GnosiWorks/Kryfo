// SPDX-License-Identifier: GPL-3.0-or-later
// this phone's own words and ed key only ever go out from here. a first
// contact, a hello or a card that gives them is never filed under them,
// and nothing that names them as its sender is taken: no group control, no
// roster, no text. a group's admin word waits for an accept like any other
// stranger's frame. the decoy's words are a name held elsewhere: whoever
// gives them goes on an id of their own. the databases and the engine are
// stand-ins, signal is real
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/main.dart'
    show
        AppIo,
        AppState,
        HaloEngine,
        QuietIdentity,
        makePreKeyBundleB64,
        processPeerBundle,
        unboundIdOf,
        useDatabasesForTest,
        useEngineForTest,
        AppStateGroupHellos,
        AppStateInvites,
        AppStatePairing,
        AppStateReceive,
        AppStateSession;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'signal_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';
import 'mem_db.dart';

const _me = 'my-own-words';
const _bob = 'bob-runs-this';
const _alice = 'alice-bob-carol';
const _decoy = 'decoy-words-here';

String _hex(List<int> b) =>
    [for (final x in b) x.toRadixString(16).padLeft(2, '0')].join();
final _rnd = Random.secure();
String _rndHex(int n) => _hex([for (var i = 0; i < n; i++) _rnd.nextInt(256)]);

// my own ed key, as the engine gives it
final _myEd = _rndHex(32);

typedef _Phone = ({SignalSession ss, String xPub});

Future<_Phone> _phone() async {
  final pair = testKeyPair();
  final xPub = pair.publicKey.serialize().sublist(1);
  final ss = SignalSession();
  await ss.bootstrap(
    database: MemDb(),
    xPubBytes: xPub,
    xPrivBytes: pair.privateKey.serialize(),
  );
  return (ss: ss, xPub: _hex(xPub));
}

List<int> _keyOf(_Phone p) => p.ss.identity.public;

// ed keys that give someone's words: a search over 33 bits stands in here
final _ground = <String, String>{};

class _Engine implements HaloEngine {
  _Engine(this.x);
  final String x;
  @override
  String idFromEdPub(String hexPub) => _ground[hexPub] ?? 'zz-zz-zz';
  @override
  String myXPubkey() => x;
  @override
  String myEdPubkey() => _myEd;
  @override
  void nostrSubscribeBg(int ident, String peerXPubHex, {bool fresh = false}) {}
  @override
  void nostrUnsubscribeBg(int ident, String peerXPubHex) {}
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('engine: ${i.memberName}');
}

// an opener as it was opened before this check, handed to the filing step
({String haloId, String plain, UnwrappedMessage env})? _opened;

class _Io extends AppIo {
  const _Io();
  @override
  Future<({String haloId, String plain, UnwrappedMessage env})?>
  openFirstContact(String cipher) async =>
      _opened ?? await super.openFirstContact(cipher);
  @override
  void listen(int ident, String xPub, {bool fresh = false}) {}
  @override
  void listenHidden(int ident, String xPub, {bool fresh = false}) {}
  @override
  void unlisten(int ident, String xPub) {}
  @override
  Future<String> relaySend(int ident, String xPub, String cipher) async => 'ok';
  @override
  Future<String> onionSend(
    String onion,
    String cipher, {
    bool rest = false,
  }) async => 'ok';
  @override
  Future<String> firstContactSend(
    int ident,
    String x,
    String fc,
    String c,
  ) async => 'ok';
  @override
  Future<void> notify({
    required String title,
    required String body,
    String? payload,
    Object? on,
    String? msgUid,
    int? burnAt,
    bool silent = false,
    bool request = false,
  }) async {}
  @override
  Future<void> unnotify(String payload) async {}
  @override
  String edPub() => _myEd;
  @override
  String xPub() => 'x-me';
}

// what someone holding [ss] reads of a cipher I sealed for them
Future<String?> _reads(SignalSession ss, String cipher) async {
  try {
    final w = base64Decode(cipher);
    final body = Uint8List.fromList(w.sublist(1));
    final plain = await ss.open(_me, w[0], body);
    return utf8.decode(plain);
  } catch (_) {
    return null;
  }
}

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 20));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;
  late ArrivalRows live;
  late AppState app;
  const said = 'it is me, really';
  // a first message owes its proof of work over its text
  final pow = <String, int>{};

  setUpAll(() async {
    docs = Directory.systemTemp.createTempSync('own_words');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    final me = testKeyPair();
    useEngineForTest(_Engine(_hex(me.publicKey.serialize().sublist(1))));
    await signalSession.bootstrap(
      database: MemDb(),
      xPubBytes: me.publicKey.serialize().sublist(1),
      xPrivBytes: me.privateKey.serialize(),
    );
    pow[said] = grindPow(said, powBits);
    _ground[_myEd] = _me;
  });

  tearDownAll(() => docs.deleteSync(recursive: true));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    live = ArrivalRows(HaloContainer.everyday);
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    app = AppState(io: const _Io(), router: router)..myId = _me;
    useDatabasesForTest(live, Session(live));
    // the signal store is one for all tests: nobody is bound from before
    for (final id in [_me, _bob, _alice, _decoy]) {
      await signalSession.sessionStore.delete(id);
      await signalSession.identityStore.removePeerIdentity(id);
    }
  });

  SenderInfo as(_Phone p, String words, String ed) => SenderInfo(
    haloId: words,
    edPub: ed,
    onion: 'o-${p.xPub.substring(0, 8)}',
    xPub: p.xPub,
  );

  // [p]'s first contact under [words] with [ed], by [lane]
  Future<void> openerAs(
    _Phone p,
    String words,
    String ed,
    String uid, {
    String lane = 'relay',
  }) async {
    await processPeerBundle(_me, await makePreKeyBundleB64(), into: p.ss);
    final c = await p.ss.encryptTo(
      _me,
      await wrapMessage(
        said,
        msgUid: uid,
        powNonce: pow[said],
        powBitsUsed: powBits,
        sender: as(p, words, ed),
      ),
    );
    if (lane == 'onion') {
      await app.receiveOnion([c]);
    } else {
      await app.receiveRelay([(peer: 'firstcontact', cipher: c)]);
    }
    await _settle();
  }

  // a frame from [p] on a session both sides hold
  Future<void> whisper(
    _Phone p,
    String words,
    String ed,
    String uid, {
    String text = '',
    String? groupId,
    GroupControl? gc,
    List<String>? roster,
    List<Map<String, String>>? rosterParticipants,
  }) async {
    final c = await p.ss.encryptTo(
      _me,
      await wrapMessage(
        text,
        msgUid: uid,
        groupId: groupId,
        groupControl: gc,
        roster: roster,
        rosterParticipants: rosterParticipants,
        sender: as(p, words, ed),
      ),
    );
    await app.receiveRelay([(peer: p.xPub, cipher: c)]);
    await _settle();
  }

  Future<String> sessionHex(String id) async =>
      _hex(await signalSession.sessionIdentity(id) ?? const []);

  List<String> textsOf(String id) => [
    for (final m in live.msgs)
      if (m['peer_id'] == id) m['plaintext'] as String,
  ];

  Future<UnwrappedMessage> ctl(
    String from,
    String groupId,
    GroupControl gc,
  ) async => unwrapMessage(
    await wrapMessage(
      '',
      msgUid: 'c${_rnd.nextInt(1 << 30)}',
      groupId: groupId,
      groupControl: gc,
      sender: SenderInfo(
        haloId: from,
        edPub: 'ed-$from',
        onion: 'o-$from',
        xPub: 'x-$from',
      ),
    ),
  );

  group('my own words from someone else', () {
    for (final lane in ['relay', 'onion']) {
      test('a first contact giving them is refused ($lane)', () async {
        final other = await _phone();
        final ground = _rndHex(32);
        _ground[ground] = _me;
        await openerAs(other, _me, ground, 'o1', lane: lane);
        expect(live.people[_me], isNull);
        expect(await sessionHex(_me), isEmpty);
        expect(textsOf(_me), isEmpty);
        expect(live.people.keys, isNot(contains(unboundIdOf(_keyOf(other)))));
      });
    }

    test('a first contact with my own ed key, copied, is refused', () async {
      final other = await _phone();
      await openerAs(other, _me, _myEd, 'o2');
      expect(live.people[_me], isNull);
      expect(await sessionHex(_me), isEmpty);
    });

    test(
      'a first contact giving them runs no control in a group I run',
      () async {
        live.group('g-mine', [_me, _alice], admin: _me);
        final other = await _phone();
        final ground = _rndHex(32);
        _ground[ground] = _me;
        await openerAs(other, _me, ground, 'o3');
        await whisper(
          other,
          _me,
          ground,
          'o4',
          groupId: 'g-mine',
          gc: const GroupControl(type: 'rename', name: 'theirs now'),
        );
        expect(live.groupRows['g-mine']?['name'], 'g-mine');
      },
    );

    test('one opened before is not filed either', () async {
      final other = await _phone();
      final plain = await wrapMessage(
        said,
        msgUid: 'o5',
        powNonce: pow[said],
        powBitsUsed: powBits,
        sender: as(other, _me, _myEd),
      );
      _opened = (haloId: _me, plain: plain, env: unwrapMessage(plain));
      try {
        expect(await app.backPairFromCipher('c-o5'), isNull);
      } finally {
        _opened = null;
      }
      expect(live.people[_me], isNull);
      expect(textsOf(_me), isEmpty);
    });

    test('a hello giving them is not filed', () async {
      final other = await _phone();
      final id = await app.helloIdOfForTest(_keyOf(other), {
        'id': _me,
        'xpub': other.xPub,
      });
      expect(id, isNull);
    });
  });

  // a session under my own words, as a phone hit before this holds one:
  // nothing that comes on it is taken
  group('a sender filed under my own words', () {
    late _Phone other;
    late String ground;

    setUp(() async {
      live.group('g-mine', [_me, _alice], admin: _me);
      other = await _phone();
      ground = _rndHex(32);
      _ground[ground] = _me;
      live.person(_me, onion: 'o-x', xpub: other.xPub, accepted: 0);
      await processPeerBundle(_me, await makePreKeyBundleB64(other.ss));
      final out = await signalSession.encryptTo(_me, 'hello');
      expect(await _reads(other.ss, out), 'hello');
    });

    test('its group controls change nothing', () async {
      await whisper(
        other,
        _me,
        ground,
        's1',
        groupId: 'g-mine',
        gc: const GroupControl(type: 'rename', name: 'theirs now'),
      );
      await whisper(
        other,
        _me,
        ground,
        's2',
        groupId: 'g-mine',
        gc: GroupControl(
          type: 'add',
          members: ['evil-evil-evil'],
          participants: [
            {'h': 'evil-evil-evil', 'o': 'o-evil', 'x': other.xPub},
          ],
        ),
      );
      await whisper(
        other,
        _me,
        ground,
        's3',
        groupId: 'g-mine',
        gc: const GroupControl(type: 'leave'),
      );
      expect(live.groupRows['g-mine']?['name'], 'g-mine');
      expect(live.members['g-mine'], [_me, _alice]);
    });

    test('its roster and its texts are not taken', () async {
      await whisper(
        other,
        _me,
        ground,
        's4',
        text: 'in the group',
        groupId: 'g-mine',
        roster: [_me, 'evil-evil-evil'],
        rosterParticipants: [
          {'h': 'evil-evil-evil', 'o': 'o-evil', 'x': other.xPub},
        ],
      );
      await whisper(other, _me, ground, 's5', text: 'just us');
      expect(live.members['g-mine'], [_me, _alice]);
      expect(live.msg('s4'), isNull);
      expect(live.msg('s5'), isNull);
    });
  });

  group('group controls', () {
    test('never come from my own id', () async {
      live.group('g-mine', [_me, _alice], admin: _me);
      live.group('g-bob', [_me, _bob], admin: _bob);
      await app.groupControlForTest(
        _me,
        await ctl(_me, 'g-mine', const GroupControl(type: 'rename', name: 'x')),
        live,
      );
      await app.groupControlForTest(
        _me,
        await ctl(
          _me,
          'g-mine',
          const GroupControl(type: 'add', members: ['evil-evil-evil']),
        ),
        live,
      );
      await app.groupControlForTest(
        _me,
        await ctl(_me, 'g-mine', const GroupControl(type: 'leave')),
        live,
      );
      await app.groupControlForTest(
        _me,
        await ctl(_me, 'g-bob', const GroupControl(type: 'leave')),
        live,
      );
      expect(live.groupRows['g-mine']?['name'], 'g-mine');
      expect(live.members['g-mine'], [_me, _alice]);
      expect(live.members['g-bob'], [_me, _bob]);
      await app.groupControlForTest(
        _me,
        await ctl(_me, 'g-mine', const GroupControl(type: 'end')),
        live,
      );
      expect(live.groupRows['g-mine']?['ended_at'], isNull);
      await app.groupControlForTest(
        _me,
        await ctl(
          _me,
          'g-mine',
          const GroupControl(type: 'remove', members: [_me]),
        ),
        live,
      );
      expect(live.groupRows['g-mine'], isNotNull);
    });

    // the admin's [type] word in their group, as [bob] stands here
    Future<String?> renamed({bool opener = false}) async {
      await app.groupControlForTest(
        _bob,
        await ctl(
          _bob,
          'g-bob',
          const GroupControl(type: 'rename', name: 'new'),
        ),
        live,
        opener: opener,
      );
      return live.groupRows['g-bob']?['name'] as String?;
    }

    test('an admin waiting in requests changes nothing', () async {
      live.group('g-bob', [_me, _bob], admin: _bob);
      live.person(_bob, accepted: 0);
      live.held.add(_bob);
      expect(await renamed(), 'g-bob');
    });

    test(
      'an admin\'s word on a first contact\'s opener changes nothing',
      () async {
        live.group('g-bob', [_me, _bob], admin: _bob);
        live.person(_bob, accepted: 0);
        expect(await renamed(opener: true), 'g-bob');
      },
    );

    test('an admin accepted, introduced, met in the group or with the chat '
        'deleted is heard', () async {
      for (final (i, set) in <void Function()>[
        () => live.person(_bob),
        () {
          live.person(_bob, accepted: 0);
          live.held.add(_bob);
          live.vouches[_bob] = {_alice};
        },
        () => live.person(_bob, accepted: 0),
        () => live.person(_bob, accepted: 0, archived: 1),
      ].indexed) {
        live.group('g-bob', [_me, _bob], admin: _bob);
        live.held.clear();
        live.vouches.clear();
        set();
        expect(await renamed(), 'new', reason: 'case $i');
      }
      // accepted, on an opener too
      live.group('g-bob', [_me, _bob], admin: _bob);
      live.person(_bob);
      expect(await renamed(opener: true), 'new');
    });

    test('a member met in the group leaves as ever', () async {
      live.group('g-mine', [_me, _alice], admin: _me);
      live.person(_alice, accepted: 0);
      await app.groupControlForTest(
        _alice,
        await ctl(_alice, 'g-mine', const GroupControl(type: 'leave')),
        live,
      );
      expect(live.members['g-mine'], [_me]);
    });
  });

  group('the decoy\'s words', () {
    setUp(() {
      app.decoyOpenForTest(
        ArrivalRows(HaloContainer.decoy),
        QuietIdentity(
          id: _decoy,
          edPub: _rndHex(32),
          xPub: _rndHex(32),
          onion: 'o-decoy',
          invite: 'invite-decoy',
        ),
      );
    });

    test('a first contact giving them goes on an id of its own', () async {
      final other = await _phone();
      final ground = _rndHex(32);
      _ground[ground] = _decoy;
      await openerAs(other, _decoy, ground, 'd1');
      final own = unboundIdOf(_keyOf(other));
      expect(live.people[_decoy], isNull);
      expect(live.people[own], containsPair('accepted', 0));
      expect(textsOf(own), [said]);
    });

    test('a hello giving them goes on an id of its own', () async {
      final other = await _phone();
      final id = await app.helloIdOfForTest(_keyOf(other), {
        'id': _decoy,
        'xpub': other.xPub,
      });
      expect(id, unboundIdOf(_keyOf(other)));
    });

    test('a group list giving them seats an id of its own', () async {
      live.group('g-bob', [_me, _bob], admin: _bob);
      live.person(_bob);
      final other = await _phone();
      await app.groupControlForTest(
        _bob,
        await ctl(
          _bob,
          'g-bob',
          GroupControl(
            type: 'add',
            members: [_decoy],
            participants: [
              {'h': _decoy, 'o': 'o-d', 'x': other.xPub},
            ],
          ),
        ),
        live,
      );
      final own = unboundIdOf(_keyOf(other));
      expect(live.members['g-bob'], [_me, _bob, own]);
      expect(live.people[_decoy], isNull);
    });
  });
}
