// SPDX-License-Identifier: GPL-3.0-or-later
// what Kryfo can't stop: the site's threat section, built in, so reading it
// asks nothing of the network. the last line hands the site's own version
// to the browser
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_locale.dart' show currentLanguage;
import '../l10n/l10n.dart';
import '../open_outside.dart';
import '../share_offline/share_widgets.dart';
import '../theme.dart';
import '../update_check.dart' show threatPageFor;
import '../wide/read_width.dart' show DeskPage;
import '../widgets/press_scale.dart';
import '../widgets/stagger_in.dart';

/// the site's anchor for this section
const kCantStopAnchor = 'cant-stop';

class CantStopScreen extends StatelessWidget {
  /// the block ai part, only where its switch is
  final bool blockAi;
  const CantStopScreen({super.key, this.blockAi = true});

  Future<void> _openSite(BuildContext context) async {
    final url = '${threatPageFor(currentLanguage)}#$kCantStopAnchor';
    if (await openOutside(Uri.parse(url))) return;
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) showHaloToast(context, l10n.settingsLinkCopied);
  }

  @override
  Widget build(BuildContext context) {
    final parts = <(IconData, String, List<String>)>[
      (
        Icons.screenshot_outlined,
        l10n.cantStopShotsHead,
        [
          l10n.cantStopShotsA11y,
          l10n.cantStopShotsMod,
          l10n.cantStopShotsCamera,
          l10n.cantStopShotsDesk,
        ],
      ),
      if (blockAi)
        (
          Icons.block_outlined,
          l10n.cantStopAiHead,
          [
            l10n.cantStopAiA11y,
            l10n.cantStopAiGemini,
            l10n.cantStopAiKeyboard,
            l10n.cantStopAiDesk,
          ],
        ),
      (
        Icons.visibility_off_outlined,
        l10n.cantStopIconHead,
        [l10n.cantStopIconApps, l10n.cantStopIconAndroid],
      ),
      (
        Icons.devices_outlined,
        l10n.cantStopDeviceHead,
        [l10n.cantStopDeviceKept],
      ),
      (
        Icons.cleaning_services_outlined,
        l10n.cantStopCleanHead,
        [l10n.cantStopCleanMarks, l10n.cantStopCleanShown],
      ),
      (Icons.key_outlined, l10n.cantStopPassHead, [l10n.cantStopPassGuess]),
    ];
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: DeskPage(
          child: Column(
            children: [
              ShareBar(
                title: l10n.settingsCantStop,
                onBack: () => Navigator.of(context).maybePop(),
              ),
              Expanded(
                child: ListView(
                  key: const ValueKey('cantStopList'),
                  padding: const EdgeInsets.fromLTRB(
                    kShareSide,
                    4,
                    kShareSide,
                    26,
                  ),
                  children: staggerAllIn(context, [
                    Text(l10n.cantStopLede, style: shareP()),
                    for (final (icon, head, lines) in parts)
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: _Part(icon: icon, head: head, lines: lines),
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: _SiteLine(onTap: () => _openSite(context)),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// one feature: its name and where it ends
class _Part extends StatelessWidget {
  final IconData icon;
  final String head;
  final List<String> lines;
  const _Part({required this.icon, required this.head, required this.lines});

  @override
  Widget build(BuildContext context) {
    return ShareCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(icon, size: 20, color: HaloColors.amberText),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    head,
                    style: HaloType.serif(
                      size: 16.5,
                      color: HaloColors.text,
                      height: 1.25,
                    ),
                  ),
                ),
              ),
            ],
          ),
          for (final line in lines)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 10, start: 30),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // the dot sits on the first line's middle
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: HaloColors.amberText,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(line, style: shareSm())),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// the site's version, handed to the browser
class _SiteLine extends StatelessWidget {
  final VoidCallback onTap;
  const _SiteLine({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      link: true,
      child: PressScale(
        key: const ValueKey('cantStopSiteLine'),
        scale: 0.98,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Row(
              children: [
                Icon(Icons.public, size: 18, color: HaloColors.amberText),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.cantStopOnSite,
                    style: HaloType.sans(
                      size: 14,
                      weight: FontWeight.w500,
                      color: HaloColors.amberText,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.open_in_new, size: 16, color: HaloColors.amberText),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
