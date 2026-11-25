// SPDX-License-Identifier: GPL-3.0-or-later
// about how big the photos of a send are at each quality, for the sending
// sheet. original is the picks' own sizes. standard and light draw a few
// of them for real and take the rest at the same share: a guess, said as
// "about"
import 'dart:io';
import 'dart:typed_data';

import 'dlog.dart';
import 'photo_quality.dart';

/// how many photos are drawn for the guess
const kSizeSamples = 3;

/// one photo of the send: its file and its size on disk
typedef SizedPhoto = ({String path, int size});

/// a photo brought to a quality, behind a seam for the tests
typedef ShrinkTo = Future<Uint8List> Function(Uint8List b, PhotoQuality q);

/// the bytes each quality comes to, about. a quality with no guess yet is
/// missing
Future<Map<PhotoQuality, int>> guessSizes(
  List<SizedPhoto> photos, {
  ShrinkTo shrink = shrinkTo,
  Future<Uint8List> Function(String path)? read,
}) async {
  if (photos.isEmpty) return const {};
  final whole = photos.fold<int>(0, (a, x) => a + x.size);
  final out = <PhotoQuality, int>{PhotoQuality.original: whole};
  var inSum = 0;
  final drawn = <PhotoQuality, int>{
    PhotoQuality.standard: 0,
    PhotoQuality.light: 0,
  };
  var n = 0;
  for (final x in photos.take(kSizeSamples)) {
    Uint8List b;
    try {
      b = await (read ?? _read)(x.path);
    } catch (e) {
      dlog('photo sizes: not read (${e.runtimeType})');
      continue;
    }
    if (b.isEmpty) continue;
    for (final q in drawn.keys.toList()) {
      final s = await shrink(b, q);
      drawn[q] = drawn[q]! + s.length;
    }
    inSum += b.length;
    n++;
  }
  if (n == 0 || inSum == 0) return out;
  for (final q in drawn.keys) {
    // the drawn ones as they came, the rest at their share
    out[q] = n == photos.length
        ? drawn[q]!
        : (whole * drawn[q]! / inSum).round();
  }
  return out;
}

Future<Uint8List> _read(String path) => File(path).readAsBytes();
