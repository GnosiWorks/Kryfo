// SPDX-License-Identifier: GPL-3.0-or-later
// a selection dragged past the composer's edge scrolls as fast as the
// finger is far past it, not a leap per move; typing, taps and drags
// inside the field scroll as before
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/paced_edit_scroll.dart';

final _long = [
  for (var i = 1; i <= 60; i++) 'line $i of a long message',
].join('\n');

Widget _field(TextEditingController c, {required bool paced}) {
  Widget field(ScrollController? s) => TextField(
    controller: c,
    scrollController: s,
    minLines: 1,
    maxLines: 4,
    style: const TextStyle(fontSize: 14, height: 1.0),
  );
  return MaterialApp(
    home: Scaffold(
      body: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.only(top: 100),
          child: SizedBox(
            width: 300,
            child: paced
                ? PacedEditScroll(controller: c, builder: field)
                : field(null),
          ),
        ),
      ),
    ),
  );
}

ScrollPosition _pos(WidgetTester t) =>
    t.state<EditableTextState>(find.byType(EditableText)).renderEditable.offset
        as ScrollPosition;

Rect _box(WidgetTester t) => t.getRect(find.byType(EditableText));

// a mouse press near the top selects as it drags down, then holds [past]
// pixels below the field over [moves] moves of a pixel each way, 8 ms
// apart. the scroll after each move. a handle drag takes the same path
// (bringIntoView on every move)
Future<List<double>> _dragPast(
  WidgetTester t,
  TextEditingController c, {
  required double past,
  int moves = 20,
  bool release = true,
}) async {
  final box = _box(t);
  final g = await t.startGesture(
    box.topLeft + const Offset(4, 5),
    kind: PointerDeviceKind.mouse,
  );
  await t.pump();
  var stamp = Duration.zero;
  await g.moveTo(Offset(box.left + 40, box.bottom - 2), timeStamp: stamp);
  await t.pump();
  await t.pump(const Duration(milliseconds: 300));
  // inside the field it shows the line under the finger as before: counted
  // from there
  final from = _pos(t).pixels;
  final seen = <double>[];
  for (var i = 0; i < moves; i++) {
    stamp += const Duration(milliseconds: 8);
    await g.moveTo(
      Offset(box.left + 40 + (i.isEven ? 1 : -1), box.bottom + past),
      timeStamp: stamp,
    );
    await t.pump(const Duration(milliseconds: 8));
    seen.add(_pos(t).pixels - from);
  }
  if (release) {
    await g.up(timeStamp: stamp);
    await t.pumpAndSettle();
  }
  expect(c.selection.isCollapsed, isFalse);
  return seen;
}

void main() {
  group('the pace', () {
    test('slow near the edge, quicker further out, capped', () {
      expect(edgePace(1), kEdgePaceLeast);
      expect(edgePace(20), 200);
      expect(edgePace(100), 1000);
      expect(edgePace(5000), kEdgePaceMost);
    });

    test('a step is the pace for the time gone, a stalled frame no leap', () {
      expect(edgeStep(20, const Duration(milliseconds: 10)), 2);
      expect(edgeStep(80, const Duration(milliseconds: 10)), 8);
      expect(
        edgeStep(20, const Duration(seconds: 3)),
        200 * kEdgeTickMost.inMicroseconds / 1e6,
      );
      expect(edgeStep(20, Duration.zero), 0);
    });

    test('past the edge, with its side', () {
      const box = Rect.fromLTWH(0, 100, 300, 60);
      expect(pastEdge(box, const Offset(10, 130), Axis.vertical), 0);
      expect(pastEdge(box, const Offset(10, 175), Axis.vertical), 15);
      expect(pastEdge(box, const Offset(10, 90), Axis.vertical), -10);
      expect(pastEdge(box, const Offset(310, 130), Axis.horizontal), 10);
    });
  });

  group('the field', () {
    testWidgets('without it a drag held just past the edge leaps a line '
        'and more per move', (t) async {
      final c = TextEditingController(text: _long);
      addTearDown(c.dispose);
      await t.pumpWidget(_field(c, paced: false));
      final seen = await _dragPast(t, c, past: 20);
      // the reason for the composer's own scroll: 20 moves run far down
      expect(seen.last, greaterThan(300));
    });

    testWidgets('with it the same drag crawls, and further out goes faster', (
      t,
    ) async {
      final c = TextEditingController(text: _long);
      addTearDown(c.dispose);
      await t.pumpWidget(_field(c, paced: true));
      final near = await _dragPast(t, c, past: 20);
      // the first move still takes the field's reveal of the line the
      // finger left inside; from there 19 moves 8 ms apart at 200 px a
      // second: about 30 px
      final ran = near.last - near.first;
      expect(ran, inInclusiveRange(20, 40));
      for (var i = 1; i < near.length; i++) {
        expect(near[i] - near[i - 1], inInclusiveRange(0, 1.61));
      }

      final c2 = TextEditingController(text: _long);
      addTearDown(c2.dispose);
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(_field(c2, paced: true));
      final far = await _dragPast(t, c2, past: 80);
      expect(far.last - far.first, greaterThan(ran * 3));
    });

    testWidgets('let go past the edge, the selection ends on the last line '
        'in view', (t) async {
      final c = TextEditingController(text: _long);
      addTearDown(c.dispose);
      await t.pumpWidget(_field(c, paced: true));
      await _dragPast(t, c, past: 30);
      final ed = t.state<EditableTextState>(find.byType(EditableText));
      final r = ed.renderEditable;
      final end = r.localToGlobal(
        r.getLocalRectForCaret(c.selection.extent).center,
      );
      final box = _box(t);
      expect(end.dy, inInclusiveRange(box.top, box.bottom));
      expect(c.selection.baseOffset, lessThan(c.selection.extentOffset));
    });

    testWidgets('held still past the edge it keeps scrolling at the pace, '
        'the moving end on the last line in view', (t) async {
      final c = TextEditingController(text: _long);
      addTearDown(c.dispose);
      await t.pumpWidget(_field(c, paced: true));
      await _dragPast(t, c, past: 20, moves: 2, release: false);
      final from = _pos(t).pixels;
      for (var i = 0; i < 25; i++) {
        await t.pump(const Duration(milliseconds: 20));
      }
      // half a second at 200 px a second
      expect(_pos(t).pixels - from, closeTo(100, 8));
      final r = t
          .state<EditableTextState>(find.byType(EditableText))
          .renderEditable;
      final end = r.localToGlobal(
        r.getLocalRectForCaret(c.selection.extent).center,
      );
      final box = _box(t);
      expect(end.dy, inInclusiveRange(box.top, box.bottom));
      await t.pumpWidget(const SizedBox());
    });

    testWidgets('typing to the end still shows the caret at once', (t) async {
      final c = TextEditingController();
      addTearDown(c.dispose);
      await t.pumpWidget(_field(c, paced: true));
      await t.showKeyboard(find.byType(TextField));
      await t.enterText(find.byType(TextField), _long);
      await t.pumpAndSettle();
      expect(_pos(t).pixels, _pos(t).maxScrollExtent);
    });

    testWidgets('a mouse drag inside the field selects as before', (t) async {
      final c = TextEditingController(text: _long);
      addTearDown(c.dispose);
      await t.pumpWidget(_field(c, paced: true));
      final box = _box(t);
      final g = await t.startGesture(
        box.topLeft + const Offset(4, 5),
        kind: PointerDeviceKind.mouse,
      );
      await t.pump();
      await g.moveTo(box.topLeft + const Offset(120, 40));
      await t.pump();
      await g.up();
      await t.pumpAndSettle();
      expect(c.selection.isCollapsed, isFalse);
      expect(_pos(t).pixels, 0);
    });
  });
}
