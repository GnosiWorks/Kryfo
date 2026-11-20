// SPDX-License-Identifier: GPL-3.0-or-later
// the phone's onion key lives sealed under the keystore, never as a file:
// an older version's plain key is sealed once and shredded, a restore's
// plain key wins over the sealed one, a key the engine makes is sealed
// before the start returns, a store that does not answer starts nothing,
// and a backup still carries the key
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/onion_seal.dart';

class _Hold implements OnionHold {
  String held = '';
  final given = <String>[];
  @override
  bool put(String hex) {
    if (hex.isNotEmpty && hex.length != 128) return false;
    given.add(hex);
    if (hex.isNotEmpty) held = hex;
    return true;
  }

  @override
  String take() => held;
}

class _Store implements OnionStore {
  String? v;
  bool broken = false;
  bool readOnly = false;
  @override
  Future<String?> read() async {
    if (broken) throw StateError('stuck');
    return v;
  }

  @override
  Future<void> write(String hex) async {
    if (broken || readOnly) throw StateError('no');
    v = hex;
  }

  @override
  Future<void> delete() async => v = null;
}

String _key(int b) =>
    List.filled(64, b.toRadixString(16).padLeft(2, '0')).join();

void main() {
  late Directory docs;
  late _Store store;
  late _Hold hold;
  final runs = <String>[];

  Future<String> run(String dir) async {
    runs.add(dir);
    // the engine makes one when none was handed in
    if (hold.held.isEmpty) hold.held = _key(9);
    return 'abc.onion';
  }

  File plain() => File('${docs.path}/onion.key');

  setUp(() {
    docs = Directory.systemTemp.createTempSync('onion_seal');
    store = _Store();
    hold = _Hold();
    onionStore = store;
    runs.clear();
  });

  tearDown(() => docs.deleteSync(recursive: true));

  test(
    'an older version\'s plain key is sealed, shredded and handed in',
    () async {
      plain().writeAsBytesSync(List.filled(64, 7));
      expect(await startWithSealedOnion(docs.path, hold, run), 'abc.onion');
      expect(store.v, _key(7));
      expect(plain().existsSync(), isFalse);
      expect(hold.given, [_key(7)]);
      // the next start reads the sealed one, nothing on the disk
      await startWithSealedOnion(docs.path, hold, run);
      expect(hold.given, [_key(7), _key(7)]);
      expect(plain().existsSync(), isFalse);
    },
  );

  test('a key the engine makes is sealed before the start returns', () async {
    await startWithSealedOnion(docs.path, hold, run);
    expect(hold.given, ['']);
    expect(store.v, _key(9));
    expect(plain().existsSync(), isFalse);
  });

  test('a restore\'s plain key wins over the sealed one', () async {
    store.v = _key(1);
    plain().writeAsBytesSync(List.filled(64, 2));
    await startWithSealedOnion(docs.path, hold, run);
    expect(store.v, _key(2));
    expect(hold.given, [_key(2)]);
    expect(plain().existsSync(), isFalse);
  });

  test('a store that does not answer starts nothing', () async {
    store.broken = true;
    expect(
      await startWithSealedOnion(docs.path, hold, run),
      'error: key store',
    );
    expect(runs, isEmpty);
    expect(hold.given, isEmpty);
  });

  test('a seal that fails keeps the plain key and still hands it in', () async {
    store.readOnly = true;
    plain().writeAsBytesSync(List.filled(64, 3));
    await startWithSealedOnion(docs.path, hold, run);
    expect(hold.given, [_key(3)]);
    expect(plain().readAsBytesSync(), List.filled(64, 3));
  });

  test(
    'two starts at once hand in one after the other and seal one key',
    () async {
      final a = startWithSealedOnion(docs.path, hold, run);
      final b = startWithSealedOnion(docs.path, hold, run);
      await Future.wait([a, b]);
      expect(hold.given, ['', '']);
      expect(store.v, _key(9));
      // the next one hands the sealed key in
      await startWithSealedOnion(docs.path, hold, run);
      expect(hold.given.last, _key(9));
    },
  );

  test('a start stuck in tor holds no later start back', () async {
    final stuck = Completer<String>();
    final first = startWithSealedOnion(docs.path, hold, (_) => stuck.future);
    expect(await startWithSealedOnion(docs.path, hold, run), 'abc.onion');
    stuck.complete('error: tor');
    expect(await first, 'error: tor');
  });

  test('a backup takes the sealed key, or the plain one while it is left, '
      'and a link drops it', () async {
    expect(await everydayOnionKey(docs.path), isNull);
    store.v = _key(5);
    expect(await everydayOnionKey(docs.path), List.filled(64, 5));
    plain().writeAsBytesSync(List.filled(64, 6));
    expect(await everydayOnionKey(docs.path), List.filled(64, 6));
    await dropSealedOnion();
    expect(store.v, isNull);
  });
}
