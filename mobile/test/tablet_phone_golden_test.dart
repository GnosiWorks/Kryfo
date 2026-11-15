// SPDX-License-Identifier: GPL-3.0-or-later
// a phone stays as it was, pixel for pixel, now that a tablet turns: the
// list, a chat open over it and the lock screen, on the android app's path
// (tablets turn, this one is a phone)
import 'package:flutter/material.dart' hide LockState;
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/orientation.dart' show tabletsTurn;
import 'package:kryfo/screens/lock_screen.dart';

import 'a11y_fakes.dart' show bare;
import 'pin_flow_fakes.dart';
import 'tablet_fakes.dart';

const _phone = Size(390, 844);
const _bars = EdgeInsets.only(top: 24, bottom: 16);

void main() {
  setUp(() => tabletsTurn = true);
  tearDown(() => tabletsTurn = false);

  testWidgets('the phone list stays as it is', (t) async {
    await tabletWorld(t, _phone, bars: _bars);
    await t.pumpWidget(tabletApp(tabletHome()));
    await tabletSettle(t);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/phone_turn_list.png'),
    );
    await tabletClose(t);
  });

  testWidgets('a phone chat stays as it is', (t) async {
    await tabletWorld(t, _phone, bars: _bars);
    await t.pumpWidget(tabletApp(tabletHome()));
    await tabletSettle(t);
    await t.tap(find.text(tabA).first);
    await tabletSettle(t);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/phone_turn_chat.png'),
    );
    await tabletClose(t);
  });

  testWidgets('the phone lock screen stays as it is', (t) async {
    await tabletWorld(t, _phone, bars: _bars);
    final lock = await makeLock(appOnly);
    lock.state.lock();
    await t.pumpWidget(bare(LockScreen(lock: lock.state), still: true));
    await t.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/phone_turn_lock.png'),
    );
    await t.pumpWidget(const SizedBox());
  });
}
