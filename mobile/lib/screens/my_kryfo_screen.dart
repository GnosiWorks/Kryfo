// SPDX-License-Identifier: GPL-3.0-or-later
// the page someone opens to bring a friend in: every way has its own row,
// a qr code, a code read out, a link, an introduction, an @name. the
// mechanism sits under each as a detail. the one screen that grows kryfo,
// so it gets a front door's room.
import 'package:flutter/material.dart';
import '../lock_state.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../desktop/desktop_mode.dart' show canShareOut;

import '../contact_card.dart';
import '../dlog.dart';
import '../handle_lookup.dart' show handleFromInput;
import '../main.dart'
    show
        appState,
        handleHaloUriAdded,
        AppStateProfile,
        AppStateRoute,
        AppStateSession,
        AppStateRefresh;
import '../widgets/kryfo_link_text.dart' show addScanned, takeOwnLink;
import '../theme.dart';
import '../invite_share.dart' show inviteShareText, webInviteOf;
import '../widgets/copied_mark.dart';
import '../widgets/halo_buttons.dart';
import '../widgets/kryfo_avatar.dart';
import '../widgets/motion.dart' show haloRoute;
import '../widgets/pair_code_panel.dart';
import '../widgets/press_scale.dart';
import '../widgets/qr_wipe.dart';
import 'pair_code_screen.dart';
import '../widgets/stagger_in.dart';
import '../widgets/unfold.dart';
import 'handle_screen.dart';
import 'scan_screen.dart';
import '../l10n/l10n.dart';
import '../widgets/shift_tap_guard.dart';
import '../share_offline/share_pick_screen.dart'
    show openShareKryfo, shareReady;
import '../desktop/desktop_mode.dart' show onDesktop;

enum _Way { none, qr, code, link, intro, name }

class MyKryfoScreen extends StatefulWidget {
  const MyKryfoScreen({super.key});
  @override
  State<MyKryfoScreen> createState() => _MyKryfoScreenState();
}

class _MyKryfoScreenState extends State<MyKryfoScreen> {
  String? _uri;
  // what the qr code shows (sessionInviteQr)
  String? _qr;
  _Way _open = _Way.none;
  // bumped on each copy, so what was copied shows a tick for a moment
  int _linkCopies = 0;
  int _handleCopies = 0;

  @override
  void initState() {
    super.initState();
    appState.addListener(_onState);
    _load();
    // the card is on screen: whoever scans it gets the answer sooner
    appState.warmHelloLane();
  }

  @override
  void dispose() {
    appState.removeListener(_onState);
    _handleCtrl.dispose();
    super.dispose();
  }

  void _onState() {
    if (_uri == null && appState.sessionOnion.isNotEmpty) _load();
    if (mounted) setState(() {});
  }

  Future<void> _load() async {
    if (appState.sessionOnion.isEmpty) return;
    final uri = await appState.sessionInvite();
    final qr = await appState.sessionInviteQr();
    // debug builds only: a second device on the desk can import it off
    // logcat instead of scanning a screen
    dlog('invite: $uri');
    if (mounted) {
      setState(() {
        _uri = uri;
        _qr = qr;
      });
    }
  }

  void _toggle(_Way w) {
    HapticFeedback.selectionClick();
    setState(() => _open = _open == w ? _Way.none : w);
  }

  Future<void> _scanTheirs() async {
    HapticFeedback.selectionClick();
    final raw = await Navigator.of(
      context,
    ).push<String>(haloRoute<String>(const ScanScreen()));
    if (raw == null || !mounted) return;
    final status = await takeOwnLink(context, raw, act: addScanned);
    if (status == null) return;
    await appState.refreshContacts();
    if (mounted) showHaloToast(context, status);
  }

  final _handleCtrl = TextEditingController();
  bool _finding = false;

  // @wren: the registry hands back the invite wren published, and it goes
  // through the same add path as a scan
  Future<void> _findHandle() async {
    final typed = _handleCtrl.text.trim();
    if (typed.isEmpty || _finding) return;
    final raw = typed.startsWith('@') ? typed : '@$typed';
    if (handleFromInput(raw) == null) {
      showHaloToast(context, l10n.myKryfoAHandleIs3);
      return;
    }
    HapticFeedback.selectionClick();
    FocusScope.of(context).unfocus();
    setState(() => _finding = true);
    final (status, added) = await handleHaloUriAdded(raw);
    await appState.refreshContacts();
    if (!mounted) return;
    setState(() => _finding = false);
    showHaloToast(context, status);
    if (added) {
      HapticFeedback.mediumImpact();
      _handleCtrl.clear();
      final nav = Navigator.of(context);
      if (nav.canPop()) nav.pop();
    }
  }

  void _copyLink() {
    if (_uri == null) return;
    HapticFeedback.mediumImpact();
    // the page link: a kryfo link is not tappable in many messengers
    copySensitive(webInviteOf(_uri!) ?? _uri!);
    setState(() => _linkCopies++);
    showHaloToast(context, l10n.myKryfoInviteCopiedClearsIn);
  }

  void _shareLink() {
    if (_uri == null || !canShareOut) return;
    HapticFeedback.selectionClick();
    lockState.hold(
      () => SharePlus.instance.share(
        ShareParams(
          text: inviteShareText(appState.sessionId, _uri!),
          subject: l10n.myKryfoAddMeOnKryfo2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final id = appState.sessionId;
    final handle = appState.myHandle;
    return Scaffold(
      backgroundColor: HaloColors.surface,
      appBar: AppBar(
        backgroundColor: HaloColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: HaloColors.text2),
        title: Text(
          l10n.myKryfoAddSomeone,
          style: HaloType.serif(size: 18, italic: true, color: HaloColors.text),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) => ListView(
            padding: EdgeInsets.fromLTRB(
              _side(box.maxWidth),
              8,
              _side(box.maxWidth),
              40,
            ),
            children: staggerAll([
              // ---- identity: the part people screenshot
              Center(
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    // the invite page is for people not added yet: the face
                    KryfoAvatar(
                      seed: id.isEmpty ? 'kryfo' : id,
                      size: 96,
                      choice: appState.myAvatar,
                      photo: false,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      id.isEmpty ? '...' : id,
                      textAlign: TextAlign.center,
                      style: HaloType.mono(
                        size: 22,
                        weight: FontWeight.w600,
                        color: HaloColors.amberText,
                        letter: 0.02,
                      ),
                    ),
                    if (handle != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        ltr('@$handle'),
                        style: HaloType.sans(size: 14, color: HaloColors.text),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Text(
                      l10n.myKryfoKryfoDoesnTScan,
                      textAlign: TextAlign.center,
                      style: HaloType.serif(
                        size: 15,
                        italic: true,
                        color: HaloColors.text,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // ---- together: they scan this one
              _QrCard(
                open: _open == _Way.qr,
                onToggle: () => _toggle(_Way.qr),
                uri: _qr ?? _uri,
                onScan: _scanTheirs,
              ),
              const SizedBox(height: 12),

              // ---- eight digits read out
              _CodeCard(
                open: _open == _Way.code,
                onToggle: () => _toggle(_Way.code),
                onCode: () async {
                  await Navigator.of(
                    context,
                  ).push(haloRoute(const PairCodeScreen(entering: true)));
                  if (mounted) await appState.refreshContacts();
                },
              ),
              const SizedBox(height: 12),

              // ---- somewhere else: a link
              _LinkCard(
                open: _open == _Way.link,
                onToggle: () => _toggle(_Way.link),
                uri: _uri,
                copies: _linkCopies,
                onCopy: _copyLink,
                onShare: _shareLink,
                onCard: () async {
                  if (_uri == null) return;
                  HapticFeedback.selectionClick();
                  await shareContactCard(
                    context: context,
                    haloId: appState.sessionId,
                    uri: _uri!,
                  );
                },
                onFile: () async {
                  if (_uri == null) return;
                  HapticFeedback.selectionClick();
                  await shareContactVcf(haloId: appState.sessionId, uri: _uri!);
                },
              ),
              const SizedBox(height: 12),

              // ---- a friend can vouch: its own row, not small print
              _WayCard(
                title: l10n.myKryfoWayIntro,
                line: l10n.myKryfoWayIntroLine,
                tile: _TileIcon(Icons.people_outline),
                open: _open == _Way.intro,
                onToggle: () => _toggle(_Way.intro),
                body: Text(
                  l10n.myKryfoAlreadyShareAFriend,
                  style: HaloType.sans(
                    size: 13,
                    color: HaloColors.text,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // ---- they told you an @name
              _NameCard(
                open: _open == _Way.name,
                onToggle: () => _toggle(_Way.name),
                ctrl: _handleCtrl,
                busy: _finding,
                onFind: _findHandle,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 8, 6, 0),
                child: Text(
                  l10n.myKryfoIfThisLinkEnds,
                  style: HaloType.mono(size: 10, color: HaloColors.text),
                ),
              ),
              const SizedBox(height: 12),

              // ---- the handle: a public front door, if you want one
              _HandleRow(
                handle: handle,
                copies: _handleCopies,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.of(context).push(haloRoute(const HandleScreen()));
                },
                onCopy: handle == null
                    ? null
                    : () {
                        HapticFeedback.selectionClick();
                        copySensitive('@$handle');
                        setState(() => _handleCopies++);
                        showHaloToast(context, l10n.myKryfoHandleCopied);
                      },
              ),

              // ---- they have no kryfo yet: last, so no card above moves
              if (!onDesktop && !appState.inDecoyView)
                ValueListenableBuilder<bool>(
                  valueListenable: shareReady,
                  builder: (context, ready, _) => ready
                      ? Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: _ShareWayCard(
                            onTap: () => openShareKryfo(context),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// the widest the page's cards get on a computer's window
const kWayCardMaxWidth = 560.0;

// the page's side margin: on a wide window the cards stay at a width that
// reads well, centred, and the list still scrolls edge to edge
double _side(double width) => onDesktop && width - 44 > kWayCardMaxWidth
    ? (width - kWayCardMaxWidth) / 2
    : 22;

/// the qr's side on a computer: a phone held up to the screen reads it
/// whole from a comfortable distance
const kDeskQrSide = 264.0;

// ---- the ways in ----

// a card that opens. the head is the outcome in serif with one plain line
// under it; the body is the mechanism, revealed with a size change and a
// fade rather than a rebuild.
class _WayCard extends StatelessWidget {
  final String title;
  final String line;
  // what stands in the small amber tile
  final Widget tile;
  final bool open;
  final VoidCallback onToggle;
  final Widget body;
  const _WayCard({
    required this.title,
    required this.line,
    required this.tile,
    required this.open,
    required this.onToggle,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return AnimatedContainer(
      duration: still ? Duration.zero : const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: open
              ? HaloColors.amber.withValues(alpha: 0.5)
              : HaloColors.line,
          width: open ? 0.8 : 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // the press ink needs a material above the card's painted box
          Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(16),
              highlightColor: HaloColors.amber.withValues(alpha: 0.06),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 14, 16),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: HaloColors.amberSoft,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: HaloColors.amber.withValues(alpha: 0.55),
                          width: 0.5,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: tile,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: HaloType.serif(
                              size: 19,
                              italic: true,
                              color: HaloColors.text,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            line,
                            style: HaloType.sans(
                              size: 12.5,
                              color: HaloColors.text,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: open ? 0.5 : 0,
                      duration: still
                          ? Duration.zero
                          : const Duration(milliseconds: 220),
                      curve: Curves.easeOutBack,
                      child: Icon(
                        Icons.expand_more_rounded,
                        size: 20,
                        color: HaloColors.text2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Unfold(
            open: open,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
              child: body,
            ),
          ),
        ],
      ),
    );
  }
}

// a way card that opens share kryfo instead of unfolding
class _ShareWayCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ShareWayCard({required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Material(
      color: HaloColors.surface2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: HaloColors.amber.withValues(alpha: 0.5),
          width: 0.8,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        highlightColor: HaloColors.amber.withValues(alpha: 0.06),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 14, 16),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: HaloColors.amberSoft,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: HaloColors.amber.withValues(alpha: 0.55),
                    width: 0.5,
                  ),
                ),
                alignment: Alignment.center,
                child: const _TileIcon(Icons.wifi_rounded),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.shareNoKryfoYet,
                      style: HaloType.serif(
                        size: 19,
                        italic: true,
                        color: HaloColors.text,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.shareGiveOffline,
                      style: HaloType.sans(
                        size: 12.5,
                        color: HaloColors.text,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.chevron_left
                    : Icons.chevron_right,
                size: 20,
                color: HaloColors.text2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// the tile's mark: an icon in amber
class _TileIcon extends StatelessWidget {
  final IconData icon;
  const _TileIcon(this.icon);
  @override
  Widget build(BuildContext context) =>
      Icon(icon, size: 18, color: HaloColors.amber);
}

class _QrCard extends StatelessWidget {
  final bool open;
  final VoidCallback onToggle;
  final String? uri;
  final VoidCallback onScan;
  const _QrCard({
    required this.open,
    required this.onToggle,
    required this.uri,
    required this.onScan,
  });

  @override
  Widget build(BuildContext context) {
    return _WayCard(
      title: l10n.myKryfoWayQr,
      line: l10n.myKryfoWayQrLine,
      tile: _TileIcon(Icons.qr_code_2_outlined),
      open: open,
      onToggle: onToggle,
      body: Column(
        children: [
          _QrFrame(uri: uri),
          const SizedBox(height: 14),
          Text(
            l10n.myKryfoPointYourPhonesAtShown,
            textAlign: TextAlign.center,
            style: HaloType.sans(size: 13, color: HaloColors.text, height: 1.5),
          ),
          // a 0.5.x phone reads this qr as an invalid link: this side
          // says why
          const SizedBox(height: 12),
          Text(
            l10n.pairCodeBothNeed06Shown,
            textAlign: TextAlign.center,
            style: HaloType.sans(size: 12, color: HaloColors.text),
          ),
          // no camera on a computer: they scan this one instead
          if (!onDesktop) ...[
            const SizedBox(height: 14),
            _Ghost(
              icon: Icons.center_focus_strong_outlined,
              label: l10n.myKryfoScanTheirsInstead,
              onTap: onScan,
            ),
          ],
        ],
      ),
    );
  }
}

class _CodeCard extends StatelessWidget {
  final bool open;
  final VoidCallback onToggle;
  final VoidCallback onCode;
  const _CodeCard({
    required this.open,
    required this.onToggle,
    required this.onCode,
  });

  @override
  Widget build(BuildContext context) {
    return _WayCard(
      title: l10n.myKryfoWayCode,
      line: l10n.myKryfoWayCodeLine,
      // digits are latin in every language
      tile: Text(
        '123',
        textDirection: TextDirection.ltr,
        textScaler: TextScaler.noScaling,
        style: HaloType.mono(
          size: 10.5,
          weight: FontWeight.w600,
          color: HaloColors.amberText,
        ),
      ),
      open: open,
      onToggle: onToggle,
      body: Column(
        children: [
          PairCodePanel(compact: true, makeLabel: l10n.myKryfoMakeACode),
          // a 0.5.x phone has no field for these eight digits: this side
          // says why
          const SizedBox(height: 12),
          Text(
            l10n.pairCodeBothNeed06Shown,
            textAlign: TextAlign.center,
            style: HaloType.sans(size: 12, color: HaloColors.text),
          ),
          const SizedBox(height: 14),
          // a code that can be shown needs somewhere to be typed in
          _Ghost(
            icon: Icons.dialpad_outlined,
            label: l10n.myKryfoTheyReadYouA,
            onTap: onCode,
          ),
        ],
      ),
    );
  }
}

class _LinkCard extends StatelessWidget {
  final bool open;
  final VoidCallback onToggle;
  final String? uri;
  final int copies;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onCard;
  final VoidCallback onFile;
  const _LinkCard({
    required this.open,
    required this.onToggle,
    required this.uri,
    required this.copies,
    required this.onCopy,
    required this.onShare,
    required this.onCard,
    required this.onFile,
  });

  @override
  Widget build(BuildContext context) {
    final ready = uri != null;
    final share = canShareOut;
    return _WayCard(
      title: l10n.myKryfoWayLink,
      line: l10n.myKryfoWayLinkLine,
      tile: _TileIcon(Icons.link),
      open: open,
      onToggle: onToggle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PressScale(
            scale: 0.98,
            haptic: false,
            onTap: ready ? onCopy : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: HaloColors.amber.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      ready ? uri! : l10n.myKryfoYourLinkAppearsOnce,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: HaloType.mono(
                        size: 9.5,
                        color: ready ? HaloColors.amberText : HaloColors.text,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  CopiedMark(copies: copies, color: HaloColors.amber),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.myKryfoTheLinkCarriesYour,
            style: HaloType.sans(
              size: 12,
              color: HaloColors.text,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          HaloPrimaryButton(
            label: share ? l10n.myKryfoSendTheLink : l10n.commonCopy,
            onTap: ready ? (share ? onShare : onCopy) : null,
          ),
          if (share) const SizedBox(height: 10),
          if (share)
            Row(
              children: [
                Expanded(
                  child: _Ghost(
                    icon: Icons.badge_outlined,
                    label: l10n.myKryfoAsACard,
                    sub: l10n.myKryfoAnImageWithThe,
                    onTap: ready ? onCard : null,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _Ghost(
                    icon: Icons.contact_page_outlined,
                    label: l10n.myKryfoAsAFile,
                    sub: l10n.myKryfoContactFile,
                    onTap: ready ? onFile : null,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// someone said "i'm @wren". one field, one button. the registry only ever
// sees the handle asked about.
class _NameCard extends StatelessWidget {
  final bool open;
  final VoidCallback onToggle;
  final TextEditingController ctrl;
  final bool busy;
  final VoidCallback onFind;
  const _NameCard({
    required this.open,
    required this.onToggle,
    required this.ctrl,
    required this.busy,
    required this.onFind,
  });

  @override
  Widget build(BuildContext context) {
    return _WayCard(
      title: l10n.myKryfoWayName,
      line: l10n.myKryfoWayNameLine,
      tile: _TileIcon(Icons.alternate_email),
      open: open,
      onToggle: onToggle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
            decoration: BoxDecoration(
              color: HaloColors.surface3,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: HaloColors.line, width: 0.5),
            ),
            // a handle is latin: the @ leads it in every language
            child: Row(
              textDirection: TextDirection.ltr,
              children: [
                Text(
                  '@',
                  style: HaloType.mono(size: 14, color: HaloColors.text),
                ),
                const SizedBox(width: 2),
                Expanded(
                  child: ShiftTapGuard(
                    controller: ctrl,
                    child: TextField(
                      textDirection: TextDirection.ltr,
                      controller: ctrl,
                      enableIMEPersonalizedLearning: false,
                      maxLength: 20,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => onFind(),
                      style: HaloType.mono(size: 14, color: HaloColors.text),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        counterText: '',
                        hintText: l10n.handleHintName,
                        hintStyle: HaloType.mono(
                          size: 14,
                          color: HaloColors.text3,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.myKryfoTheLookupAsksFor,
            style: HaloType.sans(
              size: 12,
              color: HaloColors.text,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          HaloPrimaryButton(
            label: busy ? l10n.myKryfoLooking : l10n.myKryfoFindThem,
            onTap: busy ? null : onFind,
          ),
        ],
      ),
    );
  }
}

// the qr assembles corner to corner once its frame has settled, so it reads
// as placed, not dumped
class _QrFrame extends StatelessWidget {
  final String? uri;
  const _QrFrame({required this.uri});

  @override
  Widget build(BuildContext context) {
    final side = onDesktop
        ? kDeskQrSide
        : MediaQuery.sizeOf(context).width - 22 * 2 - 18 * 2;
    final frame = Container(
      width: side,
      height: side,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: HaloColors.qrPaper,
        borderRadius: BorderRadius.circular(18),
      ),
      child: uri == null
          ? Center(
              child: Text(
                l10n.myKryfoYourAddressAppearsOnce,
                textAlign: TextAlign.center,
                style: HaloType.sans(size: 12, color: HaloColors.qrInk),
              ),
            )
          : QrWipe(
              child: QrImageView(
                data: uri!,
                version: QrVersions.auto,
                backgroundColor: HaloColors.qrPaper,
                eyeStyle: QrEyeStyle(
                  eyeShape: QrEyeShape.square,
                  color: HaloColors.qrInk,
                ),
                dataModuleStyle: QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: HaloColors.qrInk,
                ),
              ),
            ),
    );
    return onDesktop ? Center(child: frame) : frame;
  }
}

class _HandleRow extends StatelessWidget {
  final String? handle;
  final int copies;
  final VoidCallback onTap;
  final VoidCallback? onCopy;
  const _HandleRow({
    required this.handle,
    required this.copies,
    required this.onTap,
    this.onCopy,
  });
  @override
  Widget build(BuildContext context) {
    final claimed = handle != null;
    return PressScale(
      scale: 0.98,
      haptic: false,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 14, 16),
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: HaloColors.line, width: 0.5),
        ),
        child: Row(
          children: [
            Icon(Icons.alternate_email, size: 20, color: HaloColors.amber),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    claimed ? ltr('@$handle') : l10n.myKryfoAPublicHandle,
                    style: claimed
                        ? HaloType.mono(size: 16, color: HaloColors.text)
                        : HaloType.serif(
                            size: 19,
                            italic: true,
                            color: HaloColors.text,
                          ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    claimed ? l10n.myKryfoPutItInA : l10n.myKryfoANamePeopleCan,
                    style: HaloType.sans(
                      size: 12.5,
                      color: HaloColors.text,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            if (onCopy != null)
              IconButton(
                tooltip: l10n.commonCopy,
                onPressed: onCopy,
                icon: CopiedMark(
                  copies: copies,
                  size: 18,
                  color: HaloColors.text2,
                ),
              )
            else
              Icon(Icons.chevron_right, size: 20, color: HaloColors.text2),
          ],
        ),
      ),
    );
  }
}

class _Ghost extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? sub;
  final VoidCallback? onTap;
  const _Ghost({
    required this.icon,
    required this.label,
    this.sub,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    final on = onTap != null;
    return PressScale(
      scale: 0.97,
      haptic: false,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: HaloColors.surface3,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: HaloColors.line, width: 0.5),
        ),
        child: Row(
          mainAxisAlignment: sub == null
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 16,
              color: on ? HaloColors.amber : HaloColors.text3,
            ),
            const SizedBox(width: 9),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: HaloType.sans(
                      size: 13,
                      weight: FontWeight.w500,
                      color: on ? HaloColors.text : HaloColors.text3,
                    ),
                  ),
                  if (sub != null)
                    Text(
                      sub!,
                      style: HaloType.mono(size: 9.5, color: HaloColors.text),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
