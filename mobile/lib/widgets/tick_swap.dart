// SPDX-License-Identifier: GPL-3.0-or-later
// ours from clock to tick: the new mark fades in as it grows from a little
// smaller, the old one fades out where it stood. a fade alone when the
// phone asks for no movement. [child] is keyed by what it shows
import 'package:flutter/widgets.dart';

import 'motion.dart' show motionStill;

const kTickSwapTime = Duration(milliseconds: 200);

class TickSwap extends StatelessWidget {
  final Widget child;
  const TickSwap({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return AnimatedSwitcher(
      duration: still ? const Duration(milliseconds: 150) : kTickSwapTime,
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (c, a) => FadeTransition(
        opacity: a,
        child: still
            ? c
            : ScaleTransition(
                scale: Tween(begin: 0.6, end: 1.0).animate(a),
                child: c,
              ),
      ),
      child: child,
    );
  }
}
