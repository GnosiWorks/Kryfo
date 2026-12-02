// SPDX-License-Identifier: GPL-3.0-or-later
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/media_send.dart';
import 'package:kryfo/message_envelope.dart' show powBits, verifyPow;

void main() {
  test(
    'a caption is ground once, every later photo takes the kept nonce',
    () async {
      var ground = 0;
      Future<int> grind(String s) async {
        ground++;
        return 7;
      }

      final seed = 'kept-${DateTime.now().microsecondsSinceEpoch}';
      expect(await mediaPow(seed, grind: grind), 7);
      expect(await mediaPow(seed, grind: grind), 7);
      expect(await mediaPow(seed, grind: grind), 7);
      expect(ground, 1);
      // another caption is its own grind
      expect(await mediaPow('$seed-other', grind: grind), 7);
      expect(ground, 2);
    },
  );

  test('the kept nonce is a real one for its seed', () async {
    final n = await mediaPow('a photo');
    expect(verifyPow('a photo', n, powBits), isTrue);
    expect(await mediaPow('a photo'), n);
  });

  test('the memo stays small', () async {
    var ground = 0;
    Future<int> grind(String s) async => ++ground;
    final base = 'many-${DateTime.now().microsecondsSinceEpoch}';
    for (var i = 0; i < 40; i++) {
      await mediaPow('$base-$i', grind: grind);
    }
    expect(ground, 40);
    // the first went to make room, the last is still kept
    await mediaPow('$base-39', grind: grind);
    expect(ground, 40);
    await mediaPow('$base-0', grind: grind);
    expect(ground, 41);
  });

  test('an album that starts together grinds once', () async {
    var ground = 0;
    final gate = Completer<int>();
    Future<int> grind(String s) {
      ground++;
      return gate.future;
    }

    final seed = 'album-${DateTime.now().microsecondsSinceEpoch}';
    final all = [for (var i = 0; i < 5; i++) mediaPow(seed, grind: grind)];
    gate.complete(9);
    expect(await Future.wait(all), everyElement(9));
    expect(ground, 1);
  });

  test('a grind that failed is not kept', () async {
    var ground = 0;
    Future<int> bad(String s) async {
      ground++;
      throw StateError('no');
    }

    Future<int> good(String s) async {
      ground++;
      return 3;
    }

    final seed = 'fail-${DateTime.now().microsecondsSinceEpoch}';
    await expectLater(mediaPow(seed, grind: bad), throwsStateError);
    await Future<void>.delayed(Duration.zero);
    expect(await mediaPow(seed, grind: good), 3);
    expect(ground, 2);
  });

  test('no caption is kept as text', () async {
    const caption = 'a hidden chat caption';
    await mediaPow(caption, grind: (_) async => 1);
    expect(mediaPowKeys, isNot(contains(caption)));
    expect(mediaPowKeys.any((k) => k.contains('hidden')), isFalse);
  });
}
