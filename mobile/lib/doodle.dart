// SPDX-License-Identifier: GPL-3.0-or-later
// the doodle wallpaper, drawn once into a picture per colour and repeated.
// it never moves
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import 'theme.dart';
import 'widgets/stroke_icon.dart' show parseSvgPath;

part 'doodle_tile.dart';

// about 1.1 to 1 on the ground: there when you look for it
Color doodleInk() => HaloColors.isLight
    ? Color.lerp(HaloColors.ink, HaloColors.surface3, 0.5)!
    : const Color(0xFF1B1712);

final Map<int, ui.Picture> _tiles = {};

ui.Picture _tile(Color ink) => _tiles[ink.toARGB32()] ??= () {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  final p = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..color = ink;
  final w = kDoodleTile.width, h = kDoodleTile.height;
  final paths = {
    for (final e in _doodleGlyphs.entries)
      e.key: [for (final d in e.value) parseSvgPath(d)],
  };
  for (final (name, x, y, turn, size) in _doodlePlaces) {
    final k = size / 24;
    // 1.5 px at every size
    p.strokeWidth = 1.5 / k;
    // the neighbours' edges, so a doodle crossing the seam is whole
    for (final dx in [-w, 0.0, w]) {
      for (final dy in [-h, 0.0, h]) {
        c.save();
        c.translate(x + dx, y + dy);
        c.rotate(turn * math.pi / 180);
        c.scale(k);
        c.translate(-12, -12);
        for (final path in paths[name]!) {
          c.drawPath(path, p);
        }
        c.restore();
      }
    }
  }
  return rec.endRecording();
}();

void paintDoodle(Canvas canvas, Size size, {double scale = 1}) {
  final tile = _tile(doodleInk());
  final w = kDoodleTile.width * scale, h = kDoodleTile.height * scale;
  canvas.save();
  canvas.clipRect(Offset.zero & size);
  for (var y = 0.0; y < size.height; y += h) {
    for (var x = 0.0; x < size.width; x += w) {
      canvas.save();
      canvas.translate(x, y);
      canvas.clipRect(Rect.fromLTWH(0, 0, w, h));
      canvas.scale(scale);
      canvas.drawPicture(tile);
      canvas.restore();
    }
  }
  canvas.restore();
}
