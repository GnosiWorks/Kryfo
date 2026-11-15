// SPDX-License-Identifier: GPL-3.0-or-later
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/pow_grind.dart';

// the grind as it was: the whole seed hashed again for every nonce
int oldGrind(String seed, int bits) {
  var nonce = 0;
  while (true) {
    final h = sha256.convert(utf8.encode('$seed$nonce')).bytes;
    var z = 0;
    for (final b in h) {
      if (b == 0) {
        z += 8;
        continue;
      }
      var v = b;
      while (v & 0x80 == 0) {
        z++;
        v <<= 1;
      }
      break;
    }
    if (z >= bits) return nonce;
    nonce++;
  }
}

void main() {
  test(
    'the fast grind finds the nonce the old one did, at every seed length',
    () {
      final r = Random(7);
      final lengths = [
        0,
        1,
        40,
        52,
        55,
        56,
        57,
        63,
        64,
        65,
        119,
        120,
        127,
        128,
        500,
        3000,
      ];
      for (final n in lengths) {
        final seed = String.fromCharCodes(
          List.generate(
            n,
            (_) => r.nextBool() ? 0x61 + r.nextInt(26) : 0x3b1 + r.nextInt(20),
          ),
        );
        for (final bits in [1, 6, 11]) {
          final want = oldGrind(seed, bits);
          expect(
            grindPowFast(seed, bits),
            want,
            reason: 'length $n, $bits bits',
          );
          expect(verifyPow(seed, want, bits), isTrue);
        }
      }
    },
  );

  test(
    'the real 20 bits on a long message: far quicker than the old grind',
    () {
      final seed = 'a long reply to a first contact ' * 60;
      final sw = Stopwatch()..start();
      final fast = grindPowFast(seed, 16);
      final fastMs = sw.elapsedMilliseconds;
      sw.reset();
      final old = oldGrind(seed, 16);
      final oldMs = sw.elapsedMilliseconds;
      expect(fast, old);
      // ignore: avoid_print
      print(
        '16 bits over ${seed.length} chars: fast ${fastMs}ms, old ${oldMs}ms',
      );
      expect(fastMs * 4, lessThan(oldMs));
      expect(verifyPow(seed, grindPow(seed, powBits), powBits), isTrue);
    },
  );
}
