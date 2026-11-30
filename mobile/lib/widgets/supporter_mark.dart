// SPDX-License-Identifier: GPL-3.0-or-later
// the supporter badge: ink lines on an amber disc, one drawing per tier.
// it can draw itself once when it is given; still everywhere else
import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../supporter.dart';
import '../theme.dart' show HaloType;
import 'stroke_icon.dart' show parseSvgPath;

const kBadgeWax = Color(0xFFE58A2B);
const kBadgeInk = Color(0xFF1A0F04);
const _gold = [Color(0xFFFAC45E), Color(0xFFF3A52C), Color(0xFFD57708)];
const _goldDeep = Color(0xFFD57708);
const _rim = Color(0xFFFFF1D6);

// the size of the disc next to a name in lists and headers
const kBadgeBesideName = 19.4;

// up to this size the mark leaves out its fine lines
const _listSize = 24.0;

enum _K { line, inner, fill, spark, ring }

class _S {
  final String d;
  final _K k;
  final int at, ms;
  // left out at list size, where it would only blur
  final bool bigOnly;
  const _S(this.d, this.k, this.at, this.ms, {this.bigOnly = false});
}

const _sprout = [
  _S('M12.1 20.3C11.9 17.7 12.2 15.1 12 12.3', _K.line, 0, 200),
  _S(
    'M11.9 14.7C9.2 14.8 6.9 12.9 6.4 9.9C9.3 9.7 11.4 11.6 11.7 14.2',
    _K.line,
    200,
    180,
  ),
  _S(
    'M12.1 12.2C12.2 8.6 14.6 6 18 5.7C18.2 9.2 15.8 11.8 12.6 12.1',
    _K.line,
    260,
    180,
  ),
  _S('M8.3 10.9C9.5 11.8 10.4 12.8 11 13.8', _K.inner, 340, 150, bigOnly: true),
  _S('M16.4 7.4C15.1 8.6 14 9.9 13.2 11.2', _K.inner, 380, 150, bigOnly: true),
  _S('M8.7 20.5C10.4 20 13.6 20 15.4 20.5', _K.inner, 150, 160, bigOnly: true),
];

const _bud =
    'M12 9.3C10.1 8.3 9.5 6 10.5 4.3C11.1 5.1 11.6 5.6 12 5.6C12.4 5.6 '
    '12.9 5.1 13.5 4.3C14.5 6 13.9 8.3 12.1 9.2';

const _bloom = [
  _S('M12.1 20.3C11.9 17 12.2 13 12 9.4', _K.line, 0, 220),
  _S(
    'M11.9 16.4C9.5 16.5 7.3 14.8 6.8 12C9.5 11.9 11.4 13.7 11.7 15.9',
    _K.line,
    200,
    180,
  ),
  _S(
    'M12.1 14.1C12.3 11.4 14.3 9.6 17.3 9.5C17.4 12.2 15.4 14 12.6 14.1',
    _K.line,
    260,
    180,
  ),
  _S(_bud, _K.line, 420, 220),
  _S('${_bud}Z', _K.fill, 560, 220),
  _S('M12 8.3V6.6', _K.inner, 600, 150, bigOnly: true),
  _S(
    'M8.6 13.2C9.6 13.9 10.5 14.7 11.1 15.5',
    _K.inner,
    460,
    150,
    bigOnly: true,
  ),
  _S(
    'M15.6 11C14.6 11.7 13.7 12.4 13.1 13.4',
    _K.inner,
    500,
    150,
    bigOnly: true,
  ),
  _S('M8.7 20.5C10.4 20 13.6 20 15.4 20.5', _K.inner, 150, 160, bigOnly: true),
];

const _laurel = [
  _S(
    'M11.9 8.2C11.7 9.8 8.2 11 8.3 14.1C8.4 16.4 10 17.6 12 17.6C14 17.6 '
    '15.6 16.4 15.7 14.1C15.8 11 12.3 9.8 12.1 8',
    _K.line,
    0,
    250,
  ),
  _S('M12.1 8C12 7.1 12.3 6.4 12.9 5.9', _K.line, 230, 150),
  _S(
    'M12 10.4C11 11.6 10.4 12.8 10.5 14.2C10.6 15.4 11.2 16.2 12 16.4',
    _K.inner,
    260,
    180,
  ),
  _S('M7.4 20C4.5 18 3.2 14.5 3.9 10.6', _K.line, 300, 240),
  _S('M16.6 20C19.5 18 20.8 14.5 20.1 10.6', _K.line, 340, 240),
  _S(
    'M4.2 16.6C3 16.4 2.3 15.6 2.2 14.6C3.3 14.7 4 15.4 4.2 16.6',
    _K.line,
    480,
    150,
    bigOnly: true,
  ),
  _S(
    'M3.9 12.8C2.8 12.3 2.4 11.3 2.6 10.3C3.6 10.7 4.1 11.6 3.9 12.8',
    _K.line,
    540,
    150,
    bigOnly: true,
  ),
  _S(
    'M5.9 18.9C4.9 19.4 3.9 19.1 3.3 18.3C4.4 17.8 5.3 18.1 5.9 18.9',
    _K.line,
    420,
    150,
    bigOnly: true,
  ),
  _S(
    'M19.8 16.6C21 16.4 21.7 15.6 21.8 14.6C20.7 14.7 20 15.4 19.8 16.6',
    _K.line,
    500,
    150,
    bigOnly: true,
  ),
  _S(
    'M20.1 12.8C21.2 12.3 21.6 11.3 21.4 10.3C20.4 10.7 19.9 11.6 20.1 12.8',
    _K.line,
    560,
    150,
    bigOnly: true,
  ),
  _S(
    'M18.1 18.9C19.1 19.4 20.1 19.1 20.7 18.3C19.6 17.8 18.7 18.1 18.1 18.9',
    _K.line,
    440,
    150,
    bigOnly: true,
  ),
  _S('M12 1.7V3.7M11 2.7H13', _K.spark, 700, 200),
  _S('M7.3 5.3V5.4', _K.spark, 760, 200, bigOnly: true),
  _S('M16.7 5.3V5.4', _K.spark, 820, 200, bigOnly: true),
  _S('', _K.ring, 880, 600, bigOnly: true),
];

List<_S> _strokes(SupporterTier t) => switch (t) {
  SupporterTier.patron => _bloom,
  SupporterTier.guardian => _laurel,
  _ => _sprout,
};

/// how long [t]'s mark takes to draw itself at [size]
@visibleForTesting
Duration badgeDrawTime(SupporterTier t, double size) {
  var end = 0;
  for (final s in _strokes(t)) {
    if (s.bigOnly && size <= _listSize) continue;
    end = math.max(end, s.at + s.ms);
  }
  return Duration(milliseconds: end);
}

/// the badge's mark on its disc. [reveal]: draws itself once, after
/// [delay]; with reduced motion it is whole at once and says nothing
class SupporterMark extends StatefulWidget {
  final SupporterTier tier;
  final double size;
  final bool reveal;
  final Duration delay;
  // grows with large text, up to half again
  final bool scales;
  const SupporterMark({
    super.key,
    this.tier = SupporterTier.supporter,
    this.size = kBadgeBesideName,
    this.reveal = false,
    this.delay = Duration.zero,
    this.scales = true,
  });

  @override
  State<SupporterMark> createState() => _SupporterMarkState();
}

class _SupporterMarkState extends State<SupporterMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: badgeDrawTime(widget.tier, widget.size),
    value: widget.reveal ? 0 : 1,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.reveal || _started) return;
    _started = true;
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _c.value = 1;
      return;
    }
    Future.delayed(widget.delay, () async {
      if (!mounted) return;
      try {
        await _c.forward().orCancel;
      } on TickerCanceled {
        return;
      }
      if (!mounted) return;
      widget.tier == SupporterTier.guardian
          ? HapticFeedback.lightImpact()
          : HapticFeedback.selectionClick();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tier == SupporterTier.none
        ? SupporterTier.supporter
        : widget.tier;
    var size = widget.size;
    if (widget.scales) {
      size = MediaQuery.textScalerOf(
        context,
      ).scale(size).clamp(size, size * 1.5);
    }
    return Semantics(
      label: tierLabel(t),
      excludeSemantics: true,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, _) => CustomPaint(
            size: Size.square(size),
            painter: _MarkPainter(
              t,
              widget.size,
              _c.value * _c.duration!.inMilliseconds,
              _c.isCompleted,
            ),
          ),
        ),
      ),
    );
  }
}

const _draw = Cubic(0.2, 0, 0, 1);
const _fade = Cubic(0, 0, 0.58, 1);

class _MarkPainter extends CustomPainter {
  final SupporterTier tier;
  // the size it was asked for: decides the strokes, not the text scale
  final double asked;
  final double ms;
  final bool done;
  _MarkPainter(this.tier, this.asked, this.ms, this.done);

  static final Map<String, Path> _paths = {};
  static final Map<String, List<PathMetric>> _metrics = {};

  double _at(_S s, Curve c) =>
      done ? 1 : c.transform(((ms - s.at) / s.ms).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    final small = asked <= _listSize;
    final k = size.width / 24;
    canvas.save();
    canvas.scale(k, k);
    final disc = Paint()..isAntiAlias = true;
    if (tier == SupporterTier.guardian) {
      disc.shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: _gold,
        stops: [0, 0.45, 1],
      ).createShader(const Rect.fromLTWH(0, 0, 24, 24));
    } else {
      disc.color = kBadgeWax;
    }
    canvas.drawCircle(const Offset(12, 12), 12, disc);
    if (tier == SupporterTier.patron) {
      canvas.drawCircle(
        const Offset(12, 12),
        11.2,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.6
          ..color = kBadgeInk.withValues(alpha: 0.35),
      );
    } else if (tier == SupporterTier.guardian) {
      canvas.drawCircle(
        const Offset(12, 12),
        11.1,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.7
          ..color = _rim.withValues(alpha: 0.6),
      );
    }
    final main = asked <= 18 ? 2.3 : 2.0;
    final inner = asked <= 18 ? 1.7 : 1.5;
    _S? ring;
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(0.74);
    canvas.translate(-12, -12.4);
    for (final s in _strokes(tier)) {
      if (s.bigOnly && small) continue;
      if (s.k == _K.ring) {
        ring = s;
        continue;
      }
      if (s.k == _K.fill) {
        final a = _at(s, _fade);
        if (a <= 0) continue;
        canvas.drawPath(
          _paths[s.d] ??= parseSvgPath(s.d),
          Paint()..color = kBadgeInk.withValues(alpha: 0.3 * a),
        );
        continue;
      }
      final p = _at(s, _draw);
      if (p <= 0) continue;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = s.k == _K.inner ? inner : main
        ..color = kBadgeInk.withValues(
          alpha: s.k == _K.inner
              ? 0.7
              : s.k == _K.spark
              ? _at(s, _fade)
              : 1,
        );
      _stroke(canvas, s.d, p, paint);
    }
    canvas.restore();
    // once, while it draws: a soft ring spreads and is gone
    if (ring != null && !done) {
      final r = ((ms - ring.at) / ring.ms).clamp(0.0, 1.0);
      if (r > 0 && r < 1) {
        final e = _fade.transform(r);
        canvas.drawCircle(
          const Offset(12, 12),
          12.5 * (0.9 + 0.45 * e),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.8
            ..color = _gold[1].withValues(alpha: 0.4 * (1 - e)),
        );
      }
    }
    canvas.restore();
  }

  void _stroke(Canvas canvas, String d, double p, Paint paint) {
    final path = _paths[d] ??= parseSvgPath(d);
    if (p >= 1) {
      canvas.drawPath(path, paint);
      return;
    }
    final ms = _metrics[d] ??= path.computeMetrics().toList();
    for (final m in ms) {
      canvas.drawPath(m.extractPath(0, m.length * p), paint);
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.tier != tier ||
      old.asked != asked ||
      old.ms != ms ||
      old.done != done;
}

/// the badge with its word, on the contact page and my own profile
class SupporterChip extends StatelessWidget {
  final SupporterTier tier;
  final String label;
  final bool reveal;
  final Duration delay;
  const SupporterChip({
    super.key,
    required this.tier,
    required this.label,
    this.reveal = false,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    final gold = tier == SupporterTier.guardian;
    final ring = tier == SupporterTier.patron || gold;
    final radius = BorderRadius.circular(999);
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SupporterMark(tier: tier, size: 20.6, reveal: reveal, delay: delay),
        const SizedBox(width: 5),
        // a long word at large text wraps instead of running off
        Flexible(
          child: Text(
            label,
            style: HaloType.sans(
              size: 12,
              weight: FontWeight.w600,
              color: kBadgeInk,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Container(
        decoration: BoxDecoration(
          color: gold ? null : kBadgeWax,
          gradient: gold
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _gold,
                  stops: [0, 0.45, 1],
                )
              : null,
          borderRadius: radius,
          border: Border.all(color: gold ? _goldDeep : kBadgeWax),
        ),
        child: ring
            ? Container(
                padding: const EdgeInsetsDirectional.fromSTEB(2, 1, 9, 1),
                decoration: BoxDecoration(
                  borderRadius: radius,
                  border: Border.all(
                    color: gold
                        ? _rim.withValues(alpha: 0.6)
                        : kBadgeInk.withValues(alpha: 0.35),
                  ),
                ),
                child: row,
              )
            : Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(3, 2, 10, 2),
                child: row,
              ),
      ),
    );
  }
}

/// the bare disc after someone's name. still; one that arrives while it is
/// on screen fades in
class BadgeBesideName extends StatelessWidget {
  final bool on;
  final SupporterTier tier;
  final double size;
  const BadgeBesideName({
    super.key,
    required this.on,
    this.tier = SupporterTier.supporter,
    this.size = kBadgeBesideName,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return AnimatedSwitcher(
      duration: still ? Duration.zero : const Duration(milliseconds: 180),
      reverseDuration: Duration.zero,
      switchInCurve: _fade,
      transitionBuilder: (c, a) => FadeTransition(opacity: a, child: c),
      child: on
          ? Padding(
              key: const ValueKey('badge'),
              padding: const EdgeInsetsDirectional.only(start: 4),
              child: SupporterMark(tier: tier, size: size),
            )
          : const SizedBox.shrink(key: ValueKey('none')),
    );
  }
}
