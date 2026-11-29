// SPDX-License-Identifier: GPL-3.0-or-later
// shared motion: the house spring, the tor warmup graph, send pills and the
// status dot.

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'back_preview.dart';
import 'tick_mark.dart';
import '../l10n/l10n.dart';
import '../theme.dart' show HaloColors, HaloType, track, slant;
import '../l10n/marked.dart';
import '../l10n/numbers.dart';
import 'text_ground.dart';

const kInk = Color(0xFF0D0B09);
const kSurface = Color(0xFF161310);
const kSurface2 = Color(0xFF201C17);
const kSurface3 = Color(0xFF2A251F);
const kLine = Color(0xFF2F2922);
const kLine2 = Color(0xFF3D3629);
const kText = Color(0xFFF5F1EA);
const kText2 = Color(0xFFC8BFB2);
const kText3 = Color(0xFF948A7E);
const kAmber = Color(0xFFE58A2B);
const kAmberSoft = Color(0x24E58A2B);
// the tor graph's not-ready state is a status: it keeps the gold
const kWarmGold = Color(0xFFF59E0B);
const kGreen = Color(0xFF34D399);
// the onion route's own colour, so three hops read differently from one
const kViolet = Color(0xFFA78BFA);
// the relay route's colour. cool enough never to read as tor's violet or
// amber's "still working on it".
const kCyan = Color(0xFF4BB8C9);
const kGreenSoft = Color(0x2434D399);

// the house spring: settles in about 235 ms with a hint of overshoot
const kHouseSpring = SpringDescription(mass: 1, stiffness: 520, damping: 34);

/// the house spring from [from] to [to]. done within half a percent: the
/// default tolerance adds 600 ms of creep nobody can see
SpringSimulation houseSpring(double from, double to, [double velocity = 0]) =>
    SpringSimulation(
      kHouseSpring,
      from,
      to,
      velocity,
      tolerance: const Tolerance(distance: 0.005, velocity: 0.05),
    );

/// how long the house spring takes as a curve. the tail past it is under a
/// percent, so the snap to rest cannot be seen
const kHouseTime = Duration(milliseconds: 300);

/// the house spring as a curve, for implicit animations and tweens run over
/// [kHouseTime]: the same small overshoot and settle, no controller needed
class HouseCurve extends Curve {
  const HouseCurve();
  static final _spring = SpringSimulation(kHouseSpring, 0, 1, 0);

  @override
  double transformInternal(double t) =>
      _spring.x(t * kHouseTime.inMicroseconds / 1e6);
}

const kHouseCurve = HouseCurve();

/// true when the phone asks for no movement: fades at most, or nothing
bool motionStill(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

enum TorStatus { off, starting, bootstrapped, publishing, reachable }

/// what the route picture shows over tor's own stage: nothing, a route no
/// relay has answered through, or no network
enum GraphHold { none, relay, offline }

enum PrivacyMode { fast, normal, private }

// the shared screen transition: a short rise and fade. with reduced motion
// only the fade. one shape either way, so a page open when the setting
// flips keeps its state. a back swipe on android 14 and on moves the page
// with the finger (back_preview.dart)
Route<T> haloRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 280),
    reverseTransitionDuration: const Duration(milliseconds: 280),
    // a page with no scaffold of its own still gets plain text
    pageBuilder: (_, _, _) => TextGround(child: page),
    // the rise and fade, and android's back swipe moving the page
    transitionsBuilder: (context, anim, _, child) =>
        BackPreview(animation: anim, child: child),
  );
}

TorStatus parseTorStatus(String raw) {
  final parts = raw.split('|');
  if (parts.isEmpty) return TorStatus.off;
  switch (parts[0]) {
    case 'starting':
      return TorStatus.starting;
    case 'bootstrapped':
      return TorStatus.bootstrapped;
    case 'publishing':
      return TorStatus.publishing;
    case 'reachable':
      return TorStatus.reachable;
    default:
      return TorStatus.off;
  }
}

int parseBootstrapPct(String raw) {
  final parts = raw.split('|');
  if (parts.length < 2) return 0;
  return int.tryParse(parts[1]) ?? 0;
}

// whether the route carries traffic, judged by relay connections rather than
// by tor's own report. an engine without the field reads as true.
bool parseRouteOK(String raw) {
  final parts = raw.split('|');
  if (parts.length < 4) return true;
  return parts[3] == '1';
}

// our relays down while tor carries other streams: the engine's word,
// false from an engine that does not say it
bool parseRelaysDown(String raw) {
  final parts = raw.split('|');
  return parts.length >= 6 && parts[5] == '1';
}

// bumped every time the route is torn down on purpose
int parseRouteGen(String raw) {
  final parts = raw.split('|');
  if (parts.length < 5) return 0;
  return int.tryParse(parts[4]) ?? 0;
}

// ---- tor warmup graph ----
// 4 onions on a zig-zag wave (SELF/GUARD/MIDDLE/HSDIR). the curve fills as
// tor progresses, the active onion glows with expanding rings, and on
// reachable everything turns green and pulses in sequence. a hold says what
// tor's stage alone does not: a route up that no relay has answered through
// stays amber, and with no network the picture rests

class TorWarmupGraph extends StatefulWidget {
  final TorStatus status;
  final int bootstrapPct;
  final GraphHold hold;

  /// messages already go out through the route: a tor still publishing
  /// shows ready, its address finishing in the background
  final bool carries;
  const TorWarmupGraph({
    super.key,
    required this.status,
    this.bootstrapPct = 0,
    this.hold = GraphHold.none,
    this.carries = false,
  });
  @override
  State<TorWarmupGraph> createState() => _TorWarmupGraphState();
}

class _TorWarmupGraphState extends State<TorWarmupGraph>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl;
  int _phase = 0;
  Timer? _phaseTimer;

  @override
  void initState() {
    super.initState();
    _ctl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _phase = _targetPhase();
  }

  // with reduced motion the picture rests: no glow running round, and a
  // new stage shows at once
  bool _rest = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _rest = motionStill(context);
    if (_rest) {
      _ctl.stop();
      _phaseTimer?.cancel();
      _phase = _targetPhase();
    } else if (!_ctl.isAnimating) {
      _ctl.repeat();
    }
  }

  @override
  void didUpdateWidget(TorWarmupGraph old) {
    super.didUpdateWidget(old);
    final target = _targetPhase();
    if (_rest) {
      _phase = target;
    } else if (target != _phase) {
      _walkTo(target);
    }
  }

  @override
  void dispose() {
    _phaseTimer?.cancel();
    _ctl.dispose();
    super.dispose();
  }

  // ready to chat while the address is still on its way to the network
  bool get _finishing =>
      widget.carries && !_held && widget.status != TorStatus.reachable;

  int _targetPhase() {
    if (_finishing) return 4;
    switch (widget.status) {
      case TorStatus.off:
        return 0;
      case TorStatus.starting:
        return 1;
      case TorStatus.bootstrapped:
        return 2;
      case TorStatus.publishing:
        return 3;
      case TorStatus.reachable:
        return 4;
    }
  }

  void _walkTo(int target) {
    _phaseTimer?.cancel();
    if (_phase == target) return;
    final stepDur = _phase < target
        ? const Duration(milliseconds: 1100)
        : const Duration(milliseconds: 200);
    _phaseTimer = Timer(stepDur, () {
      if (!mounted) return;
      setState(() {
        if (_phase < target) {
          _phase++;
        } else if (_phase > target) {
          _phase--;
        }
      });
      _walkTo(target);
    });
  }

  // the whole route lit, the address node still glowing while it finishes
  int get _activeIdx {
    if (_phase == 0) return -1;
    if (_phase == 4) return 3;
    return _phase - 1;
  }

  double get _progress {
    switch (_phase) {
      case 0:
        return 0;
      case 1:
        return 0.0;
      case 2:
        return 0.33;
      case 3:
        return 0.66;
      case 4:
        return 1.0;
      default:
        return 0;
    }
  }

  List<int> get _lit {
    if (_phase == 0) return const [];
    if (_phase == 4) return const [0, 1, 2, 3];
    return List.generate(_phase - 1, (i) => i);
  }

  String get _label {
    if (widget.hold == GraphHold.relay) return l10n.motionNoRelayYet;
    if (widget.hold == GraphHold.offline) return l10n.motionOffline;
    if (_finishing) return l10n.motionReady;
    switch (widget.status) {
      case TorStatus.off:
        return l10n.motionStandby;
      case TorStatus.starting:
        return l10n.motionConnecting;
      case TorStatus.bootstrapped:
        return l10n.motionBuilding;
      case TorStatus.publishing:
        return l10n.motionPublishing;
      case TorStatus.reachable:
        return l10n.motionReady;
    }
  }

  String get _italic {
    if (widget.hold == GraphHold.relay) return l10n.motionTheRouteIsUp;
    if (widget.hold == GraphHold.offline) return l10n.motionNoNetwork;
    if (_finishing) return l10n.motionReadyToChat;
    switch (widget.status) {
      case TorStatus.off:
        return l10n.motionPreparingToConnect;
      case TorStatus.starting:
        return l10n.motionFindingAPrivatePath;
      case TorStatus.bootstrapped:
        return l10n.motionCarvingThePath;
      case TorStatus.publishing:
        return l10n.motionAnnouncingYourArrival;
      case TorStatus.reachable:
        return l10n.motionYouReAnonymous;
    }
  }

  String get _help {
    if (widget.hold == GraphHold.relay) return l10n.motionMessagesGoOnceARelay;
    if (widget.hold == GraphHold.offline) return l10n.motionTorPicksUpAgain;
    if (_finishing) return l10n.motionAddressFinishing;
    switch (widget.status) {
      case TorStatus.off:
        return l10n.motionTorIsStartingIn;
      case TorStatus.starting:
        return l10n.motionMakingAFreshRoute;
      case TorStatus.bootstrapped:
        return l10n.motionBouncingThroughRelaysSo;
      case TorStatus.publishing:
        return l10n.motionTellingTheNetworkYou;
      case TorStatus.reachable:
        return l10n.motionYourIpIsHidden;
    }
  }

  String get _circuit {
    if (widget.hold == GraphHold.relay) return l10n.motionOpen;
    if (widget.hold == GraphHold.offline) return '\u2014';
    if (_finishing) return l10n.motionOpen;
    switch (widget.status) {
      case TorStatus.off:
        return '\u2014';
      case TorStatus.starting:
        return l10n.motionBuilding2;
      case TorStatus.bootstrapped:
      case TorStatus.publishing:
        return l10n.motionOpen;
      case TorStatus.reachable:
        return l10n.motionLive;
    }
  }

  int _displayPct() {
    if (widget.bootstrapPct > 0) return widget.bootstrapPct;
    switch (_phase) {
      case 0:
        return 0;
      case 1:
        return 15;
      case 2:
        return 45;
      case 3:
        return 78;
      case 4:
        return 100;
      default:
        return 0;
    }
  }

  bool get _held => widget.hold != GraphHold.none;
  bool get _green =>
      (widget.status == TorStatus.reachable || _finishing) && !_held;
  bool get _standby => _phase == 0 || widget.hold == GraphHold.offline;
  // dark keeps its pale grey; light needs real ink
  Color get _still =>
      HaloColors.isLight ? HaloColors.text3 : const Color(0xFFE5E5E5);
  Color get _accent =>
      _standby ? _still : (_green ? HaloColors.greenText : HaloColors.warnText);

  // a stage's words fade into the next one's instead of snapping
  Widget _crossFade(String words, Widget child) => AnimatedSwitcher(
    duration: _rest ? Duration.zero : const Duration(milliseconds: 260),
    switchInCurve: Curves.easeOutCubic,
    switchOutCurve: Curves.easeIn,
    layoutBuilder: (now, before) =>
        Stack(alignment: Alignment.center, children: [...before, ?now]),
    child: KeyedSubtree(key: ValueKey(words), child: child),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          SizedBox(
            height: 110,
            // the address node's glow fades out as it is published, rather
            // than stopping mid-ring
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: _phase < 4 || _finishing ? 1.0 : 0.0),
              duration: _rest
                  ? Duration.zero
                  : const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (_, glow, _) => AnimatedBuilder(
                animation: _ctl,
                builder: (ctx, _) => ColorFiltered(
                  colorFilter: _standby
                      ? ColorFilter.mode(_still, BlendMode.srcIn)
                      : const ColorFilter.mode(
                          Colors.transparent,
                          BlendMode.dst,
                        ),
                  child: CustomPaint(
                    painter: _ZigZagWarmupPainter(
                      activeIdx: _activeIdx,
                      lit: _lit,
                      progress: _progress,
                      green: _green,
                      t: _ctl.value,
                      glow: glow,
                    ),
                    size: Size.infinite,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _crossFade(
            _label,
            Text(
              _label,
              style: TextStyle(
                fontFamily: HaloType.monoFamily,
                fontFamilyFallback: HaloType.monoFallbackNow,
                fontSize: 11,
                letterSpacing: track(4),
                fontWeight: FontWeight.w500,
                color: _accent,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: _crossFade(
              _italic,
              Text(
                _italic,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: HaloType.serifFamily,
                  fontFamilyFallback: HaloType.serifFallbackNow,
                  fontStyle: slant(),
                  fontSize: 22,
                  fontWeight: FontWeight.w300,
                  color: HaloColors.text,
                  letterSpacing: track(-0.3),
                  height: 1.15,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(width: 56, height: 0.5, color: HaloColors.line2),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: _crossFade(
              _help,
              Text(
                _help,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: HaloType.sansFamily,
                  fontFamilyFallback: HaloType.sansFallbackNow,
                  fontSize: 11.5,
                  color: HaloColors.text,
                  height: 1.55,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: HaloType.monoFamily,
                      fontFamilyFallback: HaloType.monoFallbackNow,
                      fontSize: 10.5,
                      color: HaloColors.text,
                      letterSpacing: track(0.4),
                    ),
                    children: markedSpans(
                      l10n.motionCircuit(_circuit),
                      TextStyle(color: _accent, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                Text(
                  percent(_displayPct() / 100),
                  style: TextStyle(
                    fontFamily: HaloType.monoFamily,
                    fontFamilyFallback: HaloType.monoFallbackNow,
                    fontSize: 10.5,
                    color: _accent,
                    fontWeight: FontWeight.w500,
                    letterSpacing: track(0.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ZigZagWarmupPainter extends CustomPainter {
  final int activeIdx;
  final List<int> lit;
  final double progress;
  final bool green;
  final double t;

  // how much of the active node's glow shows, 0 to 1
  final double glow;
  _ZigZagWarmupPainter({
    required this.activeIdx,
    required this.lit,
    required this.progress,
    required this.green,
    required this.t,
    this.glow = 1,
  });

  // viewBox 296 x 100
  static const _vbW = 296.0;
  static const _vbH = 100.0;
  static const _onionPositions = [
    Offset(40, 60),
    Offset(110, 32),
    Offset(180, 60),
    Offset(250, 22),
  ];
  static const _labels = ['SELF', 'GUARD', 'MIDDLE', 'HSDIR'];

  Path _curve() => Path()
    ..moveTo(40, 60)
    ..cubicTo(75, 60, 75, 32, 110, 32)
    ..cubicTo(145, 32, 145, 60, 180, 60)
    ..cubicTo(215, 60, 215, 22, 250, 22);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / _vbW, size.height / _vbH);
    final dx = (size.width - _vbW * scale) / 2;
    final dy = (size.height - _vbH * scale) / 2;
    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(scale);

    final accent = green ? kGreen : kWarmGold;
    final path = _curve();

    // base dim curve
    canvas.drawPath(
      path,
      Paint()
        ..color = kLine2
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5,
    );

    // progress curve (filled portion)
    if (progress > 0) {
      final metrics = path.computeMetrics().toList();
      final totalLen = metrics.fold<double>(0, (s, m) => s + m.length);
      final targetLen = totalLen * progress;
      final partial = Path();
      var remaining = targetLen;
      for (final m in metrics) {
        if (remaining <= 0) break;
        if (remaining >= m.length) {
          partial.addPath(m.extractPath(0, m.length), Offset.zero);
          remaining -= m.length;
        } else {
          partial.addPath(m.extractPath(0, remaining), Offset.zero);
          remaining = 0;
        }
      }
      // glow
      canvas.drawPath(
        partial,
        Paint()
          ..color = accent.withValues(alpha: 0.45)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      );
      // sharp
      canvas.drawPath(
        partial,
        Paint()
          ..color = accent.withValues(alpha: 0.95)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.9,
      );
    }

    for (int i = 0; i < 4; i++) {
      _drawOnion(canvas, _onionPositions[i], i);
    }

    for (int i = 0; i < 4; i++) {
      _drawLabel(canvas, _labels[i], _onionPositions[i].dx);
    }

    canvas.restore();
  }

  void _drawOnion(Canvas canvas, Offset c, int i) {
    final isActive = i == activeIdx;
    final isLit = lit.contains(i);
    final accent = green ? kGreen : kWarmGold;

    final on = isActive ? glow : 0.0;
    if (on > 0) {
      // expanding rings (2, staggered)
      _drawPulse(canvas, c, t, accent, on);
      _drawPulse(canvas, c, (t + 0.5) % 1.0, accent, on);
    }

    // 4 layered rings, dim by default
    final layers = [
      [11.0, 1.0],
      [7.5, 0.85],
      [4.2, 0.70],
      [1.8, 1.0], // filled core
    ];

    if (isActive || isLit || green) {
      double breathOp = 1.0;
      if (green) {
        // pulse in sequence, phase per onion
        final phase = (t + i * 0.075) % 1.0;
        breathOp = 0.55 + 0.45 * (math.sin(phase * 2 * math.pi) * 0.5 + 0.5);
      }

      for (int k = 0; k < layers.length; k++) {
        final radius = layers[k][0];
        final baseOp = layers[k][1];
        final visible = isActive || isLit || green;
        if (!visible) continue;

        final isCore = k == 3;
        if (isCore) {
          // glow behind the core
          if (on > 0) {
            canvas.drawCircle(
              c,
              radius + 4,
              Paint()
                ..color = accent.withValues(alpha: 0.5 * breathOp * on)
                ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
            );
          }
          canvas.drawCircle(
            c,
            radius,
            Paint()..color = accent.withValues(alpha: baseOp * breathOp),
          );
        } else {
          canvas.drawCircle(
            c,
            radius,
            Paint()
              ..color = accent.withValues(
                alpha: baseOp * breathOp * (0.6 + 0.4 * on),
              )
              ..style = PaintingStyle.stroke
              ..strokeWidth = 0.6,
          );
        }
      }
    } else {
      // dim placeholder: just outer ring
      canvas.drawCircle(
        c,
        11,
        Paint()
          ..color = kLine2.withValues(alpha: 0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.6,
      );
    }
  }

  void _drawPulse(
    Canvas canvas,
    Offset c,
    double phase,
    Color color, [
    double amount = 1,
  ]) {
    final scaleP = 0.7 + 1.5 * phase;
    final op = 0.7 * (1 - phase) * amount;
    if (op <= 0) return;
    canvas.drawCircle(
      c,
      11 * scaleP,
      Paint()
        ..color = color.withValues(alpha: op)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.7,
    );
  }

  void _drawLabel(Canvas canvas, String text, double cx) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: HaloType.monoFamily,
          fontFamilyFallback: HaloType.monoFallbackNow,
          fontSize: 7,
          fontWeight: FontWeight.w500,
          color: warmupLabelInk(
            green: green,
            on: green || activeIdx >= 0 || lit.isNotEmpty,
          ),
          letterSpacing: track(1.3),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(cx - tp.width / 2, 84));
  }

  @override
  bool shouldRepaint(_ZigZagWarmupPainter old) =>
      old.activeIdx != activeIdx ||
      old.progress != progress ||
      old.green != green ||
      old.glow != glow ||
      old.t != t ||
      old.lit.length != lit.length;
}

// a padlock snapping shut with two dots trailing it. the shackle lifts and
// closes on a loop; the dots brighten in sequence behind it, so the thing
// reads as sealed first and travelling second.
class _LockTrailPainter extends CustomPainter {
  final double t;
  final Color color;
  _LockTrailPainter({required this.t, required this.color});

  @override
  void paint(Canvas c, Size s) {
    final body = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    // 0 open, 1 shut. sits closed for most of the cycle so it does not
    // look like it is struggling.
    final close = t < 0.35
        ? (t / 0.35)
        : t < 0.75
        ? 1.0
        : 1.0 - ((t - 0.75) / 0.25);
    final lift = (1 - close) * 3.0;

    const bw = 11.0;
    const bh = 8.0;
    final bx = 0.0;
    final by = s.height - bh;

    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(bx, by, bw, bh),
        const Radius.circular(2),
      ),
      body,
    );

    // shackle: a half round that rides up as it opens
    final r = 3.4;
    final cx = bx + bw / 2;
    final cy = by - lift;
    c.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      3.14159,
      3.14159,
      false,
      stroke,
    );

    // two dots behind, brightening in turn
    for (var i = 0; i < 2; i++) {
      final phase = (t + i * 0.18) % 1.0;
      final a = 0.18 + 0.72 * (0.5 - (phase - 0.5).abs()) * 2;
      c.drawCircle(
        Offset(bx + bw + 4.5 + i * 4.0, s.height - bh / 2),
        1.3,
        Paint()..color = color.withValues(alpha: a.clamp(0.0, 1.0)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LockTrailPainter o) =>
      o.t != t || o.color != color;
}

// ---- send pill, by mode ----
// fast: no pill, the delivered tick shows in the bubble
// normal = "1 hop" + a padlock with two dots trailing it
// private = "3 hops" + 3 rotating onions, staggered
// waiting: a request they have not accepted yet. nothing turns, so it never
// reads as a slow route

class SendPill extends StatefulWidget {
  final PrivacyMode mode;
  final bool delivered;
  final bool waiting;
  // what it says while waiting, when it waits for something of its own
  final String? waitingLabel;
  const SendPill({
    super.key,
    required this.mode,
    this.delivered = false,
    this.waiting = false,
    this.waitingLabel,
  });
  @override
  State<SendPill> createState() => _SendPillState();
}

class _SendPillState extends State<SendPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl;
  @override
  void initState() {
    super.initState();
    _ctl = AnimationController(
      vsync: this,
      // one hop turns faster than three. the pace is the difference you feel
      // before you read the label.
      duration: _paceOf(widget.mode),
    );
  }

  static Duration _paceOf(PrivacyMode m) =>
      Duration(milliseconds: m == PrivacyMode.private ? 1400 : 800);

  // with reduced motion the onions and the trail rest on a middle frame
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _pace();
  }

  @override
  void didUpdateWidget(SendPill old) {
    super.didUpdateWidget(old);
    if (old.mode != widget.mode) {
      // a mode switch mid-send takes the new pace; repeat() keeps the old one
      _ctl.duration = _paceOf(widget.mode);
      if (_ctl.isAnimating) _ctl.repeat();
    }
    if (old.waiting != widget.waiting) _pace();
  }

  // a waiting pill has nothing turning, so it asks for no frames
  void _pace() {
    if (motionStill(context) || widget.waiting) {
      _ctl.stop();
      _ctl.value = 0.5;
    } else if (!_ctl.isAnimating) {
      _ctl.repeat();
    }
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  // the hop's place in its run: none until the bubble has landed, then
  // every 1400 ms while it waits
  bool _looped = false;
  double _last = 0;
  double _cycle() {
    final ms = _ctl.value * OnionHopPainter.run;
    if (ms < _last) _looped = true;
    _last = ms;
    if (!_looped && ms < OnionHopPainter.lead) return -1;
    return (ms - OnionHopPainter.lead) % OnionHopPainter.run;
  }

  int get _onionCount {
    if (widget.waiting && !widget.delivered) return 0;
    switch (widget.mode) {
      case PrivacyMode.fast:
        return 0;
      case PrivacyMode.normal:
        return 1;
      case PrivacyMode.private:
        return 3;
    }
  }

  String get _label {
    if (widget.delivered) return l10n.motionDelivered;
    if (widget.waiting) {
      return widget.waitingLabel ?? l10n.pairCodeWaitingForThem;
    }
    switch (widget.mode) {
      case PrivacyMode.fast:
        return l10n.motionSent;
      case PrivacyMode.normal:
        return l10n.motion1Hop;
      case PrivacyMode.private:
        return l10n.motion3Hops;
    }
  }

  // the route has a colour of its own, so the mode reads at a glance. the
  // text tones, so the words hold 4.5:1 in light too
  Color get _color {
    if (widget.delivered) return HaloColors.greenText;
    if (widget.waiting) return HaloColors.amberText;
    switch (widget.mode) {
      case PrivacyMode.private:
        return HaloColors.violetText;
      case PrivacyMode.normal:
        return HaloColors.sky;
      case PrivacyMode.fast:
        return HaloColors.greenText;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.mode == PrivacyMode.fast &&
        !widget.delivered &&
        !widget.waiting) {
      return const SizedBox.shrink();
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _label,
            style: TextStyle(
              fontFamily: HaloType.monoFamily,
              fontFamilyFallback: HaloType.monoFallbackNow,
              fontSize: 9.5,
              letterSpacing: track(0.5),
              fontWeight: FontWeight.w500,
              color: _color,
            ),
          ),
          if (widget.delivered) ...[
            const SizedBox(width: 5),
            TickMark(color: _color),
          ] else if (widget.waiting)
            ...[]
          else if (widget.mode == PrivacyMode.normal) ...[
            const SizedBox(width: 7),
            SizedBox(
              width: 22,
              height: 11,
              child: AnimatedBuilder(
                animation: _ctl,
                builder: (ctx, _) => CustomPaint(
                  painter: _LockTrailPainter(t: _ctl.value, color: _color),
                  size: Size.infinite,
                ),
              ),
            ),
          ] else if (_onionCount > 0) ...[
            const SizedBox(width: 7),
            // three onions, 10 px and 4 apart, a pip hopping across them
            SizedBox(
              width: 38,
              height: 10,
              child: AnimatedBuilder(
                animation: _ctl,
                builder: (ctx, _) => CustomPaint(
                  key: const ValueKey('onion-hop'),
                  painter: OnionHopPainter(
                    c: motionStill(ctx) ? OnionHopPainter.rest : _cycle(),
                    color: _color,
                    cut: HaloColors.ink,
                    rtl: Directionality.of(ctx) == TextDirection.rtl,
                  ),
                  size: Size.infinite,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// our onion: a wide bulb, two skin lines top to bottom, a sprout with one
// leaf, in a 10 px box around its centre (the three-hops mockup)
final Path _bulb = Path()
  ..moveTo(0, -3.4)
  ..cubicTo(2.6, -1.9, 4.5, -0.2, 4.5, 2.3)
  ..cubicTo(4.5, 4.7, 2.5, 6, 0, 6)
  ..cubicTo(-2.5, 6, -4.5, 4.7, -4.5, 2.3)
  ..cubicTo(-4.5, -0.2, -2.6, -1.9, 0, -3.4)
  ..close();
final Path _skins = Path()
  ..moveTo(-0.6, -2.2)
  ..cubicTo(-2.6, 0, -2.7, 3.6, -0.9, 5.3)
  ..moveTo(0.6, -2.2)
  ..cubicTo(2.6, 0, 2.7, 3.6, 0.9, 5.3);
final Path _sprout = Path()
  ..moveTo(0, -3.4)
  ..lineTo(0, -5.6)
  ..moveTo(0, -4.6)
  ..cubicTo(0.6, -5.9, 1.6, -6.3, 2.6, -6);

/// the 3 hops pill's marks: a pip comes in, hops across three onions
/// filling each, leaves, and they empty for the next run. [c] is ms into
/// a 1400 ms run, below 0 before the first; [rest] is all three full
class OnionHopPainter extends CustomPainter {
  final double c;
  final Color color, cut;
  final bool rtl;
  const OnionHopPainter({
    required this.c,
    required this.color,
    required this.cut,
    this.rtl = false,
  });

  static const run = 1400;
  // the first run waits for the bubble to land
  static const lead = 300;
  static const rest = 1150.0;
  static const _xs = [5.0, 19.0, 33.0];
  static const _stops = [-4.0, 5.0, 19.0, 33.0, 42.0];
  static const _legs = [(0, 180), (260, 440), (520, 700), (760, 940)];

  static double _seg(double t, num a, num b) =>
      ((t - a) / (b - a)).clamp(0.0, 1.0);

  /// how full onion [i] is
  double fill(int i) {
    if (c < 0) return 0;
    return Curves.easeOutCubic.transform(
          _seg(c, _legs[i].$2 - 40, _legs[i].$2 + 80),
        ) *
        (1 - _seg(c, 1150, 1300));
  }

  /// how much of the pip shows
  double get pip =>
      c < 0 || c == rest ? 0 : _seg(c, 0, 80) * (1 - _seg(c, 800, 940));

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    if (rtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = color;
    final skin = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      canvas.save();
      canvas.translate(_xs[i], 5);
      canvas.scale(0.8);
      canvas.translate(0, -0.1);
      canvas.drawPath(_bulb, line);
      canvas.drawPath(_skins, skin..color = color);
      canvas.drawPath(_sprout, line);
      final f = fill(i);
      if (f > 0) {
        canvas.drawPath(
          _bulb,
          Paint()..color = color.withValues(alpha: color.a * f),
        );
        canvas.drawPath(
          _bulb,
          line..color = color.withValues(alpha: color.a * f),
        );
        canvas.drawPath(_skins, skin..color = cut.withValues(alpha: cut.a * f));
        line.color = color;
      }
      canvas.restore();
    }
    final p = pip;
    if (p > 0) {
      var x = _stops[0];
      for (var k = 0; k < _legs.length; k++) {
        if (c >= _legs[k].$1) {
          x =
              _stops[k] +
              (_stops[k + 1] - _stops[k]) *
                  Curves.easeInOutSine.transform(
                    _seg(c, _legs[k].$1, _legs[k].$2),
                  );
        }
      }
      canvas.drawCircle(
        Offset(x, 6),
        1.8,
        Paint()..color = color.withValues(alpha: color.a * p),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(OnionHopPainter old) =>
      old.c != c || old.color != color || old.cut != cut || old.rtl != rtl;
}

// ---- status dot ----
class BreathDot extends StatefulWidget {
  final Color color;
  final double size;
  // how many pulses before it stops, full. null pulses for as long as
  // it is on screen
  final int? breaths;
  const BreathDot({
    super.key,
    this.color = kGreen,
    this.size = 5,
    this.breaths,
  });
  @override
  State<BreathDot> createState() => _BreathDotState();
}

class _BreathDotState extends State<BreathDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl;
  @override
  void initState() {
    super.initState();
    _ctl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(count: widget.breaths);
  }

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      _ctl.stop();
      return Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: widget.color),
      );
    }
    return AnimatedBuilder(
      animation: _ctl,
      builder: (ctx, _) {
        final op = !_ctl.isAnimating && widget.breaths != null
            ? 1.0
            : 0.5 + 0.5 * math.sin(_ctl.value * 2 * math.pi);
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color.withValues(alpha: op),
          ),
        );
      },
    );
  }
}

// the node names under the tor graph. dark keeps its soft tones; light
// needs real ink, the canvas sits on the sheet's light ground
@visibleForTesting
Color warmupLabelInk({required bool green, required bool on}) {
  if (HaloColors.isLight) {
    if (!on) return HaloColors.text3;
    return green ? HaloColors.greenText : HaloColors.warnText;
  }
  if (!on) return kText3;
  return (green ? kGreen : kWarmGold).withValues(alpha: 0.7);
}
