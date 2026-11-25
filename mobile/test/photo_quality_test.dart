// SPDX-License-Identifier: GPL-3.0-or-later
// photo quality: standard draws as every photo was drawn before (1280,
// jpeg 70), light smaller, original keeps a jpeg's own bytes and draws
// anything else at full size. the setting is kept, and the sizes shown are
// the picks' own for original and a drawn share for the others
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/widgets/photo_quality_pick.dart';
import 'package:kryfo/photo_quality.dart';
import 'package:kryfo/photo_sizes.dart';
import 'package:kryfo/picked.dart' show readPickedPhotos;
import 'package:kryfo/picture_convert.dart' show kConvertEdge;
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:shared_preferences/shared_preferences.dart';

final _jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 1, 2, 3, 4]);
// an iso box with a heic brand
final _heic = Uint8List.fromList([
  0, 0, 0, 24, 0x66, 0x74, 0x79, 0x70, 0x68, 0x65, 0x69, 0x63, //
  0, 0, 0, 0, 0x6D, 0x69, 0x66, 0x31, 0x68, 0x65, 0x69, 0x63,
]);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  // what the platform was asked to draw, and a small jpeg back
  final asked = <(int, int)>[];
  Future<Uint8List?> draw(Uint8List b, int edge, int quality) async {
    asked.add((edge, quality));
    return Uint8List.fromList([0xFF, 0xD8, 0xFF, edge ~/ 64]);
  }

  setUp(asked.clear);

  test('standard draws as every photo went before', () async {
    await shrinkTo(_jpeg, PhotoQuality.standard, draw: draw);
    expect(asked, [(1280, 70)]);
  });

  test('light draws smaller', () async {
    await shrinkTo(_jpeg, PhotoQuality.light, draw: draw);
    expect(asked, [(960, 55)]);
    expect(kLightDraw.edge, lessThan(kStandardDraw.edge));
    expect(kLightDraw.quality, lessThan(kStandardDraw.quality));
  });

  test('original keeps a jpeg as it came: the send lane cleans it', () async {
    final out = await shrinkTo(_jpeg, PhotoQuality.original, draw: draw);
    expect(out, same(_jpeg));
    expect(asked, isEmpty);
  });

  test('original draws a heic again, at full size', () async {
    await shrinkTo(_heic, PhotoQuality.original, draw: draw);
    expect(asked, [(kConvertEdge, 92)]);
  });

  test('one the platform cannot draw comes as it was', () async {
    final out = await shrinkTo(
      _jpeg,
      PhotoQuality.light,
      draw: (_, _, _) async => null,
    );
    expect(out, same(_jpeg));
  });

  test('the setting: standard until one is kept', () async {
    expect(await loadPhotoQuality(), PhotoQuality.standard);
    await savePhotoQuality(PhotoQuality.light);
    expect(await loadPhotoQuality(), PhotoQuality.light);
    expect(photoQualityOf('nonsense'), PhotoQuality.standard);
  });

  test('a gallery pick is shrunk at the quality asked for', () async {
    final dir = Directory.systemTemp.createTempSync('quality');
    addTearDown(() => dir.deleteSync(recursive: true));
    final f = File('${dir.path}/a.jpg')..writeAsBytesSync(_jpeg);
    final picked = await readPickedPhotos(
      [XFile(f.path)],
      shrink: (b) => shrinkTo(b, PhotoQuality.light, draw: draw),
      drop: (_) async {},
    );
    expect(picked, hasLength(1));
    expect(asked, [(960, 55)]);
  });

  group('sizes', () {
    Future<Uint8List> shrink(Uint8List b, PhotoQuality q) async =>
        Uint8List(q == PhotoQuality.light ? b.length ~/ 10 : b.length ~/ 4);

    test('original is the picks together; the others drawn', () async {
      final s = await guessSizes(
        [(path: 'a', size: 4000), (path: 'b', size: 8000)],
        shrink: shrink,
        read: (p) async => Uint8List(p == 'a' ? 4000 : 8000),
      );
      expect(s[PhotoQuality.original], 12000);
      expect(s[PhotoQuality.standard], 3000);
      expect(s[PhotoQuality.light], 1200);
    });

    test('past the samples, the rest at the same share', () async {
      final reads = <String>[];
      final s = await guessSizes(
        [for (var i = 0; i < 5; i++) (path: '$i', size: 1000)],
        shrink: shrink,
        read: (p) async {
          reads.add(p);
          return Uint8List(1000);
        },
      );
      expect(reads, hasLength(kSizeSamples));
      expect(s[PhotoQuality.standard], 1250);
      expect(s[PhotoQuality.light], 500);
    });

    test('none read: only original is known', () async {
      final s = await guessSizes(
        [(path: 'a', size: 4000)],
        shrink: shrink,
        read: (_) async => throw const FormatException(),
      );
      expect(s, {PhotoQuality.original: 4000});
    });
  });

  testWidgets('the setting\'s sheet says what each is for and gives one', (
    t,
  ) async {
    PhotoQuality? got;
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PhotoQualitySheet(
            on: PhotoQuality.standard,
            onPick: (q) => got = q,
          ),
        ),
      ),
    );
    for (final q in PhotoQuality.values) {
      expect(find.text(photoQualityName(q)), findsOneWidget);
      expect(find.text(photoQualityLine(q)), findsOneWidget);
    }
    expect(
      t
          .getSemantics(find.byKey(const ValueKey('quality-row-standard')))
          .flagsCollection
          .isSelected,
      Tristate.isTrue,
    );
    await t.tap(find.text(l10n.photoQualityLight));
    expect(got, PhotoQuality.light);
  });
}
