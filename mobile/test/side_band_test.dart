// SPDX-License-Identifier: GPL-3.0-or-later
// a phone on its side with a cutout at the left and its buttons at the
// right: the strips the app keeps clear of them are page coloured beside
// a page and black beside a viewer, and nothing moves for it
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/app_shell.dart';
import 'package:kryfo/lock_guard.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/photo_viewer.dart';
import 'package:kryfo/widgets/video_viewer.dart';

import 'bars_check.dart';

final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAQAAAADCAIAAAA7ljmRAAAAEElEQVR4nGP4Oo8bjhhwcgCFmhNpSPXr6AAAAABJRU5ErkJggg==',
);

final _nav = GlobalKey<NavigatorState>();

void _quiet(WidgetTester t) {
  final m = t.binding.defaultBinaryMessenger;
  const secure = MethodChannel('halo/platform');
  const video = MethodChannel('kryfo/video');
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  m.setMockMethodCallHandler(secure, (_) async => null);
  m.setMockMethodCallHandler(video, (c) async {
    switch (c.method) {
      case 'open':
        return {'id': 7, 'w': 640, 'h': 360, 'ms': 8000};
      case 'state':
        return {'ms': 0, 'playing': false, 'done': false};
    }
    return null;
  });
  final was = videoGuard;
  videoGuard = LockGuard(isLocked: () => false);
  addTearDown(() {
    videoGuard = was;
    m.setMockMethodCallHandler(SystemChannels.platform, null);
    m.setMockMethodCallHandler(secure, null);
    m.setMockMethodCallHandler(video, null);
  });
}

class _Home extends StatelessWidget {
  final ImageProvider image;
  const _Home(this.image);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Chats')),
    body: Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            key: const ValueKey('photo'),
            onTap: () => openPhotoImage(context, image, tag: 'p'),
            child: Hero(
              tag: 'p',
              child: SizedBox(
                width: 120,
                height: 90,
                child: Image(image: image, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(width: 24),
          GestureDetector(
            key: const ValueKey('video'),
            behavior: HitTestBehavior.opaque,
            onTap: () => openVideo(context, path: '/nowhere/clip.mp4'),
            child: const SizedBox(width: 120, height: 90),
          ),
        ],
      ),
    ),
  );
}

// a screen that goes away says so after its last frame: one more paints it
Future<ui.Image> _shot(WidgetTester t) async {
  final root = t.binding.renderViews.first;
  for (var i = 0; i < 3 && (i == 0 || root.debugNeedsPaint); i++) {
    await t.pump();
  }
  return (await t.runAsync(
    () => captureImage(t.element(find.byType(MaterialApp))),
  ))!;
}

// the colour at logical [x], halfway down
Future<Color> _at(WidgetTester t, double x) async {
  final img = await _shot(t);
  final r = img.width / t.view.physicalSize.width * t.view.devicePixelRatio;
  final bytes = (await t.runAsync(
    () => img.toByteData(format: ui.ImageByteFormat.rawRgba),
  ))!;
  final px = (x * r).round(), py = img.height ~/ 2;
  final i = (py * img.width + px) * 4;
  final c = Color.fromARGB(
    bytes.getUint8(i + 3),
    bytes.getUint8(i),
    bytes.getUint8(i + 1),
    bytes.getUint8(i + 2),
  );
  img.dispose();
  return c;
}

Future<Color> _left(WidgetTester t) => _at(t, 10);
Future<Color> _right(WidgetTester t) =>
    _at(t, t.view.physicalSize.width / t.view.devicePixelRatio - 10);

// before and after pictures for the notes, only when asked
Future<void> _save(WidgetTester t, String name) async {
  final dir = Platform.environment['EDGE_SHOTS'];
  if (dir == null) return;
  final img = await _shot(t);
  final png = (await t.runAsync(
    () => img.toByteData(format: ui.ImageByteFormat.png),
  ))!;
  File('$dir/$name.png').writeAsBytesSync(Uint8List.sublistView(png));
  img.dispose();
}

Future<void> _pump(WidgetTester t, MemoryImage image) async {
  _quiet(t);
  barsPhone(t, nav: buttonBar, landscape: true, status: statusTall);
  await t.pumpWidget(
    haloAppShell(
      navigatorKey: _nav,
      home: _Home(image),
      lock: (n) => n,
      locale: const Locale('en'),
    ),
  );
  await t.runAsync(() => precacheImage(image, t.element(find.byType(_Home))));
  await t.pumpAndSettle();
}

const _black = Color(0xFF000000);

void main() {
  late MemoryImage image;
  setUp(() {
    image = MemoryImage(_png);
    HaloColors.setLight(true);
  });
  tearDown(() => HaloColors.setLight(false));

  testWidgets('beside a page the strips are page coloured', (t) async {
    await _pump(t, image);
    expect(Bars.of(t).left, statusTall);
    expect(Bars.of(t).right, buttonBar);
    expect(await _left(t), HaloColors.surface);
    expect(await _right(t), HaloColors.surface);
    await _save(t, 'page-light');
  });

  testWidgets('the photo viewer is black to both edges, nothing moved', (
    t,
  ) async {
    await _pump(t, image);
    await t.tap(find.byKey(const ValueKey('photo')));
    await t.pumpAndSettle();
    expect(find.byType(PhotoViewer), findsOneWidget);
    await _save(t, 'photo-viewer-light');
    expect(await _left(t), _black);
    expect(await _right(t), _black);
    // the viewer itself still starts and ends inside the strips
    final box = t.getRect(find.byType(PhotoViewer));
    expect(box.left, statusTall);
    expect(box.right, t.view.physicalSize.width / 3 - buttonBar);

    // a pull thins the black, the strips with it
    final g = await t.startGesture(t.getCenter(find.byType(PhotoViewer)));
    await g.moveBy(const Offset(0, 60));
    await g.moveBy(const Offset(0, 60));
    await t.pump();
    final pulled = await _left(t);
    expect(pulled, isNot(_black));
    expect(pulled, isNot(HaloColors.surface));
    await g.moveBy(const Offset(0, -120));
    await g.up();
    await t.pumpAndSettle();
    expect(await _left(t), _black);

    // a page over it takes the strips back
    _nav.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('over')),
      ),
    );
    await t.pumpAndSettle();
    expect(await _left(t), HaloColors.surface);
    _nav.currentState!.pop();
    await t.pumpAndSettle();
    expect(await _left(t), _black);

    // a sheet over it leaves them black
    showModalBottomSheet<void>(
      context: _nav.currentContext!,
      builder: (_) => const SizedBox(height: 120),
    );
    await t.pumpAndSettle();
    expect(await _left(t), _black);
    _nav.currentState!.pop();
    await t.pumpAndSettle();

    // closed, they are the page's again
    _nav.currentState!.pop();
    await t.pumpAndSettle();
    expect(find.byType(PhotoViewer), findsNothing);
    expect(await _left(t), HaloColors.surface);
    expect(await _right(t), HaloColors.surface);
  });

  testWidgets('the video viewer is black to both edges', (t) async {
    await _pump(t, image);
    await t.tap(find.byKey(const ValueKey('video')));
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    await t.pump(const Duration(milliseconds: 600));
    await _save(t, 'video-viewer-light');
    expect(await _left(t), _black);
    expect(await _right(t), _black);
    _nav.currentState!.pop();
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(await _left(t), HaloColors.surface);
  });

  testWidgets('the lock over a viewer has page coloured strips', (t) async {
    await _pump(t, image);
    await t.tap(find.byKey(const ValueKey('photo')));
    await t.pumpAndSettle();
    expect(await _left(t), _black);
    lockState.openForTest(enabled: true);
    lockState.lock();
    addTearDown(() {
      lockState.openForTest();
      lockState.liftForTest();
    });
    await t.pump();
    expect(await _left(t), HaloColors.surface);
    lockState.liftForTest();
    await t.pump();
    expect(await _left(t), _black);
  });
}
