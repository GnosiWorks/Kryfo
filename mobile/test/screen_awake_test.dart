// SPDX-License-Identifier: GPL-3.0-or-later
// the screen kept on while anyone holds it: told once on the first hold,
// once off after the last, and a second hold by the same one is the same
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/screen_awake.dart';

void main() {
  final told = <bool>[];
  setUp(() {
    told.clear();
    resetScreenAwakeForTest();
    screenAwakeSet = (on) async => told.add(on);
  });

  test('on with the first, off after the last', () {
    final rec = Object();
    final play = Object();
    holdScreenAwake(rec);
    holdScreenAwake(play);
    holdScreenAwake(rec);
    expect(told, [true]);
    letScreenSleep(rec);
    expect(told, [true]);
    expect(screenHeldAwake, isTrue);
    letScreenSleep(play);
    expect(told, [true, false]);
    expect(screenHeldAwake, isFalse);
  });

  test('a let go by one not holding changes nothing', () {
    letScreenSleep(Object());
    expect(told, isEmpty);
    final a = Object();
    holdScreenAwake(a);
    letScreenSleep(Object());
    expect(told, [true]);
  });
}
