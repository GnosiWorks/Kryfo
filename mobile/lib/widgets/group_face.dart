// SPDX-License-Identifier: GPL-3.0-or-later
// a group's tile, or the group's photo in the tile's own place, size and
// corners (group_photo.dart). the photo fades over the tile as a person's
// does over their face; one that will not decode shows the tile
import 'package:flutter/foundation.dart' show Uint8List;
import 'package:flutter/material.dart';

import '../group_photo.dart' show groupPhotoKey;
import '../profile_photo.dart' show PhotoBook, photoBook, photoImage;
import 'pictures_gate.dart' show HeldPicture;

class GroupFace extends StatelessWidget {
  const GroupFace({
    super.key,
    required this.groupId,
    required this.size,
    required this.radius,
    required this.child,
    this.on = true,
    this.book,
  });

  final String groupId;
  final double size;
  final double radius;
  // the tile as it was drawn before photos
  final Widget child;
  // false: always the tile, as an ended group's
  final bool on;
  // stands in for the app's book in tests
  final PhotoBook? book;

  @override
  Widget build(BuildContext context) {
    if (!on) return child;
    final b = book ?? photoBook;
    return ListenableBuilder(
      listenable: b,
      builder: (context, _) {
        final bytes = b.of(groupPhotoKey(groupId));
        final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
        return AnimatedSwitcher(
          duration: still ? Duration.zero : const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (cur, prev) =>
              Stack(alignment: Alignment.center, children: [...prev, ?cur]),
          child: bytes == null
              ? KeyedSubtree(key: const ValueKey('tile'), child: child)
              : ExcludeSemantics(
                  key: ValueKey(identityHashCode(bytes)),
                  child: _Photo(
                    bytes: bytes,
                    size: size,
                    radius: radius,
                    tile: child,
                  ),
                ),
        );
      },
    );
  }
}

// the photo in the tile's corners, decoded at the size it is drawn. under
// the lock its blur, or the tile before one is made
class _Photo extends StatelessWidget {
  const _Photo({
    required this.bytes,
    required this.size,
    required this.radius,
    required this.tile,
  });
  final Uint8List bytes;
  final double size;
  final double radius;
  final Widget tile;

  @override
  Widget build(BuildContext context) {
    final px = (size * MediaQuery.devicePixelRatioOf(context)).ceil();
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: size,
        height: size,
        child: HeldPicture(
          bytes: bytes,
          shutGround: tile,
          image: (fade) => Image(
            image: photoImage(bytes, px),
            width: size,
            height: size,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            filterQuality: FilterQuality.medium,
            frameBuilder: fade,
            errorBuilder: (_, _, _) => tile,
          ),
        ),
      ),
    );
  }
}
