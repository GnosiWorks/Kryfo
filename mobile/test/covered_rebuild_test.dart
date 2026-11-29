// SPDX-License-Identifier: GPL-3.0-or-later
// the chat list behind an open chat rebuilds once things are still, never
// in a frame of the chat's own motion; in sight it rebuilds at once
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/covered_rebuild.dart';

void main() {
  test('in sight, every change rebuilds at once', () {
    var built = 0;
    final r = CoveredRebuild(covered: () => false, rebuild: () => built++);
    r.changed();
    r.changed();
    expect(built, 2);
  });

  testWidgets('covered, changes wait for a still moment and rebuild once', (
    t,
  ) async {
    var built = 0;
    final r = CoveredRebuild(covered: () => true, rebuild: () => built++);
    final spin = AnimationController(
      vsync: const TestVSync(),
      duration: const Duration(milliseconds: 300),
    );
    addTearDown(spin.dispose);
    await t.pumpWidget(const SizedBox());
    spin.forward();
    r.changed();
    r.changed();
    r.changed();
    // something moves: nothing is rebuilt in its frames
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 16));
      expect(built, 0);
    }
    await t.pump(const Duration(milliseconds: 300));
    await t.pump();
    await t.pump();
    expect(built, 1);
  });

  testWidgets('a shell gone first is never rebuilt', (t) async {
    var built = 0;
    final r = CoveredRebuild(covered: () => true, rebuild: () => built++);
    await t.pumpWidget(const SizedBox());
    r.changed();
    r.dispose();
    await t.pump();
    await t.pump();
    expect(built, 0);
  });
}
