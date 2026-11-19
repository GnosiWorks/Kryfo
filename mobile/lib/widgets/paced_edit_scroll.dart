// SPDX-License-Identifier: GPL-3.0-or-later
// the composer's scroll while a selection is dragged past its edge. the
// field brings the moving end into view at every move, as far as the
// finger is past the edge, which puts new text under the finger again: a
// leap per move. here the field scrolls on its own while the finger is
// past the edge, as fast as it is far past it (slow near it), and the
// moving end stays on the last line in view, the one the reader sees
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// how fast the field scrolls per pixel the finger is past its edge, a
/// second
const kEdgePacePerPx = 10.0;

/// the slowest and the fastest it scrolls, pixels a second
const kEdgePaceLeast = 40.0;
const kEdgePaceMost = 2000.0;

/// the time one step counts for at most: a stalled frame saves up no leap
const kEdgeTickMost = Duration(milliseconds: 50);

/// how fast the field scrolls with the finger [past] pixels past its edge
double edgePace(double past) =>
    (past * kEdgePacePerPx).clamp(kEdgePaceLeast, kEdgePaceMost).toDouble();

/// how far the field scrolls in [dt] with the finger [past] pixels past
/// its edge
double edgeStep(double past, Duration dt) {
  final t = dt > kEdgeTickMost ? kEdgeTickMost : dt;
  return edgePace(past) * t.inMicroseconds / 1e6;
}

/// how far [p] is past [box] along [axis], with the side: negative
/// before its start, positive after its end, zero inside
double pastEdge(Rect box, Offset p, Axis axis) {
  final (v, lo, hi) = axis == Axis.vertical
      ? (p.dy, box.top, box.bottom)
      : (p.dx, box.left, box.right);
  if (v < lo) return v - lo;
  if (v > hi) return v - hi;
  return 0;
}

/// gives [builder] the scroll for a text field over [controller], which
/// scrolls at a pace while a selection is dragged past the field's edge
class PacedEditScroll extends StatefulWidget {
  const PacedEditScroll({
    super.key,
    required this.controller,
    required this.builder,
  });

  final TextEditingController controller;
  final Widget Function(ScrollController scroll) builder;

  @override
  State<PacedEditScroll> createState() => _PacedEditScrollState();
}

class _PacedEditScrollState extends State<PacedEditScroll>
    with SingleTickerProviderStateMixin {
  late final _scroll = _EdgeScroll(this);
  // made the first time the finger goes past the edge
  Ticker? _ticker;
  bool get _edging => _ticker?.isActive ?? false;
  Duration _last = Duration.zero;

  // the one pointer that drags, where it is now, and the selection as it
  // went down
  int? _pointer;
  Offset _down = Offset.zero;
  Offset _at = Offset.zero;
  bool _dragging = false;
  TextSelection? _start;

  @override
  void initState() {
    super.initState();
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
  }

  @override
  void dispose() {
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    _ticker?.dispose();
    _scroll.dispose();
    super.dispose();
  }

  // every pointer in the app: the handles live in the overlay, outside
  // the field. a tap never counts, only a press that moved
  void _onPointer(PointerEvent e) {
    if (e is PointerDownEvent) {
      if (_pointer != null) return;
      _pointer = e.pointer;
      _down = _at = e.position;
      _dragging = false;
      _start = widget.controller.selection;
      return;
    }
    if (e.pointer != _pointer) return;
    if (e is PointerMoveEvent) {
      _at = e.position;
      if ((_at - _down).distance > kTouchSlop) _dragging = true;
      return;
    }
    if (e is PointerUpEvent || e is PointerCancelEvent) {
      final edge = _edging;
      _stop();
      // let go past the edge: the moving end on the last line in view
      if (edge && e is PointerUpEvent) _endInView(e.position);
      _pointer = null;
      _dragging = false;
      _start = null;
    }
  }

  void _stop() {
    if (_edging) _ticker!.stop();
  }

  RenderEditable? _editable() {
    if (!_scroll.hasClients) return null;
    final box = _scroll.position.context.notificationContext
        ?.findRenderObject();
    if (box == null) return null;
    RenderEditable? found;
    void walk(RenderObject r) {
      if (found != null) return;
      if (r is RenderEditable) {
        found = r;
        return;
      }
      r.visitChildren(walk);
    }

    walk(box);
    return found;
  }

  // the field's text area on screen, null when it is not laid out
  Rect? _box() {
    final r = _editable();
    if (r == null || !r.attached || !r.hasSize) return null;
    return MatrixUtils.transformRect(
      r.getTransformTo(null),
      Offset.zero & r.size,
    );
  }

  // how far the dragging finger is past the edge, with the side, when the
  // field could still scroll that way; 0 otherwise
  double _pastNow() {
    if (_pointer == null || !_dragging || !_scroll.hasClients) return 0;
    final box = _box();
    if (box == null) return 0;
    final p = _scroll.position;
    final side = pastEdge(box, _at, p.axis);
    if (side > 0 && p.pixels >= p.maxScrollExtent) return 0;
    if (side < 0 && p.pixels <= p.minScrollExtent) return 0;
    return side;
  }

  // where a jump the field asks for goes: past the edge the ticker scrolls
  // and the jump is held, the field's own end put back in view
  double _paceTo(ScrollPosition p, double to) {
    if (_pastNow() == 0) {
      _stop();
      return to;
    }
    if (!_edging) {
      _last = Duration.zero;
      (_ticker ??= createTicker(_tick)).start();
    }
    // the field just set its end out of sight; once its update is over
    scheduleMicrotask(() => _endInView(_at));
    return p.pixels;
  }

  void _tick(Duration elapsed) {
    final side = _pastNow();
    if (side == 0) {
      _stop();
      return;
    }
    final dt = elapsed - _last;
    _last = elapsed;
    final p = _scroll.position;
    final step = edgeStep(side.abs(), dt) * side.sign;
    _scroll.paced(
      math.min(math.max(p.pixels + step, p.minScrollExtent), p.maxScrollExtent),
    );
    _endInView(_at);
  }

  // the moving end on the line in view at the edge the finger is past,
  // under the finger's other coordinate
  void _endInView(Offset at) {
    final r = _editable();
    final box = _box();
    final start = _start;
    if (r == null || box == null || start == null || !_scroll.hasClients) {
      return;
    }
    final p = _scroll.position;
    final side = pastEdge(box, at, p.axis);
    if (side == 0) return;
    final inView = Offset(
      p.axis == Axis.horizontal
          ? (side > 0 ? box.right - 1 : box.left + 1)
          : at.dx.clamp(box.left + 1, box.right - 1).toDouble(),
      p.axis == Axis.vertical
          ? (side > 0 ? box.bottom - 1 : box.top + 1)
          : at.dy.clamp(box.top + 1, box.bottom - 1).toDouble(),
    );
    var pos = r.getPositionForPoint(inView);
    // a line cut by the edge is not in view: the one next to it is
    if (p.axis == Axis.vertical) {
      final caret = MatrixUtils.transformRect(
        r.getTransformTo(null),
        r.getLocalRectForCaret(pos),
      );
      final cut = side > 0
          ? caret.bottom > box.bottom + 0.5
          : caret.top < box.top - 0.5;
      if (cut) {
        final line = r.preferredLineHeight * side.sign;
        final back = Offset(inView.dx, inView.dy - line);
        if (box.contains(back)) pos = r.getPositionForPoint(back);
      }
    }
    final now = widget.controller.selection;
    if (!now.isValid) return;
    final TextSelection next;
    if (now.isCollapsed) {
      next = TextSelection.collapsed(offset: pos.offset);
    } else if (now.baseOffset != start.baseOffset &&
        now.extentOffset == start.extentOffset) {
      next = now.copyWith(baseOffset: pos.offset);
    } else {
      next = now.copyWith(extentOffset: pos.offset);
    }
    // a pull past the edge never flips the ends round
    if (!now.isCollapsed &&
        (next.baseOffset == next.extentOffset ||
            (next.baseOffset < next.extentOffset) !=
                (now.baseOffset < now.extentOffset))) {
      return;
    }
    if (next != now) widget.controller.selection = next;
  }

  @override
  Widget build(BuildContext context) => widget.builder(_scroll);
}

// the field's jumps go through the pace; an animation (the caret shown
// while typing) and everything else as they come
class _EdgeScroll extends ScrollController {
  _EdgeScroll(this._s);

  final _PacedEditScrollState _s;

  void paced(double to) => super.jumpTo(to);

  @override
  void jumpTo(double value) {
    if (!hasClients) return super.jumpTo(value);
    final p = position;
    final to = _s._paceTo(p, value);
    if (to == p.pixels && to != value) return;
    super.jumpTo(to);
  }
}
