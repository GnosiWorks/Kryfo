// SPDX-License-Identifier: GPL-3.0-or-later
// a phone with a cutout, a gesture or button bar and a keyboard, and a check
// that no text, icon or field is drawn where they are
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

// logical sizes: a punch-hole status bar, android's gesture handle and its
// three buttons, a keyboard
const cutoutTop = 44.0;
const gestureBar = 24.0;
const buttonBar = 48.0;
const keyboardUp = 300.0;

// android 15 and 16 draw every app edge to edge: a status bar from 24 to 48,
// a gesture handle from 16 to 24, three buttons at 48
const statusLow = 24.0;
const statusTall = 48.0;
const gestureThin = 16.0;

// a 360x780 phone in portrait, or on its side with the cutout on the left.
// [tablet]: a 800x1280 tablet, whose buttons stay at the bottom on its side
void barsPhone(
  WidgetTester t, {
  double nav = gestureBar,
  double keyboard = 0,
  bool landscape = false,
  double status = cutoutTop,
  bool tablet = false,
}) {
  const ratio = 3.0;
  final short = tablet ? 800.0 : 360.0;
  final long = tablet ? 1280.0 : 780.0;
  t.view.devicePixelRatio = ratio;
  t.view.physicalSize = landscape
      ? Size(long * ratio, short * ratio)
      : Size(short * ratio, long * ratio);
  final top = (landscape ? 24.0 : status) * ratio;
  final left = (landscape ? status : 0.0) * ratio;
  // on its side, a phone's buttons stand at the right edge. the gesture
  // handle, and a tablet's buttons, stay at the bottom
  final side = landscape && nav >= buttonBar && !tablet;
  final right = side ? nav * ratio : 0.0;
  final bottom = side ? 0.0 : nav * ratio;
  final kb = keyboard * ratio;
  t.view.viewPadding = FakeViewPadding(
    top: top,
    left: left,
    right: right,
    bottom: bottom,
  );
  // what the engine reports: the keyboard takes over the bar below it
  t.view.padding = FakeViewPadding(
    top: top,
    left: left,
    right: right,
    bottom: math.max(0, bottom - kb),
  );
  t.view.viewInsets = FakeViewPadding(bottom: kb);
  addTearDown(t.view.reset);
}

// the sizes the edge to edge check runs at: a 48 status bar or cutout with
// three buttons or a gesture handle, the keyboard up, and on its side with
// the cutout at the left edge
typedef EdgeSize = ({
  String name,
  double nav,
  double kb,
  double top,
  bool side,
  bool tablet,
});

const edgeSizes = <EdgeSize>[
  (
    name: 'top 48, buttons',
    nav: 48,
    kb: 0,
    top: 48,
    side: false,
    tablet: false,
  ),
  (
    name: 'top 48, gestures',
    nav: 24,
    kb: 0,
    top: 48,
    side: false,
    tablet: false,
  ),
  (
    name: 'top 48, buttons, keyboard',
    nav: 48,
    kb: keyboardUp,
    top: 48,
    side: false,
    tablet: false,
  ),
  (
    name: 'phone sideways, buttons',
    nav: 48,
    kb: 0,
    top: 48,
    side: true,
    tablet: false,
  ),
  (
    name: 'phone sideways, gestures',
    nav: 24,
    kb: 0,
    top: 48,
    side: true,
    tablet: false,
  ),
  (
    name: 'tablet sideways, buttons',
    nav: 48,
    kb: 0,
    top: 48,
    side: true,
    tablet: true,
  ),
  (
    name: 'tablet sideways, gestures',
    nav: 24,
    kb: 0,
    top: 48,
    side: true,
    tablet: true,
  ),
];

// the same sizes without the keyboard, for screens nothing types on
final edgeSizesNoKeyboard = [
  for (final s in edgeSizes)
    if (s.kb == 0) s,
];

void barsEdge(WidgetTester t, EdgeSize s) => barsPhone(
  t,
  nav: s.nav,
  keyboard: s.kb,
  landscape: s.side,
  status: s.top,
  tablet: s.tablet,
);

// the bands nothing may be drawn in, in logical pixels
class Bars {
  const Bars(this.screen, this.top, this.bottom, this.left, this.right);
  final Size screen;
  final double top, bottom, left, right;

  static Bars of(WidgetTester t) {
    final r = t.view.devicePixelRatio;
    final p = t.view.viewPadding;
    final k = t.view.viewInsets;
    return Bars(
      t.view.physicalSize / r,
      p.top / r,
      math.max(p.bottom, k.bottom) / r,
      p.left / r,
      p.right / r,
    );
  }

  Rect get clear =>
      Rect.fromLTRB(left, top, screen.width - right, screen.height - bottom);
}

class _Scroll {
  const _Scroll(this.axis, this.atStart, this.atEnd);
  final Axis axis;
  final bool atStart, atEnd;
}

bool _hidden(RenderObject o) {
  if (o is RenderOffstage && o.offstage) return true;
  if (o is RenderOpacity && o.opacity == 0) return true;
  if (o is RenderAnimatedOpacity && o.opacity.value == 0) return true;
  if (o is RenderSliverOpacity && o.opacity == 0) return true;
  if (o is RenderSliverOffstage && o.offstage) return true;
  return false;
}

String _what(RenderObject o) {
  if (o is RenderParagraph) {
    final s = o.text.toPlainText();
    if (s.runes.length == 1 && s.runes.first >= 0xE000) {
      return 'icon U+${s.runes.first.toRadixString(16)}';
    }
    return 'text "${s.length > 40 ? '${s.substring(0, 40)}...' : s}"';
  }
  return 'field';
}

// every text, icon and field drawn in a band, with where it is. a list may
// run under a bar while there is more of it to scroll into view
List<String> underBars(WidgetTester t) {
  final bars = Bars.of(t);
  final clear = bars.clear;
  final out = <String>[];
  void visit(RenderObject o, Rect clip, _Scroll? v, _Scroll? h) {
    if (_hidden(o)) return;
    if (o is RenderParagraph || o is RenderEditable) {
      final box = o as RenderBox;
      if (!box.hasSize || box.size.isEmpty) return;
      if (o is RenderParagraph && o.text.toPlainText().trim().isEmpty) return;
      final at = MatrixUtils.transformRect(
        box.getTransformTo(null),
        Offset.zero & box.size,
      ).intersect(clip);
      if (at.width <= 0.5 || at.height <= 0.5) return;
      final fails = <String>[
        if (at.top < clear.top - 0.5 && (v == null || v.atStart)) 'top',
        if (at.bottom > clear.bottom + 0.5 && (v == null || v.atEnd)) 'bottom',
        if (at.left < clear.left - 0.5 && (h == null || h.atStart)) 'left',
        if (at.right > clear.right + 0.5 && (h == null || h.atEnd)) 'right',
      ];
      if (fails.isNotEmpty) {
        out.add('${_what(o)} at $at under the ${fails.join(' and ')} bars');
      }
      return;
    }
    var nv = v, nh = h;
    // a list's viewport, or a SingleChildScrollView's, whose render object
    // is private but says the same
    if (o is RenderAbstractViewport) {
      final d = o as dynamic;
      final ViewportOffset off = d.offset;
      final AxisDirection dir = d.axisDirection;
      if (off.hasPixels) {
        final s = off is ScrollPosition
            ? _Scroll(
                axisDirectionToAxis(dir),
                off.pixels <= off.minScrollExtent + 0.5,
                off.pixels >= off.maxScrollExtent - 0.5,
              )
            : _Scroll(axisDirectionToAxis(dir), true, true);
        if (s.axis == Axis.vertical) {
          nv = s;
        } else {
          nh = s;
        }
      }
    }
    void child(RenderObject c) {
      var cc = clip;
      final local = o.describeApproximatePaintClip(c);
      if (local != null) {
        cc = cc.intersect(
          MatrixUtils.transformRect(o.getTransformTo(null), local),
        );
      }
      if (cc.isEmpty) return;
      visit(c, cc, nv, nh);
    }

    final name = o.runtimeType.toString();
    if (name == '_RenderTheater' || o is RenderIndexedStack) {
      o.visitChildrenForSemantics(child);
    } else {
      o.visitChildren(child);
    }
  }

  for (final view in t.binding.renderViews) {
    visit(view, Offset.zero & bars.screen, null, null);
  }
  return out;
}

// every tap target whose middle lies in a band: a button with no text or
// icon glyph (a shutter, a switch, a pin key) is caught here. targets inside
// a scrolling list may pass under a bar, and a barrier filling the screen
// has its middle on it
List<String> tapsUnderBars(WidgetTester t) {
  final bars = Bars.of(t);
  final clear = bars.clear.inflate(0.5);
  final ratio = t.view.devicePixelRatio;
  final out = <String>[];
  void visit(SemanticsNode n, Matrix4 m, bool scrolled) {
    final here = n.transform == null ? m : (m.clone()..multiply(n.transform!));
    final data = n.getSemanticsData();
    final scrolls =
        scrolled ||
        data.flagsCollection.hasImplicitScrolling ||
        data.hasAction(SemanticsAction.scrollUp) ||
        data.hasAction(SemanticsAction.scrollDown) ||
        data.hasAction(SemanticsAction.scrollLeft) ||
        data.hasAction(SemanticsAction.scrollRight);
    final hidden =
        data.flagsCollection.isHidden || n.isInvisible || n.isMergedIntoParent;
    // a barrier dims what is left beside a sheet: tapping it anywhere is fine
    final taps =
        !data.hasAction(SemanticsAction.dismiss) &&
        (data.hasAction(SemanticsAction.tap) ||
            data.hasAction(SemanticsAction.longPress));
    if (taps && !hidden && !scrolled) {
      final r = MatrixUtils.transformRect(here, n.rect);
      final at = Rect.fromLTRB(
        r.left / ratio,
        r.top / ratio,
        r.right / ratio,
        r.bottom / ratio,
      );
      if (!at.isEmpty && !clear.contains(at.center)) {
        final what = data.label.isNotEmpty
            ? data.label
            : (data.tooltip.isNotEmpty ? data.tooltip : 'a tap target');
        out.add('"$what" at $at has its middle under a bar');
      }
    }
    n.visitChildren((c) {
      visit(c, here, scrolls);
      return true;
    });
  }

  for (final view in t.binding.renderViews) {
    final root = view.owner?.semanticsOwner?.rootSemanticsNode;
    if (root != null) visit(root, Matrix4.identity(), false);
  }
  return out;
}

// the check itself, with each offender named. tap targets too when the
// test turned semantics on
void expectClearOfBars(WidgetTester t, {String? reason}) {
  final hits = [...underBars(t), ...tapsUnderBars(t)];
  expect(hits, isEmpty, reason: reason == null ? null : '$reason: $hits');
}

// how far above the bars or the keyboard a widget's lowest edge sits
double gapAboveBottom(WidgetTester t, Finder f) {
  final bars = Bars.of(t);
  return bars.screen.height - bars.bottom - t.getRect(f).bottom;
}

// every vertical list and scroll view moved to its end, where its last row
// must clear the bars
Future<void> scrollAllToEnd(WidgetTester t) async {
  for (final s in t.stateList<ScrollableState>(find.byType(Scrollable))) {
    final p = s.position;
    if (p.axis != Axis.vertical || !p.hasContentDimensions) continue;
    if (p.maxScrollExtent <= p.pixels) continue;
    p.jumpTo(p.maxScrollExtent);
  }
  await t.pump();
  await t.pump(const Duration(milliseconds: 400));
}
