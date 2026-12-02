// SPDX-License-Identifier: GPL-3.0-or-later
// what a reaction does on its way on: the flight from the bar (or the
// finger) to its chip, the pop and the burst in its own colour when it
// lands, and the one big effect across the chat for a held ❤️ 🔥 😂 or
// fokia. all of it is drawn over the app and takes no taps. under reduced
// motion none of it plays
import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../stickers/sticker_pack.dart';
import '../stickers/sticker_view.dart';
import '../theme.dart';
import 'fokia_face.dart';
import 'reaction_kinds.dart';

/// the flight's curve, cubic-bezier(.3, 0, .1, 1)
const kReactFlyCurve = Cubic(0.3, 0, 0.1, 1);
const kReactFlyTime = Duration(milliseconds: 260);
const kReactBurstTime = Duration(milliseconds: 500);
const kReactHoldTime = Duration(milliseconds: 450);
// a new big effect fades the one playing out in this
const _bigFadeOut = Duration(milliseconds: 120);

/// a reaction on its way to a chip that is not drawn yet: the chip that
/// turns ours with that emoji next, soon after, takes it and lands it
class ReactionPulse {
  ReactionPulse({DateTime Function()? now}) : _now = now ?? DateTime.now;
  final DateTime Function() _now;

  // how long a flight waits for its chip
  static const wait = Duration(milliseconds: 900);

  final Map<String, (Rect?, DateTime, Duration)> _loose = {};

  /// [emoji] was picked: from [from] on screen, or from nowhere. [after]:
  /// it leaves there only then (a double tap's heart pops first)
  void send(String emoji, {Rect? from, Duration after = Duration.zero}) {
    _loose[emoji] = (from, _now(), after);
  }

  /// a chip turned ours with [emoji]: whether something was sent its way,
  /// from where, and when it leaves. true once per send
  (bool, Rect?, Duration) take(String emoji) {
    final got = _loose.remove(emoji);
    if (got == null) return (false, null, Duration.zero);
    final age = _now().difference(got.$2);
    if (age > wait) return (false, null, Duration.zero);
    final left = got.$3 - age;
    return (true, got.$1, left.isNegative ? Duration.zero : left);
  }

  /// what was sent for [emoji] goes unused: it was taken off instead
  void drop(String emoji) => _loose.remove(emoji);

  @visibleForTesting
  void clear() => _loose.clear();
}

final reactionPulse = ReactionPulse();

OverlayState? _overlay(BuildContext context) =>
    Overlay.maybeOf(context, rootOverlay: true);

// an overlay entry that plays once and goes
OverlayEntry? _play(
  BuildContext context,
  Widget Function(VoidCallback done) build,
) {
  final o = _overlay(context);
  if (o == null) return null;
  late final OverlayEntry entry;
  var gone = false;
  void done() {
    if (gone) return;
    gone = true;
    entry.remove();
  }

  entry = OverlayEntry(
    builder: (_) => IgnorePointer(
      child: Material(type: MaterialType.transparency, child: build(done)),
    ),
  );
  o.insert(entry);
  return entry;
}

/// a rect on screen of what [context] draws
Rect? globalRectOf(BuildContext context) {
  final box = context.findRenderObject();
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// [emoji] flies from [from] to [to], 260 ms, over everything. done when
/// it lands
Future<void> flyReaction(
  BuildContext context,
  String emoji,
  Rect from,
  Rect to,
) {
  final c = Completer<void>();
  final e = _play(
    context,
    (done) => _Timed(
      time: kReactFlyTime,
      done: () {
        done();
        if (!c.isCompleted) c.complete();
      },
      builder: (t) => _Flight(emoji: emoji, from: from, to: to, t: t),
    ),
  );
  if (e == null) c.complete();
  return c.future;
}

/// a ring and ten sparks out of [at] in [colour], over 420 ms
void burstAt(BuildContext context, Rect at, Color colour, {double scale = 1}) {
  final seed = math.Random().nextInt(1 << 30);
  _play(
    context,
    (done) => _Timed(
      time: kReactBurstTime,
      done: done,
      builder: (t) => CustomPaint(
        size: Size.infinite,
        painter: BurstPainter(
          centre: at.center,
          colour: colour,
          t: t,
          seed: seed,
          scale: scale,
        ),
      ),
    ),
  );
}

class _Flight extends StatelessWidget {
  final String emoji;
  final Rect from;
  final Rect to;
  final double t;
  const _Flight({
    required this.emoji,
    required this.from,
    required this.to,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    final sz = math.min(from.width, from.height) * 0.78;
    final target = math.max(8.0, math.min(to.width, to.height));
    final sc = target / sz;
    final d = to.center - from.center;
    final u = kReactFlyCurve.transform(t);
    // through a point above the line, a little bigger, as the board has it
    final mid = Offset(d.dx * 0.45, d.dy * 0.45 - 34);
    final midScale = (1 + sc) / 2 + 0.12;
    late Offset at;
    late double s;
    if (u < 0.5) {
      final k = u / 0.5;
      at = Offset.lerp(Offset.zero, mid, k)!;
      s = ui.lerpDouble(1, midScale, k)!;
    } else {
      final k = (u - 0.5) / 0.5;
      at = Offset.lerp(mid, d, k)!;
      s = ui.lerpDouble(midScale, sc, k)!;
    }
    final c = from.center + at;
    return Stack(
      children: [
        Positioned(
          left: c.dx - sz / 2,
          top: c.dy - sz / 2,
          width: sz,
          height: sz,
          child: Transform.scale(
            scale: s,
            child: Center(child: ReactionGlyph(emoji, size: sz * 0.82)),
          ),
        ),
      ],
    );
  }
}

/// the burst: a ring growing out and fading, and ten sparks, dots and bars
/// in turn, flying out and shrinking
class BurstPainter extends CustomPainter {
  final Offset centre;
  final Color colour;
  final double t;
  final int seed;
  final double scale;
  BurstPainter({
    required this.centre,
    required this.colour,
    required this.t,
    required this.seed,
    this.scale = 1,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final r = math.Random(seed);
    // the ring: 360 ms of the 500
    final rt = (t * 500 / 360).clamp(0.0, 1.0);
    if (rt < 1) {
      final e = Curves.easeOut.transform(rt);
      final s = 0.4 + (1.8 * scale - 0.4) * e;
      canvas.drawCircle(
        centre,
        14 * s,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 * s
          ..color = colour.withValues(alpha: 0.9 * (1 - e)),
      );
    }
    for (var i = 0; i < 10; i++) {
      final dot = i.isEven;
      final ang = (i / 10 * 360 + (r.nextDouble() * 24 - 12)) * math.pi / 180;
      final dist = (20 + r.nextDouble() * 14) * scale;
      final dur = 400 + r.nextDouble() * 100;
      final pt = (t * 500 / dur).clamp(0.0, 1.0);
      if (pt >= 1) continue;
      final e = Curves.easeOut.transform(pt);
      final reach = 4 + (dist - 4) * e;
      final s = 1 - 0.7 * e;
      canvas.save();
      canvas.translate(centre.dx, centre.dy);
      canvas.rotate(ang);
      canvas.translate(0, -reach);
      canvas.scale(s);
      final p = Paint()..color = colour.withValues(alpha: 1 - e);
      if (dot) {
        canvas.drawCircle(Offset.zero, 2.5, p);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: 2.5, height: 8),
            const Radius.circular(2),
          ),
          p,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(BurstPainter old) => old.t != t;
}

// plays [time] once, then calls done
class _Timed extends StatefulWidget {
  final Duration time;
  final VoidCallback done;
  final Widget Function(double t) builder;
  const _Timed({required this.time, required this.done, required this.builder});

  @override
  State<_Timed> createState() => _TimedState();
}

class _TimedState extends State<_Timed> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.time,
  )..forward().whenComplete(widget.done);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (_, _) => widget.builder(_c.value),
  );
}

// ---- the big effects ----

/// how long each big effect plays
Duration bigEffectTime(String emoji) => switch (emoji) {
  kFokia => const Duration(milliseconds: 2000),
  '😂' => const Duration(milliseconds: 1800),
  _ => const Duration(milliseconds: 1700),
};

_BigFxState? _bigNow;

/// the big effect of [emoji] across the screen, once. a new one fades the
/// one playing out. nothing for a reaction without one, or with reduced
/// motion
void playBigEffect(BuildContext context, String emoji) {
  if (!isBigReaction(emoji)) return;
  if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return;
  _bigNow?.fadeOut();
  if (emoji == kFokia) unawaited(loadFokiaWalk());
  final rtl = Directionality.maybeOf(context) == TextDirection.rtl;
  final bottom = MediaQuery.maybeViewInsetsOf(context)?.bottom ?? 0;
  final seed = math.Random().nextInt(1 << 30);
  final light = HaloColors.isLight;
  _play(
    context,
    (done) => _BigFx(
      emoji: emoji,
      seed: seed,
      rtl: rtl,
      bottomInset: bottom,
      light: light,
      done: done,
    ),
  );
}

/// the walking fokia: her own small pack, read once
Future<Sticker?> loadFokiaWalk() => _walk ??= () async {
  try {
    final pack = StickerPack.parse(
      await rootBundle.load('assets/stickers/fokiawalk.kst'),
    );
    return _walkReady = pack.sticker(1);
  } catch (_) {
    _walk = null;
    return null;
  }
}();
Future<Sticker?>? _walk;
Sticker? _walkReady;

class _BigFx extends StatefulWidget {
  final String emoji;
  final int seed;
  final bool rtl;
  final bool light;
  final double bottomInset;
  final VoidCallback done;
  const _BigFx({
    required this.emoji,
    required this.seed,
    required this.rtl,
    required this.light,
    required this.bottomInset,
    required this.done,
  });

  @override
  State<_BigFx> createState() => _BigFxState();
}

class _BigFxState extends State<_BigFx> with TickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: bigEffectTime(widget.emoji),
  );
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: _bigFadeOut,
    value: 1,
  );

  @override
  void initState() {
    super.initState();
    _bigNow = this;
    _c.forward().whenComplete(_finish);
  }

  void fadeOut() {
    if (_bigNow == this) _bigNow = null;
    _fade.reverse().whenComplete(_finish);
  }

  void _finish() {
    if (_bigNow == this) _bigNow = null;
    widget.done();
  }

  @override
  void dispose() {
    if (_bigNow == this) _bigNow = null;
    _c.dispose();
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ms = bigEffectTime(widget.emoji).inMilliseconds.toDouble();
    return FadeTransition(
      opacity: _fade,
      child: LayoutBuilder(
        builder: (context, box) {
          final size = box.biggest;
          if (widget.emoji == kFokia) {
            return AnimatedBuilder(
              animation: _c,
              builder: (_, _) => _Waddle(
                t: _c.value * ms,
                size: size,
                rtl: widget.rtl,
                light: widget.light,
                base: size.height - widget.bottomInset - 64,
              ),
            );
          }
          return AnimatedBuilder(
            animation: _c,
            builder: (_, _) => CustomPaint(
              size: size,
              painter: BigEffectPainter(
                emoji: widget.emoji,
                ms: _c.value * ms,
                seed: widget.seed,
                colour: reactionColour(widget.emoji),
              ),
            ),
          );
        },
      ),
    );
  }
}

// one keyframe of a flying emoji: when (0..1), where, how big, how seen
typedef _Key = (double at, Offset d, double scale, double alpha, double rot);

_Key _between(List<_Key> keys, double u) {
  for (var i = 1; i < keys.length; i++) {
    final a = keys[i - 1], b = keys[i];
    if (u <= b.$1) {
      final k = ((u - a.$1) / (b.$1 - a.$1)).clamp(0.0, 1.0);
      return (
        u,
        Offset.lerp(a.$2, b.$2, k)!,
        ui.lerpDouble(a.$3, b.$3, k)!,
        ui.lerpDouble(a.$4, b.$4, k)!,
        ui.lerpDouble(a.$5, b.$5, k)!,
      );
    }
  }
  return keys.last;
}

/// hearts rising and swaying, laughing faces tossed up and falling, a row
/// of fire with embers: each over a soft wash of its colour
class BigEffectPainter extends CustomPainter {
  final String emoji;
  // ms since it started
  final double ms;
  final int seed;
  final Color colour;
  BigEffectPainter({
    required this.emoji,
    required this.ms,
    required this.seed,
    required this.colour,
  });

  static final Map<(String, int), TextPainter> _glyphs = {};
  static TextPainter _glyph(String e, double size) {
    final k = (e, size.round());
    return _glyphs[k] ??= TextPainter(
      text: TextSpan(
        text: e,
        style: TextStyle(fontSize: size.roundToDouble() * 0.86, height: 1),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
  }

  void _draw(Canvas c, String e, Offset at, double size, _Key k) {
    if (k.$4 <= 0) return;
    final g = _glyph(e, size);
    c.save();
    c.translate(at.dx + k.$2.dx, at.dy + k.$2.dy);
    c.rotate(k.$5 * math.pi / 180);
    c.scale(k.$3);
    final p = Offset(-g.width / 2, -g.height / 2);
    if (k.$4 < 1) {
      c.saveLayer(
        Rect.fromCenter(center: Offset.zero, width: size * 2, height: size * 2),
        Paint()..color = Color.fromRGBO(0, 0, 0, k.$4),
      );
      g.paint(c, p);
      c.restore();
    } else {
      g.paint(c, p);
    }
    c.restore();
  }

  void _wash(Canvas c, Size s, Alignment at, double alpha) {
    // 0 to full at .3 of 1100 ms, back to none at its end
    final t = (ms / 1100).clamp(0.0, 1.0);
    final o = t < 0.3 ? t / 0.3 : 1 - (t - 0.3) / 0.7;
    if (o <= 0) return;
    final centre = at.alongSize(s);
    final far = [
      Offset.zero,
      Offset(s.width, 0),
      Offset(0, s.height),
      Offset(s.width, s.height),
    ].map((p) => (p - centre).distance).reduce(math.max);
    c.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = ui.Gradient.radial(
          centre,
          far,
          [colour.withValues(alpha: alpha * o), colour.withValues(alpha: 0)],
          [0, 0.7],
        ),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = math.Random(seed);
    double rnd(double a, double b) => a + r.nextDouble() * (b - a);
    final w = size.width, h = size.height;
    switch (emoji) {
      case '❤️':
        _wash(canvas, size, const Alignment(0, 0.7), 0x40 / 255);
        for (var i = 0; i < 16; i++) {
          final sz = rnd(18, 36), x = rnd(24, w - 24), y = rnd(h - 120, h - 60);
          final sw = rnd(-26, 26), up = rnd(h * 0.45, h * 0.8);
          final dur = rnd(1000, 1250), delay = i * 25.0;
          final u = ((ms - delay) / dur).clamp(0.0, 1.0);
          if (ms < delay) continue;
          final k = _between([
            (0, Offset.zero, 0.3, 0, 0),
            (0.25, Offset(sw, -up * 0.3), 1, 1, 0),
            (0.7, Offset(-sw * 0.6, -up * 0.7), 1, 1, 0),
            (1, Offset(sw * 0.4, -up), 0.8, 0, 0),
          ], const Cubic(0.3, 0.6, 0.4, 1).transform(u));
          _draw(canvas, '❤️', Offset(x, y), sz, k);
        }
      case '😂':
        for (var i = 0; i < 12; i++) {
          final x = rnd(30, w - 30), sz = rnd(26, 44);
          final peak = rnd(h * 0.35, h * 0.6), dx = rnd(-90, 90);
          final rot = rnd(-300, 300), dur = rnd(1050, 1250), delay = i * 40.0;
          if (ms < delay) continue;
          final u = ((ms - delay) / dur).clamp(0.0, 1.0);
          // up fast and slowing, then down gathering speed
          final _Key k;
          if (u < 0.45) {
            final e = const Cubic(0.2, 0.7, 0.4, 1).transform(u / 0.45);
            k = (
              u,
              Offset(dx * 0.5 * e, -peak * e),
              1,
              e.clamp(0.0, 1.0),
              rot * 0.5 * e,
            );
          } else {
            final e = const Cubic(
              0.6,
              0,
              0.8,
              0.4,
            ).transform((u - 0.45) / 0.55);
            k = (
              u,
              Offset(dx * 0.5 + dx * 0.5 * e, -peak + (peak + 120) * e),
              1,
              1,
              rot * 0.5 + rot * 0.5 * e,
            );
          }
          _draw(canvas, '😂', Offset(x, h - 70), sz, k);
        }
      case '🔥':
        _wash(canvas, size, const Alignment(0, 1), 0x55 / 255);
        for (var i = 0; i < 5; i++) {
          final sz = rnd(42, 64), delay = i * 50.0;
          if (ms < delay) continue;
          final u = ((ms - delay) / 1150).clamp(0.0, 1.0);
          final k = _between([
            (0, const Offset(0, 70), 0.6, 0, 0),
            (0.3, const Offset(0, -14), 1.1, 1, 0),
            (0.5, const Offset(0, -6), 0.95, 1, 0),
            (0.7, const Offset(0, -16), 1.05, 1, 0),
            (1, const Offset(0, 70), 0.7, 0, 0),
          ], Curves.easeInOut.transform(u));
          _draw(canvas, '🔥', Offset(w * (i + 0.5) / 5, h - 100), sz, k);
        }
        const embers = [
          Color(0xFFFB923C),
          Color(0xFFF59E0B),
          Color(0xFFFBBF24),
          Color(0xFFF472B6),
        ];
        for (var i = 0; i < 22; i++) {
          final sz = rnd(3, 7), x = rnd(10, w - 10), c = embers[i % 4];
          final up = rnd(h * 0.3, h * 0.7), dx = rnd(-30, 30);
          final dur = rnd(900, 1250), delay = rnd(0, 300);
          if (ms < delay) continue;
          final u = const Cubic(
            0.3,
            0.6,
            0.5,
            1,
          ).transform(((ms - delay) / dur).clamp(0.0, 1.0));
          final k = _between([
            (0, Offset.zero, 1, 0, 0),
            (0.3, Offset(dx, -up * 0.4), 1, 1, 0),
            (1, Offset(-dx, -up), 1, 0, 0),
          ], u);
          if (k.$4 <= 0) continue;
          final at = Offset(x, h - 40) + k.$2;
          canvas.drawCircle(
            at,
            sz,
            Paint()
              ..color = c.withValues(alpha: 0.5 * k.$4)
              ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
          );
          canvas.drawCircle(
            at,
            sz / 2,
            Paint()..color = c.withValues(alpha: k.$4),
          );
        }
    }
  }

  @override
  bool shouldRepaint(BigEffectPainter old) => old.ms != ms;
}

// fokia crossing the chat over the composer: linear on x so she never looks
// rushed, eight rocking steps that lift her 4 px, a 14 px hop in the
// middle, and little cream puffs behind each step. the other way round in
// a right-to-left language
class _Waddle extends StatelessWidget {
  final double t;
  final Size size;
  final bool rtl;
  final bool light;
  final double base;
  const _Waddle({
    required this.t,
    required this.size,
    required this.rtl,
    required this.light,
    required this.base,
  });

  static const _crossing = 1900.0;
  static const _side = 124.0;
  static const _steps = 8;

  @override
  Widget build(BuildContext context) {
    final p = (t / _crossing).clamp(0.0, 1.0);
    final x0 = -_side, x1 = size.width + 6;
    final x = rtl ? x1 + (x0 - x1) * p : x0 + (x1 - x0) * p;
    final step = (p * _steps).floor().clamp(0, _steps - 1);
    final sp = p * _steps - step;
    var rot = 0.0, lift = 0.0, sx = 1.0, sy = 1.0;
    if (step == 4) {
      // the hop: squash, up 14 px stretched, land squashed
      final (k1, k2, k3) = (0.15, 0.55, 0.85);
      if (sp < k1) {
        final e = sp / k1;
        lift = 2 * e;
        sx = 1 + 0.06 * e;
        sy = 1 - 0.1 * e;
      } else if (sp < k2) {
        final e = Curves.easeInOut.transform((sp - k1) / (k2 - k1));
        lift = 2 + (-14 - 2) * e;
        sx = 1.06 + (0.96 - 1.06) * e;
        sy = 0.9 + (1.06 - 0.9) * e;
      } else if (sp < k3) {
        final e = Curves.easeInOut.transform((sp - k2) / (k3 - k2));
        lift = -14 + 14 * e;
        sx = 0.96 + (1.07 - 0.96) * e;
        sy = 1.06 + (0.92 - 1.06) * e;
      } else {
        final e = (sp - k3) / (1 - k3);
        sx = 1.07 + (1 - 1.07) * e;
        sy = 0.92 + (1 - 0.92) * e;
      }
    } else {
      // rock from one side to level, lifted at mid-step
      final side = step.isOdd ? 6.0 : -6.0;
      final e = Curves.easeInOut.transform(sp < 0.5 ? sp / 0.5 : 1.0);
      rot = side * (1 - e);
      lift = sp < 0.5
          ? -4 * Curves.easeInOut.transform(sp / 0.5)
          : -4 * (1 - Curves.easeInOut.transform((sp - 0.5) / 0.5));
    }
    final walk = _walkReady;
    final Widget art = walk == null
        ? const FokiaFace(size: _side * 0.7)
        : StickerView(sticker: walk, size: _side, loops: 1, label: null);
    final puffs = <Widget>[];
    final puff = light ? const Color(0xFFCBBFA8) : const Color(0xFFF4EDE1);
    final r = math.Random(7);
    for (var i = 1; i < _steps; i++) {
      final at = _crossing * i / _steps;
      final age = (t - at) / 400;
      if (age < 0 || age >= 1) {
        r.nextDouble();
        r.nextDouble();
        r.nextDouble();
        r.nextDouble();
        continue;
      }
      final pi = i / _steps;
      final px =
          (rtl ? x1 + (x0 - x1) * pi : x0 + (x1 - x0) * pi) +
          _side * (rtl ? 0.7 : 0.25);
      for (var j = 0; j < 2; j++) {
        final sz = 6 + r.nextDouble() * 4;
        final jx = r.nextDouble() * 12 - 6;
        final s = 0.4 + 1.0 * age;
        puffs.add(
          Positioned(
            left: px + jx + (rtl ? 8 : -8) * age - sz / 2,
            top: base - 6 - 6 * age - sz / 2,
            child: Opacity(
              opacity: 0.8 * (1 - age),
              child: Transform.scale(
                scale: s,
                child: Container(
                  width: sz,
                  height: sz,
                  decoration: BoxDecoration(
                    color: puff,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ...puffs,
        Positioned(
          left: x,
          top: base - _side + 8,
          width: _side,
          height: _side,
          child: Transform.translate(
            offset: Offset(0, lift),
            child: Transform(
              alignment: const Alignment(0, 0.84),
              transform: Matrix4.identity()
                ..rotateZ(rot * math.pi / 180)
                ..scaleByDouble(rtl ? -sx : sx, sy, 1, 1),
              child: art,
            ),
          ),
        ),
      ],
    );
  }
}
