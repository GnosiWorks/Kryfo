// SPDX-License-Identifier: GPL-3.0-or-later
// the computer's part of getting messages, where the phone has its delivery
// modes and battery tips: what closing the window does, start with the
// computer
import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../desktop/desktop_mode.dart';
import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/halo_rows.dart' show HaloGroup, HaloRow;
import '../widgets/halo_sheet.dart' show showHaloSheet;
import '../widgets/sheet_handle.dart';
import '../widgets/swap.dart' show RiseSwap;
import '../widgets/unfold.dart';

class DeskRunSection extends StatefulWidget {
  const DeskRunSection({
    super.key,
    required this.run,
    this.edge = 16,
    this.lineInset = 12,
    this.hintColor,
  });
  final DesktopRunView run;

  /// the room on each side
  final double edge;

  /// how far the lines under the card sit in from its edge: the
  /// onboarding's sit flush with its words above
  final double lineInset;

  /// the rows' hints: the onboarding draws every word in the text colour
  final Color? hintColor;

  @override
  State<DeskRunSection> createState() => _DeskRunSectionState();
}

class _DeskRunSectionState extends State<DeskRunSection> {
  // a switch moves as it is clicked, and goes back if the computer says no
  bool? _trayTo;
  bool? _startTo;

  @override
  void initState() {
    super.initState();
    widget.run.addListener(_changed);
    unawaited(widget.run.refresh());
  }

  @override
  void dispose() {
    widget.run.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  // what closing the window does: keep running in the tray, or quit
  Future<void> _close() async {
    if (_trayTo != null) return;
    final now = widget.run.trayOn;
    final to = await showHaloSheet<bool>(
      context,
      builder: (ctx) =>
          _CloseSheet(keep: now, onPick: (v) => Navigator.pop(ctx, v)),
    );
    if (to == null || to == now || !mounted) return;
    HapticFeedback.selectionClick();
    setState(() => _trayTo = to);
    try {
      await widget.run.setTray(to);
    } finally {
      if (mounted) setState(() => _trayTo = null);
    }
  }

  Future<void> _start() async {
    final now = widget.run.start;
    if (_startTo != null || now == null) return;
    final to = now == StartAnswer.off;
    HapticFeedback.selectionClick();
    setState(() => _startTo = to);
    try {
      await widget.run.setStart(to);
    } finally {
      if (mounted) setState(() => _startTo = null);
    }
  }

  Widget _line(String? text, {Color? color}) => Unfold(
    open: text != null,
    child: Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        widget.lineInset,
        8,
        widget.lineInset,
        0,
      ),
      child: RiseSwap(
        child: Text(
          text ?? '',
          key: ValueKey(text),
          style: HaloType.sans(
            size: 12.5,
            height: 1.45,
            color: color ?? HaloColors.text,
          ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final run = widget.run;
    final trayOn = _trayTo ?? run.trayOn;
    final start = run.start;
    final startOn = _startTo ?? start == StartAnswer.on;
    final String? trayLine = !trayOn
        ? l10n.desktopTrayOffLine
        : _trayTo == null && run.trayShown == false
        ? l10n.desktopTrayNoneLine
        : null;
    final String? startLine = _startTo != null
        ? null
        : run.startRefused
        ? l10n.desktopStartRefused
        : start == StartAnswer.heldOff
        ? l10n.desktopStartHeldOff
        : null;
    return Padding(
      padding: EdgeInsets.fromLTRB(widget.edge, 4, widget.edge, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HaloGroup(
            children: [
              HaloRow(
                key: const ValueKey('trayRow'),
                icon: Icons.move_to_inbox_outlined,
                label: l10n.desktopCloseRow,
                value: trayOn ? l10n.desktopCloseKeep : l10n.desktopCloseQuit,
                hint: trayOn ? l10n.desktopTrayHint : null,
                hintColor: widget.hintColor,
                onTap: _close,
              ),
              if (run.canStart)
                HaloRow(
                  key: const ValueKey('startRow'),
                  icon: Icons.power_settings_new_rounded,
                  label: Platform.isWindows
                      ? l10n.desktopStartRowWindows
                      : l10n.desktopStartRow,
                  hint: l10n.desktopStartHint,
                  hintColor: widget.hintColor,
                  toggled: startOn,
                  pending: start == null,
                  onTap: _start,
                ),
            ],
          ),
          _line(trayLine),
          _line(startLine, color: HaloColors.amberText),
        ],
      ),
    );
  }
}

// the two ways closing the window can go, each with what it means
class _CloseSheet extends StatelessWidget {
  const _CloseSheet({required this.keep, required this.onPick});
  final bool keep;
  final ValueChanged<bool> onPick;

  @override
  Widget build(BuildContext context) {
    Widget choice(bool v, String name, String line) => Semantics(
      key: ValueKey(v ? 'close-keep' : 'close-quit'),
      selected: v == keep,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => onPick(v),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 4),
          child: Row(
            children: [
              Icon(
                v == keep
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 20,
                color: v == keep ? HaloColors.amber : HaloColors.text3,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: HaloType.sans(
                        size: 14,
                        weight: FontWeight.w600,
                        color: HaloColors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      line,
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
    );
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
              l10n.desktopCloseRow,
              style: HaloType.serif(size: 20, color: HaloColors.text),
            ),
            const SizedBox(height: 8),
            choice(true, l10n.desktopCloseKeep, l10n.desktopCloseKeepLine),
            choice(false, l10n.desktopCloseQuit, l10n.desktopCloseQuitLine),
          ],
        ),
      ),
    );
  }
}
