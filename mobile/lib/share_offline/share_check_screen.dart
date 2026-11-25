// SPDX-License-Identifier: GPL-3.0-or-later
// the sharer's side of the check: these are your 4 words, ask for theirs
import 'package:flutter/material.dart';

import '../app_version.dart' show kAppVersion;
import '../l10n/l10n.dart';
import '../theme.dart';
import 'share_widgets.dart';

class ShareCheckScreen extends StatelessWidget {
  final List<String> words;
  const ShareCheckScreen({super.key, required this.words});

  @override
  Widget build(BuildContext context) {
    Widget line(IconData icon, Color c, String text) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: c),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: shareSm())),
      ],
    );
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            ShareBar(
              title: l10n.shareCheckTitle,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  kShareSide,
                  4,
                  kShareSide,
                  26,
                ),
                children: [
                  ShareHead(l10n.shareSameWords),
                  const SizedBox(height: 8),
                  Text(l10n.shareWordsAskLine, style: shareP()),
                  const SizedBox(height: 14),
                  WordTiles(words, row: false),
                  const SizedBox(height: 10),
                  // the same words are on every version: the version is
                  // what tells an old copy with a known hole from this one
                  Text(
                    l10n.shareCheckVersionLine(kAppVersion),
                    style: shareSm(),
                  ),
                  const SizedBox(height: 14),
                  ShareCard(
                    child: Column(
                      children: [
                        line(
                          Icons.check_rounded,
                          HaloColors.greenText,
                          l10n.shareSameOk,
                        ),
                        const SizedBox(height: 8),
                        line(
                          Icons.close_rounded,
                          HaloColors.roseText,
                          l10n.shareSameBad,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                kShareSide,
                12,
                kShareSide,
                18,
              ),
              child: ShareButton(
                label: l10n.shareBackToSharing,
                kind: ShareButtonKind.ghost,
                onTap: () => Navigator.of(context).maybePop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
