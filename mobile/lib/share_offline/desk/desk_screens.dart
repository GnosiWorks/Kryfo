// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline from a computer, in the content pane: pick how, the
// small wi-fi or this network, the page with its qr and link, the usb or
// folder copy, and "get the other versions" for android phones. nothing
// here is the phone's: the phone screens stay as they are
import 'dart:async';

import 'package:flutter/material.dart';

import '../../main.dart' show linkedRole;
import '../../l10n/l10n.dart';
import '../../lock_guard.dart' show lockGuard;
import '../../lock_state.dart' show lockState;
import '../../screens/my_kryfo_screen.dart' show MyKryfoScreen;
import '../../theme.dart';
import '../../widgets/confirm_sheet.dart' show showConfirmSheet;
import '../../wide/wide_pane.dart' show deskPush;
import '../../widgets/motion.dart' show haloRoute;
import '../share_api.dart';
import '../share_flow_screen.dart' show ShareQr;
import '../share_page.dart' show shareBothOn;
import '../share_session.dart' show StopWhy;
import '../share_widgets.dart';
import 'desk_api.dart';
import 'desk_session.dart';
import 'desk_widgets.dart';

/// what the computer shares, read once per run: the installer is hashed
/// once. a fetch that kept new files reads it again
Future<DeskPack>? _pack;
Future<DeskPack> deskPack({bool fresh = false}) {
  if (fresh) _pack = null;
  final f = _pack ??= loadDeskPack(deskShare);
  // an installer not matched with the release yet is asked about again
  // the next time the screen opens
  f.then((pk) {
    if (pk.ownState == DeskOwnState.unchecked && identical(_pack, f)) {
      _pack = null;
    }
  }, onError: (_) {});
  return f;
}

@visibleForTesting
void resetDeskPack() => _pack = null;

/// how this computer makes a small wi-fi, asked once per run
Future<DeskHotspotWay>? _way;
Future<DeskHotspotWay> deskWay() => _way ??= deskShare.hotspotWay();

@visibleForTesting
void resetDeskWay() => _way = null;

/// the share screens' way back to where they were opened from
class DeskNav {
  final NavigatorState nav;
  final Route<dynamic> base;
  const DeskNav(this.nav, this.base);
  void close() {
    nav.popUntil((r) => r == base);
    if (nav.canPop()) nav.pop();
  }

  Future<T?> push<T>(Widget w) => nav.push<T>(haloRoute<T>(w));
  Future<T?> replace<T>(Widget w) =>
      nav.pushReplacement<T, Object?>(haloRoute<T>(w));
}

/// the first screen, once what it needs is read
class DeskShareHome extends StatefulWidget {
  const DeskShareHome({super.key});
  @override
  State<DeskShareHome> createState() => _DeskShareHomeState();
}

class _DeskShareHomeState extends State<DeskShareHome> {
  late Future<(DeskPack, DeskHotspotWay)> _f = _load();

  Future<(DeskPack, DeskHotspotWay)> _load({bool fresh = false}) async =>
      (await deskPack(fresh: fresh), await deskWay());

  void refresh() => setState(() => _f = _load(fresh: true));

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(DeskPack, DeskHotspotWay)>(
      future: _f,
      builder: (context, snap) {
        final d = snap.data;
        if (d == null) {
          return DeskPane(
            title: l10n.sharePickTitle,
            onBack: () => Navigator.of(context).maybePop(),
            body: const [],
          );
        }
        final nav = DeskNav(Navigator.of(context), ModalRoute.of(context)!);
        return DeskPickScreen(
          pack: d.$1,
          way: d.$2,
          os: deskShare.os,
          nav: nav,
          onChanged: refresh,
        );
      },
    );
  }
}

class DeskPickScreen extends StatelessWidget {
  final DeskPack pack;
  final DeskHotspotWay way;
  final DeskOs os;
  final DeskNav? nav;
  final VoidCallback? onChanged;
  const DeskPickScreen({
    super.key,
    required this.pack,
    required this.way,
    required this.os,
    this.nav,
    this.onChanged,
  });

  DeskNav _nav(BuildContext c) =>
      nav ?? DeskNav(Navigator.of(c), ModalRoute.of(c)!);

  void _go(BuildContext context, DeskMode mode) {
    final n = _nav(context);
    // a shared network gets the computer installers only
    final lan = mode == DeskMode.lan;
    if (lan ? pack.own == null : !pack.any) {
      n.push(
        DeskNoCopyScreen(
          pack: pack,
          os: os,
          nav: n,
          onChanged: onChanged,
          lan: lan,
          way: way,
        ),
      );
      return;
    }
    n.push(DeskFlowScreen(pack: pack, mode: mode, way: way, nav: n));
  }

  @override
  Widget build(BuildContext context) {
    final small = way != DeskHotspotWay.none;
    final own = pack.own;
    final phone = pack.phoneMain;
    final ownKind = os == DeskOs.windows ? DeskKind.windows : DeskKind.linux;
    return DeskPane(
      title: l10n.sharePickTitle,
      onBack: () => Navigator.of(context).maybePop(),
      body: [
        const SizedBox(height: 6),
        ShareHead(l10n.sharePickHead, size: 30),
        const SizedBox(height: 10),
        Text(l10n.shareDeskPickLine, style: shareP()),
        DeskSection(l10n.shareHow),
        DeskGroup(
          children: [
            if (small)
              DeskRow(
                icon: Icons.wifi_tethering_rounded,
                label: l10n.shareDeskSmallWifi,
                best: true,
                hint: os == DeskOs.windows
                    ? l10n.shareDeskSmallHintWin
                    : l10n.shareDeskSmallHintLinux,
                chevron: true,
                onTap: () => _go(context, DeskMode.small),
              ),
            // never best: a shared network gets no android file
            DeskRow(
              icon: Icons.wifi_rounded,
              label: l10n.shareDeskLan,
              hint: l10n.shareDeskLanHint,
              chevron: true,
              onTap: () => _go(context, DeskMode.lan),
            ),
            // best when there is no small wi-fi: it can carry the android file
            DeskRow(
              icon: Icons.usb_rounded,
              label: l10n.shareDeskUsb,
              best: !small,
              hint: l10n.shareUsbHint,
              chevron: true,
              onTap: () {
                final n = _nav(context);
                if (!pack.any) {
                  n.push(
                    DeskNoCopyScreen(
                      pack: pack,
                      os: os,
                      nav: n,
                      onChanged: onChanged,
                    ),
                  );
                  return;
                }
                n.push(DeskUsbScreen(pack: pack, nav: n));
              },
            ),
          ],
        ),
        DeskSection(l10n.shareDeskWhat),
        DeskGroup(
          children: [
            if (own != null)
              DeskRow(
                icon: Icons.computer_rounded,
                label:
                    '${deskName(own.kind)} · ${l10n.shareMb(megabytesOfDesk(own.size))}',
                hint: own.words.join(' · '),
                end: DeskPill(l10n.shareDeskReady),
              )
            else
              DeskRow(
                icon: Icons.computer_rounded,
                label: deskName(ownKind),
                hint: deskOwnHint(pack.ownState),
                chevron: true,
                onTap: () {
                  final n = _nav(context);
                  n.push(
                    DeskNoCopyScreen(
                      pack: pack,
                      os: os,
                      nav: n,
                      onChanged: onChanged,
                    ),
                  );
                },
              ),
            if (phone != null)
              DeskRow(
                icon: Icons.phone_android_rounded,
                label:
                    '${l10n.shareKryfoAndroid} · ${l10n.shareMb(megabytesOfDesk(phone.size))}',
                hint: phone.words.join(' · '),
                end: DeskPill(l10n.shareDeskReady),
              )
            else
              DeskRow(
                icon: Icons.phone_android_rounded,
                label: l10n.shareDeskAndroidRow,
                hint: l10n.shareDeskAndroidGet,
                chevron: true,
                onTap: () async {
                  await _nav(context).push(DeskOtherScreen(pack: pack, os: os));
                  onChanged?.call();
                },
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 14, 2, 0),
          child: Text(l10n.sharePageIosB, style: shareSm()),
        ),
      ],
    );
  }
}

/// one share, from making the wi-fi or finding the network to the end
class DeskFlowScreen extends StatefulWidget {
  final DeskPack pack;
  final DeskMode mode;
  final DeskHotspotWay way;
  final DeskNav? nav;
  final DeskShareSession? session;
  const DeskFlowScreen({
    super.key,
    required this.pack,
    required this.mode,
    required this.way,
    this.nav,
    this.session,
  });
  @override
  State<DeskFlowScreen> createState() => _DeskFlowScreenState();
}

class _DeskFlowScreenState extends State<DeskFlowScreen> {
  late final DeskShareSession _s =
      widget.session ??
      DeskShareSession(
        desk: deskShare,
        server: shareServer,
        pack: widget.pack,
        mode: widget.mode,
      );
  VoidCallback? _unguard;

  @override
  void initState() {
    super.initState();
    _s.addListener(_changed);
    if (widget.session == null) {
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
  void dispose() {
    if (widget.session == null) lockState.removeListener(_decoy);
    _unguard?.call();
    _s.removeListener(_changed);
    if (widget.session == null) _s.dispose();
    super.dispose();
  }

  DeskNav get _nav =>
      widget.nav ?? DeskNav(Navigator.of(context), ModalRoute.of(context)!);

  Future<void> _back() async {
    switch (_s.step) {
      case DeskStep.page:
        await _s.stop();
      case DeskStep.starting || DeskStep.join || DeskStep.windows:
        await _s.cancel();
        if (mounted) Navigator.of(context).maybePop();
      default:
        Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _s.step != DeskStep.page,
      onPopInvokedWithResult: (did, _) {
        if (!did) unawaited(_back());
      },
      child: shareSwitch(
        context,
        KeyedSubtree(
          key: ValueKey('${_s.step}${_s.mode}'),
          child: _body(context),
        ),
      ),
    );
  }

  String get _title =>
      _s.small ? l10n.shareDeskSmallWifi : l10n.shareDeskOnWifi;

  Widget _body(BuildContext context) {
    final s = _s;
    switch (s.step) {
      case DeskStep.starting:
        return DeskPane(
          title: _title,
          onBack: _back,
          centered: true,
          body: s.small
              ? [
                  const StepBar(1),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: ShareLabel(l10n.shareStepOneTheirs),
                  ),
                  const SizedBox(height: 28),
                  const WifiArcs(),
                  const SizedBox(height: 22),
                  ShareHead(l10n.shareMakingWifi, align: TextAlign.center),
                  const SizedBox(height: 8),
                  Text(
                    l10n.shareDeskMakingLine,
                    textAlign: TextAlign.center,
                    style: shareP(),
                  ),
                ]
              : const [],
        );
      case DeskStep.join:
        return _join(s);
      case DeskStep.windows:
        return _windows(s);
      case DeskStep.page:
        return _page(s);
      case DeskStep.blocked:
        return _problem(
          icon: Icons.wifi_off_rounded,
          head: l10n.shareDeskBlockedHead,
          line: deskShare.os == DeskOs.windows
              ? l10n.shareDeskBlockedWin
              : l10n.shareDeskBlockedLinux,
          foot: [
            DeskButton(
              label: l10n.shareDeskUseUsb,
              kind: DeskButtonKind.ghost,
              onTap: () =>
                  _nav.replace(DeskUsbScreen(pack: widget.pack, nav: _nav)),
            ),
            DeskButton(
              label: l10n.commonTryAgain,
              icon: Icons.refresh_rounded,
              onTap: s.begin,
            ),
          ],
        );
      case DeskStep.public || DeskStep.offline:
        final small = widget.way != DeskHotspotWay.none;
        final pub = s.step == DeskStep.public;
        return _problem(
          icon: pub ? Icons.public_rounded : Icons.wifi_off_rounded,
          head: pub ? l10n.shareDeskPublicHead : l10n.shareDeskOfflineHead,
          line: pub
              ? (small ? l10n.shareDeskPublicLine : l10n.shareDeskPublicLineUsb)
              : (small
                    ? l10n.shareDeskOfflineLine
                    : l10n.shareDeskOfflineLineUsb),
          foot: [
            DeskButton(
              label: l10n.shareDeskUseUsbShort,
              kind: small ? DeskButtonKind.ghost : DeskButtonKind.primary,
              onTap: () =>
                  _nav.replace(DeskUsbScreen(pack: widget.pack, nav: _nav)),
            ),
            if (small)
              DeskButton(
                label: l10n.shareDeskSmallWifi,
                onTap: () {
                  s.mode = DeskMode.small;
                  unawaited(s.begin());
                },
              ),
          ],
        );
      case DeskStep.failed:
        return _problem(
          icon: Icons.wifi_off_rounded,
          head: s.small ? l10n.shareDeskFailedHead : l10n.shareDeskNoPageHead,
          line: s.small ? l10n.shareDeskFailedLine : l10n.shareDeskNoPageLine,
          foot: [
            if (s.small && widget.pack.own != null)
              DeskButton(
                label: l10n.shareDeskLan,
                kind: DeskButtonKind.ghost,
                onTap: () {
                  s.mode = DeskMode.lan;
                  unawaited(s.begin());
                },
              ),
            DeskButton(
              label: l10n.commonTryAgain,
              icon: Icons.refresh_rounded,
              onTap: s.begin,
            ),
          ],
        );
      case DeskStep.done:
        return _done(s);
      case DeskStep.stopped:
        final line = switch (s.why) {
          StopWhy.left => l10n.shareStoppedLeft,
          StopWhy.lock => l10n.shareStoppedLock,
          StopWhy.guess => l10n.shareStoppedGuess,
          _ =>
            s.small && !s.viaWindows
                ? l10n.shareStoppedZero
                : l10n.shareDeskStoppedZero,
        };
        return DeskPane(
          centered: true,
          body: [
            const SizedBox(height: 40),
            StatusTile(
              s.why == StopWhy.guess
                  ? Icons.warning_amber_rounded
                  : Icons.stop_rounded,
              tone: s.why == StopWhy.guess ? CardTone.warn : CardTone.plain,
            ),
            const SizedBox(height: 16),
            ShareHead(l10n.shareStopped, align: TextAlign.center),
            const SizedBox(height: 8),
            Text(line, textAlign: TextAlign.center, style: shareP()),
          ],
          foot: [
            DeskButton(
              label: l10n.commonDone,
              kind: DeskButtonKind.ghost,
              onTap: _nav.close,
            ),
            DeskButton(label: l10n.shareStartAgain, onTap: s.begin),
          ],
        );
    }
  }

  Widget _problem({
    required IconData icon,
    required String head,
    required String line,
    required List<Widget> foot,
  }) {
    return DeskPane(
      title: _title,
      onBack: () => Navigator.of(context).maybePop(),
      centered: true,
      body: [
        const SizedBox(height: 30),
        StatusTile(icon, tone: CardTone.warn),
        const SizedBox(height: 16),
        ShareHead(head, align: TextAlign.center),
        const SizedBox(height: 8),
        Text(line, textAlign: TextAlign.center, style: shareP()),
      ],
      foot: foot,
    );
  }

  Widget _two(Widget left, Widget right) => LayoutBuilder(
    builder: (context, c) {
      if (c.maxWidth < 560) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [left, const SizedBox(height: 18), right],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 264, child: left),
          const SizedBox(width: 26),
          Expanded(child: right),
        ],
      );
    },
  );

  Widget _join(DeskShareSession s) {
    final h = s.hotspot!;
    return DeskPane(
      title: _title,
      onBack: _back,
      maxWidth: 700,
      body: [
        const StepBar(1),
        ShareLabel(l10n.shareStepOneTheirs),
        const SizedBox(height: 4),
        ShareHead(l10n.shareScanToJoin),
        const SizedBox(height: 10),
        _two(
          ShareQr(data: h.qr, side: 264, label: l10n.shareQrJoinLabel),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              ShareCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                child: Column(
                  children: [
                    _kv(l10n.shareNetwork, h.ssid),
                    Container(height: 0.5, color: HaloColors.line),
                    _kv(l10n.sharePassword, h.pass),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(2, 12, 2, 0),
                child: Text(
                  h.online ? l10n.shareDeskOnlineLine : l10n.shareDeskOnlyTwo,
                  style: shareSm(),
                ),
              ),
              if (h.leftWifi)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: ShareCard(
                    tone: CardTone.warn,
                    child: Text(l10n.shareDeskLeftWifi, style: shareSm()),
                  ),
                ),
            ],
          ),
        ),
      ],
      foot: [DeskButton(label: l10n.shareTheyreConnected, onTap: s.connected)],
    );
  }

  Widget _kv(String k, String v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(
      children: [
        Expanded(
          child: Text(
            k,
            style: HaloType.sans(size: 14, color: HaloColors.text),
          ),
        ),
        SelectableText(
          v,
          style: HaloType.mono(size: 13.5, color: HaloColors.text),
        ),
      ],
    ),
  );

  Widget _windows(DeskShareSession s) {
    final on = s.windowsIp != null;
    return DeskPane(
      title: _title,
      onBack: _back,
      body: [
        const StepBar(1),
        ShareLabel(l10n.shareDeskStepWin),
        const SizedBox(height: 4),
        ShareHead(l10n.shareDeskTurnOnWin),
        const SizedBox(height: 8),
        Text(l10n.shareDeskWinLine, style: shareP()),
        const SizedBox(height: 12),
        ShareCard(
          child: Column(
            children: [
              for (final (i, t) in [
                l10n.shareOpenHotspotSettings,
                l10n.shareDeskWinStep2,
                l10n.shareOwnStep3,
              ].indexed) ...[
                if (i > 0) const SizedBox(height: 10),
                StepLine(i + 1, t, done: on),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        ShareCard(
          tone: on ? CardTone.green : CardTone.plain,
          child: Row(
            children: [
              LiveDot(warn: !on, live: !on),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    on ? l10n.shareDeskWinOn : l10n.shareDeskWinWaiting,
                    style: HaloType.sans(
                      size: 14,
                      weight: on ? FontWeight.w600 : FontWeight.w400,
                      color: on ? HaloColors.greenText : HaloColors.text,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(2, 12, 2, 0),
          child: Text(l10n.shareDeskWinJoin, style: shareSm()),
        ),
      ],
      foot: [
        if (on)
          DeskButton(label: l10n.commonContinue, onTap: s.connected)
        else
          DeskButton(
            label: l10n.shareOpenHotspotSettings,
            onTap: s.openSettings,
          ),
      ],
    );
  }

  Widget _page(DeskShareSession s) {
    final link = s.link!;
    final n = s.served;
    final run = s.running;
    final pack = widget.pack;
    final firewall =
        deskShare.os == DeskOs.windows && !s.small && s.status.visits == 0;
    final total = megabytesOfDesk(run?.size ?? 0);
    final ownName = deskName(
      deskShare.os == DeskOs.windows ? DeskKind.windows : DeskKind.linux,
    );
    final urlStyle = HaloType.mono(size: 13, color: HaloColors.text);
    return DeskPane(
      title: _title,
      onBack: _back,
      maxWidth: 700,
      body: [
        if (s.small) ...[const StepBar(2), ShareLabel(l10n.shareStepTwo)],
        if (firewall)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: ShareCard(
              tone: CardTone.warn,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 18,
                    color: HaloColors.warnText,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(l10n.shareDeskFirewall, style: shareSm()),
                  ),
                ],
              ),
            ),
          ),
        _two(
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ShareQr(data: link.qr, side: 264, label: l10n.shareQrPageLabel),
              Text.rich(
                TextSpan(
                  style: urlStyle,
                  children: [
                    TextSpan(text: '\u2066http://${link.typed}'),
                    // the short token reads out and types; the qr and the
                    // copied link carry the long one
                    TextSpan(
                      text: link.short,
                      style: urlStyle.copyWith(color: HaloColors.amberText),
                    ),
                    const TextSpan(text: '\u2069'),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              _CopyLink(text: link.qr),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  '${s.small ? l10n.shareDeskOnlySmall : l10n.shareDeskOnlyNetwork} ${l10n.shareDeskNewLink}',
                  style: shareSm(),
                ),
              ),
              if (!s.small)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    widget.way != DeskHotspotWay.none
                        ? l10n.shareDeskPublicHint
                        : l10n.shareDeskPublicHintUsb,
                    style: shareSm(),
                  ),
                ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                                            megabytesOfDesk(run.at),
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
                                child: DeskBar(
                                  run.size == 0 ? 0 : run.at / run.size,
                                  green: true,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              DeskSection(l10n.shareDeskCanGet),
              ShareCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 2,
                ),
                child: Column(
                  children: [
                    for (final (i, f) in [
                      ?pack.own,
                      if (s.phones) ?pack.phoneMain,
                    ].indexed) ...[
                      if (i > 0) Container(height: 0.5, color: HaloColors.line),
                      DeskPackage(f),
                    ],
                  ],
                ),
              ),
              if (pack.phoneMain == null || !s.phones)
                Padding(
                  padding: const EdgeInsets.fromLTRB(2, 10, 2, 0),
                  child: Text(
                    pack.phoneMain == null
                        ? l10n.shareDeskPhonesSee(ownName)
                        : deskLanPhones(widget.way),
                    style: shareSm(),
                  ),
                ),
            ],
          ),
        ),
      ],
      footText: l10n.shareDeskKeepOpen,
      foot: [
        DeskButton(
          label: l10n.shareStop,
          icon: Icons.stop_rounded,
          kind: DeskButtonKind.ghost,
          onTap: s.stop,
        ),
      ],
    );
  }

  Widget _done(DeskShareSession s) {
    final n = s.served < 1 ? 1 : s.served;
    final card = !s.small
        ? '${l10n.shareDeskPageOff} ${l10n.shareNothingKept}'
        : s.viaWindows
        ? '${l10n.shareDeskWinOffLine} ${l10n.shareNothingKept}'
        // the system's own network service may note who joined (dhcp on
        // linux): only what kryfo keeps is promised
        : l10n.shareWifiOffKryfoKept;
    return DeskPane(
      centered: true,
      body: [
        const DoneMark(),
        const SizedBox(height: 4),
        CountUp(
          n,
          style: HaloType.serif(
            size: 56,
            color: HaloColors.amberText,
            height: 1,
          ),
        ),
        const SizedBox(height: 6),
        ShareHead(l10n.shareDoneHead, size: 30, align: TextAlign.center),
        const SizedBox(height: 8),
        Text(
          l10n.shareDoneLine(n),
          textAlign: TextAlign.center,
          style: shareP(),
        ),
        const SizedBox(height: 14),
        ShareCard(child: Text(card, style: shareSm())),
      ],
      foot: [
        if (!linkedRole)
          DeskButton(
            label: l10n.shareShowMyQr,
            icon: Icons.qr_code_2_rounded,
            kind: DeskButtonKind.amberGhost,
            onTap: () {
              final nav = _nav;
              nav.close();
              nav.nav.push(haloRoute(const MyKryfoScreen()));
            },
          ),
        DeskButton(label: l10n.commonDone, onTap: _nav.close),
      ],
    );
  }
}

class _CopyLink extends StatefulWidget {
  final String text;
  const _CopyLink({required this.text});
  @override
  State<_CopyLink> createState() => _CopyLinkState();
}

class _CopyLinkState extends State<_CopyLink> {
  bool _copied = false;
  Timer? _t;
  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: DeskButton(
      expand: true,
      kind: DeskButtonKind.amberGhost,
      label: _copied ? l10n.handleLinkCopied : l10n.settingsCopyLinkHint,
      icon: _copied ? Icons.check_rounded : Icons.content_copy_rounded,
      onTap: () async {
        // off the clipboard after a minute, if it's still ours
        await copySensitive(widget.text);
        if (!mounted) return;
        setState(() => _copied = true);
        _t?.cancel();
        _t = Timer(const Duration(seconds: 2), () {
          if (mounted) setState(() => _copied = false);
        });
      },
    ),
  );
}

/// what goes next to the files on a stick or in a folder: each file, its
/// hash and its 4 words, and how to check them without kryfo
String deskNote(List<DeskFile> files, String version) {
  final b = StringBuffer()
    ..writeln(l10n.shareDeskNoteTitle(version))
    ..writeln()
    ..writeln(l10n.shareDeskNoteCheck)
    ..writeln();
  for (final f in files) {
    b.writeln(f.name);
    if (f.android) {
      b
        ..writeln('  ${l10n.shareNoteHow(f.name)}')
        ..writeln('  ${f.words.join(' ')}')
        ..writeln('  ${l10n.shareNoteSame}');
    } else {
      final cmd = f.kind == DeskKind.windows
          ? 'Get-FileHash .\\${f.name}'
          : 'sha256sum ${f.name}';
      b
        ..writeln('  $cmd')
        ..writeln('  SHA-256 ${f.digest}')
        ..writeln('  ${f.words.join(' ')}');
    }
    b.writeln();
  }
  return b.toString();
}

enum _UsbStep { pick, copying, done, space, failed }

/// save to a usb stick or a folder: a tick per file and the total, so a
/// small stick still works
class DeskUsbScreen extends StatefulWidget {
  final DeskPack pack;
  final DeskNav? nav;
  // for tests: start at a step
  final String? place;
  final bool startDone;
  final bool startSpace;
  const DeskUsbScreen({
    super.key,
    required this.pack,
    this.nav,
    this.place,
    this.startDone = false,
    this.startSpace = false,
  });
  @override
  State<DeskUsbScreen> createState() => _DeskUsbScreenState();
}

class _DeskUsbScreenState extends State<DeskUsbScreen> {
  late final Set<DeskKind> _on = {for (final f in widget.pack.all) f.kind};
  _UsbStep _step = _UsbStep.pick;
  String _place = '';
  String? _dir;
  double _pct = 0;
  DeskSave? _save;

  @override
  void initState() {
    super.initState();
    if (widget.place != null) _place = widget.place!;
    if (widget.startDone) _step = _UsbStep.done;
    if (widget.startSpace) {
      _step = _UsbStep.space;
      _save = DeskSave(space: true, need: _need, free: (_need * 0.6).round());
    }
  }

  List<DeskFile> get _picked => [
    for (final f in widget.pack.all)
      if (_on.contains(f.kind)) f,
  ];
  int get _need => _picked.fold(0, (a, f) => a + f.size);

  Future<void> _choose() async {
    final dir = await deskShare.pickFolder();
    if (dir == null || !mounted) return;
    final there = await deskShare.existing(dir, [
      for (final f in _picked) f.name,
      kDeskNoteName,
    ]);
    if (!mounted) return;
    if (there.isNotEmpty) {
      final ok = await showConfirmSheet(
        context,
        title: l10n.shareDeskReplaceHead,
        line: l10n.shareDeskReplaceLine,
        detail: there.join('\n'),
        yes: l10n.shareDeskReplace,
      );
      if (!ok || !mounted) return;
    }
    final place = await deskShare.folderLabel(dir);
    setState(() {
      _dir = dir;
      _place = place;
      _step = _UsbStep.copying;
      _pct = 0;
    });
    final r = await deskShare.save(
      dir,
      _picked,
      deskNote(_picked, deskShare.version),
      (v) {
        if (mounted) setState(() => _pct = v);
      },
    );
    if (!mounted) return;
    setState(() {
      _save = r;
      _step = r.ok
          ? _UsbStep.done
          : r.space
          ? _UsbStep.space
          : _UsbStep.failed;
    });
  }

  DeskNav get _nav =>
      widget.nav ?? DeskNav(Navigator.of(context), ModalRoute.of(context)!);

  @override
  Widget build(BuildContext context) =>
      shareSwitch(context, KeyedSubtree(key: ValueKey(_step), child: _body()));

  Widget _body() {
    final title = l10n.shareDeskUsb;
    switch (_step) {
      case _UsbStep.pick:
        final files = widget.pack.all;
        return DeskPane(
          title: title,
          onBack: () => Navigator.of(context).maybePop(),
          body: [
            Text(l10n.shareDeskUsbLine, style: shareP()),
            const SizedBox(height: 14),
            DeskGroup(
              children: [
                for (final f in files)
                  DeskRow(
                    lead: DeskCheck(_on.contains(f.kind)),
                    label: deskName(f.kind),
                    hint: l10n.shareMb(megabytesOfDesk(f.size)),
                    onTap: () => setState(() {
                      if (!_on.remove(f.kind)) _on.add(f.kind);
                    }),
                  ),
                DeskRow(
                  lead: const DeskCheck(true),
                  label: kDeskNoteName,
                  hint: l10n.shareDeskNoteHint,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.shareDeskTotal,
                    style: HaloType.sans(size: 14, color: HaloColors.text),
                  ),
                ),
                Text(
                  l10n.shareMb(megabytesOfDesk(_need)),
                  style: HaloType.mono(size: 13.5, color: HaloColors.text),
                ),
              ],
            ),
          ],
          foot: [
            DeskButton(
              label: l10n.shareDeskChooseFolder,
              icon: Icons.folder_outlined,
              onTap: _picked.isEmpty ? null : _choose,
            ),
          ],
        );
      case _UsbStep.copying:
        final pct = (_pct * 100).floor().clamp(0, 100);
        return DeskPane(
          title: title,
          centered: true,
          body: [
            const SizedBox(height: 30),
            const StatusTile(Icons.usb_rounded),
            const SizedBox(height: 18),
            Semantics(
              liveRegion: true,
              child: Text.rich(
                TextSpan(
                  style: HaloType.serif(
                    size: 44,
                    color: HaloColors.amberText,
                    height: 1,
                  ),
                  children: [
                    TextSpan(text: '$pct'),
                    TextSpan(
                      text: '%',
                      style: HaloType.serif(
                        size: 26,
                        color: HaloColors.amberText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.shareCopyingTo(_place),
              textAlign: TextAlign.center,
              style: shareP(),
            ),
            const SizedBox(height: 14),
            SizedBox(width: double.infinity, child: DeskBar(_pct)),
          ],
        );
      case _UsbStep.done:
        return DeskPane(
          centered: true,
          body: [
            const DoneMark(),
            const SizedBox(height: 8),
            ShareHead(
              l10n.shareSavedTo(_place),
              size: 30,
              align: TextAlign.center,
            ),
            const SizedBox(height: 14),
            DeskGroup(
              children: [
                for (final f in _picked)
                  DeskRow(
                    icon: Icons.folder_outlined,
                    label: f.name,
                    hint: l10n.shareMb(megabytesOfDesk(f.size)),
                  ),
                DeskRow(icon: Icons.folder_outlined, label: kDeskNoteName),
              ],
            ),
            const SizedBox(height: 14),
            ShareCard(child: Text(l10n.shareDeskSavedLater, style: shareSm())),
          ],
          foot: [
            DeskButton(
              label: l10n.shareDeskOpenFolder,
              icon: Icons.folder_open_outlined,
              kind: DeskButtonKind.ghost,
              onTap: _dir == null ? null : () => deskShare.openFolder(_dir!),
            ),
            DeskButton(label: l10n.commonDone, onTap: _nav.close),
          ],
        );
      case _UsbStep.space:
        final r = _save!;
        final many = _picked.length > 1;
        return DeskPane(
          title: title,
          onBack: () => setState(() => _step = _UsbStep.pick),
          centered: true,
          body: [
            const SizedBox(height: 30),
            const StatusTile(Icons.sd_card_alert_outlined, tone: CardTone.warn),
            const SizedBox(height: 16),
            ShareHead(l10n.shareNoSpace(_place), align: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              '${l10n.shareNoSpaceLine(l10n.shareMb(megabytesOfDesk(r.need)), l10n.shareMb(megabytesOfDesk(r.free)))} '
              '${many ? l10n.shareDeskSpaceFewer : l10n.shareDeskSpaceOther}',
              textAlign: TextAlign.center,
              style: shareP(),
            ),
          ],
          foot: [
            if (many)
              DeskButton(
                label: l10n.shareDeskPickFewer,
                kind: DeskButtonKind.ghost,
                onTap: () => setState(() => _step = _UsbStep.pick),
              ),
            DeskButton(label: l10n.shareChooseAnother, onTap: _choose),
          ],
        );
      case _UsbStep.failed:
        return DeskPane(
          title: title,
          onBack: () => setState(() => _step = _UsbStep.pick),
          centered: true,
          body: [
            const SizedBox(height: 30),
            const StatusTile(Icons.usb_off_rounded, tone: CardTone.warn),
            const SizedBox(height: 16),
            ShareHead(l10n.shareSaveFailed, align: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              l10n.shareSaveFailedLine,
              textAlign: TextAlign.center,
              style: shareP(),
            ),
          ],
          foot: [DeskButton(label: l10n.shareChooseAnother, onTap: _choose)],
        );
    }
  }
}

/// where android phones get it when this computer shares on a network
String deskLanPhones(DeskHotspotWay way) => way == DeskHotspotWay.none
    ? l10n.shareDeskLanPhonesUsb
    : l10n.shareDeskLanPhones;

/// no installer copy: what this computer can still do
class DeskNoCopyScreen extends StatelessWidget {
  final DeskPack pack;
  final DeskOs os;
  final DeskNav? nav;
  final VoidCallback? onChanged;
  // picked "on this wi-fi": the android file isn't handed out there
  final bool lan;
  final DeskHotspotWay way;
  const DeskNoCopyScreen({
    super.key,
    required this.pack,
    required this.os,
    this.nav,
    this.onChanged,
    this.lan = false,
    this.way = DeskHotspotWay.none,
  });
  @override
  Widget build(BuildContext context) {
    final phone = pack.phoneMain != null;
    // a copy is there but not matched with the release: say why it waits
    final held =
        pack.ownState == DeskOwnState.unchecked ||
        pack.ownState == DeskOwnState.other;
    return DeskPane(
      title: l10n.sharePickTitle,
      onBack: () => Navigator.of(context).maybePop(),
      centered: true,
      body: [
        const SizedBox(height: 30),
        const StatusTile(Icons.info_outline_rounded, tone: CardTone.warn),
        const SizedBox(height: 16),
        ShareHead(
          held ? l10n.shareDeskOwnCheckHead : l10n.shareDeskNoCopyHead,
          align: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          '${held
              ? deskOwnHint(pack.ownState)
              : os == DeskOs.windows
              ? l10n.shareDeskNoCopyWin
              : l10n.shareDeskNoCopyLinux} '
          '${phone ? (lan ? deskLanPhones(way) : l10n.shareDeskStillAndroid) : l10n.shareDeskGetAndroidLine}',
          textAlign: TextAlign.center,
          style: shareP(),
        ),
      ],
      foot: [
        if (!phone)
          DeskButton(
            label: l10n.shareDeskGetAndroid,
            onTap: () async {
              await Navigator.of(
                context,
              ).pushReplacement(haloRoute(DeskOtherScreen(pack: pack, os: os)));
              onChanged?.call();
            },
          ),
      ],
    );
  }
}

/// "get the other versions": the android files, once, over tor. each is
/// kept only once it matches the release's checksums and kryfo's signing
/// key. nothing starts by itself
class DeskOtherScreen extends StatefulWidget {
  final DeskPack pack;
  final DeskOs os;
  final Duration poll;
  const DeskOtherScreen({
    super.key,
    required this.pack,
    required this.os,
    this.poll = const Duration(milliseconds: 500),
  });
  @override
  State<DeskOtherScreen> createState() => _DeskOtherScreenState();
}

class _DeskOtherScreenState extends State<DeskOtherScreen> {
  // both apps by default when every share screen offers both
  final _on = <DeskKind>{DeskKind.arm64, if (shareBothOn) DeskKind.universal};
  FetchStatus _st = const FetchStatus();
  bool _started = false;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    // a fetch still running from before shows where it is
    unawaited(_read(first: true));
  }

  Future<void> _read({bool first = false}) async {
    final s = await deskShare.fetchStatus();
    if (!mounted) return;
    setState(() {
      _st = s;
      if (first && (s.running || s.files.isNotEmpty)) {
        _started = true;
        _on
          ..clear()
          ..addAll([
            for (final k in [DeskKind.arm64, DeskKind.universal])
              if (s.files.containsKey(k.name)) k,
          ]);
      }
    });
    if (s.running) _watch();
  }

  void _watch() {
    _t ??= Timer.periodic(widget.poll, (_) async {
      final s = await deskShare.fetchStatus();
      if (!mounted) return;
      setState(() => _st = s);
      if (!s.running) {
        _t?.cancel();
        _t = null;
        resetDeskPack();
      }
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  Future<void> _start() async {
    final kinds = [
      for (final k in [DeskKind.arm64, DeskKind.universal])
        if (_on.contains(k)) k,
    ];
    if (kinds.isEmpty) return;
    setState(() {
      _started = true;
      _st = FetchStatus(
        running: true,
        files: {
          for (final k in kinds) k.name: const FetchFile(state: 'waiting'),
        },
      );
    });
    if (!await deskShare.fetch(kinds)) {
      await _read();
      return;
    }
    _watch();
  }

  String _why(String w) => switch (w) {
    'sig' => l10n.shareDeskFetchSig,
    'hash' => l10n.shareDeskFetchHash,
    'space' => l10n.shareDeskFetchSpace,
    _ => l10n.shareDeskFetchNet,
  };

  Widget _row(DeskKind k, String label, String idleHint) {
    final f = _st.files[k.name];
    final picked = _on.contains(k);
    final already = widget.pack.android.any((a) => a.kind == k);
    if (!_started || f == null) {
      if (already) {
        final a = widget.pack.android.firstWhere((a) => a.kind == k);
        return DeskRow(
          icon: Icons.phone_android_rounded,
          label: label,
          hint: l10n.shareSignedSize(l10n.shareMb(megabytesOfDesk(a.size))),
          end: DeskPill(l10n.shareDeskChecked),
        );
      }
      return DeskRow(
        icon: Icons.phone_android_rounded,
        label: label,
        hint: idleHint,
        end: _started ? null : DeskCheck(picked),
        onTap: _started
            ? null
            : () => setState(() {
                if (!_on.remove(k)) _on.add(k);
              }),
      );
    }
    switch (f.state) {
      case 'done':
        return DeskRow(
          icon: Icons.phone_android_rounded,
          label: label,
          hint: l10n.shareSignedSize(l10n.shareMb(megabytesOfDesk(f.total))),
          end: DeskPill(l10n.shareDeskChecked),
        );
      case 'running':
        final share = f.total == 0 ? 0.0 : f.done / f.total;
        return DeskRow(
          icon: Icons.phone_android_rounded,
          label: label,
          hint: f.total == 0
              ? l10n.shareDeskConnecting
              : l10n.shareDeskOf(
                  megabytesOfDesk(f.done),
                  l10n.shareMb(megabytesOfDesk(f.total)),
                ),
          below: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: DeskBar(share),
          ),
          end: Text(
            '${(share * 100).floor()}%',
            style: HaloType.mono(size: 12, color: HaloColors.text),
          ),
        );
      case 'failed':
        return DeskRow(
          icon: Icons.phone_android_rounded,
          label: label,
          hint: _why(f.why),
          end: DeskPill(l10n.shareDeskNotKept, warn: true),
        );
      case 'cancelled':
        return DeskRow(
          icon: Icons.phone_android_rounded,
          label: label,
          hint: l10n.shareDeskStoppedGetting,
          end: DeskPill(l10n.shareDeskNotKept, warn: true),
        );
      default:
        return DeskRow(
          icon: Icons.phone_android_rounded,
          label: label,
          hint: idleHint,
          end: DeskPill(l10n.shareDeskNext, warn: true),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final own = widget.pack.own;
    final ownKind = widget.os == DeskOs.windows
        ? DeskKind.windows
        : DeskKind.linux;
    final running = _st.running;
    final ended = _started && !running;
    final failed = _st.files.values.any(
      (f) => f.state == 'failed' || f.state == 'cancelled',
    );
    return DeskPane(
      title: l10n.shareDeskOtherTitle,
      onBack: () => Navigator.of(context).maybePop(),
      body: [
        ShareHead(
          _started ? l10n.shareDeskOtherHeadRunning : l10n.shareDeskOtherHead,
        ),
        const SizedBox(height: 8),
        Text(l10n.shareDeskOtherLine, style: shareP()),
        const SizedBox(height: 14),
        DeskGroup(
          children: [
            DeskRow(
              icon: Icons.computer_rounded,
              label: deskName(ownKind),
              hint: own != null
                  ? l10n.shareDeskAlready(
                      l10n.shareMb(megabytesOfDesk(own.size)),
                    )
                  : deskOwnHint(widget.pack.ownState),
              end: own != null ? DeskPill(l10n.shareDeskReady) : null,
            ),
            _row(
              DeskKind.arm64,
              l10n.shareDeskAndroidMost,
              l10n.shareDeskMostHint,
            ),
            _row(
              DeskKind.universal,
              l10n.shareDeskAndroidOlder,
              l10n.shareDeskOlderHint,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          running ? l10n.shareDeskOtherKeep : l10n.shareDeskOtherTor,
          style: shareSm(),
        ),
      ],
      foot: [
        if (!_started)
          DeskButton(
            label: l10n.shareDeskGetThem,
            icon: Icons.download_rounded,
            onTap: _on.isEmpty ? null : _start,
          )
        else if (running)
          DeskButton(
            label: l10n.shareDeskStopGetting,
            kind: DeskButtonKind.ghost,
            onTap: () => deskShare.fetchCancel(),
          )
        else if (ended && failed)
          DeskButton(
            label: l10n.commonTryAgain,
            icon: Icons.refresh_rounded,
            onTap: _start,
          )
        else
          DeskButton(
            label: l10n.commonDone,
            onTap: () => Navigator.of(context).maybePop(),
          ),
      ],
    );
  }
}

/// the own installer's row when it is not handed out
String deskOwnHint(DeskOwnState s) => switch (s) {
  DeskOwnState.unchecked => l10n.shareDeskOwnUnchecked,
  DeskOwnState.other => l10n.shareDeskOwnOther,
  _ => l10n.shareDeskNoCopy,
};

/// opens share kryfo in the content pane
Future<void> openDeskShare(BuildContext context) =>
    deskPush(context, haloRoute<void>(const DeskShareHome()));
