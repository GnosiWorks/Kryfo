// SPDX-License-Identifier: GPL-3.0-or-later
// the 0.6.4 design pass: the hand-drawn icons, the doodle wallpaper, the
// seal line at the top of a new chat and the verified seal
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/atmosphere.dart';
import 'package:kryfo/doodle.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/hand_icons.dart';
import 'package:kryfo/widgets/nav_bar.dart';
import 'package:kryfo/widgets/seal_mark.dart';
import 'package:kryfo/widgets/stroke_icon.dart';

import 'narrow_settings.dart' show loadAppFonts;

Widget host(
  Widget child, {
  bool still = false,
  TextDirection dir = TextDirection.ltr,
  double scale = 1,
}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(
      size: const Size(412, 800),
      disableAnimations: still,
      textScaler: TextScaler.linear(scale),
    ),
    child: Directionality(
      textDirection: dir,
      child: Scaffold(body: child),
    ),
  ),
);

double _lum(Color c) {
  double ch(double v) =>
      v <= 0.03928 ? v / 12.92 : ((v + 0.055) / 1.055) * ((v + 0.055) / 1.055);
  return 0.2126 * ch(c.r) + 0.7152 * ch(c.g) + 0.0722 * ch(c.b);
}

double _ratio(Color a, Color b) {
  final x = _lum(a), y = _lum(b);
  return (x > y ? x + 0.05 : y + 0.05) / (x > y ? y + 0.05 : x + 0.05);
}

const _all = [
  Hand.chats,
  Hand.tools,
  Hand.support,
  Hand.me,
  Hand.search,
  Hand.settings,
  Hand.add,
  Hand.back,
  Hand.more,
  Hand.plus,
  Hand.file,
  Hand.camera,
  Hand.sticker,
  Hand.mic,
  Hand.send,
  Hand.lock,
];

void main() {
  tearDown(() => HaloColors.setLight(false));

  group('hand-drawn icons', () {
    test('all sixteen parse and stay on the 24 grid', () {
      for (final g in _all) {
        for (final d in [...g.paths, ...g.inner]) {
          final b = parseSvgPath(d).getBounds();
          expect(b.left, greaterThanOrEqualTo(0));
          expect(b.top, greaterThanOrEqualTo(0));
          expect(b.right, lessThanOrEqualTo(24));
          expect(b.bottom, lessThanOrEqualTo(24));
        }
      }
    });

    test('the five with an inner line', () {
      final inner = {for (final g in _all) g: g.inner.isNotEmpty};
      expect(inner.values.where((v) => v).length, 5);
      for (final g in [Hand.chats, Hand.support, Hand.search, Hand.camera]) {
        expect(inner[g], isTrue);
      }
    });

    testWidgets('the bar draws them, and back turns in rtl', (t) async {
      await t.pumpWidget(
        host(
          Column(
            children: [
              HaloNavBar(active: HaloTab.chats, onPick: (_) {}),
              const HandIcon(
                Hand.back,
                color: Color(0xFFFFFFFF),
                pointing: true,
              ),
            ],
          ),
          dir: TextDirection.rtl,
        ),
      );
      await t.pumpAndSettle();
      expect(find.byType(HandIcon), findsNWidgets(5));
      expect(
        find.descendant(
          of: find.byType(HandIcon).last,
          matching: find.byType(Transform),
        ),
        findsOneWidget,
      );
    });
  });

  group('doodle wallpaper', () {
    test('one more pattern, read back by name', () {
      expect(atmoFromName('doodle'), Atmo.doodle);
      expect(atmoIsPattern(Atmo.doodle), isTrue);
      expect(atmoLabel(Atmo.doodle), 'Doodle');
    });

    test('about 1.1 to 1 on the ground, dark and light', () {
      expect(doodleInk(), const Color(0xFF1C1813));
      final dark = _ratio(doodleInk(), HaloColors.ink);
      expect(dark, inInclusiveRange(1.05, 1.2));
      HaloColors.setLight(true);
      final light = _ratio(doodleInk(), HaloColors.ink);
      expect(light, inInclusiveRange(1.05, 1.3));
    });

    test('paints a screen and a swatch', () {
      for (final scale in [1.0, 0.55]) {
        final rec = ui.PictureRecorder();
        PatternPainter(
          Atmo.doodle,
          scale: scale,
        ).paint(Canvas(rec), const Size(412, 900));
        rec.endRecording().dispose();
      }
    });
  });

  group('seal line', () {
    Widget line(VoidCallback done) => Stack(
      children: [
        Positioned(top: 10, left: 16, right: 16, child: SealLine(onDone: done)),
      ],
    );

    double opacity(WidgetTester t) => t
        .widget<Opacity>(
          find.descendant(
            of: find.byType(SealLine),
            matching: find.byType(Opacity),
          ),
        )
        .opacity;

    testWidgets('drops in, stays 2 s, gone at 2440 ms', (t) async {
      var done = 0;
      await t.pumpWidget(host(line(() => done++)));
      expect(find.text(l10n.chatSealLine), findsOneWidget);
      expect(opacity(t), 0);
      await t.pump(const Duration(milliseconds: 100));
      expect(opacity(t), inExclusiveRange(0.5, 1));
      await t.pump(const Duration(milliseconds: 140));
      expect(opacity(t), closeTo(1, 0.001));
      await t.pump(const Duration(milliseconds: 1990));
      expect(opacity(t), 1);
      await t.pump(const Duration(milliseconds: 10));
      await t.pump(const Duration(milliseconds: 100));
      expect(opacity(t), inExclusiveRange(0, 1));
      await t.pump(const Duration(milliseconds: 110));
      expect(done, 1);
    });

    testWidgets('reduced motion: whole at once, 2 s, no fade', (t) async {
      var done = 0;
      await t.pumpWidget(host(line(() => done++), still: true));
      expect(opacity(t), 1);
      await t.pump(const Duration(milliseconds: 1990));
      expect(opacity(t), 1);
      await t.pump(const Duration(milliseconds: 20));
      expect(done, 1);
    });

    testWidgets('takes no touch, fits rtl and 200% text', (t) async {
      await t.pumpWidget(host(line(() {}), dir: TextDirection.rtl, scale: 2));
      await t.pump(const Duration(milliseconds: 300));
      expect(t.takeException(), isNull);
      expect(
        find.ancestor(
          of: find.byType(SealMark),
          matching: find.byType(IgnorePointer),
        ),
        findsWidgets,
      );
      // the seal leads: on the right in rtl
      final seal = t.getRect(find.byType(SealMark));
      final words = t.getRect(find.text(l10n.chatSealLine));
      expect(seal.left, greaterThan(words.right));
      await t.pump(const Duration(seconds: 3));
    });
  });

  group('verified seal', () {
    SealMark mark(WidgetTester t) => t.widget<SealMark>(find.byType(SealMark));

    testWidgets('edge in 200 ms, then the tick to 240', (t) async {
      await t.pumpWidget(
        host(const Center(child: VerifiedSeal(color: Color(0xFF34D399)))),
      );
      expect(mark(t).edge, 0);
      expect(mark(t).size, 20);
      await t.pump(const Duration(milliseconds: 100));
      expect(mark(t).edge, inExclusiveRange(0, 1));
      expect(mark(t).inner, 0);
      await t.pump(const Duration(milliseconds: 100));
      expect(mark(t).edge, 1);
      await t.pump(const Duration(milliseconds: 40));
      expect(mark(t).inner, 1);
    });

    testWidgets('reduced motion or already there: whole', (t) async {
      await t.pumpWidget(
        host(
          const Center(child: VerifiedSeal(color: Color(0xFF34D399))),
          still: true,
        ),
      );
      expect(mark(t).edge, 1);
      expect(mark(t).inner, 1);
      await t.pumpWidget(
        host(
          const Center(
            child: VerifiedSeal(
              key: ValueKey(2),
              color: Color(0xFF34D399),
              draw: false,
            ),
          ),
        ),
      );
      expect(mark(t).edge, 1);
    });
  });

  group('goldens', () {
    setUpAll(loadAppFonts);
    tearDown(() => setL10nLocale(const Locale('en')));

    // the seal line held, the verified seal drawn, sixteen icons, over the
    // doodle: one board per look
    Future<void> board(
      WidgetTester t,
      String name, {
      bool light = false,
      TextDirection dir = TextDirection.ltr,
      double scale = 1,
    }) async {
      HaloColors.setLight(light);
      t.view.physicalSize = const Size(412, 420);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final key = GlobalKey();
      await t.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(412, 420),
              textScaler: TextScaler.linear(scale),
            ),
            child: Directionality(
              textDirection: dir,
              child: RepaintBoundary(
                key: key,
                child: Material(
                  color: HaloColors.ink,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: PatternPainter(Atmo.doodle),
                        ),
                      ),
                      Positioned(
                        top: 10,
                        left: 16,
                        right: 16,
                        child: SealLine(onDone: () {}),
                      ),
                      Positioned(
                        top: 90,
                        left: 16,
                        right: 16,
                        child: Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          children: [
                            for (final g in _all)
                              HandIcon(g, size: 24, color: HaloColors.text2),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 200,
                        left: 16,
                        child: VerifiedSeal(color: HaloColors.green),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 1000));
      await expectLater(
        find.byKey(key),
        matchesGoldenFile('goldens/design064_$name.png'),
      );
      await t.pump(const Duration(seconds: 2));
    }

    testWidgets('dark', (t) => board(t, 'dark'));
    testWidgets('light', (t) => board(t, 'light', light: true));
    testWidgets('rtl', (t) async {
      setL10nLocale(const Locale('ar'));
      await board(t, 'rtl', dir: TextDirection.rtl);
    });
    testWidgets('large', (t) => board(t, 'large', scale: 2));
  });
}
