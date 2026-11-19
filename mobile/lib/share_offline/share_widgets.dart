// SPDX-License-Identifier: GPL-3.0-or-later
// the parts the share screens are made of: the 4 word tiles, the two step
// bar, the live dot, the wi-fi arcs, the done mark with its burst, and the
// buttons and cards in the house look
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../l10n/marked.dart';
import '../theme.dart';
import '../widgets/motion.dart' show motionStill;
import '../widgets/press_scale.dart';

/// the share screens' own ease, the mockup's cubic-bezier(.22,1,.36,1)
const kShareEase = Cubic(0.22, 1, 0.36, 1);
const kShareBack = Cubic(0.34, 1.56, 0.64, 1);

/// the page's side margin
const kShareSide = 22.0;

/// a section's label: small mono, sentence case
class ShareLabel extends StatelessWidget {
  final String text;
  final Color? color;
  const ShareLabel(this.text, {super.key, this.color});
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: HaloType.mono(size: 10, color: color ?? HaloColors.text),
  );
}

/// a serif headline whose *marked* words are amber and slanted
class ShareHead extends StatelessWidget {
  final String text;
  final double size;
  final TextAlign align;
  final Color? color;
  const ShareHead(
    this.text, {
    super.key,
    this.size = 25,
    this.align = TextAlign.start,
    this.color,
  });
  @override
  Widget build(BuildContext context) {
    final base = HaloType.serif(
      size: size,
      color: color ?? HaloColors.text,
      height: size >= 30 ? 1.12 : 1.15,
    );
    return Semantics(
      header: true,
      child: Text.rich(
        TextSpan(
          style: base,
          children: markedSpans(
            text,
            base.copyWith(
              color: color ?? HaloColors.amberText,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        textAlign: align,
      ),
    );
  }
}

/// a plain paragraph, or the small one
TextStyle shareP() => HaloType.sans(size: 14.5, color: HaloColors.text);
TextStyle shareSm() =>
    HaloType.sans(size: 12.5, color: HaloColors.text, height: 1.45);

enum CardTone { plain, green, warn, rose }

class ShareCard extends StatelessWidget {
  final Widget child;
  final CardTone tone;
  final EdgeInsetsGeometry padding;
  const ShareCard({
    super.key,
    required this.child,
    this.tone = CardTone.plain,
    this.padding = const EdgeInsets.all(14),
  });
  @override
  Widget build(BuildContext context) {
    final (bg, edge) = switch (tone) {
      CardTone.plain => (HaloColors.surface2, HaloColors.line),
      CardTone.green => (
        HaloColors.greenSoft,
        HaloColors.green.withValues(alpha: 0.45),
      ),
      CardTone.warn => (
        HaloColors.warn.withValues(alpha: HaloColors.isLight ? 0.12 : 0.14),
        HaloColors.warn.withValues(alpha: 0.45),
      ),
      CardTone.rose => (
        HaloColors.rose.withValues(alpha: 0.08),
        HaloColors.rose.withValues(alpha: 0.45),
      ),
    };
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: edge, width: 0.5),
      ),
      child: child,
    );
  }
}

/// the small amber "Best" chip after a row's label
class BestChip extends StatelessWidget {
  const BestChip({super.key});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
    decoration: BoxDecoration(
      color: HaloColors.amber,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      l10n.shareBest,
      style: HaloType.sans(
        size: 10.5,
        weight: FontWeight.w600,
        color: HaloColors.onAmber,
      ),
    ),
  );
}

/// kryfo's app tile: the wax K
class KTile extends StatelessWidget {
  final double size;
  const KTile({super.key, this.size = 40});
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: const Color(0xFFE58A2B),
      borderRadius: BorderRadius.circular(size * 0.28),
    ),
    alignment: Alignment.center,
    child: Text(
      'K',
      style: HaloType.serif(
        size: size * 0.56,
        weight: FontWeight.w600,
        italic: true,
        color: HaloColors.amberInk,
        height: 1,
      ),
    ),
  );
}

enum ShareButtonKind { primary, ghost, rose }

/// a full-width button in the house shape, with an icon when it has one
class ShareButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final ShareButtonKind kind;
  const ShareButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.kind = ShareButtonKind.primary,
  });
  @override
  Widget build(BuildContext context) {
    final (bg, fg, edge) = switch (kind) {
      ShareButtonKind.primary => (HaloColors.amber, HaloColors.onAmber, null),
      ShareButtonKind.ghost => (
        Colors.transparent,
        HaloColors.text,
        HaloColors.line,
      ),
      ShareButtonKind.rose => (HaloColors.roseFill, HaloColors.onRose, null),
    };
    return PressScale(
      label: label,
      onTap: onTap,
      scale: 0.97,
      child: Container(
        constraints: const BoxConstraints(minHeight: 46),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(13),
          border: edge == null ? null : Border.all(color: edge),
        ),
        child: ExcludeSemantics(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: fg),
                const SizedBox(width: 9),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: HaloType.sans(
                    size: 14,
                    weight: FontWeight.w600,
                    color: fg,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// the screens' bar: back or close, and the serif title
class ShareBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onClose;
  const ShareBar({super.key, this.title = '', this.onBack, this.onClose});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          children: [
            if (onBack != null)
              IconButton(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: onBack,
                icon: Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_forward
                      : Icons.arrow_back,
                  color: HaloColors.text2,
                ),
              ),
            if (onClose != null)
              IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: onClose,
                icon: Icon(Icons.close, color: HaloColors.text2),
              ),
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 4),
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: HaloType.pageTitle(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// the 4 words. four in a row, or two by two with their numbers; the
/// green tick comes in tile by tile once they match. always english, left
/// to right, whatever the app's language
class WordTiles extends StatelessWidget {
  final List<String> words;
  final bool row;
  // the tiles light green with a tick, one after another
  final bool ok;
  final bool bad;
  const WordTiles(
    this.words, {
    super.key,
    this.row = true,
    this.ok = false,
    this.bad = false,
  });

  @override
  Widget build(BuildContext context) {
    final tiles = [
      for (var i = 0; i < words.length; i++)
        _WordTile(index: i, word: words[i], small: row, ok: ok, bad: bad),
    ];
    final Widget grid = row
        ? Row(
            children: [
              for (var i = 0; i < tiles.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(child: tiles[i]),
              ],
            ],
          )
        : Column(
            children: [
              for (var r = 0; r < 2; r++) ...[
                if (r > 0) const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: tiles[r * 2]),
                    const SizedBox(width: 8),
                    Expanded(child: tiles[r * 2 + 1]),
                  ],
                ),
              ],
            ],
          );
    return Semantics(
      container: true,
      label: l10n.shareWordsSaid(words.join(', ')),
      child: ExcludeSemantics(
        child: Directionality(textDirection: TextDirection.ltr, child: grid),
      ),
    );
  }
}

class _WordTile extends StatefulWidget {
  final int index;
  final String word;
  final bool small;
  final bool ok;
  final bool bad;
  const _WordTile({
    required this.index,
    required this.word,
    required this.small,
    required this.ok,
    required this.bad,
  });
  @override
  State<_WordTile> createState() => _WordTileState();
}

class _WordTileState extends State<_WordTile>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
    value: widget.ok ? 1 : 0,
  );

  @override
  void didUpdateWidget(_WordTile old) {
    super.didUpdateWidget(old);
    if (widget.ok && !old.ok) {
      if (motionStill(context)) {
        _c.value = 1;
      } else {
        // 110 ms apart, as the mockup staggers them
        Future.delayed(Duration(milliseconds: 110 * widget.index), () {
          if (mounted) _c.forward(from: 0);
        });
      }
    } else if (!widget.ok && old.ok) {
      _c.value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final small = widget.small;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        // the colour takes the first half, the tick pops in after
        final lit = Curves.easeOut.transform((_c.value * 2).clamp(0.0, 1.0));
        final pop = kShareBack.transform(
          ((_c.value - 0.1) / 0.54).clamp(0.0, 1.0),
        );
        final edge = widget.bad
            ? HaloColors.rose
            : Color.lerp(HaloColors.line2, HaloColors.green, lit)!;
        final bg = widget.bad
            ? HaloColors.rose.withValues(alpha: 0.08)
            : Color.lerp(HaloColors.surface2, HaloColors.greenSoft, lit)!;
        final fg = widget.bad ? HaloColors.roseText : HaloColors.text;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              padding: small
                  ? const EdgeInsets.symmetric(vertical: 9, horizontal: 2)
                  : const EdgeInsets.symmetric(vertical: 13, horizontal: 6),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(small ? 10 : 12),
                border: Border.all(color: edge),
              ),
              child: Text(
                widget.word,
                textAlign: TextAlign.center,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.fade,
                style: HaloType.sans(
                  size: small ? 13.5 : 17,
                  weight: FontWeight.w600,
                  color: fg,
                  height: 1.5,
                ),
              ),
            ),
            if (!small)
              PositionedDirectional(
                top: 5,
                start: 8,
                child: Text(
                  '${widget.index + 1}',
                  style: HaloType.mono(size: 9.5, color: HaloColors.text),
                ),
              ),
            if (pop > 0)
              Positioned(
                top: -6,
                right: -6,
                child: Transform.scale(
                  scale: pop,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: HaloColors.green,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// the two step bar: a lit step fills from the start once
class StepBar extends StatelessWidget {
  final int lit;
  const StepBar(this.lit, {super.key});
  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 14),
        child: Row(
          children: [
            for (var i = 0; i < 2; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: SizedBox(
                    height: 4,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ColoredBox(color: HaloColors.surface3),
                        if (i < lit)
                          TweenAnimationBuilder<double>(
                            // a key per step: only the one just lit fills
                            key: ValueKey('seg$i'),
                            tween: Tween(begin: still ? 1 : 0, end: 1),
                            duration: still
                                ? Duration.zero
                                : const Duration(milliseconds: 500),
                            curve: kShareEase,
                            builder: (_, v, _) => FractionallySizedBox(
                              alignment: AlignmentDirectional.centerStart,
                              widthFactor: v,
                              child: ColoredBox(color: HaloColors.amber),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// a status dot that rings outward while something is live
class LiveDot extends StatefulWidget {
  final bool warn;
  final bool live;
  const LiveDot({super.key, this.warn = false, this.live = true});
  @override
  State<LiveDot> createState() => _LiveDotState();
}

class _LiveDotState extends State<LiveDot> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.live && !motionStill(context)) {
      if (!_c.isAnimating) _c.repeat();
    } else {
      _c.stop();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.warn ? HaloColors.warn : HaloColors.green;
    final ring = widget.live && !motionStill(context);
    return SizedBox(
      width: 9,
      height: 9,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(color: c, shape: BoxShape.circle),
          ),
          if (ring)
            AnimatedBuilder(
              animation: _c,
              builder: (_, _) {
                final t = Curves.easeOut.transform(_c.value);
                return Positioned(
                  left: -5,
                  top: -5,
                  right: -5,
                  bottom: -5,
                  child: Opacity(
                    opacity: 0.7 * (1 - t),
                    child: Transform.scale(
                      scale: 0.5 + t,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: c, width: 2),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

/// three rings going out from the wi-fi tile while android makes it. still
/// under reduced motion: the tile alone
class WifiArcs extends StatefulWidget {
  const WifiArcs({super.key});
  @override
  State<WifiArcs> createState() => _WifiArcsState();
}

class _WifiArcsState extends State<WifiArcs>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (motionStill(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return ExcludeSemantics(
      child: SizedBox(
        width: 120,
        height: 120,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (!still)
              for (var i = 0; i < 3; i++)
                AnimatedBuilder(
                  animation: _c,
                  builder: (_, _) {
                    final t = Curves.easeOut.transform((_c.value + i / 3) % 1);
                    return Opacity(
                      opacity: 0.8 * (1 - t),
                      child: Transform.scale(
                        scale: 0.3 + 0.7 * t,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: HaloColors.amber,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: HaloColors.amberSoft,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.wifi_rounded,
                size: 30,
                color: HaloColors.amber,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// a 72 tile with one icon, for the stopped and error screens
class StatusTile extends StatelessWidget {
  final IconData icon;
  final CardTone tone;
  const StatusTile(this.icon, {super.key, this.tone = CardTone.plain});
  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      CardTone.warn => (
        HaloColors.warn.withValues(alpha: HaloColors.isLight ? 0.12 : 0.14),
        HaloColors.warn,
      ),
      CardTone.rose => (
        HaloColors.rose.withValues(alpha: 0.08),
        HaloColors.rose,
      ),
      CardTone.green => (HaloColors.greenSoft, HaloColors.green),
      CardTone.plain => (HaloColors.amberSoft, HaloColors.amber),
    };
    return ExcludeSemantics(
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(22),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 32, color: fg),
      ),
    );
  }
}

/// the done moment: a green disc, the ring drawn round, the tick, and a
/// small burst in amber and green. about a second; under reduced motion it
/// is simply there
class DoneMark extends StatefulWidget {
  const DoneMark({super.key});
  @override
  State<DoneMark> createState() => _DoneMarkState();
}

class _DoneMarkState extends State<DoneMark>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (motionStill(context)) {
      _c.value = 1;
    } else if (_c.value == 0 && !_c.isAnimating) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return ExcludeSemantics(
      child: SizedBox(
        width: 132,
        height: 132,
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, _) => CustomPaint(
            painter: _DonePainter(
              ms: _c.value * 1400,
              burst: !still,
              green: HaloColors.green,
              soft: HaloColors.greenSoft,
              amber: HaloColors.amber,
            ),
          ),
        ),
      ),
    );
  }
}

class _DonePainter extends CustomPainter {
  final double ms;
  final bool burst;
  final Color green;
  final Color soft;
  final Color amber;
  _DonePainter({
    required this.ms,
    required this.burst,
    required this.green,
    required this.soft,
    required this.amber,
  });

  // how far a part is along, from its delay over its length
  double _at(double delay, double len, [Curve c = kShareEase]) =>
      c.transform(((ms - delay) / len).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 132;
    canvas.scale(k);
    const o = Offset(66, 66);
    // the disc grows in with a little overshoot
    final disc = _at(450, 500, kShareBack);
    if (disc > 0) {
      canvas.save();
      canvas.translate(66, 66);
      canvas.scale(0.6 + 0.4 * disc);
      canvas.translate(-66, -66);
      canvas.drawCircle(
        o,
        50,
        Paint()..color = soft.withValues(alpha: soft.a * disc.clamp(0, 1)),
      );
      canvas.restore();
    }
    // the ring draws round from the top
    final ring = _at(50, 600);
    if (ring > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: o, radius: 54),
        -math.pi / 2,
        2 * math.pi * ring,
        false,
        Paint()
          ..color = green
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round,
      );
    }
    // then the tick
    final tick = _at(500, 350);
    if (tick > 0) {
      final path = Path()
        ..moveTo(46, 67)
        ..lineTo(60, 81)
        ..lineTo(87, 52);
      final m = path.computeMetrics().first;
      canvas.drawPath(
        m.extractPath(0, m.length * tick),
        Paint()
          ..color = green
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
    if (!burst) return;
    // twelve dots fly out and fade
    const wax = Color(0xFFE58A2B);
    final cols = [amber, green, wax];
    for (var i = 0; i < 12; i++) {
      final delay = 550.0 + (i % 3) * 40;
      final raw = ((ms - delay) / 750).clamp(0.0, 1.0);
      if (raw <= 0 || raw >= 1) continue;
      final t = kShareEase.transform(raw);
      final fade = raw < 0.25 ? raw / 0.25 : 1 - (raw - 0.25) / 0.75;
      final a = (i * 30 + (i % 2) * 12) * math.pi / 180;
      final d = 86 * t;
      final c = o + Offset(math.sin(a) * d, -math.cos(a) * d);
      canvas.drawCircle(
        c,
        4 * (0.4 + 0.6 * t),
        Paint()..color = cols[i % 3].withValues(alpha: fade.clamp(0, 1)),
      );
    }
  }

  @override
  bool shouldRepaint(_DonePainter old) =>
      old.ms != ms || old.burst != burst || old.green != green;
}

/// a number that counts up to [value] once, easing out
class CountUp extends StatelessWidget {
  final int value;
  final TextStyle style;
  const CountUp(this.value, {super.key, required this.style});
  @override
  Widget build(BuildContext context) {
    final still = motionStill(context) || value < 2;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: still ? value.toDouble() : 0, end: value.toDouble()),
      duration: still ? Duration.zero : const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (_, v, _) => Text('${v.round()}', style: style),
    );
  }
}

/// the counter's number: it bumps up a little each time it goes up
class BumpCount extends StatefulWidget {
  final int value;
  final int bumps;
  final TextStyle style;
  const BumpCount({
    super.key,
    required this.value,
    required this.bumps,
    required this.style,
  });
  @override
  State<BumpCount> createState() => _BumpCountState();
}

class _BumpCountState extends State<BumpCount>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  );

  @override
  void didUpdateWidget(BumpCount old) {
    super.didUpdateWidget(old);
    if (widget.bumps != old.bumps && !motionStill(context)) {
      _c.forward(from: 0);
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
    builder: (_, child) {
      // up to 1.22 at 40%, back with the overshoot ease
      final v = _c.value;
      final s = v < 0.4
          ? 1 + 0.22 * kShareBack.transform(v / 0.4)
          : 1.22 - 0.22 * kShareBack.transform((v - 0.4) / 0.6);
      return Transform.scale(scale: s, child: child);
    },
    child: Text('${widget.value}', style: widget.style),
  );
}

/// a row in a numbered list: the number in a soft round, green once done
class StepLine extends StatelessWidget {
  final int n;
  final String text;
  final bool done;
  const StepLine(this.n, this.text, {super.key, this.done = false});
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: motionStill(context)
              ? Duration.zero
              : const Duration(milliseconds: 250),
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: done ? HaloColors.greenSoft : HaloColors.amberSoft,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: done
              ? Icon(Icons.check_rounded, size: 14, color: HaloColors.greenText)
              : Text(
                  '$n',
                  style: HaloType.mono(size: 12, color: HaloColors.amberText),
                ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              text,
              style: HaloType.sans(
                size: 14,
                color: HaloColors.text,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// the screens' own enter: a short slide in from the side with a fade
Widget shareSwitch(BuildContext context, Widget child) {
  final still = motionStill(context);
  return AnimatedSwitcher(
    duration: still ? Duration.zero : const Duration(milliseconds: 260),
    switchInCurve: kShareEase,
    switchOutCurve: Curves.easeIn,
    layoutBuilder: (cur, prev) =>
        Stack(alignment: Alignment.topCenter, children: [...prev, ?cur]),
    transitionBuilder: (c, a) {
      final rtl = Directionality.of(context) == TextDirection.rtl;
      return FadeTransition(
        opacity: a,
        child: AnimatedBuilder(
          animation: a,
          builder: (_, ch) => Transform.translate(
            offset: Offset((1 - a.value) * 26 * (rtl ? -1 : 1), 0),
            child: ch,
          ),
          child: c,
        ),
      );
    },
    child: child,
  );
}
