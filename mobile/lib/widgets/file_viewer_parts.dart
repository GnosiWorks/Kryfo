// SPDX-License-Identifier: GPL-3.0-or-later
// what kryfo's file viewers share: the way they open out of the bubble and
// close back into it, the head with the file's tile and name, and the bar
// that sends it on, saves it or, last and said plainly, hands it to
// another app
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../file_kind.dart';
import '../l10n/l10n.dart';
import '../main.dart' show appState, AppStateScreen;
import '../theme.dart';
import 'file_badge.dart';
import 'file_bubble.dart' show fileNameDir, kPdfPillInset;
import 'halo_hero.dart';
import 'media_bubbles.dart' show splitFileName;
import 'message_menu.dart' show AsideNote;
import 'motion.dart' show kHouseCurve, motionStill;
import 'press_scale.dart';
import 'text_ground.dart';
import '../desktop/title_bar.dart' show deskBoxRect;

/// the tag a file's tile shares with its viewer's head, so it flies between
/// them. [id] tells the chat's copy from the files tab's
Object fileHeroTag(String path, [Object? id]) => ('file', path, id);

/// one viewer at a time: a second tap while one opens opens nothing more
bool _opening = false;

/// pushes a file viewer over the chat. it rises out of the bubble as its
/// tile flies to the head, and sinks back the same way. [secure] blocks
/// screenshots while it is up, as a photo of a chat that blocks does
Future<void> openFileViewer(
  BuildContext context,
  WidgetBuilder page, {
  bool secure = false,
  // what the bubble showed, found from where the tap was: the page grows
  // out of it, [landing] (what it becomes in the viewer) scaled to it
  Rect? Function(Rect? tapped)? shownAt,
  GlobalKey? landing,
  // what the bubble shows in its corner, there as the page shrinks back
  Widget? closingMark,
}) async {
  if (_opening) return;
  _opening = true;
  FocusManager.instance.primaryFocus?.unfocus();
  final still = motionStill(context);
  HapticFeedback.selectionClick();
  if (secure) await appState.forceSecure(true);
  try {
    if (!context.mounted) return;
    final nav = Navigator.of(context);
    // where it opens from: the bubble the tap was in, when it is on screen
    final box = context.findRenderObject();
    final tapped = box is RenderBox && box.attached && box.hasSize
        ? deskBoxRect(box)
        : null;
    final shown = landing == null ? null : shownAt?.call(tapped);
    final from = shown ?? tapped;
    _opening = false;
    await nav.push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.transparent,
        transitionDuration: Duration(milliseconds: still ? 0 : 320),
        reverseTransitionDuration: Duration(milliseconds: still ? 0 : 260),
        // the page grows out of the bubble: its own tile need not fly too
        pageBuilder: (ctx, _, _) => TextGround(
          child: HeroMode(enabled: from == null, child: page(ctx)),
        ),
        transitionsBuilder: (ctx, a, _, child) => from == null
            ? _riseIn(a, child)
            : GrowFromRect(
                animation: a,
                from: from,
                landing: shown == null ? null : landing,
                closingMark: closingMark,
                child: child,
              ),
      ),
    );
  } finally {
    _opening = false;
    if (secure) await appState.forceSecure(false);
  }
  FocusManager.instance.primaryFocus?.unfocus();
}

Widget _riseIn(Animation<double> a, Widget child) {
  final c = CurvedAnimation(
    parent: a,
    curve: kHouseCurve,
    reverseCurve: Curves.easeInCubic,
  );
  return FadeTransition(
    opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
    child: SlideTransition(
      position: Tween(
        begin: const Offset(0, 0.04),
        end: Offset.zero,
      ).animate(c),
      child: ScaleTransition(
        scale: Tween(begin: 0.97, end: 1.0).animate(c),
        child: child,
      ),
    ),
  );
}

/// a page that grows out of [from] (a bubble on screen) to fill the screen,
/// and shrinks back into it on the way out. the page is laid out at its
/// full size the whole time and only clipped, so nothing in it stretches;
/// it fades up early on the way in and out late on the way back
///
/// with [landing], the part of the page that [from] showed (a pdf's first
/// page) is scaled down onto [from] and grows from there to its own place,
/// the way a photo grows out of its bubble, and shrinks back on the way
/// out
class GrowFromRect extends StatelessWidget {
  final Animation<double> animation;
  final Rect from;
  final GlobalKey? landing;
  // on the way back, drawn in the shrinking window's end corner where the
  // bubble has it, so the bubble's own takes over without a jump
  final Widget? closingMark;
  final Widget child;
  const GrowFromRect({
    super.key,
    required this.animation,
    required this.from,
    required this.child,
    this.landing,
    this.closingMark,
  });

  @override
  Widget build(BuildContext context) {
    final grow = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final show = CurvedAnimation(
      parent: animation,
      curve: const Interval(0, 0.45, curve: Curves.easeOut),
      // on the way back the page stays until the window is all but the
      // bubble, then gives way to it: no dark frame between
      reverseCurve: const Interval(0, 0.25, curve: Curves.easeIn),
    );
    final landing = this.landing;
    if (landing != null) {
      // the page is there from the first frame, solid, clipped to what the
      // bubble showed: frame one looks as the bubble did. the bubble's pill
      // rides the window's corner, the only one there, and fades as it opens
      final mark = closingMark;
      return LayoutBuilder(
        builder: (context, box) => AnimatedBuilder(
          animation: animation,
          child: child,
          builder: (context, page) {
            // one gentle curve for the move, the scale and the clip
            final t = Curves.fastOutSlowIn.transform(animation.value);
            final landed = _Landing(
              t: t,
              from: from,
              landing: landing,
              child: page,
            );
            final full = Offset.zero & box.biggest;
            final w = landingWindow(from, _laidOut(landing), full, t);
            final rtl = Directionality.of(context) == TextDirection.rtl;
            final markSeen = (1 - t / 0.3).clamp(0.0, 1.0);
            // one tree all the way, so the page keeps its state
            return Stack(
              children: [
                Positioned.fill(child: landed),
                if (mark != null && markSeen > 0)
                  Positioned(
                    left: rtl ? w.left + kPdfPillInset : null,
                    right: rtl ? null : full.width - w.right + kPdfPillInset,
                    top: w.top + kPdfPillInset,
                    child: IgnorePointer(
                      child: Material(
                        type: MaterialType.transparency,
                        child: Opacity(opacity: markSeen, child: mark),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      );
    }
    return LayoutBuilder(
      builder: (context, box) {
        final full = Offset.zero & box.biggest;
        return AnimatedBuilder(
          animation: animation,
          child: child,
          builder: (context, page) {
            final t = grow.value;
            final r = Rect.lerp(from, full, t)!;
            return Stack(
              children: [
                Positioned.fromRect(
                  rect: r,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14 * (1 - t)),
                    child: SizedBox.expand(
                      child: OverflowBox(
                        alignment: Alignment.topLeft,
                        minWidth: full.width,
                        maxWidth: full.width,
                        minHeight: full.height,
                        maxHeight: full.height,
                        child: Transform.translate(
                          offset: -r.topLeft,
                          child: Opacity(opacity: show.value, child: page),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// [landing]'s place as it was last laid out, on screen: the frame before
Rect? _laidOut(GlobalKey landing) {
  final ro = landing.currentContext?.findRenderObject();
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
  try {
    return deskBoxRect(ro);
  } catch (_) {
    return null;
  }
}

/// how the page moves at [t]: [a], its place in the viewer, scaled and
/// moved onto [at], what the bubble showed, at t 0
Matrix4 landingMove(Rect at, Rect? a, double t) {
  if (a == null || a.width <= 0) return Matrix4.identity();
  final s0 = at.width / a.width;
  final s = s0 + (1 - s0) * t;
  return Matrix4.identity()
    ..translateByDouble(
      (at.left - a.left * s0) * (1 - t),
      (at.top - a.top * s0) * (1 - t),
      0,
      1,
    )
    ..scaleByDouble(s, s, 1, 1);
}

/// what of it shows at [t]: the crop the bubble showed, growing with the
/// page first, then opening to the rest of it and to [full]
Rect landingWindow(Rect at, Rect? a, Rect full, double t) {
  if (a == null || a.width <= 0) return at;
  final s0 = at.width / a.width;
  final s = s0 + (1 - s0) * t;
  final left = (at.left - a.left * s0) * (1 - t) + a.left * s;
  final top = (at.top - a.top * s0) * (1 - t) + a.top * s;
  // how much of the page shows, in the page's own height: the crop's at
  // t 0, all of it at t 1, on the same curve as the scale and the move
  final shown = at.height / s0 + (a.height - at.height / s0) * t;
  final page = Rect.fromLTWH(
    left,
    top,
    a.width * s,
    math.min(shown, a.height) * s,
  );
  // the viewer around the page comes in last
  return Rect.lerp(page, full, t * t * t)!;
}

// paints the page so that [landing] sits on [from] at t 0 and where it
// belongs at t 1, clipped to a window that grows from [from] to the screen.
// measured at paint, after layout, so the first frame is already right
class _Landing extends SingleChildRenderObjectWidget {
  final double t;
  final Rect from;
  final GlobalKey landing;
  const _Landing({
    required this.t,
    required this.from,
    required this.landing,
    super.child,
  });

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderLanding(t, from, landing);

  @override
  void updateRenderObject(BuildContext context, _RenderLanding r) {
    r
      ..t = t
      ..from = from
      ..landing = landing;
  }
}

class _RenderLanding extends RenderProxyBox {
  _RenderLanding(this._t, this.from, this.landing);
  double _t;
  set t(double v) {
    if (v == _t) return;
    _t = v;
    markNeedsPaint();
  }

  Rect from;
  GlobalKey landing;
  final _clip = LayerHandle<ClipRRectLayer>();
  final _move = LayerHandle<TransformLayer>();

  @override
  bool get alwaysNeedsCompositing => child != null;

  @override
  void dispose() {
    _clip.layer = null;
    _move.layer = null;
    super.dispose();
  }

  Rect? _target() {
    final ro = landing.currentContext?.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
    try {
      return MatrixUtils.transformRect(
        ro.getTransformTo(this),
        Offset.zero & ro.size,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final c = child;
    if (c == null) return;
    final full = Offset.zero & size;
    final a = _target();
    final t = _t;
    final at = from.shift(-offset);
    // not laid out yet: nothing of it drawn this frame, the bubble shows
    if (a == null && t < 1) return;
    final m = landingMove(at, a, t);
    final window = landingWindow(at, a, full, t);
    _clip.layer = context.pushClipRRect(
      needsCompositing,
      offset,
      window,
      RRect.fromRectAndRadius(window, Radius.circular(12 * (1 - t))),
      (cx, o) {
        _move.layer = cx.pushTransform(
          needsCompositing,
          o,
          m,
          (cy, p) => cy.paintChild(c, p),
          oldLayer: _move.layer,
        );
      },
      oldLayer: _clip.layer,
    );
  }
}

/// the viewer's head: close, the file's tile and name, who sent it and how
/// big it is, and whatever the viewer adds at its end
class FileViewerHead extends StatelessWidget {
  final String shown;
  final FileFacts facts;
  final String sub;
  final Object? heroTag;
  final List<Widget> actions;
  const FileViewerHead({
    super.key,
    required this.shown,
    required this.facts,
    required this.sub,
    this.heroTag,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final badge = FileBadge(facts: facts, size: 34);
    final tag = heroTag;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 10),
      decoration: BoxDecoration(
        color: HaloColors.surface,
        border: Border(bottom: BorderSide(color: HaloColors.line)),
      ),
      child: Row(
        children: [
          ViewerIconButton(
            icon: Icons.close_rounded,
            label: l10n.commonClose,
            onTap: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 6),
          tag == null ? badge : HaloHero(tag: tag, child: badge),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // a long name loses its middle, never its extension
                FileNameLine(
                  shown,
                  style: HaloType.sans(
                    size: 15,
                    weight: FontWeight.w600,
                    color: HaloColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: HaloType.mono(size: 10.5, color: HaloColors.text),
                ),
              ],
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}

/// a file's name on one line, the stem cut and the extension kept, in the
/// name's own direction at the start of the line
class FileNameLine extends StatelessWidget {
  final String shown;
  final TextStyle style;
  const FileNameLine(this.shown, {super.key, required this.style});

  @override
  Widget build(BuildContext context) {
    final (stem, ext) = splitFileName(shown);
    // the extension never runs past the line: on a narrow line at a large
    // text size it is cut too
    return LayoutBuilder(
      builder: (_, c) => Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: fileNameDir(stem),
        children: [
          Flexible(
            child: Text(
              stem,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textDirection: fileNameDir(stem),
              style: style,
            ),
          ),
          if (ext.isNotEmpty)
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: c.maxWidth),
              child: Text(
                ext,
                maxLines: 1,
                textDirection: TextDirection.ltr,
                style: style,
              ),
            ),
        ],
      ),
    );
  }
}

/// a viewer's head or bar on a short screen: it keeps at most [share] of
/// the height and scrolls inside it, so the lines keep their room. a screen
/// 700 dp tall or more lays it out as it is
class ViewerShortFit extends StatelessWidget {
  final double share;
  final Widget child;
  const ViewerShortFit({super.key, required this.share, required this.child});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    if (h >= 700) return child;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: h * share),
      child: SingleChildScrollView(child: child),
    );
  }
}

/// a round icon button of the viewers' heads
class ViewerIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool on;
  const ViewerIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.on = false,
  });

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return Semantics(
      button: true,
      label: label,
      enabled: onTap != null,
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: PressScale(
          scale: 0.9,
          onTap: onTap,
          ring: const BorderRadius.all(Radius.circular(22)),
          child: AnimatedContainer(
            duration: still ? Duration.zero : const Duration(milliseconds: 160),
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: on ? HaloColors.amberSoft : HaloColors.surface2,
            ),
            child: Icon(
              icon,
              size: 20,
              color: onTap == null
                  ? HaloColors.text2
                  : on
                  ? HaloColors.amber
                  : HaloColors.text,
            ),
          ),
        ),
      ),
    );
  }
}

/// the viewer's foot: on to another chat, a save, and the way out to
/// another app with what that means under it. a row without [onTap] is
/// left out
class FileViewerBar extends StatelessWidget {
  final VoidCallback? onForward;
  final VoidCallback? onSave;
  final VoidCallback? onOpenWith;
  const FileViewerBar({
    super.key,
    this.onForward,
    this.onSave,
    this.onOpenWith,
  });

  @override
  Widget build(BuildContext context) {
    final picks = [
      if (onForward != null)
        (Icons.forward_rounded, l10n.chatForward, onForward!),
      if (onSave != null)
        (Icons.download_rounded, l10n.fileSaveToDevice, onSave!),
      if (onOpenWith != null)
        (Icons.open_in_new_rounded, l10n.fileOpenWith, onOpenWith!),
    ];
    if (picks.isEmpty) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(
        color: HaloColors.surface,
        border: Border(top: BorderSide(color: HaloColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  for (final (icon, label, tap) in picks)
                    Expanded(
                      child: _BarPick(icon: icon, label: label, onTap: tap),
                    ),
                ],
              ),
              if (onOpenWith != null) ...[
                const SizedBox(height: 6),
                const OpenWithNote(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _BarPick extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _BarPick({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: PressScale(
      scale: 0.94,
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 21, color: HaloColors.amber),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: HaloType.sans(size: 12, color: HaloColors.text),
            ),
          ],
        ),
      ),
    ),
  );
}

/// what "Open with…" means, said under it wherever it is offered: the
/// other app sees the file and keeps a copy of its own
String get openWithAside =>
    '${l10n.fileOpenWithNote}\n${l10n.fileOtherAppKeepsCopy}';

class OpenWithNote extends StatelessWidget {
  const OpenWithNote({super.key});

  @override
  Widget build(BuildContext context) => AsideNote(openWithAside);
}
