// SPDX-License-Identifier: GPL-3.0-or-later
// one size for every photo: 1280 on the long edge, jpeg 80, drawn again so
// the camera's tags never come along. a size kept by an earlier test build
// is not read. a photo sent as a file is not drawn again: its own pixels,
// only its tags gone
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:kryfo/clean_media.dart' show copyForSend;
import 'package:kryfo/desktop/desk_draw.dart' show deskDrawJpeg;
import 'package:kryfo/image_strip.dart' show photoToSend;
import 'package:kryfo/jpeg_strip.dart' show jpegHasExif;
import 'package:kryfo/photo_quality.dart';
import 'package:kryfo/picked.dart' show readGalleryPicks, shrinkPhoto;
import 'package:kryfo/picture_convert.dart' show photoLaneBytes;
import 'package:shared_preferences/shared_preferences.dart';

final _jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 1, 2, 3, 4]);
final _gps = File('test/fixtures/gallery_gps.jpg').readAsBytesSync();

// what the gallery's copy carries that must not leave
const _traces = [
  'samsung',
  'SM-S918B',
  'R5CW1234XYZ',
  'Owner of this phone',
  '2026:09:12',
  'GPSLatitude',
  'xmpmeta',
  'SEFT',
];

bool _holds(Uint8List b, String s) =>
    latin1.decode(b, allowInvalid: true).contains(s);

Future<(int, int, Uint8List)> _pixels(Uint8List b) async {
  final codec = await ui.instantiateImageCodec(b);
  final img = (await codec.getNextFrame()).image;
  final data = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
  return (img.width, img.height, data!.buffer.asUint8List());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('halo/platform');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  // what the platform was asked to draw; it draws for real, in dart
  final asked = <(int, int)>[];
  setUp(() {
    asked.clear();
    SharedPreferences.setMockInitialValues({});
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method != 'shrinkJpeg') return null;
      final a = call.arguments as Map;
      final edge = a['maxEdge'] as int;
      final q = a['quality'] as int;
      asked.add((edge, q));
      return deskDrawJpeg(a['bytes'] as Uint8List, maxEdge: edge, quality: q);
    });
  });
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('every photo is drawn at 1280, jpeg 80', () async {
    expect(kStandardDraw, (edge: 1280, quality: 80));
    await shrinkPhoto(_jpeg);
    expect(asked, [(1280, 80)]);
  });

  for (final kept in ['original', 'light', 'nonsense']) {
    test('a kept "$kept" from an earlier build is not read', () async {
      SharedPreferences.setMockInitialValues({'kryfo.photo.quality': kept});
      await shrinkPhoto(_jpeg);
      expect(asked, [(1280, 80)]);
    });
  }

  test('a gallery pick and a pasted heic go at the same size', () async {
    final dir = Directory.systemTemp.createTempSync('quality');
    addTearDown(() => dir.deleteSync(recursive: true));
    final f = File('${dir.path}/a.jpg')..writeAsBytesSync(_gps);
    final picked = await readGalleryPicks([XFile(f.path)], drop: (_) async {});
    expect(picked, hasLength(1));
    // a heic in the photo lane is drawn again, never sent as it came
    await photoLaneBytes(
      Uint8List.fromList([
        0, 0, 0, 24, 0x66, 0x74, 0x79, 0x70, 0x68, 0x65, 0x69, 0x63, //
        0, 0, 0, 0, 0x6D, 0x69, 0x66, 0x31, 0x68, 0x65, 0x69, 0x63,
      ]),
    );
    expect(asked, [(1280, 80), (1280, 80)]);
  });

  test('one the platform cannot draw comes as it was', () async {
    final out = await shrinkTo(_jpeg, draw: (_, _, _) async => null);
    expect(out, same(_jpeg));
  });

  testWidgets('drawn at the size, nothing the camera wrote comes along', (
    t,
  ) async {
    await t.runAsync(() async {
      for (final s in _traces) {
        expect(_holds(_gps, s), isTrue, reason: s);
      }
      final drawn = await shrinkPhoto(_gps);
      expect(asked, [(1280, 80)]);
      // and through the send lane after, as every photo goes
      final out = photoToSend(drawn)!;
      for (final s in _traces) {
        expect(_holds(out, s), isFalse, reason: s);
      }
      expect(jpegHasExif(out), isFalse);
      final (w, h, _) = await _pixels(out);
      expect(w * h, greaterThan(0));
    });
  });

  testWidgets('sent as a file it is not drawn again: the same pixels, only '
      'the tags gone', (t) async {
    await t.runAsync(() async {
      final dir = Directory.systemTemp.createTempSync('asfile');
      addTearDown(() => dir.deleteSync(recursive: true));
      final src = File('${dir.path}/IMG_1.jpg')..writeAsBytesSync(_gps);
      final r = await copyForSend(
        src.path,
        '${dir.path}/f_1.jpg',
        name: 'IMG_1.jpg',
        cache: Directory('${dir.path}/cache')..createSync(),
      );
      expect(asked, isEmpty);
      final out = File(r.path!).readAsBytesSync();
      for (final s in _traces) {
        expect(_holds(out, s), isFalse, reason: s);
      }
      final before = await _pixels(_gps);
      final after = await _pixels(out);
      expect(after.$1, before.$1);
      expect(after.$2, before.$2);
      expect(after.$3, before.$3);
      expect(src.readAsBytesSync(), _gps);
    });
  });
}
