// SPDX-License-Identifier: GPL-3.0-or-later
// a picture with see-through parts: once it shows, its blur no longer sits
// under it, so what is see-through shows on a plain ground, never on the
// blur's wash. the png goes as it came, its alpha kept
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/image_strip.dart' show PictureKind, pictureKind;
import 'package:kryfo/photo_blur.dart';
import 'package:kryfo/picture_convert.dart' show photoLaneBytes;
import 'package:kryfo/widgets/sealed_picture.dart';

// a 16x16 png: see-through all round, a red middle at half
Future<Uint8List> _alphaPng() async {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  c.drawRect(
    const Rect.fromLTWH(4, 4, 8, 8),
    Paint()..color = const Color(0x80FF0000),
  );
  final img = await rec.endRecording().toImage(16, 16);
  final b = await img.toByteData(format: ui.ImageByteFormat.png);
  img.dispose();
  return b!.buffer.asUint8List();
}

PhotoBlur _blur() {
  // a teal wash, as a see-through corner over grey reads
  final px = Uint8List(4 * 4 * 4);
  for (var i = 0; i < 16; i++) {
    px.setAll(i * 4, [60, 130, 120, 255]);
  }
  return PhotoBlur.fromPixels(px, 4, 4, width: 16, height: 16);
}

bool _blurDrawn(WidgetTester t) => t
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .any((p) => p.painter is BlurPainter);

void main() {
  tearDown(resetBlursForTest);

  test('a png with alpha goes as it came', () async {
    final png = await _alphaPng();
    final out = await photoLaneBytes(png);
    expect(out, isNotNull);
    expect(pictureKind(out!), PictureKind.png);
    // colour type 6: rgba, the alpha kept
    expect(out[25], 6);
  });

  testWidgets('the blur goes once the picture shows', (t) async {
    final png = await t.runAsync(_alphaPng);
    const path = '/nowhere/alpha.png';
    putBlurForTest(path, _blur());
    await t.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: 160,
              height: 160,
              child: SealedPicture(
                path: path,
                image: MemoryImage(png!),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
    // the blur is there before the picture decodes
    expect(_blurDrawn(t), isTrue);
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await t.pumpAndSettle();
    expect(find.byType(RawImage), findsOneWidget);
    expect(
      t.widget<RawImage>(find.byType(RawImage)).image,
      isNotNull,
      reason: 'the picture decoded',
    );
    expect(_blurDrawn(t), isFalse);
  });
}
