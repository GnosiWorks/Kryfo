// SPDX-License-Identifier: GPL-3.0-or-later
// three hops: a text sent from this phone shows its way out once, in the
// slot its time and tick sit in. the time steps aside, the hop marks play
// across the same box and the time comes back on the clock. the tick then
// comes as it always does, with the receipt. history, a reload and theirs
// never play it. the marks are their own painter, so the look can change
// without touching the timing.
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'motion.dart';

/// the timings, in ms from the slot showing up (the three-hops mockup)
class HopsTime {
  static const total = 1620;
  // the time and the clock step aside
  static const asideFrom = 150, asideTo = 280;
  // the time and the clock come back
  static const backFrom = 1400, backTo = 1620;
  // a send not drawn by then (the chat was left) does not play on return
  static const waitCap = Duration(seconds: 60);
}

double _seg(double t, num a, num b) => ((t - a) / (b - a)).clamp(0.0, 1.0);

/// the texts of ours sent from this phone in this run, by uid, and when
/// each first showed its slot. in memory only: a restart forgets them
class Hops {
  static final Map<String, ({int sentAt, int? shownAt})> _due = {};

  /// clock for tests
  static int Function() now = () => DateTime.now().millisecondsSinceEpoch;

  /// a send from this phone: its slot plays once when it shows
  static void sent(String? uid) {
    if (uid == null || uid.isEmpty) return;
    _due[uid] = (sentAt: now(), shownAt: null);
    // a long session never grows it: old ones are done anyway
    if (_due.length > 64) _due.remove(_due.keys.first);
  }

  /// still to play, or playing now
  static bool due(String? uid) {
    final d = uid == null ? null : _due[uid];
    if (d == null) return false;
    final t = now();
    if (d.shownAt == null) {
      return t - d.sentAt < HopsTime.waitCap.inMilliseconds;
    }
    return t - d.shownAt! < HopsTime.total;
  }

  /// when its slot first showed: a rebuilt bubble carries on from there
  static int begin(String uid) {
    final d = _due[uid];
    if (d == null) return now() - HopsTime.total;
    if (d.shownAt != null) return d.shownAt!;
    final t = now();
    _due[uid] = (sentAt: d.sentAt, shownAt: t);
    return t;
  }

  static void reset() => _due.clear();
}

/// what plays in the time's box while it is aside. [t] ms into the hops,
/// [size] the box the time and its mark take, [ink] the meta's colour
abstract class HopMarks {
  const HopMarks();
  void paint(Canvas canvas, Size size, double t, Color ink);
}

/// the mockup's path: three relay dots, a dot hops across them filling
/// each and leaves. kept until the onion marks are drawn
class DotHops extends HopMarks {
  const DotHops();

  // the mockup's box is 44 by 14
  static const _w = 44.0, _h = 14.0;
  static const _xs = [7.0, 21.0, 35.0];
  static const _stops = [-4.0, 7.0, 21.0, 35.0, 48.0];
  static const _legs = [(380, 560), (640, 820), (900, 1080), (1140, 1320)];

  @override
  void paint(Canvas canvas, Size size, double t, Color ink) {
    final show =
        Curves.easeOutCubic.transform(_seg(t, 230, 380)) *
        (1 - _seg(t, 1260, 1420));
    if (show <= 0) return;
    final k = math.min(size.width / _w, size.height / _h);
    // laid from the box's end, as the mockup sits at the meta's right
    final dx = size.width - _w * k;
    final dy = (size.height - _h * k) / 2;
    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(k);
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..color = ink.withValues(alpha: ink.a * show);
    for (var i = 0; i < 3; i++) {
      canvas.drawCircle(Offset(_xs[i], 7), 2.6, ring);
      final fill = Curves.easeOutCubic.transform(
        _seg(t, _legs[i].$2 - 40, _legs[i].$2 + 80),
      );
      if (fill > 0) {
        canvas.drawCircle(
          Offset(_xs[i], 7),
          2.6,
          Paint()..color = ink.withValues(alpha: ink.a * show * fill),
        );
      }
    }
    var x = _stops[0];
    for (var i = 0; i < _legs.length; i++) {
      if (t >= _legs[i].$1) {
        final p = Curves.easeInOutSine.transform(
          _seg(t, _legs[i].$1, _legs[i].$2),
        );
        x = _stops[i] + (_stops[i + 1] - _stops[i]) * p;
      }
    }
    final pip = _seg(t, 380, 460) * (1 - _seg(t, 1180, 1320));
    if (pip > 0) {
      canvas.clipRect(const Rect.fromLTWH(-2, -2, _w + 4, _h + 4));
      canvas.drawCircle(
        Offset(x, 7),
        3.3,
        Paint()..color = ink.withValues(alpha: ink.a * show * pip),
      );
    }
    canvas.restore();
  }
}

/// a bubble's time and mark, with the hops played over them once for a
/// send from this phone. [end] is what the hops land on (the clock, or
/// nothing where a chat has none); [mark] is today's mark, shown after.
/// not due, or with reduced motion, it is the plain row
class HopsSlot extends StatefulWidget {
  final String? uid;
  final Widget time;
  final double gap;
  final Widget mark;
  final Widget end;
  final Color ink;
  const HopsSlot({
    super.key,
    required this.uid,
    required this.time,
    required this.gap,
    required this.mark,
    required this.end,
    required this.ink,
  });

  /// the marks drawn while the time is aside
  static HopMarks marks = const DotHops();

  @override
  State<HopsSlot> createState() => _HopsSlotState();
}

// one ticker while it plays; a slot reused for another bubble makes a new one
class _HopsSlotState extends State<HopsSlot> with TickerProviderStateMixin {
  AnimationController? _run;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _maybeStart();
  }

  @override
  void didUpdateWidget(HopsSlot old) {
    super.didUpdateWidget(old);
    // a slot reused for another bubble
    if (old.uid != widget.uid) {
      _run?.dispose();
      _run = null;
      _maybeStart();
    }
  }

  void _maybeStart() {
    final uid = widget.uid;
    if (_run != null || uid == null || !Hops.due(uid)) return;
    if (motionStill(context)) return;
    final from = Hops.now() - Hops.begin(uid);
    if (from >= HopsTime.total) return;
    _run = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: HopsTime.total),
      value: from / HopsTime.total,
    );
    _run!.forward();
  }

  @override
  void dispose() {
    _run?.dispose();
    super.dispose();
  }

  Widget _row(Widget time, Widget mark) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      time,
      SizedBox(width: widget.gap),
      mark,
    ],
  );

  @override
  Widget build(BuildContext context) {
    final run = _run;
    if (run == null) return _row(widget.time, widget.mark);
    final still = motionStill(context);
    return AnimatedBuilder(
      animation: run,
      builder: (context, _) {
        final playing = !run.isCompleted && !still;
        final t = playing ? run.value * HopsTime.total : HopsTime.total * 1.0;
        final away =
            (1 - _seg(t, HopsTime.asideFrom, HopsTime.asideTo)) +
            _seg(t, HopsTime.backFrom, HopsTime.backTo);
        final clock =
            (1 - _seg(t, HopsTime.asideFrom, HopsTime.asideFrom + 120)) +
            Curves.easeOutCubic.transform(
              _seg(t, HopsTime.backFrom, HopsTime.backTo),
            );
        // the hops land on [end]; once done it hands over to today's mark,
        // the tick if the receipt came while they played
        final slot = AnimatedSwitcher(
          duration: still ? Duration.zero : const Duration(milliseconds: 200),
          child: playing
              ? KeyedSubtree(key: const ValueKey('end'), child: widget.end)
              : KeyedSubtree(key: const ValueKey('mark'), child: widget.mark),
        );
        return Stack(
          clipBehavior: Clip.none,
          children: [
            _row(
              Opacity(opacity: away.clamp(0.0, 1.0), child: widget.time),
              Opacity(opacity: clock.clamp(0.0, 1.0), child: slot),
            ),
            if (playing)
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    key: const ValueKey('hops-marks'),
                    painter: _MarksPainter(HopsSlot.marks, t, widget.ink),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _MarksPainter extends CustomPainter {
  final HopMarks marks;
  final double t;
  final Color ink;
  const _MarksPainter(this.marks, this.t, this.ink);

  @override
  void paint(Canvas canvas, Size size) => marks.paint(canvas, size, t, ink);

  @override
  bool shouldRepaint(_MarksPainter old) =>
      old.t != t || old.ink != ink || old.marks != marks;
}
