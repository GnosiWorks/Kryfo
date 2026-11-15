// SPDX-License-Identifier: GPL-3.0-or-later
// the three hops in a bubble's time slot: once per send from this phone,
// landing on the clock, the tick only after them, nothing with reduced motion
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/hops.dart';
import 'package:kryfo/widgets/tick_mark.dart';

void main() {
  var clock = 1000000;
  setUp(() {
    Hops.reset();
    clock = 1000000;
    Hops.now = () => clock;
  });

  Future<void> step(WidgetTester t, int ms) async {
    clock += ms;
    await t.pump(Duration(milliseconds: ms));
  }

  Widget slot(String uid, {bool delivered = false, bool still = false}) =>
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: still),
          child: Scaffold(
            body: Center(
              child: HopsSlot(
                uid: uid,
                ink: Colors.black,
                gap: 3,
                time: const Text('21:04', key: ValueKey('time')),
                end: const Icon(
                  Icons.schedule_rounded,
                  key: ValueKey('end-clock'),
                  size: 10,
                ),
                mark: delivered
                    ? const TickMark(color: Colors.black)
                    : const Icon(
                        Icons.schedule_rounded,
                        key: ValueKey('mark-clock'),
                        size: 10,
                      ),
              ),
            ),
          ),
        ),
      );

  final marks = find.byKey(const ValueKey('hops-marks'));
  double timeOpacity(WidgetTester t) => t
      .widget<Opacity>(
        find.ancestor(
          of: find.byKey(const ValueKey('time')),
          matching: find.byType(Opacity),
        ),
      )
      .opacity;

  testWidgets('plays once for a send, then never again', (t) async {
    Hops.sent('a');
    await t.pumpWidget(slot('a'));
    expect(marks, findsOneWidget);
    await step(t, 700);
    expect(timeOpacity(t), 0);
    await step(t, 1000);
    await t.pump(const Duration(milliseconds: 300));
    expect(marks, findsNothing);
    expect(Hops.due('a'), isFalse);
    // a reload builds the bubble again: it stays still
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(slot('a'));
    expect(marks, findsNothing);
    expect(find.byKey(const ValueKey('mark-clock')), findsOneWidget);
  });

  testWidgets('history and theirs never play', (t) async {
    await t.pumpWidget(slot('old'));
    expect(marks, findsNothing);
    expect(find.byKey(const ValueKey('mark-clock')), findsOneWidget);
  });

  testWidgets('ends on the clock, the time back', (t) async {
    Hops.sent('b');
    await t.pumpWidget(slot('b'));
    await step(t, 1600);
    // the last frames: the clock and the time come back, no tick
    expect(find.byKey(const ValueKey('end-clock')), findsOneWidget);
    expect(find.byType(TickMark), findsNothing);
    await step(t, 40);
    await t.pump(const Duration(milliseconds: 250));
    expect(marks, findsNothing);
    expect(timeOpacity(t), 1);
    expect(find.byKey(const ValueKey('mark-clock')), findsOneWidget);
    expect(find.byType(TickMark), findsNothing);
  });

  testWidgets('a receipt mid hops waits for them to end', (t) async {
    Hops.sent('c');
    await t.pumpWidget(slot('c'));
    await step(t, 600);
    await t.pumpWidget(slot('c', delivered: true));
    await step(t, 600);
    expect(find.byType(TickMark), findsNothing);
    expect(marks, findsOneWidget);
    await step(t, 500);
    await t.pump(const Duration(milliseconds: 250));
    expect(marks, findsNothing);
    expect(find.byType(TickMark), findsOneWidget);
  });

  testWidgets('a rebuilt bubble carries on, it does not start over', (t) async {
    Hops.sent('d');
    await t.pumpWidget(slot('d'));
    await step(t, 1000);
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(slot('d'));
    expect(marks, findsOneWidget);
    await step(t, 700);
    await t.pump(const Duration(milliseconds: 250));
    expect(marks, findsNothing);
  });

  testWidgets('reduced motion shows the mark as today', (t) async {
    Hops.sent('e');
    await t.pumpWidget(slot('e', still: true));
    expect(marks, findsNothing);
    expect(find.byKey(const ValueKey('mark-clock')), findsOneWidget);
    expect(find.byKey(const ValueKey('end-clock')), findsNothing);
  });

  testWidgets('the slot is no wider than the time and its mark', (t) async {
    await t.pumpWidget(slot('plain'));
    final plain = t.getSize(find.byType(HopsSlot));
    Hops.sent('f');
    await t.pumpWidget(slot('f'));
    await step(t, 700);
    expect(t.getSize(find.byType(HopsSlot)), plain);
    expect(t.getSize(marks), plain);
  });

  test('a send not drawn within the cap never plays', () {
    Hops.sent('g');
    clock += HopsTime.waitCap.inMilliseconds + 1;
    expect(Hops.due('g'), isFalse);
  });
}
