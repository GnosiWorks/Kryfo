// SPDX-License-Identifier: GPL-3.0-or-later
// a sent message leaves the composer the way it was typed: its words start
// where they stood in the box, the bubble grows in around them on its way
// up, and the list makes room under it on the same spring
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/rendering.dart';

import '../theme.dart';
import 'motion.dart';

/// the flight's length: the house spring, as the 0.6.3 slide
const kSendFlightTime = kHouseTime;

/// the move's spring: the house spring's overshoot, a third quicker, so it
/// is at rest about when the 0.6.3 slide was (~350 ms from the tap)
const kSendFlightSpring = SpringDescription(
  mass: 1,
  stiffness: 900,
  damping: 44.7,
);

/// the bubble's background comes in over this much of the flight
const kSendFlightTint = Duration(milliseconds: 120);

/// the bubble grows from this to its own size
const kSendFlightScale = 0.92;

/// the glow at the start, fading out with the flight (faint, 2026-11-28)
const kSendFlightGlowAlpha = 0.12;
const kSendFlightGlowBlur = 6.0;

/// where the words stood: the first letter's top on the start side, on the
/// screen, and the words as the box drew them
class SendFrom {
  final Offset start;
  final InlineSpan words;
  const SendFrom(this.start, this.words);

  /// read off the composer, before it is cleared. null when it is not laid
  /// out: the bubble then comes in the usual way
  static SendFrom? of(BuildContext? field) {
    final root = field?.findRenderObject();
    if (root == null || !root.attached) return null;
    RenderEditable? box;
    void look(RenderObject r) {
      if (box != null) return;
      if (r is RenderEditable) {
        box = r;
        return;
      }
      r.visitChildren(look);
    }

    look(root);
    final b = box;
    final words = b?.text;
    if (b == null || !b.hasSize || words == null) return null;
    final caret = b.getLocalRectForCaret(const TextPosition(offset: 0));
    return SendFrom(b.localToGlobal(caret.topLeft), words);
  }
}

/// our new bubble flying up from the composer. [child] is the bubble; its
/// words sit [pad] in from its top start corner
class SendFlight extends StatefulWidget {
  final SendFrom from;
  final EdgeInsetsDirectional pad;
  final Widget child;
  const SendFlight({
    super.key,
    required this.from,
    required this.child,
    this.pad = const EdgeInsetsDirectional.fromSTEB(14, 10, 14, 8),
  });

  @override
  State<SendFlight> createState() => _SendFlightState();
}

class _SendFlightState extends State<SendFlight>
    with TickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: kSendFlightTime,
  );
  // the move itself runs the house spring out to rest, so a long way has
  // no snap at the end; [_c] keeps the clock for the tint and the glow
  late final AnimationController _m = AnimationController.unbounded(
    vsync: this,
  );
  final _portal = OverlayPortalController();
  final _link = LayerLink();
  // the bubble moves from the overlay to its row when it lands, state and all
  final _bubbleKey = GlobalKey();
  final _slotKey = GlobalKey();
  Size? _size;
  // the width the row gives its bubble, so it is laid out the same up there
  double? _room;
  bool _flying = true;

  @override
  void initState() {
    super.initState();
    _portal.show();
    _c.forward();
    _m
        .animateWith(
          SpringSimulation(
            kSendFlightSpring,
            0,
            1,
            0,
            // the last fifth of a percent is under a pixel
            tolerance: const Tolerance(distance: 0.002, velocity: 0.02),
          ),
        )
        .whenCompleteOrCancel(() {
          if (mounted) setState(() => _flying = false);
        });
  }

  @override
  void dispose() {
    _c.dispose();
    _m.dispose();
    super.dispose();
  }

  // the bubble's size, once the overlay has laid it out
  void _measure() {
    final box = _bubbleKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    if (box.size != _size && mounted) setState(() => _size = box.size);
  }

  @override
  Widget build(BuildContext context) {
    final bubble = KeyedSubtree(key: _bubbleKey, child: widget.child);
    if (!_flying) return bubble;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final end = rtl ? Alignment.bottomLeft : Alignment.bottomRight;
    return AnimatedBuilder(
      animation: _m,
      builder: (context, _) {
        final t = _c.value;
        final m = _m.value;
        final size = _size;
        WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
        // the room it needs grows on the same spring: the list moves up.
        // the bubble hangs from a flat mark at the room's foot, which stays
        // put while the room grows above it
        final slot = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: size?.width ?? 0,
              height: (size?.height ?? 0) * m.clamp(0.0, 1.0),
            ),
            CompositedTransformTarget(
              link: _link,
              child: SizedBox(key: _slotKey, width: size?.width ?? 0),
            ),
          ],
        );
        return OverlayPortal(
          controller: _portal,
          overlayChildBuilder: (_) => _flyer(t, m, end, rtl, bubble),
          child: LayoutBuilder(
            builder: (_, c) {
              _room = c.maxWidth;
              return slot;
            },
          ),
        );
      },
    );
  }

  Widget _flyer(double t, double m, Alignment end, bool rtl, Widget bubble) {
    final size = _size;
    final slot = _slotKey.currentContext?.findRenderObject();
    // the bubble's resting top start corner, from the slot's bottom end
    Offset? delta;
    if (size != null && slot is RenderBox && slot.hasSize) {
      final bottomEnd = slot.localToGlobal(
        rtl ? Offset(0, slot.size.height) : slot.size.bottomRight(Offset.zero),
      );
      final topStart = bottomEnd - Offset(rtl ? 0 : size.width, size.height);
      final words =
          topStart +
          Offset(
            rtl ? size.width - widget.pad.start : widget.pad.start,
            widget.pad.top,
          );
      delta = widget.from.start - words;
    }
    final tint =
        (t * kSendFlightTime.inMilliseconds / kSendFlightTint.inMilliseconds)
            .clamp(0.0, 1.0);
    final glow = 1 - t;
    final left = 1 - m;
    final scale = kSendFlightScale + (1 - kSendFlightScale) * m;
    final startCorner = rtl ? Alignment.topRight : Alignment.topLeft;
    return Positioned(
      left: 0,
      top: 0,
      child: CompositedTransformFollower(
        link: _link,
        showWhenUnlinked: false,
        targetAnchor: end,
        followerAnchor: end,
        // not drawn until its place is known: one frame, at the start
        child: Opacity(
          opacity: delta == null ? 0 : 1,
          child: Transform.translate(
            offset: (delta ?? Offset.zero) * left,
            child: Transform.scale(
              scale: scale,
              alignment: startCorner,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: glow <= 0
                          ? null
                          : [
                              BoxShadow(
                                color: HaloColors.amber.withValues(
                                  alpha: kSendFlightGlowAlpha * glow,
                                ),
                                blurRadius: kSendFlightGlowBlur * glow + 2,
                                spreadRadius: 1,
                              ),
                            ],
                    ),
                    child: Opacity(
                      opacity: tint,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: _room ?? double.infinity,
                        ),
                        child: bubble,
                      ),
                    ),
                  ),
                  // the words as the box drew them, giving way to the bubble's
                  if (tint < 1 && size != null)
                    PositionedDirectional(
                      start: widget.pad.start,
                      top: widget.pad.top,
                      width: size.width - widget.pad.horizontal,
                      child: IgnorePointer(
                        child: Opacity(
                          opacity: 1 - tint,
                          child: Text.rich(
                            TextSpan(children: [widget.from.words]),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
