// SPDX-License-Identifier: GPL-3.0-or-later
// a long chat's first frame builds a handful of rows, newest first, and the
// rest come in over the next frames, each built once
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/row_gate.dart';

void main() {
  Widget thread(RowReveal reveal, Map<int, int> built) => Directionality(
    textDirection: TextDirection.ltr,
    child: ListView.builder(
      reverse: true,
      itemCount: 50,
      itemBuilder: (_, i) => RowGate(
        key: ValueKey(i),
        reveal: reveal,
        index: i,
        builder: (_) {
          built[i] = (built[i] ?? 0) + 1;
          return SizedBox(height: 40, child: Text('row $i'));
        },
      ),
    ),
  );

  testWidgets('the first frame builds the newest few rows, the next frames '
      'the rest, each once', (t) async {
    t.view.physicalSize = const Size(400, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final reveal = RowReveal();
    addTearDown(reveal.dispose);
    final built = <int, int>{};
    reveal.start();
    await t.pumpWidget(thread(reveal, built));
    expect(built.keys.toSet(), {for (var i = 0; i < kRevealStep; i++) i});
    for (var f = 0; f < kRevealMost ~/ kRevealStep + 2; f++) {
      await t.pump();
      // never more than a step's worth of new rows in one frame
      expect(built.length, lessThanOrEqualTo(kRevealStep * (f + 2)));
    }
    expect(reveal.done, isTrue);
    // the screen is full, newest first, and no row was built twice
    for (var i = 0; i < 20; i++) {
      expect(find.text('row $i'), findsOneWidget);
      expect(built[i], 1);
    }
  });

  testWidgets('with no reveal every row it shows is built in the first '
      'frame', (t) async {
    t.view.physicalSize = const Size(400, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final reveal = RowReveal()..skip();
    addTearDown(reveal.dispose);
    final built = <int, int>{};
    await t.pumpWidget(thread(reveal, built));
    for (var i = 0; i < 20; i++) {
      expect(built[i], 1);
    }
  });

  testWidgets('what waits for the rows runs a few frames after they are '
      'in', (t) async {
    final reveal = RowReveal();
    addTearDown(reveal.dispose);
    var ran = 0;
    // before the first read says anything, it waits
    reveal.whenDone(() => ran++);
    reveal.start();
    await t.pumpWidget(const SizedBox());
    var frames = 1;
    while (!reveal.done) {
      await t.pump();
      frames++;
    }
    expect(ran, 0);
    for (var f = 0; f < kRevealSettle + 1; f++) {
      await t.pump();
    }
    expect(ran, 1);
    expect(frames, lessThan(kRevealMost));
    // once settled, at once
    reveal.whenDone(() => ran++);
    expect(ran, 2);
  });

  test('a chat with no reveal lets what waits go at once', () {
    final reveal = RowReveal();
    var ran = 0;
    reveal.whenDone(() => ran++);
    reveal.skip();
    expect(ran, 1);
    reveal.dispose();
  });

  testWidgets('a chat left before its rows are in still does what waited, '
      'and asks for no more frames', (t) async {
    final reveal = RowReveal()..start();
    var ran = 0;
    reveal.whenDone(() => ran++);
    await t.pumpWidget(const SizedBox());
    expect(ran, 0);
    reveal.dispose();
    expect(ran, 1);
    await t.pump();
    await t.pump();
    expect(t.binding.hasScheduledFrame, isFalse);
    expect(ran, 1);
  });

  test('a skipped reveal is never started after', () {
    final reveal = RowReveal()..skip();
    reveal.start();
    expect(reveal.done, isTrue);
    reveal.dispose();
  });
}
