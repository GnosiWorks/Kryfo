// SPDX-License-Identifier: GPL-3.0-or-later
// the size photos go at, in the sending sheet: three pills, each with about
// how big this send is at it. and the same three as a sheet for the setting
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../photo_quality.dart';
import '../theme.dart';
import 'media_bubbles.dart' show humanFileSize;
import 'motion.dart' show kHouseCurve, motionStill;
import 'halo_sheet.dart' show showHaloSheet;
import 'sheet_handle.dart';

String photoQualityName(PhotoQuality q) => switch (q) {
  PhotoQuality.original => l10n.photoQualityOriginal,
  PhotoQuality.standard => l10n.photoQualityStandard,
  PhotoQuality.light => l10n.photoQualityLight,
};

String photoQualityLine(PhotoQuality q) => switch (q) {
  PhotoQuality.original => l10n.photoQualityOriginalLine,
  PhotoQuality.standard => l10n.photoQualityStandardLine,
  PhotoQuality.light => l10n.photoQualityLightLine,
};

/// the sending sheet's pills. [sizes] is null or short while they are
/// worked out
class PhotoQualityPick extends StatelessWidget {
  const PhotoQualityPick({
    super.key,
    required this.on,
    required this.onPick,
    this.sizes,
    this.title,
  });

  // the row's title when it is for more than photos
  final String? title;

  final PhotoQuality on;
  final ValueChanged<PhotoQuality> onPick;
  final Map<PhotoQuality, int>? sizes;

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title ?? l10n.photoQualityTitle,
          style: HaloType.sans(
            size: 14.5,
            weight: FontWeight.w600,
            color: HaloColors.text,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: HaloColors.surface3,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final q in PhotoQuality.values)
                Expanded(child: _pill(q, still)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pill(PhotoQuality q, bool still) {
    final picked = q == on;
    final n = sizes?[q];
    final size = n == null ? '…' : l10n.photoQualityAbout(humanFileSize(n));
    final ink = picked ? HaloColors.onAmber : HaloColors.text;
    return Semantics(
      key: ValueKey('quality-${q.name}'),
      button: true,
      selected: picked,
      label: n == null
          ? photoQualityName(q)
          : l10n.photoQualitySizeA11y(photoQualityName(q), humanFileSize(n)),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (picked) return;
          HapticFeedback.selectionClick();
          onPick(q);
        },
        child: AnimatedContainer(
          duration: still ? Duration.zero : const Duration(milliseconds: 200),
          curve: kHouseCurve,
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 6),
          decoration: BoxDecoration(
            color: picked ? HaloColors.amber : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                photoQualityName(q),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: HaloType.sans(
                  size: 13.5,
                  weight: FontWeight.w600,
                  color: ink,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                size,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: HaloType.sans(size: 11.5, color: ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// the setting's sheet: each quality with what it is for. the one picked,
/// or null when it was closed
Future<PhotoQuality?> showPhotoQualitySheet(
  BuildContext context,
  PhotoQuality on,
) => showHaloSheet<PhotoQuality>(
  context,
  builder: (ctx) =>
      PhotoQualitySheet(on: on, onPick: (q) => Navigator.pop(ctx, q)),
);

class PhotoQualitySheet extends StatelessWidget {
  const PhotoQualitySheet({super.key, required this.on, required this.onPick});
  final PhotoQuality on;
  final ValueChanged<PhotoQuality> onPick;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 12),
            Text(
              l10n.photoQualityTitle,
              style: HaloType.serif(size: 20, color: HaloColors.text),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.photoQualitySheetLine,
              style: HaloType.sans(size: 13, color: HaloColors.text),
            ),
            const SizedBox(height: 8),
            for (final q in PhotoQuality.values)
              Semantics(
                key: ValueKey('quality-row-${q.name}'),
                selected: q == on,
                button: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => onPick(q),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 11,
                      horizontal: 4,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          q == on
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          size: 20,
                          color: q == on ? HaloColors.amber : HaloColors.text,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                photoQualityName(q),
                                style: HaloType.sans(
                                  size: 14,
                                  weight: FontWeight.w600,
                                  color: HaloColors.text,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                photoQualityLine(q),
                                style: HaloType.sans(
                                  size: 12.5,
                                  color: HaloColors.text,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
