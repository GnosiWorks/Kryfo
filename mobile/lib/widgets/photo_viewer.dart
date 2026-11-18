// SPDX-License-Identifier: GPL-3.0-or-later
// the photo viewer. it opens out of the photo that was tapped, closes back
// into it by a tap or a swipe down, and pinches to zoom. the dark behind it
// thins as it is pulled, the way the video player's does.
import 'dart:async';
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../main.dart' show appState, AppStateScreen;
import '../picture_gate.dart' show fileMayDecode, pictureOf;
import '../theme.dart';
import 'decode_px.dart';
import 'halo_hero.dart';
import 'motion.dart' show houseSpring, motionStill;
import 'pictures_gate.dart' show PicturesGate;
import 'sealed_picture.dart';
import 'side_band.dart';
import 'text_ground.dart';
import 'video_bubble.dart' show openReceivedFile;

/// the tag a photo and the viewer share, so the photo flies between them.
/// [id] tells the chat's copy from the shared photos' copy
Object photoHeroTag(String path, [Object? id]) => ('photo', path, id);

/// opens [path] full screen. [tag] is the hero the photo flies out of, and
/// [radius] its corners there. [secure] blocks screenshots while it is up
Future<void> openPhoto(
  BuildContext context,
  String path, {
  Object? tag,
  double radius = 0,
  bool secure = false,
}) async {
  // one of theirs no decoder here may see: what another app can open it
  // with, never the viewer
  if (!await fileMayDecode(path)) {
    if (context.mounted) {
      await openReceivedFile(context, path, null, kept: secure);
    }
    return;
  }
  if (!context.mounted) return;
  final px = screenPx(context, times: 2);
  final image = ResizeImage.resizeIfNeeded(px, null, pictureOf(path));
  return openPhotoImage(
    context,
    image,
    tag: tag,
    radius: radius,
    secure: secure,
    media: (path: path, px: px),
  );
}

// a photo on its way up: a second tap while it decodes opens nothing more
bool _opening = false;

/// the same, for an image already in hand
Future<void> openPhotoImage(
  BuildContext context,
  ImageProvider image, {
  Object? tag,
  double radius = 0,
  bool secure = false,
  // what a screen reader says the picture is
  String? label,
  // a chat's file: the lock takes it down and its blur brings it back
  ({String path, int px})? media,
}) async {
  if (_opening) return;
  // drop the composer's focus first, else popping the viewer brings the
  // keyboard back up over the chat
  FocusManager.instance.primaryFocus?.unfocus();
  final still = motionStill(context);
  // decoded before the flight, so it knows where it lands. a slow file
  // opens anyway after a moment
  _opening = true;
  try {
    await _decoded(image, context);
  } finally {
    _opening = false;
  }
  if (!context.mounted) return;
  // the flag is per window, so the photo is protected and the chat around
  // it is not. the viewer lets go of its own hold, never a screen's
  if (secure) appState.forceSecure(true);
  try {
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        transitionDuration: Duration(milliseconds: still ? 0 : 280),
        reverseTransitionDuration: Duration(milliseconds: still ? 0 : 240),
        pageBuilder: (_, anim, _) => TextGround(
          child: Semantics(
            label: label,
            image: label != null,
            child: PhotoViewer(
              image: image,
              media: media,
              tag: tag,
              radius: radius,
              route: anim,
            ),
          ),
        ),
      ),
    );
  } finally {
    if (secure) appState.forceSecure(false);
  }
  FocusManager.instance.primaryFocus?.unfocus();
}

Future<void> _decoded(ImageProvider image, BuildContext context) {
  final done = Completer<void>();
  final wait = Timer(const Duration(milliseconds: 300), () {
    if (!done.isCompleted) done.complete();
  });
  // a wait only: the viewer's own image reports a failure to decode
  precacheImage(image, context, onError: (_, _) {}).whenComplete(() {
    wait.cancel();
    if (!done.isCompleted) done.complete();
  });
  return done.future;
}

class PhotoViewer extends StatefulWidget {
  final ImageProvider image;
  final ({String path, int px})? media;
  final Object? tag;
  final double radius;
  final Animation<double> route;
  const PhotoViewer({
    super.key,
    required this.image,
    required this.route,
    this.media,
    this.tag,
    this.radius = 0,
  });

  @override
  State<PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<PhotoViewer>
    with TickerProviderStateMixin {
  final _zoom = TransformationController();
  final _viewer = GlobalKey();
  bool _zoomed = false;
  // where a double tap landed, and the zoom easing in or out from it
  Offset? _tapAt;
  late final AnimationController _ease = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  );
  Animation<Matrix4>? _to;
  bool _closing = false;
  double _drag = 0;
  bool _pastClose = false;
  late final AnimationController _settle;

  static const _closeAt = 110.0;

  @override
  void initState() {
    super.initState();
    _settle = AnimationController.unbounded(vsync: this)
      ..addListener(() => setState(() => _drag = _settle.value));
    _ease.addListener(() {
      final to = _to;
      if (to != null) _zoom.value = to.value;
    });
  }

  @override
  void dispose() {
    _settle.dispose();
    _ease.dispose();
    _zoom.dispose();
    super.dispose();
  }

  void _close() {
    if (_closing) return;
    _closing = true;
    // back to the whole photo first, so it flies home as it came
    _zoom.value = Matrix4.identity();
    Navigator.of(context).pop();
  }

  // eases the photo to [m], at once with reduced motion
  void _zoomTo(Matrix4 m) {
    final z = m.getMaxScaleOnAxis() > 1.01;
    if (z != _zoomed) setState(() => _zoomed = z);
    if (motionStill(context)) {
      _zoom.value = m;
      return;
    }
    _to = Matrix4Tween(
      begin: _zoom.value,
      end: m,
    ).animate(CurvedAnimation(parent: _ease, curve: Curves.easeOutCubic));
    _ease.forward(from: 0);
  }

  // a tap while zoomed brings the whole photo back; one on the whole photo
  // closes it
  void _tap() {
    if (_zoomed) {
      _zoomTo(Matrix4.identity());
    } else {
      _close();
    }
  }

  // a double tap zooms in on where it landed, or back out
  void _doubleTap() {
    if (_zoomed) {
      _zoomTo(Matrix4.identity());
      return;
    }
    final box = _viewer.currentContext?.findRenderObject() as RenderBox?;
    final at = _tapAt;
    if (box == null || at == null) return;
    // a tap on the black around the photo zooms on its nearest edge, never
    // off the photo
    final l = box.globalToLocal(at);
    final p = _zoom.toScene(
      Offset(l.dx.clamp(0.0, box.size.width), l.dy.clamp(0.0, box.size.height)),
    );
    const s = 2.5;
    HapticFeedback.selectionClick();
    _zoomTo(
      Matrix4.identity()
        ..translateByDouble(-p.dx * (s - 1), -p.dy * (s - 1), 0, 1)
        ..scaleByDouble(s, s, 1, 1),
    );
  }

  void _zoomEnded(ScaleEndDetails _) {
    final z = _zoom.value.getMaxScaleOnAxis() > 1.01;
    if (z != _zoomed) setState(() => _zoomed = z);
  }

  void _dragUpdate(DragUpdateDetails d) {
    _settle.stop();
    setState(() => _drag += d.delta.dy);
    final past = _drag.abs() > _closeAt;
    if (past != _pastClose) {
      _pastClose = past;
      if (past) HapticFeedback.lightImpact();
    }
  }

  void _dragEnd(DragEndDetails d) {
    final v = d.velocity.pixelsPerSecond.dy;
    if (_drag.abs() > _closeAt || v.abs() > 900) {
      _close();
      return;
    }
    _pastClose = false;
    if (motionStill(context)) {
      setState(() => _drag = 0);
      return;
    }
    _settle.value = _drag;
    // the spring stops within a hair of home: home is exact
    _settle.animateWith(houseSpring(_drag, 0, v)).then((_) {
      if (mounted) setState(() => _drag = 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pulled = (_drag.abs() / 420).clamp(0.0, 1.0);
    final photo = InteractiveViewer(
      key: _viewer,
      transformationController: _zoom,
      minScale: 1,
      maxScale: 4,
      panEnabled: _zoomed,
      // a pinch takes over from a zoom still easing
      onInteractionStart: (_) => _ease.stop(),
      onInteractionEnd: _zoomEnded,
      child: switch (widget.media) {
        (:final path, :final px) => SealedPicture(
          path: path,
          image: widget.image,
          shaped: true,
          decodeWidth: px,
          fit: BoxFit.contain,
          ground: Colors.transparent,
        ),
        null => PicturesGate(
          child: Image(image: widget.image, gaplessPlayback: true),
        ),
      },
    );
    final tag = widget.tag;
    return AnimatedBuilder(
      animation: widget.route,
      builder: (context, child) {
        final dark = widget.route.value * (1 - pulled * 0.75);
        // light bar icons while the black is behind them
        return SideTint(
          amount: dark,
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: dark > 0.5
                ? haloOverlayOnDark
                : haloOverlayStyle(
                    underNav: MediaQuery.viewPaddingOf(context).bottom > 0,
                  ),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _tap,
              onDoubleTapDown: (d) => _tapAt = d.globalPosition,
              onDoubleTap: _doubleTap,
              // a zoomed photo pans instead
              onVerticalDragUpdate: _zoomed ? null : _dragUpdate,
              onVerticalDragEnd: _zoomed ? null : _dragEnd,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: dark),
                    ),
                  ),
                  Positioned.fill(child: child!),
                ],
              ),
            ),
          ),
        );
      },
      child: Transform.translate(
        offset: Offset(0, _drag),
        child: Transform.scale(
          scale: 1 - pulled * 0.12,
          child: SafeArea(
            child: Center(
              child: tag == null
                  ? photo
                  : HaloHero(
                      tag: tag,
                      flightShuttleBuilder: (_, a, _, _, _) =>
                          photoFlight(a, widget.image, widget.radius),
                      child: photo,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// the photo between bubble and viewer: its crop opening out to the whole
/// frame, its corners easing from the bubble's to none
Widget photoFlight(Animation<double> a, ImageProvider image, double radius) =>
    AnimatedBuilder(
      animation: a,
      builder: (_, _) => ClipRRect(
        borderRadius: BorderRadius.circular(lerpDouble(radius, 0, a.value)!),
        child: PicturesGate(
          child: Image(image: image, fit: BoxFit.cover, gaplessPlayback: true),
        ),
      ),
    );
