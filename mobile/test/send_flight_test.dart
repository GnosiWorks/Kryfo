// the sms-style send: our new bubble flies up from where its words stood in
// the composer, on the house spring, while the list makes room; reduced
// motion puts it in place at once. and a short bubble of ours always ends
// at the end side, theirs at the start side, in both directions
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/chat_parts.dart';
import 'package:kryfo/widgets/send_flight.dart';

const _box = Key('box');
const _inset = 16.0;
const _composer = 80.0;

// the flight's spring: the mockup's curve, a third quicker
double _spring(double t) {
  final k = kSendFlightSpring.stiffness, c = kSendFlightSpring.damping;
  final w = math.sqrt(k), z = c / (2 * w), wd = w * math.sqrt(1 - z * z);
  return 1 -
      math.exp(-z * w * t) *
          (math.cos(wd * t) + (z * w / wd) * math.sin(wd * t));
}

Widget _chat({
  required bool out,
  required bool active,
  SendFrom? from,
  TextDirection dir = TextDirection.ltr,
  bool still = false,
  double width = 60,
  double height = 40,
  Widget? child,
}) => MaterialApp(
  home: Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: still),
      child: Directionality(
        textDirection: dir,
        child: Scaffold(
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: _inset,
                    vertical: 12,
                  ),
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: out
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          BubbleEntrance(
                            isOut: out,
                            active: active,
                            from: from,
                            child:
                                child ??
                                SizedBox(
                                  key: _box,
                                  width: width,
                                  height: height,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 300, key: Key('older')),
                  ],
                ),
              ),
              const SizedBox(height: _composer),
            ],
          ),
        ),
      ),
    ),
  ),
);

// where the words stood: in the composer, near its start side
SendFrom _from(WidgetTester t, TextDirection dir) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  final x = dir == TextDirection.ltr ? 40.0 : size.width - 40;
  return SendFrom(
    Offset(x, size.height - _composer + 30),
    const TextSpan(text: 'hi'),
  );
}

// the corner the words start from in the bubble, on the screen
Offset _words(Rect r, TextDirection dir) => dir == TextDirection.ltr
    ? r.topLeft + const Offset(14, 10)
    : r.topRight + const Offset(-14, 10);

void main() {
  for (final dir in TextDirection.values) {
    group('flight ($dir)', () {
      testWidgets('starts on the words, follows the spring, lands in place', (
        t,
      ) async {
        await t.pumpWidget(_chat(out: true, active: false, dir: dir));
        final rest = t.getRect(find.byKey(_box));
        await t.pumpWidget(const SizedBox());
        final from = _from(t, dir);
        await t.pumpWidget(_chat(out: true, active: true, from: from, dir: dir));
        final delta = from.start - _words(rest, dir);
        // read at fixed points against the mockup's numbers; the first
        // frame only measures
        await t.pump(const Duration(milliseconds: 16));
        var at = 16;
        for (final ms in [48, 100, 160, 220]) {
          await t.pump(Duration(milliseconds: ms - at));
          at = ms;
          final r = t.getRect(find.byKey(_box));
          final m = _spring(ms / 1000);
          final want = _words(rest, dir) + delta * (1 - m);
          final s = kSendFlightScale + (1 - kSendFlightScale) * m;
          // the words corner is the scale's anchor, so it sits on the line
          final got = dir == TextDirection.ltr
              ? r.topLeft + const Offset(14, 10) * s
              : r.topRight + const Offset(-14, 10) * s;
          expect((got - want).distance, lessThan(3.0), reason: 'at $ms ms');
        }
        await t.pumpAndSettle();
        expect(t.getRect(find.byKey(_box)), rest);
      });

      testWidgets('at rest in its row by 320 ms, as the old slide', (t) async {
        await t.pumpWidget(_chat(out: true, active: false, dir: dir));
        final rest = t.getRect(find.byKey(_box));
        await t.pumpWidget(const SizedBox());
        await t.pumpWidget(
          _chat(out: true, active: true, from: _from(t, dir), dir: dir),
        );
        for (var ms = 0; ms < 320; ms += 16) {
          await t.pump(const Duration(milliseconds: 16));
        }
        expect(find.byType(SendFlight), findsOneWidget);
        expect(t.getRect(find.byKey(_box)), rest);
        expect(find.byType(OverlayPortal), findsNothing);
      });

      testWidgets('never more than the small settle past its place', (
        t,
      ) async {
        await t.pumpWidget(_chat(out: true, active: false, dir: dir));
        final rest = t.getRect(find.byKey(_box)).top;
        await t.pumpWidget(const SizedBox());
        final from = _from(t, dir);
        await t.pumpWidget(_chat(out: true, active: true, from: from, dir: dir));
        final rise = from.start.dy - (rest + 10);
        for (var ms = 0; ms <= 320; ms += 16) {
          await t.pump(const Duration(milliseconds: 16));
          if (ms < 32) continue;
          final y = t.getRect(find.byKey(_box)).top;
          expect(y, greaterThan(rest - rise * 0.05));
        }
      });

      testWidgets('the list makes room on the same spring', (t) async {
        await t.pumpWidget(_chat(out: true, active: false, dir: dir));
        final older = t.getRect(find.byKey(const Key('older'))).bottom;
        await t.pumpWidget(const SizedBox());
        await t.pumpWidget(
          _chat(out: true, active: true, from: _from(t, dir), dir: dir),
        );
        await t.pump(const Duration(milliseconds: 16));
        await t.pump(const Duration(milliseconds: 84));
        final mid = t.getRect(find.byKey(const Key('older'))).bottom;
        // moving: below where it rests, above where it was
        expect(mid, greaterThan(older));
        await t.pumpAndSettle();
        expect(t.getRect(find.byKey(const Key('older'))).bottom, older);
      });
    });
  }

  testWidgets('a long one wraps the same up there as in its row', (t) async {
    await t.pumpWidget(
      _chat(out: true, active: false, width: 250, height: 200),
    );
    final rest = t.getRect(find.byKey(_box));
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(
      _chat(
        out: true,
        active: true,
        from: _from(t, TextDirection.ltr),
        width: 250,
        height: 200,
      ),
    );
    await t.pump(const Duration(milliseconds: 120));
    final s = kSendFlightScale + (1 - kSendFlightScale) * _spring(0.12);
    expect(t.getRect(find.byKey(_box)).width, closeTo(rest.width * s, 1));
    await t.pumpAndSettle();
    expect(t.getRect(find.byKey(_box)), rest);
  });

  testWidgets('it keeps its state when it lands in its row', (t) async {
    final key = GlobalKey();
    Widget chat(bool active) => _chat(
      out: true,
      active: active,
      from: _from(t, TextDirection.ltr),
      child: SizedBox(key: key, width: 60, height: 40),
    );
    await t.pumpWidget(chat(true));
    await t.pump(const Duration(milliseconds: 100));
    final flying = key.currentContext;
    expect(flying, isNotNull);
    await t.pumpAndSettle();
    expect(key.currentContext, isNotNull);
  });

  testWidgets('reduced motion: in its place at once, no flight', (t) async {
    await t.pumpWidget(_chat(out: true, active: false, still: true));
    final rest = t.getRect(find.byKey(_box));
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(
      _chat(
        out: true,
        active: true,
        still: true,
        from: _from(t, TextDirection.ltr),
      ),
    );
    expect(t.getRect(find.byKey(_box)), rest);
    expect(find.byType(SendFlight), findsNothing);
    await t.pump(const Duration(milliseconds: 60));
    expect(t.getRect(find.byKey(_box)), rest);
  });

  group('a short bubble sits on its own side', () {
    for (final dir in TextDirection.values) {
      for (final out in [true, false]) {
        for (final fly in [false, true]) {
          testWidgets('${out ? 'ours' : 'theirs'} $dir${fly ? ', flying' : ''}', (
            t,
          ) async {
            final size = t.view.physicalSize / t.view.devicePixelRatio;
            final endSide = (out) == (dir == TextDirection.ltr);
            void check(String when) {
              final r = t.getRect(find.byKey(_box));
              if (endSide) {
                expect(r.right, closeTo(size.width - _inset, 0.5), reason: when);
              } else {
                expect(r.left, closeTo(_inset, 0.5), reason: when);
              }
            }

            await t.pumpWidget(
              _chat(
                out: out,
                active: true,
                dir: dir,
                from: fly ? _from(t, dir) : null,
                width: 30,
              ),
            );
            await t.pumpAndSettle();
            check('after');
            if (!fly) {
              // during the 0.6.3 slide the bubble's layout box stays put
              await t.pumpWidget(const SizedBox());
              await t.pumpWidget(
                _chat(out: out, active: true, dir: dir, width: 30),
              );
              await t.pump(const Duration(milliseconds: 100));
              final box = t.renderObject<RenderBox>(find.byKey(_box));
              final laid = box.localToGlobal(Offset.zero);
              expect(laid.dx, isNot(lessThan(0)));
              await t.pumpAndSettle();
              check('after the slide');
            }
          });
        }
      }
    }
  });
}
