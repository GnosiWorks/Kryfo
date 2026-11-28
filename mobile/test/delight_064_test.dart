// the 0.6.4 motion pass: each piece moves, keeps still under reduced
// motion, overshoots nothing and ends exactly where it rests without motion
import 'dart:convert';

import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/chat_parts.dart';
import 'package:kryfo/widgets/halo_hero.dart';
import 'package:kryfo/widgets/menu_backdrop.dart';
import 'package:kryfo/widgets/motion.dart' show haloRoute;
import 'package:kryfo/widgets/photo_viewer.dart';
import 'package:kryfo/widgets/shift_in_place.dart';
import 'package:kryfo/widgets/tick_swap.dart';

Widget _app(
  Widget child, {
  bool still = false,
  TextDirection dir = TextDirection.ltr,
  double text = 1,
}) => MaterialApp(
  home: Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(disableAnimations: still, textScaler: TextScaler.linear(text)),
      child: Directionality(
        textDirection: dir,
        child: Scaffold(body: child),
      ),
    ),
  ),
);

// the transforms between [of] and the page, multiplied
Matrix4 _paint(WidgetTester t, Finder of) {
  final box = t.renderObject<RenderBox>(of);
  return box.getTransformTo(null);
}

const _box = Key('box');

final _face = find.byWidgetPredicate((w) => w is SizedBox && w.width == 36);

void main() {
  testWidgets('a chat opens in 280 ms each way, as in 0.6.3', (t) async {
    final r = haloRoute<void>(const SizedBox()) as PageRouteBuilder<void>;
    expect(r.transitionDuration, const Duration(milliseconds: 280));
    expect(r.reverseTransitionDuration, const Duration(milliseconds: 280));
  });

  group('face flies between list and chat', () {
    Widget pages({required bool still}) => _app(
      Builder(
        builder: (context) => Align(
          alignment: Alignment.topLeft,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(context).push(
              PageRouteBuilder<void>(
                transitionDuration: const Duration(milliseconds: 280),
                pageBuilder: (_, _, _) => Builder(
                  builder: (context) => MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(disableAnimations: still),
                    child: const Align(
                      alignment: Alignment.bottomRight,
                      child: HaloHero(
                        tag: 'face',
                        child: SizedBox(width: 36, height: 36),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            child: const HaloHero(
              tag: 'face',
              child: SizedBox(key: _box, width: 44, height: 44),
            ),
          ),
        ),
      ),
      still: still,
    );

    testWidgets('it flies, and lands on the header face', (t) async {
      await t.pumpWidget(pages(still: false));
      await t.tap(find.byKey(_box));
      await t.pump();
      await t.pump(const Duration(milliseconds: 140));
      // a shuttle in the overlay while it flies: the face twice
      expect(_face, findsNWidgets(2));
      final mid = t.getRect(_face.last);
      await t.pumpAndSettle();
      expect(_face, findsOneWidget);
      final end = t.getRect(_face);
      expect(end.size, const Size(36, 36));
      expect(mid, isNot(end));
    });

    testWidgets('reduced motion: no flight at all', (t) async {
      await t.pumpWidget(pages(still: true));
      await t.tap(find.byKey(_box));
      await t.pump();
      await t.pump(const Duration(milliseconds: 140));
      expect(_face, findsOneWidget);
      await t.pumpAndSettle();
      expect(_face, findsOneWidget);
    });
  });

  group('our bubble rises from the composer', () {
    Widget bubble({
      required bool active,
      bool still = false,
      TextDirection dir = TextDirection.ltr,
      double text = 1,
    }) => _app(
      Align(
        alignment: Alignment.bottomRight,
        child: BubbleEntrance(
          isOut: true,
          active: active,
          child: const SizedBox(key: _box, width: 120, height: 40),
        ),
      ),
      still: still,
      dir: dir,
      text: text,
    );

    for (final dir in TextDirection.values) {
      for (final text in [1.0, 2.0]) {
        testWidgets('it moves and ends where it rests ($dir, x$text)', (
          t,
        ) async {
          await t.pumpWidget(bubble(active: false, dir: dir, text: text));
          final rest = t.getRect(find.byKey(_box));
          await t.pumpWidget(const SizedBox());
          await t.pumpWidget(bubble(active: true, dir: dir, text: text));
          await t.pump(const Duration(milliseconds: 60));
          final mid = _paint(t, find.byKey(_box)).getTranslation();
          expect(mid.y, greaterThan(rest.top));
          // laid out at its place from the first frame: only paint moves
          expect(t.renderObject<RenderBox>(find.byKey(_box)).size, rest.size);
          await t.pumpAndSettle();
          expect(t.getRect(find.byKey(_box)), rest);
        });
      }
    }

    testWidgets('it rises on the house spring, a hair past at most', (t) async {
      await t.pumpWidget(bubble(active: false));
      final rest = t.getRect(find.byKey(_box)).top;
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(bubble(active: true));
      final ys = <double>[];
      for (var ms = 0; ms <= 320; ms += 10) {
        await t.pump(const Duration(milliseconds: 10));
        ys.add(_paint(t, find.byKey(_box)).getTranslation().y);
      }
      // 0.6.3's feel: 50 ms in, most of the rise is still to come
      expect(ys[4] - rest, greaterThan(20));
      for (final y in ys) {
        expect(y, greaterThanOrEqualTo(rest - 1.5));
      }
      expect(kBubbleInTime, const Duration(milliseconds: 300));
    });

    // 0.6.3's amber glow on the way in, gone once it rests
    List<BoxShadow> glow(WidgetTester t) {
      final box = t.widget<DecoratedBox>(
        find
            .descendant(
              of: find.byType(BubbleEntrance),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      return (box.decoration as BoxDecoration).boxShadow ?? const [];
    }

    testWidgets('a glow on its way in, none at rest', (t) async {
      await t.pumpWidget(bubble(active: true));
      await t.pump(const Duration(milliseconds: 60));
      expect(glow(t), isNotEmpty);
      await t.pumpAndSettle();
      expect(glow(t), isEmpty);
    });

    testWidgets('reduced motion: no glow', (t) async {
      await t.pumpWidget(bubble(active: true, still: true));
      await t.pump(const Duration(milliseconds: 60));
      expect(glow(t), isEmpty);
    });

    testWidgets('reduced motion: there at once, no movement', (t) async {
      await t.pumpWidget(bubble(active: false, still: true));
      final rest = t.getRect(find.byKey(_box));
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(bubble(active: true, still: true));
      expect(t.getRect(find.byKey(_box)), rest);
      expect(
        t.widget<Opacity>(
          find.ancestor(of: find.byKey(_box), matching: find.byType(Opacity)).first,
        ).opacity,
        1,
      );
      await t.pump(const Duration(milliseconds: 60));
      expect(t.getRect(find.byKey(_box)), rest);
      await t.pumpAndSettle();
      expect(t.getRect(find.byKey(_box)), rest);
    });
  });

  group('the tick turns from clock to delivered', () {
    Widget mark(bool sent, {bool still = false}) => _app(
      Center(
        child: TickSwap(
          child: sent
              ? const SizedBox(key: ValueKey('tick'), width: 7, height: 11)
              : const SizedBox(key: ValueKey('clock'), width: 10, height: 10),
        ),
      ),
      still: still,
    );

    testWidgets('the tick grows in as the clock fades', (t) async {
      await t.pumpWidget(mark(false));
      final clock = t.getRect(find.byKey(const ValueKey('clock')));
      await t.pumpWidget(mark(true));
      await t.pump(const Duration(milliseconds: 60));
      final s = t.widget<ScaleTransition>(
        find.ancestor(
          of: find.byKey(const ValueKey('tick')),
          matching: find.byType(ScaleTransition),
        ),
      );
      expect(s.scale.value, inExclusiveRange(0.6, 1));
      await t.pumpAndSettle();
      expect(find.byKey(const ValueKey('clock')), findsNothing);
      // the tick rests where the clock stood, centred on it
      expect(
        t.getRect(find.byKey(const ValueKey('tick'))).center,
        clock.center,
      );
    });

    testWidgets('reduced motion: a crossfade only', (t) async {
      await t.pumpWidget(mark(false, still: true));
      await t.pumpWidget(mark(true, still: true));
      await t.pump(const Duration(milliseconds: 60));
      expect(
        find.ancestor(
          of: find.byKey(const ValueKey('tick')),
          matching: find.byType(ScaleTransition),
        ),
        findsNothing,
      );
      await t.pumpAndSettle();
    });

    Widget tick(bool delivered, {bool still = false}) => _app(
      Center(
        child: SentTick(
          delivered: delivered,
          deliveredLabel: 'Delivered',
          color: Colors.white,
          labelStyle: const TextStyle(fontSize: 9),
        ),
      ),
      still: still,
    );

    double nod(WidgetTester t) => t
        .widget<Transform>(
          find
              .descendant(
                of: find.byType(SentTick),
                matching: find.byType(Transform),
              )
              .first,
        )
        .transform
        .getMaxScaleOnAxis();

    testWidgets('delivered: one small nod, no overshoot', (t) async {
      await t.pumpWidget(tick(false));
      await t.pumpWidget(tick(true));
      var most = 0.0;
      for (var ms = 0; ms <= 260; ms += 10) {
        await t.pump(const Duration(milliseconds: 10));
        final s = nod(t);
        expect(s, greaterThanOrEqualTo(0.999));
        most = s > most ? s : most;
      }
      expect(most, greaterThan(1.05));
      await t.pumpAndSettle();
      expect(nod(t), moreOrLessEquals(1));
    });

    testWidgets('reduced motion: no nod', (t) async {
      await t.pumpWidget(tick(false, still: true));
      await t.pumpWidget(tick(true, still: true));
      await t.pump(const Duration(milliseconds: 40));
      expect(nod(t), moreOrLessEquals(1));
      await t.pumpAndSettle();
    });
  });

  group('the held bubble: the bar rises, the rest dims', () {
    Widget pop({bool still = false, bool closing = false}) => _app(
      Stack(
        children: [
          Positioned.fill(child: MenuBackdrop(closing: closing)),
          Center(
            child: MenuPop(
              fromRight: true,
              rise: kBarRise,
              closing: closing,
              child: const SizedBox(key: _box, width: 200, height: 52),
            ),
          ),
        ],
      ),
      still: still,
    );

    testWidgets('the bar fades and rises into place', (t) async {
      await t.pumpWidget(
        _app(const Center(child: SizedBox(key: _box, width: 200, height: 52))),
      );
      final rest = t.getRect(find.byKey(_box));
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(pop());
      await t.pump(const Duration(milliseconds: 60));
      final mid = t.getRect(find.byKey(_box));
      expect(mid.bottom, greaterThan(rest.bottom));

      // eased out: past its place never, on its way all the time
      for (var ms = 0; ms <= 260; ms += 10) {
        await t.pump(const Duration(milliseconds: 10));
        expect(
          t.getRect(find.byKey(_box)).bottom,
          greaterThanOrEqualTo(rest.bottom - 0.01),
        );
      }
      await t.pumpAndSettle();
      expect(t.getRect(find.byKey(_box)), rest);
    });

    testWidgets('reduced motion: the bar fades in where it rests', (t) async {
      await t.pumpWidget(
        _app(
          const Center(child: SizedBox(key: _box, width: 200, height: 52)),
          still: true,
        ),
      );
      final rest = t.getRect(find.byKey(_box));
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(pop(still: true));
      await t.pump(const Duration(milliseconds: 60));
      expect(t.getRect(find.byKey(_box)), rest);
      await t.pumpAndSettle();
      expect(t.getRect(find.byKey(_box)), rest);
    });
  });

  group('a chat moving up the list', () {
    Widget list(List<String> order, {bool still = false}) => _app(
      ListView(
        children: [
          for (final (i, id) in order.indexed)
            ShiftInPlace(
              key: ValueKey(id),
              index: i,
              child: SizedBox(height: 60, child: Text(id)),
            ),
        ],
      ),
      still: still,
    );

    testWidgets('its first frame in the new place is drawn where it was', (
      t,
    ) async {
      await t.pumpWidget(list(['a', 'b', 'c']));
      final was = t.getTopLeft(find.text('c')).dy;
      await t.pumpWidget(list(['c', 'a', 'b']));
      // the very frame of the change: c has not jumped to the top yet
      expect(t.getTopLeft(find.text('c')).dy, moreOrLessEquals(was));
      var last = was;
      for (var ms = 0; ms <= 260; ms += 10) {
        await t.pump(const Duration(milliseconds: 10));
        final y = t.getTopLeft(find.text('c')).dy;
        // on its way up only, never past the top
        expect(y, lessThanOrEqualTo(last + 0.01));
        expect(y, greaterThanOrEqualTo(-0.01));
        last = y;
      }
      await t.pumpAndSettle();
      expect(t.getTopLeft(find.text('c')).dy, 0);
      expect(t.getTopLeft(find.text('a')).dy, 60);
    });

    testWidgets('reduced motion: in its place at once', (t) async {
      await t.pumpWidget(list(['a', 'b', 'c'], still: true));
      await t.pumpWidget(list(['c', 'a', 'b'], still: true));
      expect(t.getTopLeft(find.text('c')).dy, 0);
      await t.pump(const Duration(milliseconds: 16));
      expect(t.getTopLeft(find.text('c')).dy, 0);
      expect(kShiftTime.inMilliseconds, inInclusiveRange(150, 250));
    });
  });
  group('a photo opens out of its bubble and back', () {
    final image = MemoryImage(
      base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAQAAAADCAIAAAA7ljmRAAAAEElEQVR4nGP4Oo8bjhhwcgCFmhNpSPXr6AAAAABJRU5ErkJggg==',
      ),
    );
    const thumb = Key('thumb');

    Future<Rect> open(WidgetTester t, {required bool still}) async {
      final m = t.binding.defaultBinaryMessenger;
      m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
      addTearDown(
        () => m.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      await t.pumpWidget(
        _app(
          Center(
            child: Builder(
              builder: (context) => GestureDetector(
                key: thumb,
                onTap: () =>
                    openPhotoImage(context, image, tag: 'p', radius: 12),
                child: HaloHero(
                  tag: 'p',
                  child: SizedBox(
                    width: 120,
                    height: 90,
                    child: Image(image: image, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
          ),
          still: still,
        ),
      );
      final rest = t.getRect(find.byKey(thumb));
      await t.runAsync(
        () => precacheImage(image, t.element(find.byKey(thumb))),
      );
      await t.tap(find.byKey(thumb));
      await t.pump();
      await t.pump();
      return rest;
    }

    testWidgets('it flies out, and back into the same place', (t) async {
      final rest = await open(t, still: false);
      await t.pump(const Duration(milliseconds: 100));
      // the shuttle's corners, between the bubble's and none
      expect(find.byType(ClipRRect), findsWidgets);
      await t.pumpAndSettle();
      expect(find.byType(PhotoViewer), findsOneWidget);
      await t.tapAt(const Offset(20, 20));
      await t.pump(kDoubleTapTimeout);
      await t.pumpAndSettle();
      expect(find.byType(PhotoViewer), findsNothing);
      expect(t.getRect(find.byKey(thumb)), rest);
    });

    testWidgets('reduced motion: no flight, there at once', (t) async {
      await open(t, still: true);
      await t.pump();
      expect(t.binding.transientCallbackCount, 0);
      expect(find.byType(PhotoViewer), findsOneWidget);
      await t.tapAt(const Offset(20, 20));
      await t.pump(kDoubleTapTimeout);
      await t.pumpAndSettle();
    });
  });
}
