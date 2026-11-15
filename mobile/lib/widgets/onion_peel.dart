// SPDX-License-Identifier: GPL-3.0-or-later
// the first text an identity sends shows its onion once: three rings peel
// off a sealed core beside the bubble, one per relay, and the core lifts
// away. an overlay, so nothing in the chat moves. each identity sees it
// once, ever; reduced motion never shows it.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme.dart';
import 'motion.dart';

const kOnionShownKey = 'kryfo.hops.onion';

/// whether this identity has had its onion, and which send has it now
class FirstOnion {
  static const total = 1700;

  /// clock for tests
  static int Function() now = () => DateTime.now().millisecondsSinceEpoch;

  // per settings key: shown already. missing until read
  static final Map<String, bool> _shown = {};

  /// the send that has it, and when it began playing
  static final due = ValueNotifier<String?>(null);
  static int? _startedAt;

  /// read the flag before the first send, so it is known by then. [k]:
  /// where it is kept, the identity's own slice of settings
  /// (container.key(kOnionShownKey))
  static Future<void> warm(String k) async {
    if (_shown.containsKey(k)) return;
    try {
      final p = await SharedPreferences.getInstance();
      _shown.putIfAbsent(k, () => p.getBool(k) ?? false);
    } catch (_) {
      // no settings to read: stays unknown and plays nothing
    }
  }

  /// a text sent from this phone: the identity's first gets the onion.
  /// never waits on anything, the send goes on
  static void sent(String? uid, String k) {
    if (uid == null || uid.isEmpty) return;
    final shown = _shown[k];
    if (shown == true) return;
    if (shown == false) {
      _take(k, uid);
      return;
    }
    warm(k).then((_) {
      if (_shown[k] == false) _take(k, uid);
    });
  }

  static void _take(String k, String uid) {
    _shown[k] = true;
    _startedAt = null;
    due.value = uid;
    SharedPreferences.getInstance()
        .then((p) => p.setBool(k, true))
        .catchError((_) => false);
  }

  /// still to play, or playing, for this bubble
  static bool isFor(String? uid) {
    if (uid == null || due.value != uid) return false;
    final s = _startedAt;
    return s == null || now() - s < total;
  }

  static int begin() => _startedAt ??= now();

  static void reset() {
    _shown.clear();
    _startedAt = null;
    due.value = null;
  }
}

/// the onion beside a bubble of ours, for the send [uid]. lays itself out
/// as nothing: put it in the bubble's stack at its start side
class OnionPeel extends StatefulWidget {
  final String uid;
  const OnionPeel({super.key, required this.uid});

  // the mockup's stage
  static const width = 84.0, height = 56.0, gap = 6.0;

  @override
  State<OnionPeel> createState() => _OnionPeelState();
}

class _OnionPeelState extends State<OnionPeel> with TickerProviderStateMixin {
  AnimationController? _run;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_run != null || motionStill(context)) return;
    if (!FirstOnion.isFor(widget.uid)) return;
    final from = FirstOnion.now() - FirstOnion.begin();
    if (from >= FirstOnion.total) return;
    _run = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: FirstOnion.total),
      value: from / FirstOnion.total,
    )..forward();
  }

  @override
  void dispose() {
    _run?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final run = _run;
    if (run == null || motionStill(context)) return const SizedBox.shrink();
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: run,
          builder: (_, _) => run.isCompleted
              ? const SizedBox.shrink()
              : CustomPaint(
                  key: const ValueKey('onion-peel'),
                  size: const Size(OnionPeel.width, OnionPeel.height),
                  painter: _OnionPainter(
                    t: run.value * FirstOnion.total,
                    rtl: rtl,
                    accent: HaloColors.amber,
                    on: HaloColors.onAmber,
                    ink: HaloColors.text,
                  ),
                ),
        ),
      ),
    );
  }
}

double _seg(double t, num a, num b) => ((t - a) / (b - a)).clamp(0.0, 1.0);
double _eo(double x) => Curves.easeOutCubic.transform(x);

class _OnionPainter extends CustomPainter {
  final double t;
  final bool rtl;
  final Color accent, on, ink;
  const _OnionPainter({
    required this.t,
    required this.rtl,
    required this.accent,
    required this.on,
    required this.ink,
  });

  static const _peels = [460.0, 760.0, 1060.0];
  static const _radii = [16.0, 12.0, 8.0];
  static const _dots = [-48.0, -40.0, -32.0];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    // the mockup's viewbox runs -56..28 by -28..28, the core at 0
    if (rtl) {
      canvas.translate(size.width - 56, 28);
      canvas.scale(-1, 1);
    } else {
      canvas.translate(56, 28);
    }
    final a = _eo(_seg(t, 150, 380));
    final lift = _eo(_seg(t, 1280, 1520));
    // the rings and the core grow in together
    canvas.save();
    canvas.scale(0.8 + 0.2 * a);
    for (var i = 0; i < 3; i++) {
      final p = _eo(_seg(t, _peels[i], _peels[i] + 300));
      final o = a * (1 - p);
      if (o <= 0) continue;
      canvas.drawCircle(
        Offset.zero,
        _radii[i] * (1 + 0.25 * p),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.25
          ..color = accent.withValues(alpha: accent.a * o),
      );
    }
    final core = a * (1 - lift);
    if (core > 0) {
      canvas.save();
      canvas.translate(6 * lift, -14 * lift);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-5, -5, 10, 10),
          const Radius.circular(3),
        ),
        Paint()..color = accent.withValues(alpha: accent.a * core),
      );
      canvas.drawCircle(
        Offset.zero,
        1.6,
        Paint()..color = on.withValues(alpha: on.a * core),
      );
      canvas.restore();
    }
    canvas.restore();
    // the three relays counted off as each ring goes
    final dots = a * (1 - _seg(t, 1360, 1560));
    if (dots > 0) {
      for (var i = 0; i < 3; i++) {
        final lit = t >= _peels[i] + 60;
        final c = lit ? accent : ink;
        canvas.drawCircle(
          Offset(_dots[i], 0),
          2.4,
          Paint()
            ..style = lit ? PaintingStyle.fill : PaintingStyle.stroke
            ..strokeWidth = 1.4
            ..color = c.withValues(alpha: c.a * dots),
        );
        if (lit) {
          canvas.drawCircle(
            Offset(_dots[i], 0),
            2.4,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.4
              ..color = c.withValues(alpha: c.a * dots),
          );
        }
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_OnionPainter old) =>
      old.t != t ||
      old.rtl != rtl ||
      old.accent != accent ||
      old.on != on ||
      old.ink != ink;
}

/// the onion's place in a bubble's stack: outside its start edge, centred
/// on it, taking no room. only the send that has it draws anything
Widget onionBeside(String uid) => PositionedDirectional(
  start: -(OnionPeel.width + OnionPeel.gap),
  top: 0,
  bottom: 0,
  width: OnionPeel.width,
  child: ValueListenableBuilder<String?>(
    valueListenable: FirstOnion.due,
    builder: (_, due, _) => due != uid
        ? const SizedBox.shrink()
        : OverflowBox(
            minHeight: OnionPeel.height,
            maxHeight: OnionPeel.height,
            child: OnionPeel(uid: uid),
          ),
  ),
);
