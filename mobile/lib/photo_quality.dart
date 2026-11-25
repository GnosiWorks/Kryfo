// SPDX-License-Identifier: GPL-3.0-or-later
// how big a photo goes: as it is, the usual size, or small for a slow
// network. each is cleaned of what the camera wrote, as always: original
// keeps the pixels and drops the tags, a heic or an avif is still drawn
// again as a jpeg, at full size. one default on the device, and the
// sending sheet may pick another for one send
import 'dart:typed_data';

import 'package:shared_preferences/shared_preferences.dart';

import 'image_strip.dart' show PictureKind, pictureKind;
import 'container.dart';
import 'desktop/desktop_mode.dart' show onDesktop;
import 'picture_convert.dart' show deskJpeg, drawAsJpeg, kConvertEdge;

enum PhotoQuality { original, standard, light }

/// the long edge and the jpeg quality a photo is drawn at
typedef PhotoDraw = ({int edge, int quality});

/// standard is what every photo got before there was a choice
const kStandardDraw = (edge: 1280, quality: 70);
const kLightDraw = (edge: 960, quality: 55);

/// a photo the photo lane cannot send as it is, at original
const kOriginalDraw = (edge: kConvertEdge, quality: 92);

PhotoDraw drawOf(PhotoQuality q) => switch (q) {
  PhotoQuality.original => kOriginalDraw,
  PhotoQuality.standard => kStandardDraw,
  PhotoQuality.light => kLightDraw,
};

const kPhotoQualityKey = 'kryfo.photo.quality';

PhotoQuality photoQualityOf(String? s) =>
    PhotoQuality.values.where((v) => v.name == s).firstOrNull ??
    PhotoQuality.standard;

Future<PhotoQuality> loadPhotoQuality() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    return photoQualityOf(
      prefs.getString(HaloContainer.everyday.key(kPhotoQualityKey)),
    );
  } catch (_) {
    return PhotoQuality.standard;
  }
}

Future<void> savePhotoQuality(PhotoQuality q) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(HaloContainer.everyday.key(kPhotoQualityKey), q.name);
}

/// the platform's drawing, behind a seam for the tests
typedef DrawJpeg =
    Future<Uint8List?> Function(Uint8List b, int edge, int quality);

// a computer draws in dart, off the ui thread: the platform has no call
Future<Uint8List?> _draw(Uint8List b, int edge, int quality) => onDesktop
    ? deskJpeg(b, maxEdge: edge, quality: quality)
    : drawAsJpeg(b, maxEdge: edge, quality: quality);

/// a picked photo brought to [q]. original keeps a jpeg's own bytes (the
/// send lane cleans them); anything else is drawn again. the bytes as they
/// came when the platform cannot draw them
Future<Uint8List> shrinkTo(
  Uint8List b,
  PhotoQuality q, {
  DrawJpeg draw = _draw,
}) async {
  if (q == PhotoQuality.original && pictureKind(b) == PictureKind.jpeg) {
    return b;
  }
  final d = drawOf(q);
  return await draw(b, d.edge, d.quality) ?? b;
}
