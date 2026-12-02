// SPDX-License-Identifier: GPL-3.0-or-later
// the strips the shell leaves beside a side cutout or side buttons: page
// coloured, or as dark as the black screen in front, so a viewer stays
// black to the edge. only the colour follows, nothing moves
import 'dart:async';

import 'package:flutter/widgets.dart';

import '../lock_state.dart' show lockState;

class SideBands extends ChangeNotifier {
  final List<_SideTintState> _on = [];

  /// the colour in front and how far the strips go toward it. null: page
  /// colour (no black screen in front, or the lock is up)
  (Color, double)? get tint {
    if (lockState.locked) return null;
    (Color, double)? best;
    for (final s in _on) {
      final a = s._amount;
      if (a > 0 && (best == null || a >= best.$2)) best = (s.widget.color, a);
    }
    return best;
  }

  void _changed() => notifyListeners();
}

final sideBands = SideBands();

/// a black screen's say on the strips beside it. [amount]: how much of its
/// edge is [color] (a viewer's fade and pull); null follows its route
class SideTint extends StatefulWidget {
  final Color color;
  final double? amount;
  final Widget child;
  const SideTint({
    super.key,
    this.color = const Color(0xFF000000),
    this.amount,
    required this.child,
  });

  @override
  State<SideTint> createState() => _SideTintState();
}

class _SideTintState extends State<SideTint> {
  ModalRoute<dynamic>? _route;
  // a screen in a pane does not reach the strips
  bool _root = true;

  double get _amount {
    final r = _route;
    if (!_root || (r != null && !r.isActive)) return 0;
    final a = widget.amount ?? r?.animation?.value ?? 1;
    // a page pushed over it takes the strips back as it comes in
    final over = r?.secondaryAnimation?.value ?? 0;
    return (a * (1 - over)).clamp(0.0, 1.0);
  }

  @override
  void initState() {
    super.initState();
    sideBands._on.add(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final r = ModalRoute.of(context);
    if (!identical(r, _route)) {
      _listen(false);
      _route = r;
      _listen(true);
    }
    final root = Navigator.maybeOf(context, rootNavigator: true);
    _root = r == null || root == null || identical(r.navigator, root);
    sideBands._changed();
  }

  void _listen(bool on) {
    final r = _route;
    if (r == null) return;
    for (final a in [r.animation, r.secondaryAnimation]) {
      if (a == null) continue;
      on
          ? a.addListener(sideBands._changed)
          : a.removeListener(sideBands._changed);
    }
  }

  @override
  void didUpdateWidget(SideTint old) {
    super.didUpdateWidget(old);
    if (old.amount != widget.amount || old.color != widget.color) {
      sideBands._changed();
    }
  }

  @override
  void dispose() {
    _listen(false);
    sideBands._on.remove(this);
    // gone after the frame was painted: the strips follow in the next one
    scheduleMicrotask(sideBands._changed);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// paints [page] behind everything and the strips [side] wide at the left
/// and right in the colour of the black screen in front. a repaint only,
/// never a rebuild, so a screen may say its tint while it builds
class SideBandPaint extends StatelessWidget {
  final Color page;
  final EdgeInsets side;
  final Widget child;
  const SideBandPaint({
    super.key,
    required this.page,
    required this.side,
    required this.child,
  });

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _BandPainter(page, side), child: child);
}

class _BandPainter extends CustomPainter {
  final Color page;
  final EdgeInsets side;
  _BandPainter(this.page, this.side)
    : super(repaint: Listenable.merge([sideBands, lockState]));

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = page);
    final t = sideBands.tint;
    if (t == null || (side.left <= 0 && side.right <= 0)) return;
    final band = Paint()..color = Color.lerp(page, t.$1, t.$2)!;
    if (side.left > 0) {
      canvas.drawRect(Rect.fromLTWH(0, 0, side.left, size.height), band);
    }
    if (side.right > 0) {
      canvas.drawRect(
        Rect.fromLTWH(size.width - side.right, 0, side.right, size.height),
        band,
      );
    }
  }

  @override
  bool shouldRepaint(_BandPainter old) => old.page != page || old.side != side;
}
