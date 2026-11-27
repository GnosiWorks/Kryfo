// SPDX-License-Identifier: GPL-3.0-or-later
// the one size a photo goes at: 1280 on the long edge, jpeg 80, upright.
// drawn again from its pixels, so what the camera wrote never comes along.
// a photo sent as a file is not drawn: it keeps its own pixels and only
// loses its tags in the send lane
import 'dart:typed_data';

import 'desktop/desktop_mode.dart' show onDesktop;
import 'picture_convert.dart'
    show deskJpeg, drawAsJpeg, kStandardEdge, kStandardQuality;

/// the long edge and the jpeg quality a photo is drawn at
typedef PhotoDraw = ({int edge, int quality});

const kStandardDraw = (edge: kStandardEdge, quality: kStandardQuality);

/// the platform's drawing, behind a seam for the tests
typedef DrawJpeg =
    Future<Uint8List?> Function(Uint8List b, int edge, int quality);

// a computer draws in dart, off the ui thread: the platform has no call
Future<Uint8List?> _draw(Uint8List b, int edge, int quality) => onDesktop
    ? deskJpeg(b, maxEdge: edge, quality: quality)
    : drawAsJpeg(b, maxEdge: edge, quality: quality);

/// a picked photo drawn again at [d]. the bytes as they came when the
/// platform cannot draw them
Future<Uint8List> shrinkTo(
  Uint8List b, {
  PhotoDraw d = kStandardDraw,
  DrawJpeg draw = _draw,
}) async => await draw(b, d.edge, d.quality) ?? b;
