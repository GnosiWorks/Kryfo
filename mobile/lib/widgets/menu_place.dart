// SPDX-License-Identifier: GPL-3.0-or-later
// where a held message's reaction bar and action card go: around the
// bubble, from their measured sizes, always inside the part of the screen
// that the status bar, the navigation bar, a cutout and the keyboard leave.
// the bar over the bubble and the card under it; where that does not fit,
// the card over the bar, or both under the bubble; a card taller than any
// of those scrolls in the biggest, or sits on the bottom with the bar on it
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

enum MenuSlot { bar, hint, card }

/// the margin kept from the status bar's edge and from the bottom's
const kMenuSafeTop = 8.0;
const kMenuSafeBottom = 12.0;

/// the room a held message's menu may use, as insets from the overlay's
/// edges: the bars, a cutout and an open keyboard, and a margin
EdgeInsets menuSafeInsets(MediaQueryData mq) => EdgeInsets.fromLTRB(
  math.max(mq.padding.left, mq.viewPadding.left),
  math.max(mq.padding.top, mq.viewPadding.top) + kMenuSafeTop,
  math.max(mq.padding.right, mq.viewPadding.right),
  [
        mq.padding.bottom,
        mq.viewPadding.bottom,
        mq.viewInsets.bottom,
      ].reduce(math.max) +
      kMenuSafeBottom,
);

class MenuPlace extends StatelessWidget {
  /// the held bubble, in the overlay's own terms
  final Rect bubble;

  /// on the end side of the screen, as our own messages are
  final bool atEnd;

  /// the room the bar is given over the bubble, and its gap to the bubble
  final double barSlot;
  final double rise;
  final Widget? bar;

  /// the first-time pill, a full-width row of [kHintHeight] over the bar
  final Widget? hint;

  /// once, after the first frame the pill is really drawn in
  final VoidCallback? onHintShown;
  final Widget card;

  const MenuPlace({
    super.key,
    required this.bubble,
    required this.atEnd,
    required this.card,
    this.bar,
    this.hint,
    this.onHintShown,
    this.barSlot = 54,
    this.rise = 14,
  });

  static const kHintHeight = 24.0;
  static const kHintRise = 32.0;

  @override
  Widget build(BuildContext context) => _Place(
    bubble: bubble,
    atEnd: atEnd,
    barSlot: barSlot,
    rise: rise,
    safe: menuSafeInsets(MediaQuery.of(context)),
    dir: Directionality.of(context),
    bar: bar,
    hint: hint,
    onHintShown: onHintShown,
    card: card,
  );
}

class _Place extends SlottedMultiChildRenderObjectWidget<MenuSlot, RenderBox> {
  final Rect bubble;
  final bool atEnd;
  final double barSlot;
  final double rise;
  final EdgeInsets safe;
  final TextDirection dir;
  final Widget? bar;
  final Widget? hint;
  final VoidCallback? onHintShown;
  final Widget card;

  const _Place({
    required this.bubble,
    required this.atEnd,
    required this.barSlot,
    required this.rise,
    required this.safe,
    required this.dir,
    required this.bar,
    required this.hint,
    required this.onHintShown,
    required this.card,
  });

  @override
  Iterable<MenuSlot> get slots => MenuSlot.values;

  @override
  Widget? childForSlot(MenuSlot slot) => switch (slot) {
    MenuSlot.bar => bar,
    MenuSlot.hint => hint,
    MenuSlot.card => card,
  };

  @override
  RenderMenuPlace createRenderObject(BuildContext context) => RenderMenuPlace(
    bubble: bubble,
    atEnd: atEnd,
    barSlot: barSlot,
    rise: rise,
    safe: safe,
    dir: dir,
    onHintShown: onHintShown,
  );

  @override
  void updateRenderObject(BuildContext context, RenderMenuPlace r) => r
    ..bubble = bubble
    ..atEnd = atEnd
    ..barSlot = barSlot
    ..rise = rise
    ..safe = safe
    ..dir = dir
    ..onHintShown = onHintShown;
}

class RenderMenuPlace extends RenderBox
    with SlottedContainerRenderObjectMixin<MenuSlot, RenderBox> {
  RenderMenuPlace({
    required Rect bubble,
    required bool atEnd,
    required double barSlot,
    required double rise,
    required EdgeInsets safe,
    required TextDirection dir,
    this.onHintShown,
  }) : _bubble = bubble,
       _atEnd = atEnd,
       _barSlot = barSlot,
       _rise = rise,
       _safe = safe,
       _dir = dir;

  Rect _bubble;
  set bubble(Rect v) {
    if (v == _bubble) return;
    _bubble = v;
    markNeedsLayout();
  }

  bool _atEnd;
  set atEnd(bool v) {
    if (v == _atEnd) return;
    _atEnd = v;
    markNeedsLayout();
  }

  double _barSlot;
  set barSlot(double v) {
    if (v == _barSlot) return;
    _barSlot = v;
    markNeedsLayout();
  }

  double _rise;
  set rise(double v) {
    if (v == _rise) return;
    _rise = v;
    markNeedsLayout();
  }

  EdgeInsets _safe;
  set safe(EdgeInsets v) {
    if (v == _safe) return;
    _safe = v;
    markNeedsLayout();
  }

  TextDirection _dir;
  set dir(TextDirection v) {
    if (v == _dir) return;
    _dir = v;
    markNeedsLayout();
  }

  // the pill shows only over a bar with the card under it, and room
  bool _hintShown = false;
  bool _hintSaid = false;
  VoidCallback? onHintShown;

  /// the card sits over the bar: the pill's place is taken
  bool cardAbove = false;

  static const _side = 12.0;
  static const _cardGap = 10.0;
  static const _barGap = 8.0;
  // a card that does not fit anywhere scrolls next to the bubble when it
  // still shows this much, else it takes the bottom of the screen
  static const _scrollMin = 160.0;

  RenderBox? get _bar => childForSlot(MenuSlot.bar);
  RenderBox? get _hint => childForSlot(MenuSlot.hint);
  RenderBox? get _card => childForSlot(MenuSlot.card);

  @override
  bool get sizedByParent => true;

  @override
  Size computeDryLayout(BoxConstraints constraints) => constraints.biggest;

  double _x(double w, Rect s) {
    final end = _atEnd == (_dir == TextDirection.ltr);
    return end ? s.right - _side - w : s.left + _side;
  }

  @override
  void performLayout() {
    var s = _safe.deflateRect(Offset.zero & size);
    if (s.width <= 0 || s.height <= 0) s = Offset.zero & size;
    final wide = math.max(0.0, s.width - 2 * _side);
    final bar = _bar;
    final barSize = bar == null
        ? Size.zero
        : (bar..layout(BoxConstraints(maxWidth: wide), parentUsesSize: true))
              .size;
    // no bar: no room kept for one, the card takes its place
    final slot = bar == null ? 0.0 : math.max(_barSlot, barSize.height);
    final gap = bar == null ? 0.0 : _barGap;
    final card = _card;
    final most = math.max(0.0, s.height - slot - gap);
    card?.layout(
      BoxConstraints(maxWidth: wide, maxHeight: most),
      parentUsesSize: true,
    );
    final ch = card?.size.height ?? 0;
    final b = _bubble;
    final aboveTop = b.top - slot - _rise;
    final aboveFits = aboveTop >= s.top && aboveTop + slot <= s.bottom;
    final underTop = b.bottom + _cardGap;
    final underFits = underTop >= s.top && underTop + slot <= s.bottom;
    // each way the two can go: the bar's top, the card's room
    final ways = <(double, double, double, bool)>[
      if (aboveFits) (aboveTop, underTop, s.bottom - underTop, false),
      if (aboveFits) (aboveTop, s.top, aboveTop - gap - s.top, true),
      if (underFits)
        (
          underTop,
          underTop + slot + gap,
          s.bottom - (underTop + slot + gap),
          false,
        ),
    ];
    double barTop;
    double cardTop;
    cardAbove = false;
    final fits = ways.where((w) => w.$3 >= ch && w.$2 >= s.top);
    if (fits.isNotEmpty) {
      final w = fits.first;
      barTop = w.$1;
      cardAbove = w.$4;
      cardTop = cardAbove ? w.$1 - gap - ch : w.$2;
    } else {
      final roomy = ways.isEmpty
          ? null
          : ways.reduce((a, c) => c.$3 > a.$3 ? c : a);
      if (roomy != null && roomy.$3 >= math.min(ch, _scrollMin)) {
        // the card scrolls in the biggest room by the bubble
        card?.layout(
          BoxConstraints(maxWidth: wide, maxHeight: roomy.$3),
          parentUsesSize: true,
        );
        final h = card?.size.height ?? 0;
        barTop = roomy.$1;
        cardAbove = roomy.$4;
        cardTop = cardAbove ? roomy.$1 - gap - h : roomy.$2;
      } else {
        // a bubble taller than the screen: the card keeps to the bottom
        // and the bar sits on it, over the bubble
        cardTop = s.bottom - ch;
        barTop = cardTop - gap - slot;
      }
    }
    if (bar != null) {
      (bar.parentData! as BoxParentData).offset = Offset(
        _x(barSize.width, s),
        barTop,
      );
    }
    if (card != null) {
      (card.parentData! as BoxParentData).offset = Offset(
        _x(card.size.width, s),
        cardTop,
      );
    }
    final hint = _hint;
    _hintShown =
        hint != null &&
        bar != null &&
        !cardAbove &&
        barTop - MenuPlace.kHintRise >= s.top;
    if (_hintShown && !_hintSaid) {
      _hintSaid = true;
      SchedulerBinding.instance.addPostFrameCallback(
        (_) => onHintShown?.call(),
      );
    }
    if (hint != null) {
      hint.layout(
        BoxConstraints.tight(Size(size.width, MenuPlace.kHintHeight)),
      );
      (hint.parentData! as BoxParentData).offset = Offset(
        0,
        barTop - MenuPlace.kHintRise,
      );
    }
  }

  Iterable<RenderBox> get _shown => [?_bar, if (_hintShown) _hint!, ?_card];

  @override
  void visitChildrenForSemantics(RenderObjectVisitor visitor) =>
      _shown.forEach(visitor);

  @override
  void paint(PaintingContext context, Offset offset) {
    for (final c in _shown) {
      context.paintChild(c, (c.parentData! as BoxParentData).offset + offset);
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    for (final c in _shown.toList().reversed) {
      final at = (c.parentData! as BoxParentData).offset;
      final hit = result.addWithPaintOffset(
        offset: at,
        position: position,
        hitTest: (r, p) => c.hitTest(r, position: p),
      );
      if (hit) return true;
    }
    return false;
  }
}
