// SPDX-License-Identifier: GPL-3.0-or-later
// on fast a first contact goes straight, as messages do (engine
// laneKeepsTor): the add sheet's line must not say it waits for tor
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/tor_wait_line.dart';

void main() {
  test('the add sheet line on fast says nothing of first contacts', () {
    final line = torWaitLineFor(
      sendMode: 'balanced',
      torUp: false,
      overdue: true,
    );
    expect(line, isNotNull);
    expect(line!.toLowerCase(), isNot(contains('first contact')));
  });
}
