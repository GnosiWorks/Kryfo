// SPDX-License-Identifier: GPL-3.0-or-later
// the chips under a bubble: one per reaction with how many picked it, ours
// in an amber ring. ours lands with a pop and a burst in its colour (after
// its flight from the bar or the finger); someone else's fades and scales
// in. one held for its big effect by someone else plays that effect once,
// the first time the chip is drawn in a chat in front. a chip at zero
// shrinks and fades while the others slide over. under reduced motion the
// chips and counts only crossfade
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../stickers/sticker_view.dart' show AppFront;
import '../theme.dart';
import '../widgets/chat_parts.dart' show CountRoll;
import '../widgets/motion.dart';
import '../widgets/press_scale.dart';
import 'reaction_fx.dart';
import 'reaction_kinds.dart';
import 'replay_store.dart';

// the room under a bubble that a reaction chip hangs in: the chip is 26
// tall and overlaps the bubble by 6
const kChipRoom = 20.0;

/// the chip's fill when it is ours: amber over the chat's ground
Color get chipMineFill =>
    Color.alphaBlend(HaloColors.amber.withValues(alpha: 0.22), HaloColors.ink);

class ReactionChip extends StatefulWidget {
  final String emoji;
  final int count;
  // this phone picked it: an amber ring
  final bool mine;
  // the message's uid and the emoji, so a chip that already played stays
  // still
  final String popKey;
  // a tap puts the same emoji on from this phone, or takes it off
  final VoidCallback? onTap;
  const ReactionChip({
    super.key,
    required this.emoji,
    required this.count,
    required this.popKey,
    this.mine = false,
    this.onTap,
  });

  static final Set<String> _popped = {};

  @override
  State<ReactionChip> createState() => _ReactionChipState();
}

class _ReactionChipState extends State<ReactionChip>
    with TickerProviderStateMixin {
  // the way in: 1 at rest
  late final AnimationController _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
    value: 1,
  );
  // our landing pop, and fokia's bounce with it: 0 at rest
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final AnimationController _bounce = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 560),
  );
  // someone else added to it: a small nod
  late final AnimationController _nod = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );
  final _glyphKey = GlobalKey();
  bool _hidden = false;

  String get _uid {
    final k = widget.popKey;
    final i = k.lastIndexOf(':');
    return i <= 0 ? '' : k.substring(0, i);
  }

  @override
  void initState() {
    super.initState();
    final seen = ReactionChip._popped;
    final fresh = seen.add(widget.popKey);
    // insertion ordered: the oldest goes first, so this never grows unbounded
    if (seen.length > 600) seen.remove(seen.first);
    if (widget.mine && _landOurs(first: true)) {
      // ours: it lands, below
    } else if (fresh) {
      _in.value = 0;
      _in.forward();
    }
    replayStore.addListener(_replayCheck);
    unawaited(replayStore.load());
    WidgetsBinding.instance.addPostFrameCallback((_) => _replayCheck());
  }

  @override
  void didUpdateWidget(ReactionChip old) {
    super.didUpdateWidget(old);
    if (widget.mine && !old.mine) {
      _landOurs();
    } else if (widget.count > old.count && widget.mine == old.mine) {
      if (!_still) _nod.forward(from: 0);
    }
    if (old.popKey != widget.popKey) _replayCheck();
  }

  bool get _still => motionStill(context);

  // a pick of ours headed here: fly it in, then pop and burst. false when
  // nothing was sent this way
  bool _landOurs({bool first = false}) {
    final (sent, from, after) = reactionPulse.take(widget.emoji);
    if (!sent) return false;
    // hidden from its first frame: the flight brings it
    final calm = WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations;
    if (from != null && !calm) {
      if (first) {
        _hidden = true;
      } else {
        setState(() => _hidden = true);
      }
    }
    Future<void> go() async {
      if (after > Duration.zero) await Future.delayed(after);
      if (!mounted) return;
      if (_still) {
        setState(() => _hidden = false);
        _in.value = 0;
        _in.animateTo(1, duration: const Duration(milliseconds: 120));
        return;
      }
      final to = _glyphRect();
      if (from == null || to == null) {
        setState(() => _hidden = false);
        _land();
        return;
      }
      await flyReaction(context, widget.emoji, from, to);
      if (!mounted) return;
      setState(() => _hidden = false);
      _land();
    }

    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(go()));
    return true;
  }

  Rect? _glyphRect() {
    final c = _glyphKey.currentContext;
    return c == null ? null : globalRectOf(c);
  }

  // the pop and the burst in the reaction's colour
  void _land({double burst = 1}) {
    if (!mounted || _still) return;
    _pop.forward(from: 0);
    if (widget.emoji == kFokia) _bounce.forward(from: 0);
    final at = _glyphRect();
    if (at != null) {
      burstAt(context, at, reactionColour(widget.emoji), scale: burst);
    }
  }

  // someone held this one for its effect: played once, the first time it
  // is drawn in a chat in front
  void _replayCheck() {
    if (!mounted) return;
    final uid = _uid;
    if (uid.isEmpty || !replayStore.owes(uid, widget.emoji)) return;
    if (!AppFront.now || !TickerMode.valuesOf(context).enabled) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    if (!replayStore.claim(uid, widget.emoji)) return;
    if (_still) return;
    Future.delayed(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      playBigEffect(context, widget.emoji);
      _land();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // a chat that comes back to the front shows what it owes
    WidgetsBinding.instance.addPostFrameCallback((_) => _replayCheck());
  }

  @override
  void dispose() {
    replayStore.removeListener(_replayCheck);
    _in.dispose();
    _pop.dispose();
    _bounce.dispose();
    _nod.dispose();
    super.dispose();
  }

  // 0 to 1.3 to 0.92 to 1, ease-out
  static final _popScale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.3), weight: 45),
    TweenSequenceItem(tween: Tween(begin: 1.3, end: 0.92), weight: 30),
    TweenSequenceItem(tween: Tween(begin: 0.92, end: 1.0), weight: 25),
  ]);
  static final _chipNod = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.06), weight: 40),
    TweenSequenceItem(tween: Tween(begin: 1.06, end: 1.0), weight: 60),
  ]);
  static final _theirNod = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.08), weight: 40),
    TweenSequenceItem(tween: Tween(begin: 1.08, end: 1.0), weight: 60),
  ]);

  @override
  Widget build(BuildContext context) {
    final still = _still;
    final mine = widget.mine;
    final glyph = AnimatedBuilder(
      key: _glyphKey,
      animation: _pop,
      builder: (_, child) {
        final popping = _pop.isAnimating;
        final s = popping
            ? _popScale.transform(Curves.easeOut.transform(_pop.value))
            : 1.0;
        return Opacity(
          opacity: _hidden ? 0 : 1,
          child: Transform.scale(scale: s, child: child),
        );
      },
      child: SizedBox(
        width: 18,
        height: 18,
        child: Center(
          child: ReactionGlyph(widget.emoji, size: 15, bounce: _bounce),
        ),
      ),
    );
    final chip = Container(
      height: 26,
      padding: const EdgeInsetsDirectional.only(start: 5, end: 8),
      decoration: BoxDecoration(
        color: mine ? chipMineFill : HaloColors.surface3,
        borderRadius: BorderRadius.circular(13),
        // cut out of the chat below the bubble by a ring of its ground
        boxShadow: [BoxShadow(color: HaloColors.ink, spreadRadius: 2)],
        border: mine ? Border.all(color: HaloColors.amber, width: 1.5) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          glyph,
          const SizedBox(width: 3),
          CountRoll(
            count: widget.count,
            style: HaloType.sans(
              size: 12.5,
              weight: FontWeight.w600,
              color: mine ? HaloColors.amberText : HaloColors.text,
            ),
          ),
        ],
      ),
    );
    final body = AnimatedBuilder(
      animation: Listenable.merge([_in, _pop, _nod]),
      builder: (_, child) {
        final e = Curves.easeOut.transform(_in.value);
        var s = still ? 1.0 : 0.8 + 0.2 * e;
        if (_pop.isAnimating) s *= _chipNod.transform(_pop.value);
        if (_nod.isAnimating) s *= _theirNod.transform(_nod.value);
        return Opacity(
          opacity: e,
          child: Transform.scale(scale: s, child: child),
        );
      },
      child: chip,
    );
    final label = mine
        ? l10n.reactChipYours(reactionName(widget.emoji), whole(widget.count))
        : l10n.reactChipTheirs(reactionName(widget.emoji), whole(widget.count));
    final tap = widget.onTap;
    if (tap == null) {
      return Semantics(label: label, excludeSemantics: true, child: body);
    }
    return Semantics(
      label: label,
      button: true,
      excludeSemantics: true,
      onTap: () => _tapped(tap),
      child: PressScale(
        scale: 0.9,
        haptic: false,
        onTap: () => _tapped(tap),
        child: body,
      ),
    );
  }

  void _tapped(VoidCallback tap) {
    if (widget.mine) {
      // taken back: a selection haptic, the count rolls down
      HapticFeedback.selectionClick();
    } else {
      // ours goes on here: it pops where it is
      reactionPulse.send(widget.emoji);
    }
    tap();
  }
}

/// the chips in a row that wraps, as a [Wrap] would lay them out. a chip
/// that goes shrinks to 0.6 and fades, and the row closes up on the
/// spring; one that comes opens its room the same way
class ReactionChipWrap extends StatefulWidget {
  final List<Widget> children;
  final double spacing;
  const ReactionChipWrap({super.key, required this.children, this.spacing = 3});

  @override
  State<ReactionChipWrap> createState() => _ReactionChipWrapState();
}

class _ReactionChipWrapState extends State<ReactionChipWrap> {
  // what is drawn: the children and, where they were, the ones leaving
  late List<Widget> _shown = List.of(widget.children);
  final Set<Key> _leaving = {};

  @override
  void didUpdateWidget(ReactionChipWrap old) {
    super.didUpdateWidget(old);
    final now = {for (final c in widget.children) c.key};
    _leaving.removeWhere(now.contains);
    final next = List<Widget>.of(widget.children);
    // a chip that went stays where it stood until it is gone
    for (var i = 0; i < _shown.length; i++) {
      final c = _shown[i];
      if (now.contains(c.key) || c.key == null) continue;
      _leaving.add(c.key!);
      next.insert(i < next.length ? i : next.length, c);
    }
    _shown = next;
  }

  void _gone(Key k) {
    if (!mounted) return;
    setState(() {
      _leaving.remove(k);
      _shown.removeWhere((c) => c.key == k);
    });
  }

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return Wrap(
      spacing: widget.spacing,
      children: [
        for (final c in _shown)
          _ChipSlot(
            key: c.key,
            leaving: _leaving.contains(c.key),
            still: still,
            onGone: () => _gone(c.key!),
            child: c,
          ),
      ],
    );
  }
}

class _ChipSlot extends StatefulWidget {
  final bool leaving;
  final bool still;
  final VoidCallback onGone;
  final Widget child;
  const _ChipSlot({
    super.key,
    required this.leaving,
    required this.still,
    required this.onGone,
    required this.child,
  });

  @override
  State<_ChipSlot> createState() => _ChipSlotState();
}

class _ChipSlotState extends State<_ChipSlot> with TickerProviderStateMixin {
  // its share of the row's width: opens on the spring as it comes
  late final AnimationController _room = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );
  // its way out: 160 ms ease-in
  late final AnimationController _out = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: widget.still ? 120 : 160),
  );

  @override
  void initState() {
    super.initState();
    if (widget.leaving) _leave();
  }

  @override
  void didUpdateWidget(_ChipSlot old) {
    super.didUpdateWidget(old);
    if (widget.leaving && !old.leaving) _leave();
    if (!widget.leaving && old.leaving) {
      _out.value = 0;
      _room.value = 1;
    }
  }

  void _leave() {
    _out.forward(from: 0).whenComplete(() {
      if (!mounted || !widget.leaving) return;
      if (widget.still) {
        widget.onGone();
        return;
      }
      _room.animateWith(houseSpring(_room.value, 0)).whenComplete(() {
        if (mounted && widget.leaving) widget.onGone();
      });
    });
  }

  @override
  void dispose() {
    _room.dispose();
    _out.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_room, _out]),
      builder: (_, child) {
        final o = Curves.easeIn.transform(_out.value);
        Widget w = Opacity(
          opacity: 1 - o,
          child: widget.still
              ? child
              : Transform.scale(scale: 1 - 0.4 * o, child: child),
        );
        if (_room.value < 1) {
          w = ClipRect(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: _room.value.clamp(0.0, 1.0),
              child: w,
            ),
          );
        }
        return IgnorePointer(ignoring: widget.leaving, child: w);
      },
      child: widget.child,
    );
  }
}
