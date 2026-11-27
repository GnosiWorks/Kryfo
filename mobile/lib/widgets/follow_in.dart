// SPDX-License-Identifier: GPL-3.0-or-later
// a sheet's content following the sheet up: it fades and rises a few pixels
// a moment after the sheet starts, on the route's own animation, so nothing
// else ticks. still when the phone asks for no movement, and on the way out
import 'package:flutter/widgets.dart';

import 'motion.dart' show motionStill;

// how far behind the sheet the content starts, as a part of its rise
const kFollowLag = 0.16;

class FollowIn extends StatelessWidget {
  final Widget child;
  const FollowIn({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context)?.animation;
    if (route == null || motionStill(context)) return child;
    final a = CurvedAnimation(
      parent: route,
      curve: const Interval(kFollowLag, 1, curve: Curves.easeOutCubic),
      // the way out: the sheet carries it, the content does not fade first
      reverseCurve: const Threshold(0),
    );
    return AnimatedBuilder(
      animation: a,
      child: child,
      builder: (_, c) => Opacity(
        opacity: a.value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, 10 * (1 - a.value)),
          child: c,
        ),
      ),
    );
  }
}
