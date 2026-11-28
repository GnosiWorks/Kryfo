// SPDX-License-Identifier: GPL-3.0-or-later
// the reaction bar over a held bubble, the 1:1's and the group's: seven
// reactions in round buttons, ours with an amber ring, reply after a line.
// it grows with the menu (MenuPop) and the reactions fade up 12 ms apart. a tap picks; holding ❤️ 🔥 😂 or fokia fills a ring
// round it for 450 ms and then plays its big effect. holding any other, or
// any under reduced motion, is a tap
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/motion.dart';
import 'reaction_fx.dart';
import 'reaction_kinds.dart';

class ReactionPicker extends StatefulWidget {
  final List<String> emojis;
  final String? selected;
  final void Function(String) onPick;
  // held for the big effect, which plays here before this is called. null:
  // a hold picks as a tap does
  final void Function(String)? onHold;
  final VoidCallback onReply;
  // what a screen reader says for the reply button
  final String replyLabel;
  const ReactionPicker({
    super.key,
    required this.replyLabel,
    required this.emojis,
    required this.selected,
    required this.onPick,
    required this.onReply,
    this.onHold,
  });

  @override
  State<ReactionPicker> createState() => _ReactionPickerState();
}

class _ReactionPickerState extends State<ReactionPicker>
    with SingleTickerProviderStateMixin {
  // the emojis' stagger: 20 ms in, 12 ms apart, 200 ms each, eased out
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: Duration(
      milliseconds: _lead + _gap * widget.emojis.length + _each,
    ),
  )..forward();
  static const _lead = 20, _gap = 12, _each = 200;
  bool _picked = false;

  @override
  void initState() {
    super.initState();
    if (widget.emojis.contains(kFokia)) unawaited(loadFokiaWalk());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _pick(String e, Rect? from, {required bool big}) {
    if (_picked) return;
    _picked = true;
    // ours flies to its chip, unless it is taken off
    if (e != widget.selected || big) reactionPulse.send(e, from: from);
    final hold = widget.onHold;
    if (big && hold != null) {
      playBigEffect(context, e);
      hold(e);
    } else {
      widget.onPick(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    final n = widget.emojis.length;
    final total = _ctrl.duration!.inMilliseconds;
    // seven and reply are 363 px: a narrower phone gets them a little smaller
    final room = MediaQuery.maybeSizeOf(context)?.width;
    final bar = Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          border: Border.all(color: HaloColors.line2, width: 1),
          borderRadius: BorderRadius.circular(27),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < n; i++) ...[
              if (i > 0) const SizedBox(width: 1),
              _stagger(
                still: still,
                start: (_lead + _gap * i) / total,
                end: (_lead + _gap * i + _each) / total,
                child: _ReactButton(
                  emoji: widget.emojis[i],
                  selected: widget.emojis[i] == widget.selected,
                  holds:
                      widget.onHold != null && isBigReaction(widget.emojis[i]),
                  onPick: _pick,
                ),
              ),
            ],
            Container(
              width: 1,
              height: 26,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              color: HaloColors.line2,
            ),
            Semantics(
              label: widget.replyLabel,
              button: true,
              excludeSemantics: true,
              onTap: widget.onReply,
              child: _Round(
                onTap: widget.onReply,
                child: Icon(
                  Icons.reply_rounded,
                  size: 21,
                  color: HaloColors.amber,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (room == null || room < 120) return bar;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: room - 24),
      child: FittedBox(fit: BoxFit.scaleDown, child: bar),
    );
  }

  Widget _stagger({
    required bool still,
    required double start,
    required double end,
    required Widget child,
  }) {
    if (still) return child;
    final a = CurvedAnimation(
      parent: _ctrl,
      curve: Interval(
        start.clamp(0, 1),
        end.clamp(0, 1),
        curve: Curves.easeOutCubic,
      ),
    );
    return AnimatedBuilder(
      animation: a,
      builder: (_, c) => Opacity(
        opacity: a.value.clamp(0.0, 1.0),
        child: Transform.scale(scale: 0.6 + 0.4 * a.value, child: c),
      ),
      child: child,
    );
  }
}

// a round 42 px button that shrinks a little while pressed
class _Round extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _Round({required this.child, required this.onTap});

  @override
  State<_Round> createState() => _RoundState();
}

class _RoundState extends State<_Round> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) {
        setState(() => _down = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _down ? 0.88 : 1,
        duration: motionStill(context)
            ? Duration.zero
            : const Duration(milliseconds: 90),
        curve: Curves.easeOut,
        child: SizedBox.square(
          dimension: 42,
          child: Center(child: widget.child),
        ),
      ),
    );
  }
}

// one reaction in the bar. a big one held fills its ring and goes big
class _ReactButton extends StatefulWidget {
  final String emoji;
  final bool selected;
  final bool holds;
  final void Function(String, Rect?, {required bool big}) onPick;
  const _ReactButton({
    required this.emoji,
    required this.selected,
    required this.holds,
    required this.onPick,
  });

  @override
  State<_ReactButton> createState() => _ReactButtonState();
}

class _ReactButtonState extends State<_ReactButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _hold = AnimationController(
    vsync: this,
    duration: kReactHoldTime,
  );
  bool _down = false;
  Timer? _full;

  @override
  void dispose() {
    _full?.cancel();
    _hold.dispose();
    super.dispose();
  }

  Rect? get _rect => globalRectOf(context);

  void _press() {
    setState(() => _down = true);
    if (!widget.holds || motionStill(context)) return;
    HapticFeedback.mediumImpact();
    _hold.forward(from: 0);
    _full = Timer(kReactHoldTime, () {
      _full = null;
      if (!mounted || !_down) return;
      _down = false;
      widget.onPick(widget.emoji, _rect, big: true);
    });
  }

  void _release() {
    if (!_down) return;
    _full?.cancel();
    _full = null;
    setState(() => _down = false);
    widget.onPick(widget.emoji, _rect, big: false);
  }

  void _cancel() {
    _full?.cancel();
    _full = null;
    _hold.reverse();
    if (mounted) setState(() => _down = false);
  }

  @override
  Widget build(BuildContext context) {
    final name = reactionName(widget.emoji);
    final label = widget.selected ? l10n.reactYours(name) : name;
    return Semantics(
      label: label,
      button: true,
      selected: widget.selected,
      excludeSemantics: true,
      onTap: () => widget.onPick(widget.emoji, _rect, big: false),
      // a screen reader's long press is the hold
      onLongPress: widget.holds
          ? () => widget.onPick(widget.emoji, _rect, big: true)
          : null,
      onLongPressHint: widget.holds ? l10n.reactHoldHint : null,
      child: Listener(
        onPointerDown: (_) => _press(),
        onPointerUp: (_) => _release(),
        onPointerCancel: (_) => _cancel(),
        onPointerMove: (e) {
          // a finger that slides off lets go of it
          final box = context.findRenderObject() as RenderBox?;
          if (box == null || !_down) return;
          final p = box.globalToLocal(e.position);
          if (!(Offset.zero & box.size).inflate(8).contains(p)) _cancel();
        },
        child: AnimatedBuilder(
          animation: _hold,
          builder: (_, child) => CustomPaint(
            foregroundPainter: _HoldRing(
              t: _hold.value,
              colour: HaloColors.amber,
            ),
            child: Transform.scale(
              scale:
                  (1 + 0.18 * Curves.easeOut.transform(_hold.value)) *
                  (_down && _hold.value == 0 ? 0.9 : 1),
              child: child,
            ),
          ),
          child: Container(
            width: 42,
            height: 42,
            decoration: widget.selected
                ? BoxDecoration(
                    color: HaloColors.amberSoft,
                    shape: BoxShape.circle,
                    border: Border.all(color: HaloColors.amber, width: 1.5),
                  )
                : null,
            alignment: Alignment.center,
            child: ReactionGlyph(widget.emoji, size: 25),
          ),
        ),
      ),
    );
  }
}

// the ring that fills round a held reaction
class _HoldRing extends CustomPainter {
  final double t;
  final Color colour;
  _HoldRing({required this.t, required this.colour});

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    final r = size.shortestSide / 2 - 1.5;
    canvas.drawArc(
      Rect.fromCircle(center: size.center(Offset.zero), radius: r),
      -math.pi / 2,
      2 * math.pi * t,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..color = colour,
    );
  }

  @override
  bool shouldRepaint(_HoldRing old) => old.t != t || old.colour != colour;
}
