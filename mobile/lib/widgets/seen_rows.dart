// SPDX-License-Identifier: GPL-3.0-or-later
// which of a list's rows are on screen: the jump button's count of new
// messages goes down one by one as each comes into view
import 'package:flutter/rendering.dart';

import 'row_anchor.dart';

/// true when row [id] is built and wholly inside its viewport
bool rowShown(RowAnchors anchors, String id) {
  final ctx = anchors.of(id);
  final ro = ctx == null || !ctx.mounted ? null : ctx.findRenderObject();
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return false;
  final RenderObject? vp = RenderAbstractViewport.maybeOf(ro);
  if (vp is! RenderBox || !vp.hasSize) return false;
  final r = MatrixUtils.transformRect(
    ro.getTransformTo(vp),
    Offset.zero & ro.size,
  );
  return r.top >= -0.5 && r.bottom <= vp.size.height + 0.5;
}

/// the ids in [waiting] that are on screen now, taken out of it
int takeShown(Set<String> waiting, RowAnchors anchors) {
  final shown = [
    for (final id in waiting)
      if (rowShown(anchors, id)) id,
  ];
  waiting.removeAll(shown);
  return shown.length;
}
