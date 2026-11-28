// SPDX-License-Identifier: GPL-3.0-or-later
// light cover traffic's info: what it does and when it runs, each condition
// marked as it stands now, and anything else holding it as one more line
import 'package:flutter/material.dart';

import '../cover_traffic.dart' show CoverWhy;
import '../l10n/l10n.dart';
import '../lock_guard.dart' show lockGuard;
import '../main.dart' show appState, AppStateDelivery, AppStateRoute;
import '../screens/settings_screen.dart' show coverWhyText;
import '../theme.dart';
import 'confirm_sheet.dart' show ShutOnLock;
import 'halo_buttons.dart';
import 'halo_sheet.dart';
import 'sheet_handle.dart';

Future<void> showCoverInfoSheet(BuildContext context, {bool offline = false}) =>
    showHaloSheet<void>(
      context,
      builder: (ctx) => ShutOnLock(
        guard: lockGuard,
        child: ListenableBuilder(
          listenable: appState,
          builder: (ctx, _) => CoverInfo(
            private: appState.sendMode == 'private',
            saverOff: !appState.coverSaver,
            beyond: appState.coverWhyBeyond(offline: offline),
          ),
        ),
      ),
    );

class CoverInfo extends StatelessWidget {
  final bool private;
  final bool saverOff;
  // what else holds it, on when nothing
  final CoverWhy beyond;
  const CoverInfo({
    super.key,
    required this.private,
    required this.saverOff,
    required this.beyond,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 6),
            Text(
              l10n.settingsCoverTraffic,
              style: HaloType.serif(size: 22, color: HaloColors.text),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.coverInfoBody,
              style: HaloType.sans(
                size: 14,
                color: HaloColors.text,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.coverInfoRunsWhen,
              style: HaloType.sans(
                size: 14,
                color: HaloColors.text,
                weight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            CoverCondition(l10n.coverInfoPrivate, met: private),
            CoverCondition(l10n.coverInfoSaverOff, met: saverOff),
            CoverCondition(l10n.coverInfoOpen, met: true),
            if (beyond != CoverWhy.on)
              CoverCondition(
                coverWhyText(beyond),
                met: false,
                key: const ValueKey('coverInfoBeyond'),
              ),
            const SizedBox(height: 18),
            HaloPrimaryButton(
              label: l10n.coverInfoGotIt,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

/// one line of the list: a tick when it holds, an amber mark when not
class CoverCondition extends StatelessWidget {
  final String text;
  final bool met;
  const CoverCondition(this.text, {required this.met, super.key});

  @override
  Widget build(BuildContext context) {
    final color = met ? HaloColors.text : HaloColors.amberText;
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Icon(
                met ? Icons.check_rounded : Icons.close_rounded,
                size: 18,
                color: met ? HaloColors.greenText : HaloColors.amberText,
                semanticLabel: met ? l10n.coverInfoMet : l10n.coverInfoNotMet,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: HaloType.sans(
                  size: 14,
                  color: color,
                  weight: met ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
