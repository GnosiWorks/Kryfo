// SPDX-License-Identifier: GPL-3.0-or-later
// the receiver's gate holds a stranger to two however their app is made:
// a sender that skips its own lock and sends five shows two. rows gone from
// here, deleted, unsent or burned, give no slot back; an accept lets the
// next one in
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloEngine,
        useDatabasesForTest,
        useEngineForTest,
        AppStateReceive;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';

const _s = 'stranger-five-times';

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _World {
  _World(HaloContainer c) : live = ArrivalRows(c);
  final ArrivalRows live;
  final io = ArrivalIo();
  late AppState app;
  var _n = 0;

  static Future<_World> make([HaloContainer c = HaloContainer.everyday]) async {
    final w = _World(c);
    w.live.person(_s, onion: 'o-$_s', xpub: 'x-$_s', accepted: 0);
    w.io.sessions = [_s];
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useEngineForTest(_Engine());
    w.app = AppState(io: w.io, router: router)..myId = 'me';
    useDatabasesForTest(w.live, Session(w.live));
    return w;
  }

  Future<String> _cipher(String uid) async {
    final c = 'c${_n++}';
    io.opens[c] = (
      _s,
      await wrapMessage('words $uid', msgUid: uid, sender: asSender(_s)),
    );
    return c;
  }

  Future<void> text(String uid) async {
    await app.receiveOnion([await _cipher(uid)]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  Future<void> batch(List<String> uids) async {
    await app.receiveOnion([for (final u in uids) await _cipher(u)]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  // a row gone from here, however it went
  void gone(String uid) => live.msgs.removeWhere((m) => m['msg_uid'] == uid);

  List<String> shown() => [
    for (final m in live.msgs)
      if (m['peer_id'] == _s) m['msg_uid'] as String,
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;

  setUp(() {
    docs = Directory.systemTemp.createTempSync('request_count_gate');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  tearDown(() => docs.deleteSync(recursive: true));

  test('a sender past its own lock sends five: two show', () async {
    final w = await _World.make();
    for (final u in ['t1', 't2', 't3', 't4', 't5']) {
      await w.text(u);
    }
    expect(w.shown(), ['t1', 't2']);
    expect(w.live.heldCiphers[_s], hasLength(3));
  });

  test('five in one go: two show', () async {
    final w = await _World.make();
    await w.batch(['t1', 't2', 't3', 't4', 't5']);
    expect(w.shown(), ['t1', 't2']);
    expect(w.live.heldCiphers[_s], hasLength(3));
  });

  test('both deleted or unsent here, two more: none shows', () async {
    final w = await _World.make();
    await w.text('t1');
    await w.text('t2');
    w.gone('t1');
    w.gone('t2');
    await w.text('t3');
    await w.text('t4');
    expect(w.shown(), isEmpty);
    expect(w.live.heldCiphers[_s], hasLength(2));
  });

  test('one burned or deleted here: the third stays held, sent again '
      'too', () async {
    final w = await _World.make();
    await w.text('t1');
    await w.text('t2');
    w.gone('t1');
    await w.text('t3');
    await w.text('t3');
    expect(w.shown(), ['t2']);
    expect(w.live.msg('t3'), isNull);
  });

  test('the decoy holds them the same way, on its own count', () async {
    final w = await _World.make(HaloContainer.decoy);
    await w.batch(['t1', 't2']);
    w.gone('t1');
    w.gone('t2');
    await w.text('t3');
    expect(w.shown(), isEmpty);
  });

  test('once accepted the next comes in', () async {
    final w = await _World.make();
    await w.batch(['t1', 't2', 't3']);
    w.gone('t1');
    w.live.people[_s]!['accepted'] = 1;
    w.live.people[_s]!['req_recv'] = 0;
    await w.text('t4');
    expect(w.shown(), containsAll(['t2', 't4']));
  });
}
