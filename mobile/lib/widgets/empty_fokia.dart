// SPDX-License-Identifier: GPL-3.0-or-later
// fokia alone on an empty screen, still, no disc and no glow. it stands a
// little larger than the spot it takes, so the words under it never move,
// even while the pack loads
import 'package:flutter/widgets.dart';

import '../stickers/sticker_bubble.dart' show StickerLibraryBuilder;
import '../stickers/sticker_pack.dart';
import '../stickers/sticker_view.dart';

class EmptyFokia extends StatelessWidget {
  final int id;
  // the spot the old mark took
  final double box;
  const EmptyFokia(this.id, {super.key, required this.box});

  @override
  Widget build(BuildContext context) {
    // 116 in a 98 spot, lifted 5, as drawn
    final k = box / 98;
    final size = 116 * k;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: box,
        child: OverflowBox(
          maxWidth: size,
          maxHeight: size,
          child: Transform.translate(
            offset: Offset(0, -5 * k),
            child: StickerLibraryBuilder(
              builder: (lib, _) {
                final s = lib?.sticker(StickerRef('fokia', id));
                if (s == null) return SizedBox.square(dimension: size);
                return StickerView(sticker: s, size: size, play: false);
              },
            ),
          ),
        ),
      ),
    );
  }
}
