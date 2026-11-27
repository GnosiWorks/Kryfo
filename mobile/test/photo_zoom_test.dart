// SPDX-License-Identifier: GPL-3.0-or-later
// a zoomed photo grows past its own box to the whole screen: the screen
// clips it, not the box it fits at 1x. at 1x it sits where it always did,
// a pan stops at its edges, and a pull still closes it
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/photo_viewer.dart';
import 'package:kryfo/widgets/photo_zoom.dart';

Widget host(Widget child, {bool still = false}) => MaterialApp(
  builder: (ctx, c) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: still),
    child: c!,
  ),
  home: Scaffold(body: Center(child: child)),
);

void quiet(WidgetTester t) {
  final m = t.binding.defaultBinaryMessenger;
  const secure = MethodChannel('halo/platform');
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  m.setMockMethodCallHandler(secure, (_) async => null);
  addTearDown(() {
    m.setMockMethodCallHandler(SystemChannels.platform, null);
    m.setMockMethodCallHandler(secure, null);
  });
}

class _Thumb extends StatelessWidget {
  final ImageProvider image;
  const _Thumb(this.image);
  @override
  Widget build(BuildContext context) => GestureDetector(
    key: const ValueKey('thumb'),
    onTap: () => openPhotoImage(context, image, tag: 'p', radius: 12),
    child: Hero(
      tag: 'p',
      child: SizedBox(
        width: 120,
        height: 90,
        child: Image(image: image, fit: BoxFit.cover),
      ),
    ),
  );
}

Future<MemoryImage> picture(WidgetTester t, int w, int h) async =>
    (await t.runAsync(() async {
      final rec = ui.PictureRecorder();
      Canvas(rec).drawRect(
        Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
        Paint()..color = const Color(0xff336699),
      );
      final img = await rec.endRecording().toImage(w, h);
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      return MemoryImage(png!.buffer.asUint8List());
    }))!;

// a phone: 360 by 740, a bar above, a thinner one below
const _screen = Size(360, 740);
void phone(WidgetTester t) {
  t.view.physicalSize = const Size(720, 1480);
  t.view.devicePixelRatio = 2;
  t.view.padding = const FakeViewPadding(top: 60, bottom: 30);
  addTearDown(t.view.reset);
}

Future<void> open(
  WidgetTester t,
  MemoryImage image, {
  bool still = false,
}) async {
  quiet(t);
  phone(t);
  await t.pumpWidget(host(_Thumb(image), still: still));
  final ctx = t.element(find.byType(_Thumb));
  await t.runAsync(() => precacheImage(image, ctx));
  await t.tap(find.byKey(const ValueKey('thumb')));
  await t.pumpAndSettle();
}

RenderBox shown(WidgetTester t) => t.renderObject<RenderBox>(
  find.descendant(
    of: find.byType(PhotoViewer),
    matching: find.byType(RawImage),
  ),
);

Rect onScreen(RenderBox b) =>
    MatrixUtils.transformRect(b.getTransformTo(null), Offset.zero & b.size);

// every clip between the photo and the screen
List<Rect> clips(RenderObject b) {
  final out = <Rect>[];
  for (RenderObject? o = b.parent; o != null; o = o.parent) {
    if (o is RenderClipRect || o is RenderClipRRect || o is RenderClipPath) {
      out.add(onScreen(o as RenderBox));
    }
  }
  return out;
}

// what of the photo can be seen: its box, cut by every clip and the screen
Rect seen(WidgetTester t) {
  final b = shown(t);
  var r = onScreen(b).intersect(Offset.zero & _screen);
  for (final c in clips(b)) {
    r = r.intersect(c);
  }
  return r;
}

TransformationController zoomOf(WidgetTester t) => t
    .widget<InteractiveViewer>(find.byType(InteractiveViewer))
    .transformationController!;

Future<void> pinch(WidgetTester t, Offset at, double from, double to) async {
  final a = await t.startGesture(at - Offset(from, 0));
  final b = await t.startGesture(at + Offset(from, 0), pointer: 7);
  await t.pump();
  for (var i = 1; i <= 10; i++) {
    final d = from + (to - from) * i / 10;
    await a.moveTo(at - Offset(d, 0));
    await b.moveTo(at + Offset(d, 0));
    await t.pump(const Duration(milliseconds: 16));
  }
  await a.up();
  await b.up();
  await t.pumpAndSettle();
}

Future<void> doubleTap(WidgetTester t, Offset at) async {
  await t.tapAt(at);
  await t.pump(const Duration(milliseconds: 60));
  await t.tapAt(at);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('at 1x it sits in the safe area as it always did', (t) async {
    await open(t, await picture(t, 900, 1200));
    // 695 tall between the bars, a 3:4 photo 360 wide is 480 tall
    expect(onScreen(shown(t)), const Rect.fromLTWH(0, 30 + 107.5, 360, 480));
    expect(zoomOf(t).value, Matrix4.identity());
  });

  testWidgets('a pinch grows it past its box to the whole screen', (t) async {
    await open(t, await picture(t, 900, 1200));
    final fit = onScreen(shown(t));
    await pinch(t, const Offset(180, 380), 40, 140);
    expect(zoomOf(t).value.getMaxScaleOnAxis(), greaterThan(2));
    final r = seen(t);
    expect(r.height, greaterThan(fit.height + 100));
    expect(r.size, _screen, reason: 'it fills the screen');
    // the screen clips it, nothing smaller
    for (final c in clips(shown(t))) {
      expect(c.width, greaterThanOrEqualTo(_screen.width));
      expect(c.height, greaterThanOrEqualTo(_screen.height));
    }
  });

  testWidgets('a double tap zooms past the box too', (t) async {
    await open(t, await picture(t, 900, 1200));
    final fit = onScreen(shown(t));
    await doubleTap(t, fit.center + const Offset(40, 60));
    expect(zoomOf(t).value.getMaxScaleOnAxis(), closeTo(2.5, 0.01));
    expect(seen(t).size, _screen);
  });

  testWidgets('a pan stops at the photo edges, never into the black', (
    t,
  ) async {
    await open(t, await picture(t, 900, 1200));
    await doubleTap(t, const Offset(180, 380));
    for (final d in const [
      Offset(600, 0),
      Offset(0, 900),
      Offset(-1200, 0),
      Offset(0, -1800),
    ]) {
      await t.dragFrom(const Offset(180, 380), d);
      await t.pumpAndSettle();
      final r = onScreen(shown(t));
      expect(r.left, lessThanOrEqualTo(0.01));
      expect(r.top, lessThanOrEqualTo(0.01));
      expect(r.right, greaterThanOrEqualTo(_screen.width - 0.01));
      expect(r.bottom, greaterThanOrEqualTo(_screen.height - 0.01));
    }
    // panned to the far side, its edge is at the screen's edge
    await t.dragFrom(const Offset(180, 380), const Offset(-1200, 0));
    await t.pumpAndSettle();
    expect(onScreen(shown(t)).right, closeTo(_screen.width, 0.5));
  });

  testWidgets('a wide photo zoomed keeps covering its box and the screen '
      'holds it', (t) async {
    await open(t, await picture(t, 1200, 400));
    final fit = onScreen(shown(t));
    await doubleTap(t, fit.center);
    await t.dragFrom(const Offset(180, 380), const Offset(0, 900));
    await t.pumpAndSettle();
    final r = onScreen(shown(t));
    expect(r.top, lessThanOrEqualTo(fit.top + 0.01));
    expect(r.bottom, greaterThanOrEqualTo(fit.bottom - 0.01));
    expect(r.bottom, lessThanOrEqualTo(_screen.height + 0.01));
    // and it shows taller than its 1x box
    expect(seen(t).height, greaterThan(fit.height * 2));
  });

  testWidgets('back at 1x a pull on the black closes it', (t) async {
    await open(t, await picture(t, 1200, 400));
    await doubleTap(t, const Offset(180, 380));
    await doubleTap(t, const Offset(180, 380));
    expect(zoomOf(t).value.getMaxScaleOnAxis(), closeTo(1, 0.001));
    await t.dragFrom(const Offset(180, 120), const Offset(0, 220));
    await t.pumpAndSettle();
    expect(find.byType(PhotoViewer), findsNothing);
  });

  testWidgets('a quick pull anywhere wins over the pinch and closes it', (
    t,
  ) async {
    await open(t, await picture(t, 1200, 400));
    for (final at in const [Offset(180, 120), Offset(180, 380)]) {
      expect(find.byType(PhotoViewer), findsOneWidget);
      // big steps: the pinch's slop is passed on the first move too
      final g = await t.startGesture(at);
      for (var i = 0; i < 4; i++) {
        await g.moveBy(const Offset(0, 60));
        await t.pump();
      }
      await g.up();
      await t.pumpAndSettle();
      expect(find.byType(PhotoViewer), findsNothing);
      if (at.dy < 300) {
        await t.tap(find.byKey(const ValueKey('thumb')));
        await t.pumpAndSettle();
      }
    }
  });

  testWidgets('reduced motion: a double tap zooms at once', (t) async {
    await open(t, await picture(t, 900, 1200), still: true);
    await t.tapAt(const Offset(180, 380));
    await t.pump(const Duration(milliseconds: 60));
    await t.tapAt(const Offset(180, 380));
    await t.pump();
    expect(zoomOf(t).value.getMaxScaleOnAxis(), closeTo(2.5, 0.01));
    expect(t.binding.transientCallbackCount, 0);
    await t.pump(kDoubleTapTimeout);
  });

  test('keepOnPhoto leaves 1x alone and pins a pan to the edges', () {
    const view = Size(360, 740);
    const box = Rect.fromLTWH(0, 137.5, 360, 480);
    expect(keepOnPhoto(Matrix4.identity(), view, box), Matrix4.identity());
    final far = Matrix4.identity()
      ..translateByDouble(500, 500, 0, 1)
      ..scaleByDouble(2, 2, 1, 1);
    final t = keepOnPhoto(far, view, box).getTranslation();
    // 720 wide: its left at the screen's; 960 tall: its top at the screen's
    expect(t.x, 0);
    expect(t.y + 137.5 * 2, 0);
  });
}
