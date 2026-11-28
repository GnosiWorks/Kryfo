import 'package:flutter/material.dart';

/// the zoom of a photo in a viewer. every change, a pinch, a fling or an
/// eased double tap, passes the same bounds: a photo larger than the screen
/// pans only to its edges, a smaller one keeps covering where it sat at 1x
/// and stays on screen
class PhotoZoom extends TransformationController {
  PhotoZoom() : super();

  // the whole screen inside the zoom, and the photo within it
  final scene = GlobalKey();
  final photo = GlobalKey();

  RenderBox? _box(GlobalKey k) {
    final b = k.currentContext?.findRenderObject();
    return b is RenderBox && b.attached && b.hasSize ? b : null;
  }

  /// the photo's box at 1x, in the screen's terms
  Rect? get photoBox {
    final s = _box(scene), p = _box(photo);
    if (s == null || p == null) return null;
    return p.localToGlobal(Offset.zero, ancestor: s) & p.size;
  }

  Size? get view => _box(scene)?.size;

  @override
  set value(Matrix4 m) {
    final v = view, r = photoBox;
    super.value = v == null || r == null ? m : keepOnPhoto(m, v, r);
  }

  /// [m] zooming [by] around a point given in global terms; a point off the
  /// photo zooms on its nearest edge
  Matrix4? around(Offset global, double by) {
    final s = _box(scene), r = photoBox, v = view;
    if (s == null || r == null || v == null) return null;
    final l = s.globalToLocal(global);
    final p = Offset(
      l.dx.clamp(r.left, r.right).toDouble(),
      l.dy.clamp(r.top, r.bottom).toDouble(),
    );
    final m = Matrix4.identity()
      ..translateByDouble(-p.dx * (by - 1), -p.dy * (by - 1), 0, 1)
      ..scaleByDouble(by, by, 1, 1);
    return keepOnPhoto(m, v, r);
  }
}

/// [m] moved the least so the photo, [box] at 1x, stays in bounds of [view]
Matrix4 keepOnPhoto(Matrix4 m, Size view, Rect box) {
  final s = m.getMaxScaleOnAxis();
  final t = m.getTranslation();
  double axis(double t, double lo, double hi, double v) {
    final w = (hi - lo) * s;
    final at = lo * s + t;
    final double min, max;
    if (w >= v) {
      min = v - w;
      max = 0;
    } else {
      min = (hi - w).clamp(0.0, double.infinity).toDouble();
      max = lo < v - w ? lo : v - w;
    }
    if (min > max) return t;
    return at.clamp(min, max) - lo * s;
  }

  final x = axis(t.x, box.left, box.right, view.width);
  final y = axis(t.y, box.top, box.bottom, view.height);
  if ((x - t.x).abs() < 1e-6 && (y - t.y).abs() < 1e-6) return m;
  return m.clone()..setTranslationRaw(x, y, t.z);
}

/// the photo zoomed over the whole screen, clipped by the screen and not by
/// its own box. at 1x it sits as before, inside the safe area; [frame] wraps
/// the photo itself, such as the hero it flies under
class PhotoZoomFrame extends StatelessWidget {
  const PhotoZoomFrame({
    super.key,
    required this.zoom,
    required this.panEnabled,
    required this.child,
    this.frame,
    this.onInteractionStart,
    this.onInteractionEnd,
    this.onPull,
    this.onPullEnd,
  });

  final PhotoZoom zoom;
  final bool panEnabled;
  final Widget child;
  final Widget Function(Widget photo)? frame;
  final GestureScaleStartCallback? onInteractionStart;
  final GestureScaleEndCallback? onInteractionEnd;
  // the pull that closes it, at 1x. it sits inside the zoom so a pull wins
  // over the pinch's own claim on one finger, wherever it starts
  final GestureDragUpdateCallback? onPull;
  final GestureDragEndCallback? onPullEnd;

  @override
  Widget build(BuildContext context) {
    final photo = KeyedSubtree(key: zoom.photo, child: child);
    return InteractiveViewer(
      transformationController: zoom,
      minScale: 1,
      maxScale: 6,
      panEnabled: panEnabled,
      onInteractionStart: onInteractionStart,
      onInteractionEnd: onInteractionEnd,
      child: KeyedSubtree(
        key: zoom.scene,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onVerticalDragUpdate: onPull,
          onVerticalDragEnd: onPullEnd,
          child: SafeArea(child: Center(child: frame?.call(photo) ?? photo)),
        ),
      ),
    );
  }
}
