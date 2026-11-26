// SPDX-License-Identifier: GPL-3.0-or-later
// the chat list comes from the phone's own database: the home paints
// before tor is even started, never after it is up
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the home is ready before tor starts', () {
    final src = File('lib/app/state_boot.dart').readAsStringSync();
    final boot = src.indexOf('Future<void> boot() async {');
    expect(boot, greaterThanOrEqualTo(0));
    final ready = src.indexOf('await markReady();', boot);
    final tor = src.indexOf('startEngineIn(', boot);
    expect(ready, greaterThan(boot));
    expect(tor, greaterThan(ready), reason: 'tor starts before the home');
    // nothing on the way to the home waits on tor or the relays
    final before = src.substring(boot, ready);
    for (final w in [
      'startListener',
      'torStatus',
      'torReady',
      'waitForTor',
      'routeOK',
      'subscribe',
    ]) {
      expect(before.contains(w), isFalse, reason: '$w before the home');
    }
  });
}
