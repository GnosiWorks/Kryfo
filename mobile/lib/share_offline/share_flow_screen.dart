// SPDX-License-Identifier: GPL-3.0-or-later
// phone to phone: the small wi-fi (or their own hotspot), the download qr
// with its live counter, and the end, passed on or stopped
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../l10n/l10n.dart';
import '../l10n/marked.dart' show aroundSlot;
import '../lock_guard.dart' show lockGuard;
import '../lock_state.dart' show lockState;
import '../screens/my_kryfo_screen.dart';
import '../theme.dart';
import '../widgets/motion.dart' show haloRoute, motionStill;
import 'share_check_screen.dart';
import 'share_api.dart' show sharePlatform, shareServer;
import 'share_pick_screen.dart' show megabytesOf;
import 'share_session.dart';
import 'share_widgets.dart';

class ShareFlowScreen extends StatefulWidget {
  final SharePack pack;
  // a test hands in its own session
  final ShareSession? session;
  const ShareFlowScreen({super.key, required this.pack, this.session});
  @override
  State<ShareFlowScreen> createState() => _ShareFlowScreenState();
}

class _ShareFlowScreenState extends State<ShareFlowScreen>
    with WidgetsBindingObserver {
  late final ShareSession _s =
      widget.session ??
      ShareSession(
        platform: sharePlatform,
        server: shareServer,
        pack: widget.pack,
      );
  VoidCallback? _unguard;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _s.addListener(_changed);
    if (widget.session == null) {
      // the lock coming up stops sharing; a running download gets its grace
      _unguard = lockGuard.closeOnLock(() => _s.leave(StopWhy.lock));
      lockState.addListener(_decoy);
      unawaited(_s.begin());
    }
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  // into the decoy: everything stops at once
  void _decoy() {
    if (lockState.inDecoy) unawaited(_s.stopNow());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // the screen off, or another app in front: sharing ends as when left.
    // at the join step the wi-fi and its qr go too; their own hotspot's
    // step sends the person to settings, so it stays
    if (state == AppLifecycleState.paused &&
        (_s.step == ShareStep.page || _s.step == ShareStep.join)) {
      unawaited(_s.leave(StopWhy.left));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (widget.session == null) lockState.removeListener(_decoy);
    _unguard?.call();
    _s.removeListener(_changed);
    if (widget.session == null) _s.dispose();
    super.dispose();
  }

  bool get _ended => _s.step == ShareStep.done || _s.step == ShareStep.stopped;

  Future<void> _back() async {
    switch (_s.step) {
      case ShareStep.page:
        await _s.leave(StopWhy.left);
      case ShareStep.done || ShareStep.stopped:
        if (mounted) Navigator.of(context).pop('close');
      default:
        await _s.cancel();
        if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (did, _) {
        if (!did) unawaited(_back());
      },
      child: Scaffold(
        backgroundColor: HaloColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              ShareBar(
                title: _ended ? '' : l10n.sharePhoneToPhone,
                onBack: _ended ? null : _back,
                onClose: _ended ? _back : null,
              ),
              Expanded(
                child: shareSwitch(
                  context,
                  KeyedSubtree(key: ValueKey(_s.step), child: _step(context)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _step(BuildContext context) => switch (_s.step) {
    ShareStep.starting => _Starting(),
    ShareStep.join => _Join(s: _s),
    ShareStep.ownHotspot => _OwnHotspot(s: _s),
    ShareStep.page => _Page(s: _s, pack: widget.pack),
    ShareStep.done => _Done(s: _s),
    ShareStep.stopped => _Stopped(s: _s),
    ShareStep.failed => _Failed(s: _s, pack: widget.pack),
  };
}

/// a step's page: what scrolls, and the buttons kept at the foot
class _Body extends StatelessWidget {
  final List<Widget> content;
  final List<Widget> foot;
  final bool centre;
  final double top;
  const _Body({
    required this.content,
    this.foot = const [],
    this.centre = false,
    this.top = 4,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.fromLTRB(kShareSide, top, kShareSide, 26),
            children: [
              if (centre)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: content,
                )
              else
                ...content,
            ],
          ),
        ),
        if (foot.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(kShareSide, 12, kShareSide, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < foot.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  foot[i],
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _Starting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Body(
      content: [
        const StepBar(1),
        ShareLabel(l10n.shareStepOneTheirs),
        const SizedBox(height: 30),
        const Center(child: WifiArcs()),
        const SizedBox(height: 10),
        ShareHead(l10n.shareMakingWifi, align: TextAlign.center),
        const SizedBox(height: 8),
        Semantics(
          liveRegion: true,
          child: Text(
            l10n.shareMakingWifiLine,
            textAlign: TextAlign.center,
            style: shareP(),
          ),
        ),
      ],
    );
  }
}

/// a qr on its paper, coming in with a small grow
class ShareQr extends StatelessWidget {
  final String data;
  final double side;
  final String label;
  const ShareQr({
    super.key,
    required this.data,
    required this.side,
    required this.label,
  });
  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    final qr = Semantics(
      image: true,
      label: label,
      child: Container(
        width: side,
        height: side,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: HaloColors.qrPaper,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: HaloColors.line, width: 0.5),
        ),
        child: QrImageView(
          data: data,
          version: QrVersions.auto,
          padding: EdgeInsets.zero,
          backgroundColor: HaloColors.qrPaper,
          eyeStyle: QrEyeStyle(
            eyeShape: QrEyeShape.square,
            color: HaloColors.qrAmber,
          ),
          dataModuleStyle: QrDataModuleStyle(
            dataModuleShape: QrDataModuleShape.square,
            color: HaloColors.qrInk,
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0, end: 1),
          duration: still ? Duration.zero : const Duration(milliseconds: 450),
          curve: kShareEase,
          builder: (_, v, child) => Opacity(
            opacity: v,
            child: Transform.scale(scale: 0.94 + 0.06 * v, child: child),
          ),
          child: qr,
        ),
      ),
    );
  }
}

class _Join extends StatelessWidget {
  final ShareSession s;
  const _Join({required this.s});
  @override
  Widget build(BuildContext context) {
    final h = s.hotspot!;
    return _Body(
      content: [
        const StepBar(1),
        ShareLabel(l10n.shareStepOneTheirs),
        const SizedBox(height: 4),
        ShareHead(l10n.shareScanToJoin),
        ShareQr(data: h.qr, side: 214, label: l10n.shareQrJoinLabel),
        ShareCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            children: [
              _Kv(l10n.shareNetwork, h.ssid),
              Container(height: 0.5, color: HaloColors.line),
              _Kv(l10n.sharePassword, h.pass),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 10, 2, 0),
          child: Text(l10n.shareOnlyTheseTwo, style: shareSm()),
        ),
        if (h.leftWifi)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: ShareCard(
              tone: CardTone.warn,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 20,
                    color: HaloColors.warnText,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(l10n.shareLeftWifi, style: shareSm())),
                ],
              ),
            ),
          ),
      ],
      foot: [ShareButton(label: l10n.shareTheyreConnected, onTap: s.connected)],
    );
  }
}

class _Kv extends StatelessWidget {
  final String k;
  final String v;
  const _Kv(this.k, this.v);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Text(k, style: HaloType.sans(size: 14, color: HaloColors.text)),
          const SizedBox(width: 10),
          Expanded(
            child: SelectableText(
              v,
              textAlign: TextAlign.end,
              textDirection: TextDirection.ltr,
              style: HaloType.mono(size: 13.5, color: HaloColors.text),
            ),
          ),
        ],
      ),
    );
  }
}

class _OwnHotspot extends StatelessWidget {
  final ShareSession s;
  const _OwnHotspot({required this.s});
  @override
  Widget build(BuildContext context) {
    final on = s.ownIp != null;
    final d = motionStill(context)
        ? Duration.zero
        : const Duration(milliseconds: 300);
    return _Body(
      content: [
        const StepBar(1),
        ShareLabel(l10n.shareStepOneHotspot),
        const SizedBox(height: 4),
        ShareHead(l10n.shareTurnOnHotspot),
        const SizedBox(height: 8),
        Text(l10n.shareOwnLine, style: shareP()),
        const SizedBox(height: 12),
        ShareCard(
          child: Column(
            children: [
              StepLine(1, l10n.shareOpenHotspotSettings, done: on),
              const SizedBox(height: 10),
              StepLine(2, l10n.shareOwnStep2, done: on),
              const SizedBox(height: 10),
              StepLine(3, l10n.shareOwnStep3, done: on),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: d,
          child: ShareCard(
            key: ValueKey(on),
            tone: on ? CardTone.green : CardTone.plain,
            child: Semantics(
              liveRegion: true,
              child: Row(
                children: [
                  LiveDot(warn: !on, live: !on),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      on ? l10n.shareHotspotOn : l10n.shareWaitingHotspot,
                      style: on
                          ? HaloType.sans(
                              size: 14.5,
                              weight: FontWeight.w600,
                              color: HaloColors.greenText,
                            )
                          : shareP(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 12, 2, 0),
          child: Text(l10n.shareOwnJoinLine, style: shareSm()),
        ),
      ],
      foot: [
        AnimatedSwitcher(
          duration: d,
          transitionBuilder: (c, a) => FadeTransition(
            opacity: a,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0, 0.3),
                end: Offset.zero,
              ).animate(CurvedAnimation(parent: a, curve: kShareEase)),
              child: c,
            ),
          ),
          child: on
              ? ShareButton(
                  key: const ValueKey('go'),
                  label: l10n.commonContinue,
                  onTap: s.connected,
                )
              : ShareButton(
                  key: const ValueKey('open'),
                  label: l10n.shareOpenHotspotSettings,
                  onTap: s.openSettings,
                ),
        ),
      ],
    );
  }
}

class _Page extends StatelessWidget {
  final ShareSession s;
  final SharePack pack;
  const _Page({required this.s, required this.pack});
  @override
  Widget build(BuildContext context) {
    final link = s.link!;
    final n = s.served;
    final run = s.running;
    final urlStyle = HaloType.mono(size: 13, color: HaloColors.text);
    final (before, after) = aroundSlot(l10n.shareOrOpen);
    final total = megabytesOf(run?.size ?? pack.size);
    return _Body(
      content: [
        const StepBar(2),
        ShareLabel(l10n.shareStepTwo),
        const SizedBox(height: 4),
        ShareHead(l10n.shareScanToDownload),
        ShareQr(data: link.qr, side: 190, label: l10n.shareQrPageLabel),
        Text.rich(
          TextSpan(
            style: urlStyle,
            children: [
              TextSpan(text: before),
              // the address reads left to right in every language
              TextSpan(
                text: '\u2066${link.typed}',
                style: urlStyle,
                children: [
                  TextSpan(
                    text: link.short,
                    style: urlStyle.copyWith(color: HaloColors.amberText),
                  ),
                  const TextSpan(text: '\u2069'),
                ],
              ),
              TextSpan(text: after),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 12),
          child: Text(
            l10n.shareWhileOpen,
            textAlign: TextAlign.center,
            style: shareSm(),
          ),
        ),
        ShareCard(
          child: Row(
            children: [
              BumpCount(
                value: n,
                bumps: s.bumps,
                style: HaloType.serif(
                  size: 44,
                  color: HaloColors.amberText,
                  height: 1,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.shareDownloadsDone(n),
                        style: HaloType.sans(
                          size: 14,
                          weight: FontWeight.w600,
                          color: HaloColors.text,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const LiveDot(),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              run != null
                                  ? l10n.shareDownloading(
                                      megabytesOf(run.at),
                                      total,
                                    )
                                  : n > 0
                                  ? l10n.shareReadyNext
                                  : l10n.shareWaitingThem,
                              style: shareSm(),
                            ),
                          ),
                        ],
                      ),
                      if (run != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: _Progress(
                            run.size == 0 ? 0 : run.at / run.size,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ShareCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: ShareLabel(l10n.shareTheirsWillShow)),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(48, 32),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => Navigator.of(
                      context,
                    ).push(haloRoute(ShareCheckScreen(words: pack.words))),
                    child: Text(
                      l10n.shareCheckTogether,
                      style: HaloType.sans(
                        size: 13.5,
                        weight: FontWeight.w600,
                        color: HaloColors.amberText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              WordTiles(pack.words),
            ],
          ),
        ),
      ],
      foot: [
        Text(l10n.shareKeepOpen, textAlign: TextAlign.center, style: shareSm()),
        ShareButton(
          label: l10n.shareStop,
          icon: Icons.stop_rounded,
          kind: ShareButtonKind.ghost,
          onTap: s.stop,
        ),
      ],
    );
  }
}

/// the green running bar, eased between the server's readings
class _Progress extends StatelessWidget {
  final double v;
  const _Progress(this.v);
  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: SizedBox(
        height: 6,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: HaloColors.surface3),
            TweenAnimationBuilder<double>(
              tween: Tween(end: v.clamp(0.0, 1.0)),
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 250),
              builder: (_, f, _) => FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: f,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: HaloColors.green,
                    borderRadius: BorderRadius.circular(9),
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

class _Done extends StatelessWidget {
  final ShareSession s;
  const _Done({required this.s});
  @override
  Widget build(BuildContext context) {
    final n = s.served < 1 ? 1 : s.served;
    return _Body(
      centre: true,
      content: [
        const SizedBox(height: 10),
        const DoneMark(),
        const SizedBox(height: 10),
        CountUp(
          n,
          style: HaloType.serif(
            size: 56,
            color: HaloColors.amberText,
            height: 1,
          ),
        ),
        const SizedBox(height: 12),
        ShareHead(l10n.shareDoneHead, size: 30, align: TextAlign.center),
        const SizedBox(height: 10),
        Text(
          l10n.shareDoneLine(n),
          textAlign: TextAlign.center,
          style: shareP(),
        ),
        const SizedBox(height: 14),
        if (s.own) ...[
          ShareCard(
            tone: CardTone.warn,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.shareDoneOwn,
                  style: HaloType.sans(size: 14, color: HaloColors.text),
                ),
                const SizedBox(height: 6),
                _Link(l10n.shareOpenHotspotSettings, s.openSettings),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.shareNothingKept,
            textAlign: TextAlign.center,
            style: shareSm(),
          ),
        ] else
          ShareCard(child: Text(l10n.shareWifiOffKept, style: shareSm())),
      ],
      foot: [
        ShareButton(
          label: l10n.shareShowMyQr,
          icon: Icons.qr_code_2_rounded,
          onTap: () => Navigator.of(
            context,
          ).pushReplacement(haloRoute(const MyKryfoScreen())),
        ),
        ShareButton(
          label: l10n.commonDone,
          kind: ShareButtonKind.ghost,
          onTap: () => Navigator.of(context).pop('close'),
        ),
      ],
    );
  }
}

class _Link extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _Link(this.label, this.onTap);
  @override
  Widget build(BuildContext context) => TextButton(
    style: TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 6),
      minimumSize: const Size(48, 36),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
    onPressed: onTap,
    child: Text(
      label,
      style: HaloType.sans(
        size: 13.5,
        weight: FontWeight.w600,
        color: HaloColors.amberText,
      ),
    ),
  );
}

class _Stopped extends StatelessWidget {
  final ShareSession s;
  const _Stopped({required this.s});
  @override
  Widget build(BuildContext context) {
    final w = s.why ?? StopWhy.zero;
    final line = switch (w) {
      StopWhy.zero => s.own ? l10n.shareStoppedZeroOwn : l10n.shareStoppedZero,
      StopWhy.left => l10n.shareStoppedLeft,
      StopWhy.lock => l10n.shareStoppedLock,
      StopWhy.guess => l10n.shareStoppedGuess,
    };
    final guess = w == StopWhy.guess;
    return _Body(
      centre: true,
      top: 40,
      content: [
        StatusTile(
          guess ? Icons.warning_amber_rounded : Icons.stop_rounded,
          tone: guess ? CardTone.warn : CardTone.plain,
        ),
        const SizedBox(height: 16),
        ShareHead(l10n.shareStopped, align: TextAlign.center),
        const SizedBox(height: 8),
        Text(line, textAlign: TextAlign.center, style: shareP()),
        const SizedBox(height: 10),
        Text(
          l10n.shareNothingKept,
          textAlign: TextAlign.center,
          style: shareSm(),
        ),
      ],
      foot: [
        ShareButton(label: l10n.shareStartAgain, onTap: s.begin),
        ShareButton(
          label: l10n.commonDone,
          kind: ShareButtonKind.ghost,
          onTap: () => Navigator.of(context).pop('close'),
        ),
      ],
    );
  }
}

class _Failed extends StatelessWidget {
  final ShareSession s;
  final SharePack pack;
  const _Failed({required this.s, required this.pack});
  @override
  Widget build(BuildContext context) {
    return _Body(
      centre: true,
      top: 40,
      content: [
        const StatusTile(Icons.wifi_off_rounded, tone: CardTone.warn),
        const SizedBox(height: 16),
        ShareHead(l10n.shareFailedHead, align: TextAlign.center),
        const SizedBox(height: 8),
        Text(
          l10n.shareFailedLine,
          textAlign: TextAlign.center,
          style: shareP(),
        ),
      ],
      foot: [
        ShareButton(
          label: l10n.commonTryAgain,
          icon: Icons.refresh_rounded,
          onTap: s.begin,
        ),
        ShareButton(
          label: l10n.shareFileInstead,
          kind: ShareButtonKind.ghost,
          // the pick screen opens the file sheet once this one is gone
          onTap: () => Navigator.of(context).pop('file'),
        ),
      ],
    );
  }
}
