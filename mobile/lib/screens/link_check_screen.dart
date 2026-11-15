// SPDX-License-Identifier: GPL-3.0-or-later
// what a linked computer shows as it starts, before any chat: it reads
// its phone's latest list of devices first. over everything, the lock
// included, until the list named it or the chats show read only. after a
// while it says so and offers the chats read only, or the unlink
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../devices/link_check.dart' show kLinkGateSlow, linkCheckOpenAnyway;
import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/halo_buttons.dart';
import '../widgets/motion.dart' show BreathDot;
import '../widgets/stagger_in.dart';
import '../dlog.dart';
import '../lock_state.dart';
import '../main.dart' show ownDevicesSource;

// the same local unlink as settings' "Unlink this computer"
Future<void> _leaveHere() async => (await ownDevicesSource()).leaveHere();

// this screen stands where the lock would: the unlink, which erases, is
// offered only when no pin guards the app (settings' sits behind it)
bool _noPin() =>
    lockState.loaded && !lockState.enabled && !lockState.unreadable;

class LinkCheckScreen extends StatefulWidget {
  const LinkCheckScreen({
    super.key,
    this.slowAfter = kLinkGateSlow,
    this.unlink,
    this.unlinkOffered,
  });

  /// when the slow line and its two ways out show
  final Duration slowAfter;

  /// the unlink, settings' own (the devices page's leave); a test's stand-in
  final Future<void> Function()? unlink;

  /// whether the unlink shows; no app pin set. a test's stand-in
  final bool Function()? unlinkOffered;

  @override
  State<LinkCheckScreen> createState() => _LinkCheckScreenState();
}

class _LinkCheckScreenState extends State<LinkCheckScreen> {
  Timer? _slow;
  bool _slowShown = false;
  bool _asking = false;
  bool _unlinking = false;

  @override
  void initState() {
    super.initState();
    _slow = Timer(widget.slowAfter, () {
      if (mounted) setState(() => _slowShown = true);
    });
  }

  @override
  void dispose() {
    _slow?.cancel();
    super.dispose();
  }

  Future<void> _unlink() async {
    if (_unlinking) return;
    setState(() => _unlinking = true);
    HapticFeedback.mediumImpact();
    try {
      await (widget.unlink ?? _leaveHere)();
    } catch (e) {
      // the slow part again: the check goes on, open anyway still there
      dlog('link check: unlink failed (${e.runtimeType})');
      if (mounted) setState(() => _asking = false);
    } finally {
      if (mounted) setState(() => _unlinking = false);
    }
  }

  Widget _line(String text) => Text(
    text,
    textAlign: TextAlign.center,
    style: HaloType.sans(size: 14.5, color: HaloColors.text, height: 1.5),
  );

  // the slow line and its two ways out, or the unlink's own question
  Widget _slowPart() {
    if (_asking && (widget.unlinkOffered ?? _noPin)()) {
      return Column(
        key: const ValueKey('ask'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.settingsUnlinkComputerTitle,
            textAlign: TextAlign.center,
            style: HaloType.serif(size: 19, color: HaloColors.text),
          ),
          const SizedBox(height: 8),
          _line(l10n.settingsUnlinkComputerLine),
          const SizedBox(height: 18),
          HaloPrimaryButton(
            label: l10n.devicesLeaveYes,
            busy: _unlinking,
            onTap: _unlink,
          ),
          const SizedBox(height: 6),
          HaloGhostButton(
            label: l10n.commonCancel,
            onTap: _unlinking ? null : () => setState(() => _asking = false),
          ),
        ],
      );
    }
    return Column(
      key: const ValueKey('slow'),
      mainAxisSize: MainAxisSize.min,
      children: [
        _line(l10n.torBootSplashTakingLonger),
        const SizedBox(height: 4),
        _line(l10n.linkCheckWaitLine),
        const SizedBox(height: 18),
        HaloPrimaryButton(
          label: l10n.linkCheckOpenAnyway,
          onTap: linkCheckOpenAnyway,
        ),
        if ((widget.unlinkOffered ?? _noPin)()) ...[
          const SizedBox(height: 6),
          HaloGhostButton(
            label: l10n.settingsUnlinkComputer,
            onTap: () => setState(() => _asking = true),
          ),
        ],
      ],
    );
  }

  // the pin can be set or read while the screen shows
  Widget _slowWatched() =>
      ListenableBuilder(listenable: lockState, builder: (_, _) => _slowPart());

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(28, 32, 28, 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StaggerIn(
                      index: 0,
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: HaloColors.amber.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.link_rounded,
                          color: HaloColors.amber,
                          size: 26,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    StaggerIn(
                      index: 1,
                      child: Text(
                        l10n.linkCheckTitle,
                        textAlign: TextAlign.center,
                        style: HaloType.serif(size: 24, color: HaloColors.text),
                      ),
                    ),
                    const SizedBox(height: 12),
                    StaggerIn(index: 2, child: _line(l10n.linkCheckLine)),
                    const SizedBox(height: 26),
                    StaggerIn(
                      index: 3,
                      child: ExcludeSemantics(
                        child: BreathDot(color: HaloColors.amber, size: 8),
                      ),
                    ),
                    if (_slowShown)
                      Padding(
                        padding: const EdgeInsets.only(top: 26),
                        child: still
                            ? _slowWatched()
                            : StaggerIn(
                                index: 0,
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  child: _slowWatched(),
                                ),
                              ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
