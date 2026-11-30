// SPDX-License-Identifier: GPL-3.0-or-later
// the atmosphere behind a conversation. local only, never sent. every one
// keeps message text at full contrast.
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'doodle.dart';
import 'theme.dart';
import 'l10n/l10n.dart';

enum Atmo {
  none,
  ember,
  dusk,
  moss,
  rose,
  dots,
  grid,
  waves,
  doodle,
  rain,
  lateNight,
  warmAfternoon,
  snow,
  desert,
  paper,
}

Atmo atmoFromName(String? n) => switch (n) {
  'ember' => Atmo.ember,
  'dusk' => Atmo.dusk,
  'moss' => Atmo.moss,
  'rose' => Atmo.rose,
  'dots' => Atmo.dots,
  'grid' => Atmo.grid,
  'waves' => Atmo.waves,
  'doodle' => Atmo.doodle,
  'rain' => Atmo.rain,
  'lateNight' => Atmo.lateNight,
  'warmAfternoon' => Atmo.warmAfternoon,
  'snow' => Atmo.snow,
  'desert' => Atmo.desert,
  'paper' => Atmo.paper,
  _ => Atmo.none,
};

bool atmoIsPattern(Atmo a) =>
    a == Atmo.dots || a == Atmo.grid || a == Atmo.waves || a == Atmo.doodle;

bool atmoIsMood(Atmo a) => moodOf(a) != null;

Color atmoAccent(Atmo a) => switch (a) {
  Atmo.ember => HaloColors.amber,
  Atmo.dusk => HaloColors.violet,
  Atmo.moss => HaloColors.green,
  Atmo.rose => HaloColors.rose,
  Atmo.dots || Atmo.grid || Atmo.waves || Atmo.doodle => HaloColors.text2,
  Atmo.none => HaloColors.surface,
  _ => moodOf(a)!.base,
};

String atmoLabel(Atmo a) => switch (a) {
  Atmo.none => l10n.atmosphereNone,
  Atmo.ember => l10n.atmosphereEmber,
  Atmo.dusk => l10n.atmosphereDusk,
  Atmo.moss => l10n.atmosphereMoss,
  Atmo.rose => l10n.atmosphereRose,
  Atmo.dots => l10n.atmosphereDots,
  Atmo.grid => l10n.atmosphereGrid,
  Atmo.waves => l10n.atmosphereWaves,
  Atmo.doodle => l10n.atmosphereDoodle,
  Atmo.rain => l10n.atmosphereRain,
  Atmo.lateNight => l10n.atmosphereLateNight,
  Atmo.warmAfternoon => l10n.atmosphereWarmAfternoon,
  Atmo.snow => l10n.atmosphereSnow,
  Atmo.desert => l10n.atmosphereDesert,
  Atmo.paper => l10n.atmospherePaper,
};

enum AtmoDrift { none, rain, snow, glow }

// base is the room's tint, wash how strongly it lies over the surface,
// bubble how far the incoming bubble leans toward it, dim the ink on top.
// kept out of the palette on purpose: scenery at low alpha, not colours
// for text or buttons to borrow.
class AtmoMood {
  final Color base;
  final double wash;
  final double bubble;
  final double dim;
  final AtmoDrift drift;
  const AtmoMood({
    required this.base,
    required this.wash,
    required this.bubble,
    this.dim = 0,
    this.drift = AtmoDrift.none,
  });
}

// each value is the most that keeps text, text2, text3 and the accent's
// words at 4.5:1 on the ground and on the incoming bubble
const _moods = <Atmo, AtmoMood>{
  Atmo.rain: AtmoMood(
    base: Color(0xFF2E3B4A),
    wash: 0.52,
    bubble: 0.27,
    dim: 0.12,
    drift: AtmoDrift.rain,
  ),
  Atmo.lateNight: AtmoMood(
    base: Color(0xFF1D1B33),
    wash: 0.68,
    bubble: 0.45,
    dim: 0.30,
  ),
  Atmo.warmAfternoon: AtmoMood(
    base: Color(0xFF6B4416),
    wash: 0.26,
    bubble: 0.05,
    drift: AtmoDrift.glow,
  ),
  Atmo.snow: AtmoMood(
    base: Color(0xFF9FB3C8),
    wash: 0.10,
    bubble: 0,
    drift: AtmoDrift.snow,
  ),
  Atmo.desert: AtmoMood(base: Color(0xFF9A7040), wash: 0.20, bubble: 0),
  Atmo.paper: AtmoMood(base: Color(0xFFE9DEC6), wash: 0.07, bubble: 0),
};

// light grounds: the dark moods lie thin, the light ones may lean more
const _moodsLight = <Atmo, AtmoMood>{
  Atmo.rain: AtmoMood(
    base: Color(0xFF2E3B4A),
    wash: 0.12,
    bubble: 0.04,
    drift: AtmoDrift.rain,
  ),
  Atmo.lateNight: AtmoMood(base: Color(0xFF1D1B33), wash: 0.10, bubble: 0.04),
  Atmo.warmAfternoon: AtmoMood(
    base: Color(0xFF6B4416),
    wash: 0.12,
    bubble: 0.05,
    drift: AtmoDrift.glow,
  ),
  Atmo.snow: AtmoMood(
    base: Color(0xFF9FB3C8),
    wash: 0.10,
    bubble: 0.16,
    drift: AtmoDrift.snow,
  ),
  Atmo.desert: AtmoMood(base: Color(0xFF9A7040), wash: 0.18, bubble: 0.08),
  Atmo.paper: AtmoMood(base: Color(0xFFE9DEC6), wash: 0.07, bubble: 0.12),
};

AtmoMood? moodOf(Atmo a) => (HaloColors.isLight ? _moodsLight : _moods)[a];

// the incoming bubble colour under the atmosphere in force here, or the
// palette's own when there is none
Color atmoBubbleIn(BuildContext context, [Color? fallback]) {
  final plain = fallback ?? HaloColors.bubbleIn;
  final atmo = AtmoScope.of(context);
  final mood = atmo == null ? null : moodOf(atmo);
  if (mood == null) return plain;
  return Color.lerp(plain, mood.base, mood.bubble)!;
}

// tells the bubbles which atmosphere the conversation is under, and
// whether a photo lies behind it: words drawn on the page then wear a chip
class AtmoScope extends InheritedWidget {
  final Atmo atmo;
  final bool photo;
  const AtmoScope({
    super.key,
    required this.atmo,
    this.photo = false,
    required super.child,
  });
  static Atmo? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AtmoScope>()?.atmo;
  static bool photoOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AtmoScope>()?.photo ?? false;
  @override
  bool updateShouldNotify(AtmoScope old) =>
      old.atmo != atmo || old.photo != photo;
}

// the patterns, drawn in the line colour so they sit behind the bubbles
// without competing with them. scale lets the picker swatch show the same
// thing smaller.
class PatternPainter extends CustomPainter {
  final Atmo atmo;
  final double scale;
  // read when made: a theme switch makes a new one, which repaints
  final Color ink;
  PatternPainter(this.atmo, {this.scale = 1}) : ink = HaloColors.line2;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = ink.withValues(alpha: 0.55)
      ..strokeWidth = 1 * scale
      ..style = PaintingStyle.stroke;
    switch (atmo) {
      case Atmo.dots:
        final step = 26.0 * scale;
        final fill = Paint()..color = ink.withValues(alpha: 0.7);
        for (var y = step / 2; y < size.height; y += step) {
          for (var x = step / 2; x < size.width; x += step) {
            canvas.drawCircle(Offset(x, y), 1.2 * scale, fill);
          }
        }
      case Atmo.grid:
        final step = 34.0 * scale;
        for (var x = 0.0; x < size.width; x += step) {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
        }
        for (var y = 0.0; y < size.height; y += step) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
        }
      case Atmo.waves:
        final step = 30.0 * scale;
        final amp = 5.0 * scale;
        final len = 48.0 * scale;
        for (var y = step / 2; y < size.height + amp; y += step) {
          final path = Path()..moveTo(0, y);
          for (var x = 0.0; x <= size.width; x += 4) {
            path.lineTo(x, y + amp * math.sin(x / len * 2 * math.pi));
          }
          canvas.drawPath(path, p);
        }
      case Atmo.doodle:
        paintDoodle(canvas, size, scale: scale);
      default:
        break;
    }
  }

  @override
  bool shouldRepaint(PatternPainter old) =>
      old.atmo != atmo || old.scale != scale || old.ink != ink;
}

// the slow element of a mood. phase runs 0..1 over about a minute
class _DriftPainter extends CustomPainter {
  final AtmoMood mood;
  final ValueListenable<double> phase;
  _DriftPainter(this.mood, this.phase) : super(repaint: phase);

  @override
  void paint(Canvas canvas, Size size) {
    final t = phase.value;
    final rnd = math.Random(7);
    switch (mood.drift) {
      case AtmoDrift.rain:
        final p = Paint()
          ..color = mood.base.withValues(alpha: 0.35)
          ..strokeWidth = 1;
        for (var i = 0; i < 36; i++) {
          final x0 = rnd.nextDouble() * size.width;
          final y0 = rnd.nextDouble() * size.height;
          final len = 14 + rnd.nextDouble() * 18;
          final speed = 0.6 + rnd.nextDouble() * 0.6;
          final y = (y0 + t * size.height * speed * 4) % (size.height + len);
          final x = x0 - (y - y0) * 0.08;
          canvas.drawLine(Offset(x, y - len), Offset(x - len * 0.08, y), p);
        }
      case AtmoDrift.snow:
        final p = Paint()..color = mood.base.withValues(alpha: 0.45);
        for (var i = 0; i < 28; i++) {
          final x0 = rnd.nextDouble() * size.width;
          final y0 = rnd.nextDouble() * size.height;
          final r = 1.2 + rnd.nextDouble() * 1.8;
          final speed = 0.4 + rnd.nextDouble() * 0.5;
          final sway = rnd.nextDouble() * 12;
          final y = (y0 + t * size.height * speed * 2) % (size.height + 8);
          final x = x0 + math.sin((t * 6 + i) * math.pi) * sway;
          canvas.drawCircle(Offset(x, y), r, p);
        }
      case AtmoDrift.glow:
        final cx =
            size.width * (0.2 + 0.6 * (0.5 + 0.5 * math.sin(t * 2 * math.pi)));
        final cy = size.height * 0.15;
        final radius = size.shortestSide * 0.9;
        final glow = Paint()
          ..shader =
              RadialGradient(
                colors: [
                  mood.base.withValues(alpha: 0.22),
                  mood.base.withValues(alpha: 0.0),
                ],
              ).createShader(
                Rect.fromCircle(center: Offset(cx, cy), radius: radius),
              );
        canvas.drawCircle(Offset(cx, cy), radius, glow);
      case AtmoDrift.none:
        break;
    }
  }

  @override
  bool shouldRepaint(_DriftPainter old) => old.mood != mood;
}

// paper's grain, static: a few faint fibres in the line colour
class _GrainPainter extends CustomPainter {
  final Color ink = HaloColors.line2;
  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(11);
    final p = Paint()
      ..color = ink.withValues(alpha: 0.35)
      ..strokeWidth = 0.6;
    for (var i = 0; i < 120; i++) {
      final x = rnd.nextDouble() * size.width;
      final y = rnd.nextDouble() * size.height;
      final len = 6 + rnd.nextDouble() * 14;
      canvas.drawLine(
        Offset(x, y),
        Offset(x + len, y + rnd.nextDouble() * 2 - 1),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_GrainPainter old) => old.ink != ink;
}

class AtmosphereWash extends StatefulWidget {
  final Atmo atmo;
  const AtmosphereWash(this.atmo, {super.key});

  // steps the drifts have drawn, for the tests
  @visibleForTesting
  static int frames = 0;

  @override
  State<AtmosphereWash> createState() => _AtmosphereWashState();
}

// steps a second a drift needs to read as smooth: rain falls fastest, snow
// and the warm glow barely move. every one divides 60 and 120 hz evenly
int driftFps(AtmoDrift d) => switch (d) {
  AtmoDrift.rain => 30,
  AtmoDrift.snow || AtmoDrift.glow => 20,
  AtmoDrift.none => 0,
};

// the longest step taken at once: a longer gap was time off screen, and
// the drift goes on from where it was instead of jumping
const _maxStep = 0.1;
// how far ahead of a step the ticker is woken, so the step lands on the
// frame it is due on and not one later
const _wakeEarly = Duration(milliseconds: 8);

class _AtmosphereWashState extends State<AtmosphereWash>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  final _phase = ValueNotifier<double>(0);
  // steps on the frame clock, since a coarse timer stutters on the snow.
  // between steps no frame is asked for: a timer wakes it for the next one.
  // a covering page and the lock pane mute it, and then nothing wakes
  Ticker? _tick;
  Timer? _rest;
  Duration? _last;
  bool _front = true;
  // reduced motion: the drift stands still where it is
  bool _still = false;

  AtmoDrift get _drift => moodOf(widget.atmo)?.drift ?? AtmoDrift.none;
  bool get _runs => _drift != AtmoDrift.none && _front && !_still;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final s = WidgetsBinding.instance.lifecycleState;
    _front = s == null || s == AppLifecycleState.resumed;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _sync();
  }

  @override
  void didUpdateWidget(AtmosphereWash old) {
    super.didUpdateWidget(old);
    if (old.atmo != widget.atmo) _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _front = state == AppLifecycleState.resumed;
    _sync();
  }

  void _sync() {
    final t = _tick;
    if (!_runs) {
      _rest?.cancel();
      _rest = null;
      if (t != null && t.isActive) t.stop();
      return;
    }
    if (_rest != null || (t != null && t.isActive)) return;
    (_tick ??= createTicker(_step)).start();
  }

  void _step(Duration elapsed) {
    final now = SchedulerBinding.instance.currentFrameTimeStamp;
    final last = _last;
    _last = now;
    // the first step counts from the frame it was started in
    final gap = last == null ? elapsed : now - last;
    final dt = math.min(gap.inMicroseconds / 1e6, _maxStep);
    _phase.value = (_phase.value + dt / 60) % 1.0;
    AtmosphereWash.frames++;
    _tick!.stop();
    final fps = driftFps(_drift);
    if (fps == 0) return;
    _rest = Timer(Duration(microseconds: 1000000 ~/ fps) - _wakeEarly, () {
      _rest = null;
      if (mounted && _runs) _tick!.start();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _rest?.cancel();
    _tick?.dispose();
    _phase.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final atmo = widget.atmo;
    if (atmo == Atmo.none) return const SizedBox.shrink();
    if (atmoIsPattern(atmo)) {
      return IgnorePointer(
        child: CustomPaint(painter: PatternPainter(atmo), size: Size.infinite),
      );
    }
    final mood = moodOf(atmo);
    if (mood != null) {
      return IgnorePointer(
        child: Stack(
          children: [
            Positioned.fill(
              child: ColoredBox(color: mood.base.withValues(alpha: mood.wash)),
            ),
            if (mood.dim > 0)
              Positioned.fill(
                child: ColoredBox(
                  color: HaloColors.ink.withValues(alpha: mood.dim),
                ),
              ),
            if (atmo == Atmo.paper)
              Positioned.fill(
                child: CustomPaint(
                  painter: _GrainPainter(),
                  size: Size.infinite,
                ),
              ),
            if (mood.drift != AtmoDrift.none)
              Positioned.fill(
                child: CustomPaint(
                  painter: _DriftPainter(mood, _phase),
                  size: Size.infinite,
                ),
              ),
          ],
        ),
      );
    }
    final accent = atmoAccent(atmo);
    final deep = Color.lerp(accent, HaloColors.ink, 0.55)!;
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    accent.withValues(alpha: 0.17),
                    accent.withValues(alpha: 0.05),
                    deep.withValues(alpha: 0.13),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.6, -1.0),
                  radius: 1.2,
                  colors: [
                    accent.withValues(alpha: 0.15),
                    accent.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
