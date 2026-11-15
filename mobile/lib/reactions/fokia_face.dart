// SPDX-License-Identifier: GPL-3.0-or-later
// fokia's head drawn for 16 to 30 px, where the sticker art is too detailed:
// dark head, cream face, big eyes, amber cheeks, and the white die-cut edge
// the pack has, so she reads on amber, on dark chips and in light mode. a
// tap pop squashes, hops and blinks her (about 560 ms)
import 'package:flutter/material.dart';

class FokiaFace extends StatelessWidget {
  final double size;
  // 0 to 1 over one tap pop: the squash, the hop and the blink
  final Animation<double>? bounce;
  const FokiaFace({super.key, required this.size, this.bounce});

  @override
  Widget build(BuildContext context) {
    final b = bounce;
    return SizedBox.square(
      dimension: size,
      child: b == null
          ? CustomPaint(painter: FokiaFacePainter())
          : AnimatedBuilder(
              animation: b,
              builder: (_, _) =>
                  CustomPaint(painter: FokiaFacePainter(t: b.value)),
            ),
    );
  }
}

// squash and stretch over the pop, as (sx, sy, lift in px of 32)
(double, double, double) fokiaPose(double t) {
  // keyframes: rest, squash at .13, hop and stretch at .34, settle
  const keys = [
    (0.0, 1.0, 1.0, 0.0),
    (0.13, 1.12, 0.82, 0.0),
    (0.34, 0.94, 1.10, -3.0),
    (0.55, 1.06, 0.95, 0.0),
    (0.75, 0.98, 1.02, 0.0),
    (1.0, 1.0, 1.0, 0.0),
  ];
  for (var i = 1; i < keys.length; i++) {
    final a = keys[i - 1], b = keys[i];
    if (t <= b.$1) {
      final u = Curves.easeOut.transform(
        ((t - a.$1) / (b.$1 - a.$1)).clamp(0, 1),
      );
      double l(double x, double y) => x + (y - x) * u;
      return (l(a.$2, b.$2), l(a.$3, b.$3), l(a.$4, b.$4));
    }
  }
  return (1, 1, 0);
}

// how shut the eyes are: closed between .53 and .75, fully at .64
double fokiaLid(double t) {
  if (t <= 0.53 || t >= 0.75) return 0;
  return t < 0.64 ? (t - 0.53) / 0.11 : 1 - (t - 0.64) / 0.11;
}

class FokiaFacePainter extends CustomPainter {
  // where in a tap pop: 0 is at rest
  final double t;
  FokiaFacePainter({this.t = 0});

  static const _dark = Color(0xFF2B2420);
  static const _ink = Color(0xFF0D0B09);
  static const _cream = Color(0xFFF4EDE1);
  static const _lid = Color(0xFFE2D6C4);
  static const _cheek = Color(0x99F3A52C);
  static const _white = Color(0xFFFFFFFF);

  static final _tuft = Path()
    ..moveTo(15.3, 5.2)
    ..cubicTo(14.3, 3.2, 15.8, 1.7, 17.5, 2.5)
    ..cubicTo(16.4, 3.0, 16.4, 4.0, 17.3, 5.1)
    ..close();

  static final _mouth = Path()
    ..moveTo(13.3, 23.5)
    ..quadraticBezierTo(16, 25.8, 18.7, 23.5);

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.shortestSide / 32;
    canvas.save();
    canvas.scale(k);
    final (sx, sy, lift) = fokiaPose(t);
    if (t > 0) {
      // about her feet, the bottom of the head
      canvas.translate(16, 30.6 + lift);
      canvas.scale(sx, sy);
      canvas.translate(-16, -30.6);
    }
    final fill = Paint()..isAntiAlias = true;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..color = _ink
      ..isAntiAlias = true;
    void oval(double cx, double cy, double rx, double ry, Color c) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
        fill..color = c,
      );
    }

    void ring(double cx, double cy, double rx, double ry, double w) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
        line..strokeWidth = w,
      );
    }

    // the die-cut edge
    oval(16, 17, 14.2, 13.6, _white);
    canvas.drawPath(_tuft, fill..color = _dark);
    canvas.drawPath(
      _tuft,
      line
        ..strokeWidth = 0.9
        ..strokeJoin = StrokeJoin.round,
    );
    oval(16, 17, 12.5, 11.9, _dark);
    ring(16, 17, 12.5, 11.9, 1.3);
    oval(16, 19.2, 9.3, 8.3, _cream);
    for (final x in const [12.4, 19.6]) {
      oval(x, 16.4, 2.6, 3.4, _white);
      ring(x, 16.4, 2.6, 3.4, 1);
    }
    oval(13, 17.2, 1.45, 2.1, _ink);
    oval(20.2, 17.2, 1.45, 2.1, _ink);
    canvas.drawCircle(const Offset(13.5, 16.3), 0.5, fill..color = _white);
    canvas.drawCircle(const Offset(20.7, 16.3), 0.5, fill..color = _white);
    final lid = fokiaLid(t);
    if (lid > 0) {
      // the lids come down from the top of each eye
      for (final x in const [12.4, 19.6]) {
        canvas.save();
        canvas.translate(x, 12.85);
        canvas.scale(1, lid);
        canvas.translate(-x, -12.85);
        oval(x, 16.4, 2.75, 3.55, _lid);
        ring(x, 16.4, 2.75, 3.55, 1);
        canvas.restore();
      }
    }
    oval(9.5, 21.6, 2, 1.2, _cheek);
    oval(22.5, 21.6, 2, 1.2, _cheek);
    oval(16, 21.4, 1.9, 1.3, _ink);
    canvas.drawPath(
      _mouth,
      line
        ..strokeWidth = 1.1
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(const Offset(11.6, 23.4), 0.45, fill..color = _ink);
    canvas.drawCircle(const Offset(20.4, 23.4), 0.45, fill..color = _ink);
    canvas.restore();
  }

  @override
  bool shouldRepaint(FokiaFacePainter old) => old.t != t;
}
