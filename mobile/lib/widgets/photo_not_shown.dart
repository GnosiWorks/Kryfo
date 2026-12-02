// SPDX-License-Identifier: GPL-3.0-or-later
// what the viewer shows for a photo that does not decode: a quiet line in
// its place, the words the chat's own tile uses
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import 'motion.dart' show kText, kText2;

class PhotoNotShown extends StatelessWidget {
  const PhotoNotShown({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      container: true,
      label: l10n.chatPhotoUnavailable,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.image_not_supported_outlined, size: 28, color: kText2),
            const SizedBox(height: 10),
            Text(
              l10n.chatPhotoUnavailable,
              textAlign: TextAlign.center,
              style: HaloType.sans(size: 14, color: kText),
            ),
          ],
        ),
      ),
    ),
  );
}
