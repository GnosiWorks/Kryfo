// SPDX-License-Identifier: GPL-3.0-or-later
// the first-time pill over the reaction bar: "hold ❤️ 🔥 😂 or fokia for
// the big effect". shown once, the first time the hold menu opens with
// room above the bar, never under reduced motion (a hold is a tap there).
// it sits 8 px over the bar, centred on it and 8 px in from the edges,
// rises 4 px with a fade 220 ms after the menu opens, fades at 2.6 s and
// goes with the menu
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/once_told.dart';

/// whether the pill may go over a bar at [barTop]: until it has been
/// seen once per identity, with motion, with room under the status bar and
/// no card over the bar. only [reactHintSeen] spends it
bool reactHintNow({
  required bool still,
  required double barTop,
  required double safeTop,
  required bool cardAbove,
}) {
  // the menu's card over the bar takes the pill's place
  if (still || cardAbove || barTop - kReactHintRise < safeTop) return false;
  return !OnceTold.told(kReactHoldTold);
}

/// the menu really drew the pill: it is not offered again
void reactHintSeen() => OnceTold.tell(kReactHoldTold);

/// from the pill's top to the bar's: its 24 px and an 8 px gap
const kReactHintRise = 32.0;

/// put in the menu's stack as a full-width row [kReactHintRise] over the
/// bar's top. [bar] is the key on the bar's place (not its pop), which the
/// pill is centred on
class ReactHoldHint extends StatefulWidget {
  final GlobalKey bar;
  final bool closing;
  const ReactHoldHint({super.key, required this.bar, required this.closing});

  @override
  State<ReactHoldHint> createState() => _ReactHoldHintState();
}

class _ReactHoldHintState extends State<ReactHoldHint>
    with SingleTickerProviderStateMixin {
  // its whole life: 220 ms wait, 200 ms in, shown to 2.6 s, 200 ms out
  late final AnimationController _life = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  )..forward();
  double? _centre;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    final bar = widget.bar.currentContext?.findRenderObject();
    final me = context.findRenderObject();
    if (bar is! RenderBox || me is! RenderBox || !bar.hasSize) return;
    final c = me.globalToLocal(bar.localToGlobal(bar.size.center(Offset.zero)));
    setState(() => _centre = c.dx);
  }

  @override
  void dispose() {
    _life.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      key: const ValueKey('react-hint-pill'),
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        border: Border.all(color: HaloColors.line2, width: 1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          l10n.reactHoldPill,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          style: HaloType.sans(size: 12, color: HaloColors.text),
        ),
      ),
    );
    final shown = AnimatedBuilder(
      animation: _life,
      builder: (_, child) {
        final ms = _life.value * 2800;
        final double t = ms < 220
            ? 0
            : ms < 420
            ? Curves.easeOut.transform((ms - 220) / 200)
            : ms < 2600
            ? 1
            : 1 - (ms - 2600) / 200;
        final rising = ms < 420 ? 4 * (1 - t) : 0.0;
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(offset: Offset(0, rising), child: child),
        );
      },
      child: pill,
    );
    // it goes with the bar: 140 ms, to 0.92
    final going = AnimatedOpacity(
      opacity: widget.closing ? 0 : 1,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeIn,
      child: AnimatedScale(
        scale: widget.closing ? 0.92 : 1,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeIn,
        child: shown,
      ),
    );
    // the bar says the same to a screen reader on each of the four
    return Material(
      type: MaterialType.transparency,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: LayoutBuilder(
            builder: (context, box) {
              final c = _centre;
              if (c == null) return const SizedBox.shrink();
              return CustomSingleChildLayout(
                delegate: _Centre(c),
                child: going,
              );
            },
          ),
        ),
      ),
    );
  }
}

// centred on [x], kept 8 px in from either edge
class _Centre extends SingleChildLayoutDelegate {
  final double x;
  const _Centre(this.x);

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints c) => BoxConstraints(
    maxWidth: (c.maxWidth - 16).clamp(0, double.infinity),
    maxHeight: c.maxHeight,
  );

  @override
  Offset getPositionForChild(Size size, Size child) {
    final left = (x - child.width / 2).clamp(
      8.0,
      (size.width - child.width - 8).clamp(8.0, double.infinity),
    );
    return Offset(left, 0);
  }

  @override
  bool shouldRelayout(_Centre old) => old.x != x;
}
