// SPDX-License-Identifier: GPL-3.0-or-later
// a small wax seal in the icon pen, the line drawing of the seal on the app
// icon: a scalloped edge drawn once round and a little past, a k or a tick
// inside. two moments use it: the line at the top of a new chat, and a
// contact marked as verified

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import 'motion.dart' show motionStill;
import 'stroke_icon.dart' show parseSvgPath;

const _edge =
    'M10.47 3.32L10.93 2.91L11.43 2.58L11.97 2.44L12.51 2.54L13.02 2.85L13.48 3.25L13.91 3.63L14.35 3.86L14.85 3.92L15.40 3.85L16.01 3.75L16.62 3.74L17.15 3.91L17.55 4.29L17.82 4.82L17.99 5.41L18.15 5.96L18.40 6.40L18.78 6.72L19.29 6.96L19.85 7.21L20.37 7.53L20.72 7.96L20.86 8.49L20.81 9.08L20.63 9.68L20.47 10.23L20.44 10.73L20.58 11.21L20.88 11.69L21.22 12.20L21.48 12.75L21.56 13.31L21.39 13.84L21.02 14.31L20.56 14.71L20.12 15.10L19.81 15.50L19.67 15.98L19.66 16.54L19.67 17.16L19.60 17.77L19.36 18.28L18.94 18.64L18.37 18.84L17.76 18.93L17.18 19.01L16.70 19.19L16.33 19.51L16.01 19.98L15.68 20.51L15.29 20.98L14.81 21.28L14.26 21.36L13.68 21.23L13.11 20.98L12.58 20.74L12.08 20.62L11.59 20.69L11.06 20.90L10.50 21.17L9.92 21.36L9.35 21.36L8.84 21.13L8.42 20.71L8.08 20.19L7.76 19.70L7.40 19.33L6.95 19.11L6.39 19.01L5.78 18.93L5.18 18.77L4.69 18.47L4.39 18.01L4.26 17.42L4.25 16.80L4.24 16.21L4.14 15.70L3.89 15.27L3.48 14.88L3.00 14.48L2.58 14.03L2.33 13.51L2.32 12.95L2.52 12.39L2.85 11.85L3.17 11.35L3.36 10.87L3.38 10.37L3.25 9.82L3.06 9.22L2.95 8.61L3.02 8.04L3.31 7.56L3.78 7.19L4.35 6.92L4.89 6.67L5.32 6.37L5.61 5.95L5.79 5.42L5.96 4.82L6.20 4.24L6.56 3.79L7.06 3.54L7.66 3.49L8.29 3.56L8.88 3.64L9.41 3.62L9.87 3.43L10.32 3.09L10.79 2.67L11.30 2.31L11.85 2.13L12.41 2.18L12.95 2.46L13.44 2.85L13.89 3.24L14.35 3.52L14.84 3.62L15.41 3.57';
const _tick =
    'M7.9 12.3C8.9 13.2 9.9 14.3 10.8 15.4C12.6 12.8 14.4 10.6 16.4 8.7';

final _edgePath = parseSvgPath(_edge);
final _tickPath = parseSvgPath(_tick);

/// [edge] and [inner] run 0..1: how much of each is drawn. the k fades in,
/// the tick draws
class SealMark extends StatelessWidget {
  final double size;
  final Color color;
  final bool tick;
  final double edge;
  final double inner;
  const SealMark({
    super.key,
    required this.size,
    required this.color,
    this.tick = false,
    this.edge = 1,
    this.inner = 1,
  });

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _SealPainter(color, tick, edge, inner)),
  );
}

class _SealPainter extends CustomPainter {
  final Color color;
  final bool tick;
  final double edge;
  final double inner;
  _SealPainter(this.color, this.tick, this.edge, this.inner);

  static Path _part(Path p, double t) {
    if (t >= 1) return p;
    final out = Path();
    for (final m in p.computeMetrics()) {
      out.addPath(m.extractPath(0, m.length * t), Offset.zero);
    }
    return out;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 24;
    canvas.scale(k, k);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;
    if (edge > 0) canvas.drawPath(_part(_edgePath, edge), paint);
    if (inner <= 0) return;
    if (tick) {
      canvas.drawPath(_part(_tickPath, inner), paint);
      return;
    }
    // the k is the seal's own letter: fraunces italic in every language
    final tp = TextPainter(
      text: TextSpan(
        text: 'K',
        style: TextStyle(
          fontFamily: 'Fraunces',
          fontStyle: FontStyle.italic,
          fontSize: 11,
          height: 1,
          color: color.withValues(alpha: color.a * inner),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final base = tp.computeDistanceToActualBaseline(TextBaseline.alphabetic);
    tp.paint(canvas, Offset(12.2 - tp.width / 2, 16.1 - base));
  }

  @override
  bool shouldRepaint(_SealPainter old) =>
      old.color != color ||
      old.tick != tick ||
      old.edge != edge ||
      old.inner != inner;
}

double _span(double ms, double from, double to) =>
    ((ms - from) / (to - from)).clamp(0.0, 1.0);

/// the line at the top of a new chat: drops in, stays 2 seconds, goes.
/// floats over the thread, so nothing under it moves. no haptic
class SealLine extends StatefulWidget {
  final VoidCallback onDone;
  const SealLine({super.key, required this.onDone});
  @override
  State<SealLine> createState() => _SealLineState();
}

class _SealLineState extends State<SealLine>
    with SingleTickerProviderStateMixin {
  // in 200, hold to 2240, out by 2440
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2440),
  );
  bool _still = false;

  @override
  void initState() {
    super.initState();
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed) widget.onDone();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.isAnimating || _c.isCompleted) return;
    _still = motionStill(context);
    // reduced motion: whole at once, 2 seconds, gone without a fade
    if (_still) _c.duration = const Duration(milliseconds: 2000);
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) {
          var op = 1.0, dy = 0.0, edge = 1.0, k = 1.0;
          if (!_still) {
            final ms = _c.value * 2440;
            final inn = Curves.easeOutCubic.transform(_span(ms, 0, 200));
            final out = Curves.easeInCubic.transform(_span(ms, 2240, 2440));
            op = inn * (1 - out);
            dy = -6 * (1 - inn);
            edge = inn;
            k = _span(ms, 90, 240);
          }
          return Opacity(
            opacity: op,
            child: Transform.translate(
              offset: Offset(0, dy),
              child: _pill(edge, k),
            ),
          );
        },
      ),
    );
  }

  Widget _pill(double edge, double k) => Center(
    child: Container(
      padding: const EdgeInsetsDirectional.fromSTEB(9, 6, 13, 6),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: HaloColors.line2, width: 0.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x99000000),
            blurRadius: 18,
            spreadRadius: -6,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SealMark(size: 18, color: HaloColors.amber, edge: edge, inner: k),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              l10n.chatSealLine,
              textAlign: TextAlign.center,
              style: HaloType.sans(size: 12.5, color: HaloColors.text),
            ),
          ),
        ],
      ),
    ),
  );
}

/// the verified seal on the safety number screen: its edge draws in 200 ms,
/// then the tick from 120 to 240, ease out cubic. [draw] false shows it
/// whole, as does reduced motion
class VerifiedSeal extends StatefulWidget {
  final bool draw;
  final Color color;
  const VerifiedSeal({super.key, required this.color, this.draw = true});
  @override
  State<VerifiedSeal> createState() => _VerifiedSealState();
}

class _VerifiedSealState extends State<VerifiedSeal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.isAnimating || _c.isCompleted) return;
    if (!widget.draw || motionStill(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (_, _) {
      final ms = _c.value * 240;
      return SealMark(
        size: 20,
        color: widget.color,
        tick: true,
        edge: Curves.easeOutCubic.transform(_span(ms, 0, 200)),
        inner: Curves.easeOutCubic.transform(_span(ms, 120, 240)),
      );
    },
  );
}
