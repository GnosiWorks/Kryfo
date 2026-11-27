// the 0.6.4 motion pass, second batch: each piece moves without overshoot,
// keeps still under reduced motion, and ends where it rests
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/copied_mark.dart';
import 'package:kryfo/widgets/follow_in.dart';
import 'package:kryfo/widgets/halo_switch.dart';
import 'package:kryfo/widgets/row_anchor.dart';
import 'package:kryfo/widgets/seen_rows.dart';
import 'package:kryfo/widgets/swipe_to_reply.dart';
import 'package:kryfo/widgets/voice_parts.dart';

// the whole app asks for no movement, routes and sheets too
Widget _app(Widget child, {bool still = false}) => MaterialApp(
  builder: (context, c) => MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: still),
    child: c!,
  ),
  home: Scaffold(body: child),
);

// the haptics asked for, by kind
List<String> _haptics(WidgetTester t) {
  final got = <String>[];
  t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (c) async {
      if (c.method == 'HapticFeedback.vibrate') got.add(c.arguments as String);
      return null;
    },
  );
  addTearDown(
    () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  return got;
}

const _box = Key('box');

void main() {
  group('4 swipe to reply', () {
    Widget swipe() => _app(
      SwipeToReply(
        onReply: () {},
        child: const SizedBox(key: _box, width: 300, height: 60),
      ),
    );

    testWidgets('a light tap when it catches, then home with no overshoot', (
      t,
    ) async {
      final taps = _haptics(t);
      await t.pumpWidget(swipe());
      final rest = t.getRect(find.byKey(_box));
      final g = await t.startGesture(t.getCenter(find.byKey(_box)));
      for (var i = 0; i < 8; i++) {
        await g.moveBy(const Offset(12, 0));
        await t.pump();
      }
      expect(taps, ['HapticFeedbackType.lightImpact']);
      await g.up();
      for (var ms = 0; ms <= 260; ms += 10) {
        await t.pump(const Duration(milliseconds: 10));
        expect(
          t.getRect(find.byKey(_box)).left,
          greaterThanOrEqualTo(rest.left - 0.01),
        );
      }
      await t.pumpAndSettle();
      expect(t.getRect(find.byKey(_box)), rest);
    });
  });

  group('7 the jump button counts down as rows show', () {
    testWidgets('only rows wholly on screen are taken', (t) async {
      final anchors = RowAnchors();
      final ctrl = ScrollController();
      addTearDown(ctrl.dispose);
      await t.pumpWidget(
        _app(
          ListView(
            controller: ctrl,
            children: [
              for (var i = 0; i < 30; i++)
                RowAnchor(
                  anchors: anchors,
                  id: 'r$i',
                  child: SizedBox(height: 100, child: Text('r$i')),
                ),
            ],
          ),
        ),
      );
      final waiting = {'r2', 'r9', 'r10'};
      expect(takeShown(waiting, anchors), 1);
      expect(waiting, {'r9', 'r10'});
      ctrl.jumpTo(450);
      await t.pump();
      expect(takeShown(waiting, anchors), 1);
      expect(waiting, {'r10'});
    });
  });

  group('13 the voice note fills smoothly', () {
    Widget wave(double p, {bool playing = true, bool still = false}) => _app(
      Center(
        child: SizedBox(
          width: 200,
          child: VoiceWave(
            peaks: List.filled(40, 0.5),
            progress: p,
            played: Colors.amber,
            rest: Colors.grey,
            playing: playing,
          ),
        ),
      ),
      still: still,
    );

    double shown(WidgetTester t) {
      final paint = t.widget<CustomPaint>(
        find.descendant(
          of: find.byType(VoiceWave),
          matching: find.byType(CustomPaint),
        ),
      );
      return (paint.painter as dynamic).progress as double;
    }

    testWidgets('between the player ticks the fill runs on', (t) async {
      await t.pumpWidget(wave(0.1));
      await t.pump(const Duration(milliseconds: 200));
      await t.pumpWidget(wave(0.15));
      await t.pump(const Duration(milliseconds: 100));
      // half a tick on: about half way to the next
      expect(shown(t), inExclusiveRange(0.15, 0.2));
      // never more than a tick's worth past the last
      await t.pump(const Duration(seconds: 2));
      expect(shown(t), lessThanOrEqualTo(0.215));
      await t.pumpWidget(wave(0.15, playing: false));
      await t.pump();
      expect(shown(t), 0.15);
    });

    testWidgets('reduced motion: it steps with the player', (t) async {
      await t.pumpWidget(wave(0.1, still: true));
      await t.pump(const Duration(milliseconds: 200));
      await t.pumpWidget(wave(0.15, still: true));
      await t.pump(const Duration(milliseconds: 100));
      expect(shown(t), 0.15);
      expect(t.binding.transientCallbackCount, 0);
    });
  });

  group('14 a switch', () {
    testWidgets('a light tap, and the thumb slides without overshoot', (
      t,
    ) async {
      final taps = _haptics(t);
      var on = false;
      await t.pumpWidget(
        _app(
          StatefulBuilder(
            builder: (_, set) => Center(
              child: HaloSwitch(value: on, onChanged: (v) => set(() => on = v)),
            ),
          ),
        ),
      );
      final thumb = find.descendant(
        of: find.byType(AnimatedAlign),
        matching: find.byType(Container),
      );
      final from = t.getRect(thumb).left;
      await t.tap(find.byType(HaloSwitch));
      expect(taps, ['HapticFeedbackType.lightImpact']);
      var last = from;
      for (var ms = 0; ms <= 240; ms += 10) {
        await t.pump(const Duration(milliseconds: 10));
        final x = t.getRect(thumb).left;
        expect(x, greaterThanOrEqualTo(last - 0.01));
        last = x;
      }
      await t.pumpAndSettle();
      expect(t.getRect(thumb).left, last);
    });
  });

  group('12 a sheet\'s content follows it up', () {
    Future<void> open(WidgetTester t, {bool still = false}) async {
      await t.pumpWidget(
        _app(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                sheetAnimationStyle: const AnimationStyle(
                  duration: Duration(milliseconds: 250),
                ),
                builder: (_) =>
                    const FollowIn(child: SizedBox(key: _box, height: 200)),
              ),
              child: const Text('open'),
            ),
          ),
          still: still,
        ),
      );
      await t.tap(find.text('open'));
      await t.pump();
    }

    testWidgets('it lags the sheet, then rests in place', (t) async {
      await open(t);
      await t.pump(const Duration(milliseconds: 20));
      // the sheet has started, the content not yet
      final o = t.widget<Opacity>(
        find.ancestor(of: find.byKey(_box), matching: find.byType(Opacity)),
      );
      expect(o.opacity, 0);
      await t.pumpAndSettle();
      final tr = t.widget<Transform>(
        find
            .ancestor(of: find.byKey(_box), matching: find.byType(Transform))
            .first,
      );
      expect(tr.transform.getTranslation().y, 0);
    });

    testWidgets('reduced motion: nothing of its own', (t) async {
      await open(t, still: true);
      expect(
        find.descendant(
          of: find.byType(FollowIn),
          matching: find.byType(Opacity),
        ),
        findsNothing,
      );
      await t.pumpAndSettle();
    });
  });

  group('16 a copy', () {
    testWidgets('the tick grows in, no overshoot, then fades back', (t) async {
      Widget mark(int n) => _app(Center(child: CopiedMark(copies: n)));
      await t.pumpWidget(mark(0));
      await t.pumpWidget(mark(1));
      for (var ms = 0; ms <= 220; ms += 10) {
        await t.pump(const Duration(milliseconds: 10));
        final s = t
            .widgetList<Transform>(
              find.ancestor(
                of: find.byIcon(Icons.check_rounded),
                matching: find.byType(Transform),
              ),
            )
            .first
            .transform
            .getMaxScaleOnAxis();
        expect(s, lessThanOrEqualTo(1.0001));
      }
      await t.pump(const Duration(milliseconds: 1600));
      await t.pumpAndSettle();
      expect(find.byIcon(Icons.check_rounded), findsNothing);
    });
  });
}
