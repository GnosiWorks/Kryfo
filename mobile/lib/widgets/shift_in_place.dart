// SPDX-License-Identifier: GPL-3.0-or-later
// a list row that slides to its new place instead of jumping. keyed rows keep
// their state across a reorder, so it remembers where it was drawn. positions
// are read inside the scroll content so scrolling never counts as a move.
// the move is read as the row paints, so its first frame in the new place is
// already drawn where it came from: no frame of it at its end first
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

import 'motion.dart' show motionStill;

// a slide to a new place: short, eased out, no overshoot
const kShiftTime = Duration(milliseconds: 240);

class ShiftInPlace extends StatefulWidget {
  final Widget child;
  final Duration duration;
  // the row's place in the list. a rebuild that keeps it costs nothing;
  // only a change of place measures and slides.
  final int index;
  const ShiftInPlace({
    super.key,
    required this.index,
    required this.child,
    this.duration = kShiftTime,
  });

  @override
  State<ShiftInPlace> createState() => _ShiftInPlaceState();
}

class _ShiftInPlaceState extends State<ShiftInPlace>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.duration,
    value: 1,
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  // asked from paint: the run starts after this frame, which the row draws
  // at its start
  void _run() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) _c.forward(from: 0);
    });
  }

  @override
  Widget build(BuildContext context) => _Shift(
    index: widget.index,
    still: motionStill(context),
    slide: _c,
    run: _run,
    child: widget.child,
  );
}

class _Shift extends SingleChildRenderObjectWidget {
  final int index;
  final bool still;
  final AnimationController slide;
  final VoidCallback run;
  const _Shift({
    required this.index,
    required this.still,
    required this.slide,
    required this.run,
    required super.child,
  });

  @override
  RenderShift createRenderObject(BuildContext context) =>
      RenderShift(index: index, still: still, slide: slide, run: run);

  @override
  void updateRenderObject(BuildContext context, RenderShift r) => r
    ..index = index
    ..still = still
    ..run = run;
}

@visibleForTesting
class RenderShift extends RenderProxyBox {
  RenderShift({
    required int index,
    required this.still,
    required AnimationController slide,
    required this.run,
  }) : _index = index,
       _slide = slide;

  bool still;
  VoidCallback run;
  final AnimationController _slide;
  int _index;
  bool _moved = false;
  // a slide asked for and not started yet: drawn at its start
  bool _held = false;
  double? _lastY;
  double _delta = 0;

  set index(int v) {
    if (v == _index) return;
    _index = v;
    _moved = true;
    markNeedsPaint();
  }

  // a row is not repainted when the rows above it grow or fold: where it is
  // drawn is read again after each frame until it rests, so the next move
  // starts from where it really was
  int _calm = 0;
  bool _following = false;
  void _follow() {
    _calm = 0;
    if (_following) return;
    _following = true;
    void look(Duration _) {
      if (!attached || !hasSize) {
        _following = false;
        return;
      }
      final y = _y();
      if (y == null) {
        _following = false;
        return;
      }
      final at = y + shift;
      final was = _lastY;
      _lastY = at;
      final still =
          was != null && (was - at).abs() < 0.5 && !_slide.isAnimating;
      _calm = still ? _calm + 1 : 0;
      if (_calm >= 3) {
        _following = false;
        return;
      }
      SchedulerBinding.instance.addPostFrameCallback(look);
    }

    SchedulerBinding.instance.addPostFrameCallback(look);
  }

  void _tick() {
    _held = false;
    markNeedsPaint();
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _slide.addListener(_tick);
  }

  @override
  void detach() {
    _slide.removeListener(_tick);
    super.detach();
  }

  /// how far it is drawn from its place now
  double get shift =>
      _delta * (_held ? 1 : 1 - Curves.easeOutCubic.transform(_slide.value));

  // null while a list has it unplaced: a moved row before its layout
  double? _y() {
    final vp = RenderAbstractViewport.maybeOf(this);
    if (vp == null) return localToGlobal(Offset.zero).dy;
    for (RenderObject? r = this; r != null && r != vp; r = r.parent) {
      final d = r.parentData;
      if (d is SliverMultiBoxAdaptorParentData && d.layoutOffset == null) {
        return null;
      }
    }
    return vp.getOffsetToReveal(this, 0).offset;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final y = _y() ?? _lastY ?? 0;
    final last = _lastY;
    if (_moved && last != null && !still) {
      // where it was drawn, minus where it is
      final moved = last - y;
      if (moved.abs() >= 1 && moved.abs() <= 1200) {
        _delta = moved;
        _held = true;
        run();
      }
    }
    if (_moved) _follow();
    _moved = false;
    _lastY = y + shift;
    if (still) {
      _delta = 0;
      _held = false;
    }
    super.paint(context, offset + Offset(0, shift));
  }

  // taps land where the row is drawn, not where it is laid out
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    final at = Offset(0, shift);
    if (!size.contains(position - at)) return false;
    final hit = result.addWithPaintOffset(
      offset: at,
      position: position,
      hitTest: (r, p) => hitTestChildren(r, position: p),
    );
    if (hit) result.add(BoxHitTestEntry(this, position));
    return hit;
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    final s = shift;
    if (s != 0) transform.translateByDouble(0, s, 0, 1);
  }
}
