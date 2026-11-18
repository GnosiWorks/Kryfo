// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer whose start check has not confirmed it yet says so in
// a small pill: in the title bar, or over the chat list where the system
// draws the bar. it goes once the check passes
import 'package:flutter/material.dart';

import '../desktop/title_bar.dart' show deskWindow;
import '../devices/link_check.dart';
import '../l10n/l10n.dart';
import '../theme.dart';
import 'motion.dart' show BreathDot, motionStill;

/// what the pill says for [stage]
String linkCheckPillText(LinkCheckStage stage) => switch (stage) {
  LinkCheckStage.checking => l10n.linkCheckPillChecking,
  LinkCheckStage.retrying => l10n.linkCheckPillRetrying,
};

class LinkCheckPill extends StatelessWidget {
  const LinkCheckPill({super.key, this.small = false, this.gap = 0});

  /// windows' bar is lower than gnome's
  final bool small;

  /// room before it while it shows
  final double gap;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<LinkCheckStage?>(
    valueListenable: linkCheck,
    builder: (context, stage, _) => AnimatedSwitcher(
      duration: motionStill(context)
          ? Duration.zero
          : const Duration(milliseconds: 200),
      child: stage == null
          ? const SizedBox.shrink(key: ValueKey('none'))
          : Padding(
              key: ValueKey(stage),
              padding: EdgeInsetsDirectional.only(start: gap),
              child: _Pill(stage: stage, small: small),
            ),
    ),
  );
}

class _Pill extends StatelessWidget {
  const _Pill({required this.stage, required this.small});
  final LinkCheckStage stage;
  final bool small;

  @override
  Widget build(BuildContext context) => Container(
    height: small ? 20 : 24,
    padding: EdgeInsets.symmetric(horizontal: small ? 8 : 10),
    decoration: BoxDecoration(
      color: HaloColors.surface2,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: HaloColors.line, width: 0.5),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        stage == LinkCheckStage.checking
            ? BreathDot(color: HaloColors.amber, size: 6)
            : Icon(
                Icons.refresh_rounded,
                size: small ? 12 : 13,
                color: HaloColors.amber,
              ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            linkCheckPillText(stage),
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            textScaler: TextScaler.noScaling,
            style: HaloType.sans(
              size: small ? 11.5 : 12,
              weight: FontWeight.w500,
              color: HaloColors.text,
            ).copyWith(decoration: TextDecoration.none),
          ),
        ),
      ],
    ),
  );
}

/// the pill over the chat list, only where no bar of kryfo's carries it
class LinkCheckListPill extends StatelessWidget {
  const LinkCheckListPill({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: deskWindow,
    builder: (context, _) => deskWindow.custom
        ? const SizedBox.shrink()
        : ValueListenableBuilder<LinkCheckStage?>(
            valueListenable: linkCheck,
            builder: (context, stage, _) => stage == null
                ? const SizedBox.shrink()
                : const Padding(
                    padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: LinkCheckPill(),
                    ),
                  ),
          ),
  );
}
