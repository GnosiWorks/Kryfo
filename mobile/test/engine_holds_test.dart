// SPDX-License-Identifier: GPL-3.0-or-later
// the engine's own calls the onion seal and the hidden chats' downloads
// use, on the host engine: a key handed in comes back out, a bad one is
// refused, and a file key's handle opens nothing that is not its chunk
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/drop_seal_open.dart';
import 'package:kryfo/onion_seal.dart';

import 'host_engine.dart';

final bool _engine = loadHostEngine();

void main() {
  bool skip() {
    if (_engine) return false;
    markTestSkipped('no host engine (tool/host_engine.sh)');
    return true;
  }

  test('a key handed in comes back out, and no key is refused', () {
    if (skip()) return;
    final hold = EngineOnionHold();
    final k = List.filled(64, '5a').join();
    expect(hold.put('abcd'), isFalse);
    expect(hold.put(k), isTrue);
    expect(hold.take(), k);
    // none handed in keeps the one held
    expect(hold.put(''), isTrue);
    expect(hold.take(), k);
  });

  test('a file key\'s handle opens no chunk that is not its own', () {
    if (skip()) return;
    final o = EngineDropOpener();
    expect(o.key('zz'), 0);
    final h = o.key('cd' * 32);
    expect(h, greaterThan(0));
    expect(o.open(h, 1, 0, Uint8List(kDropSealed)), isNull);
    expect(o.open(h, 1, 0, Uint8List(10)), isNull);
    o.drop(h);
  });
}
