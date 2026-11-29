// SPDX-License-Identifier: GPL-3.0-or-later
// profile screen: avatar, kryfo id, the supporter badge when a tier is set,
// and the gear into settings.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../store.dart';
import '../theme.dart';
import 'avatar_picker_screen.dart';
import '../desktop/desktop_mode.dart' show onDesktop;
import '../main.dart'
    show
        appState,
        linkedRole,
        ownShownId,
        session,
        showAddContact,
        AppStatePhotos,
        AppStateProfile,
        AppStateSession;
import '../photo_pick.dart';
import '../profile_photo.dart' show photoAddOffered, photoBook;
import '../widgets/face_view.dart';
import '../widgets/photo_sheet.dart';
import '../supporter.dart';
import '../widgets/tier_mark.dart';
import '../widgets/kryfo_avatar.dart';
import 'settings_screen.dart';
import 'donate_screen.dart';
import 'tip_screen.dart';
import 'my_kryfo_screen.dart';
import '../widgets/ease_size.dart';
import '../widgets/motion.dart' show haloRoute, kHouseCurve, kHouseTime;
import '../widgets/chat_parts.dart' show GrowSwap;
import 'handle_screen.dart' show HandleScreen;
import '../widgets/copied_mark.dart';
import '../widgets/halo_rows.dart';
import '../widgets/key_ring.dart' show hoverWash;
import '../widgets/press_scale.dart';
import '../widgets/unfold.dart';
import '../l10n/l10n.dart';
import '../wide/wide_pane.dart';
import '../wide/read_width.dart' show DeskPage;
import '../widgets/entrance.dart';
import '../share_offline/desk/desk_screens.dart' show openDeskShare;
import '../share_offline/share_pick_screen.dart'
    show openShareKryfo, shareReady, warmSharePack;

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onOpenSupport;
  const ProfileScreen({super.key, this.onOpenSupport});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  SupporterTier _tier = SupporterTier.none;
  bool _showSelf = false;
  bool _share = false;
  // bumped on each copy, so its row shows a tick for a moment
  int _idCopies = 0;
  int _onionCopies = 0;

  late final AnimationController _intro;
  late final AnimationController _pulse;
  final _entrance = Entrance();

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    // the badge glows a few times when it is shown, then rests
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _loadBadge();
    // whether this phone has a file it may hand out offline
    if (!onDesktop) warmSharePack();
    // a tip or a restore while this screen is up shows here at once
    badgeMoves.addListener(_loadBadge);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_intro.isAnimating || _intro.isCompleted) return;
    _entrance.play(context, _intro);
  }

  @override
  void dispose() {
    badgeMoves.removeListener(_loadBadge);
    _entrance.dispose();
    _intro.dispose();
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _loadBadge() async {
    final t = await loadSupporterTier(session.container);
    final self = await loadShowBadgeSelf(session.container);
    final share = await loadShareBadge(session.container);
    if (!mounted) return;
    setState(() {
      _tier = t;
      _showSelf = self;
      _share = share;
    });
    _glow();
  }

  void _glow() {
    if (_tier == SupporterTier.none || !mounted) return;
    if (MediaQuery.disableAnimationsOf(context)) return;
    // three pulses out and back, ending where it started
    _pulse.repeat(reverse: true, count: 6);
  }

  void _copy(String text, String what, {bool onion = false}) {
    copySensitive(text);
    HapticFeedback.selectionClick();
    setState(() => onion ? _onionCopies++ : _idCopies++);
    showHaloToast(context, l10n.profileCopied(what));
  }

  // a child that fades and slides up, delayed by [order] so sections stagger
  Widget _reveal(int order, Widget child) {
    final start = (order * 0.12).clamp(0.0, 0.8);
    final anim = CurvedAnimation(
      parent: _intro,
      curve: Interval(start, 1.0, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (_, c) => Opacity(
        opacity: anim.value,
        child: Transform.translate(
          offset: Offset(0, (1 - anim.value) * 16),
          child: c,
        ),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final id = ownShownId;
    final hasBadge = _tier != SupporterTier.none;

    return Scaffold(
      backgroundColor: HaloColors.surface,
      appBar: AppBar(
        backgroundColor: HaloColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: HaloColors.text2),
        title: Text(
          l10n.profileProfile,
          style: HaloType.serif(size: 18, italic: true, color: HaloColors.text),
        ),
        actions: [
          // 6 in from the end: the round keeps about 8 px off the edge
          Padding(
            padding: const EdgeInsetsDirectional.only(end: kGearInset),
            child: _GearButton(
              onPressed: () => deskPush(context, haloRoute(SettingsScreen())),
            ),
          ),
        ],
      ),
      body: DeskPage(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 4, 22, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _reveal(0, _head(id, hasBadge)),
                const SizedBox(height: 26),

                _reveal(1, _Section(l10n.profileIdentity)),
                _reveal(
                  1,
                  _Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _CopyRow(
                          onTap: () => _copy(id, l10n.profileKryfoId),
                          copies: _idCopies,
                          child: Text(
                            id.isEmpty ? '...' : id,
                            style: HaloType.mono(
                              size: 16,
                              color: HaloColors.warm,
                            ),
                          ),
                        ),
                        if (appState.sessionOnion.isNotEmpty) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Container(
                              height: 0.5,
                              color: HaloColors.line,
                            ),
                          ),
                          _CopyRow(
                            onTap: () => _copy(
                              appState.sessionOnion,
                              l10n.profileOnionAddress,
                              onion: true,
                            ),
                            copies: _onionCopies,
                            child: Text(
                              appState.sessionOnion,
                              style: HaloType.mono(
                                size: 10.5,
                                color: HaloColors.text,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                        // the @name: offered while there is none, the way to
                        // it once held. not in the decoy or on a linked device
                        if (!linkedRole && !appState.inDecoyView)
                          ListenableBuilder(
                            listenable: appState,
                            builder: (context, _) => GrowSwap(
                              alignment: Alignment.topCenter,
                              child: _NameRow(
                                key: ValueKey(appState.myHandle ?? ''),
                                handle: appState.myHandle,
                                onTap: () => deskPush(
                                  context,
                                  haloRoute(const HandleScreen()),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // a tier read after the intro grows in rather than
                // pushing the sections under it down at once
                Unfold(
                  open: hasBadge,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _reveal(2, _Section(l10n.profileSupporterBadge)),
                      _reveal(
                        2,
                        HaloGroup(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  _badgePill(_tier, glow: true),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      l10n.profileYouAreAThank(tierKey(_tier)),
                                      style: HaloType.sans(
                                        size: 13,
                                        color: HaloColors.text,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // the switch flips at once; the save follows
                            HaloRow(
                              icon: Icons.verified_outlined,
                              label: l10n.profileShowMyBadge,
                              hint: l10n.profileOnMyOwnScreens,
                              toggled: _showSelf,
                              onTap: () {
                                final v = !_showSelf;
                                setState(() => _showSelf = v);
                                if (v) _glow();
                                saveShowBadgeSelf(v, session.container);
                              },
                            ),
                            HaloRow(
                              icon: Icons.people_outline,
                              label: l10n.profileLetContactsSeeIt,
                              hint: l10n.profileOffByDefault,
                              toggled: _share,
                              onTap: () {
                                final v = !_share;
                                setState(() => _share = v);
                                saveShareBadge(v, session.container);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),

                // the code, the invite and adding are the phone's on a
                // linked device. a linked computer keeps share kryfo
                // offline: the app file holds nothing private
                if (!linkedRole || onDesktop) ...[
                  _reveal(3, _Section(l10n.profileShareConnect)),
                  // the same rows as settings: one surface, a tile per row
                  _reveal(
                    3,
                    ValueListenableBuilder<bool>(
                      valueListenable: shareReady,
                      builder: (context, ready, _) => HaloGroup(
                        children: [
                          if (!linkedRole) ...[
                            HaloRow(
                              icon: Icons.qr_code_2_outlined,
                              label: l10n.profileMyKryfoCode,
                              onTap: () => deskPush(
                                context,
                                haloRoute(const MyKryfoScreen()),
                              ),
                            ),
                            HaloRow(
                              icon: Icons.person_add_outlined,
                              label: l10n.profileAddContact,
                              onTap: () => showAddContact(context),
                            ),
                          ],
                          // the decoy hands nothing out
                          if ((ready || onDesktop) && !appState.inDecoyView)
                            HaloRow(
                              icon: Icons.wifi_rounded,
                              label: l10n.shareOfflineRow,
                              hint: l10n.shareOfflineRowHint,
                              onTap: () => onDesktop
                                  ? openDeskShare(context)
                                  : openShareKryfo(context),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                // the play build's way is a tip through google play, and its
                // words never name another. a linked computer asks for none:
                // its tier would be the phone's again at the next sync
                if (linkedRole)
                  const SizedBox.shrink()
                else if (kPlayBuild) ...[
                  _reveal(4, _Section(l10n.tipsTitle)),
                  _reveal(
                    4,
                    _SupportCard(
                      label: l10n.tipsProfileCard,
                      onTap:
                          widget.onOpenSupport ??
                          () => deskPush(context, haloRoute(const TipScreen())),
                    ),
                  ),
                ] else ...[
                  _reveal(
                    4,
                    _Section(
                      hasBadge
                          ? l10n.profileGiveAgain
                          : l10n.profileSupportKryfo,
                    ),
                  ),
                  _reveal(
                    4,
                    _SupportCard(
                      label: hasBadge
                          ? l10n.profileKryfoRunsOnWhat
                          : l10n.profileKeepKryfoIndependent,
                      onTap:
                          widget.onOpenSupport ??
                          () => deskPush(
                            context,
                            haloRoute(const DonateScreen()),
                          ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  // your photo or face: a photo from the camera or the gallery, a drawn
  // face, a larger look, or the photo off again
  Future<void> _faceTapped(String id) async {
    final has = photoBook.has(id);
    final add = photoAddOffered(desktop: onDesktop);
    // nothing to choose but the faces: straight to them
    if (!add && !has) return _openFaces();
    final c = await showPhotoSheet(
      context,
      title: l10n.photoYourPhoto,
      line: l10n.photoYourPhotoLine,
      seed: id.isEmpty ? 'kryfo' : id,
      choice: appState.myAvatar,
      add: add,
      has: has,
      faces: true,
    );
    if (!mounted || c == null) return;
    switch (c) {
      case PhotoChoice.faces:
        await _openFaces();
      case PhotoChoice.view:
        await openFace(context, id, label: l10n.photoYourPhoto);
      case PhotoChoice.remove:
        HapticFeedback.mediumImpact();
        await appState.removeMyPhoto();
      case PhotoChoice.camera || PhotoChoice.gallery:
        final at = session;
        final r = await pickProfilePhoto(
          context,
          camera: c == PhotoChoice.camera,
          got: (photo) async {
            // a lock or another pin meanwhile: it goes nowhere
            if (!session.holdsSame(at, vault: false)) return;
            if (!await appState.setMyPhoto(photo) && mounted) {
              showHaloToast(context, l10n.photoCouldNotUse);
            }
          },
        );
        if (r == PhotoPicked.unclean && mounted) {
          showHaloToast(context, l10n.photoCouldNotUse);
        }
    }
    if (mounted) setState(() {});
  }

  Future<void> _openFaces() async {
    await deskPush(context, haloRoute(const AvatarPickerScreen()));
    if (mounted) setState(() {});
  }

  // the face, on a soft amber glow, and the name under it
  Widget _head(String id, bool hasBadge) {
    // the photo book keeps my photo under the session's own id, which on a
    // linked computer is not the name it shows
    final photoId = appState.sessionId;
    return Column(
      children: [
        ScaleTransition(
          scale: CurvedAnimation(
            parent: _intro,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOutBack),
          ),
          child: PressScale(
            label: l10n.photoYourPhoto,
            scale: 0.95,
            onTap: () => _faceTapped(photoId),
            child: SizedBox(
              width: 150,
              height: 132,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 132,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          HaloColors.amber.withValues(alpha: 0.16),
                          HaloColors.amber.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: HaloColors.amber.withValues(alpha: 0.35),
                        width: 1,
                      ),
                    ),
                    child: KryfoAvatar(
                      seed: photoId.isEmpty ? 'kryfo' : photoId,
                      size: 96,
                      choice: appState.myAvatar,
                    ),
                  ),
                  PositionedDirectional(
                    end: 26,
                    bottom: 14,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: HaloColors.amber,
                        border: Border.all(
                          color: HaloColors.surface,
                          width: 2.5,
                        ),
                      ),
                      child: Icon(
                        Icons.edit,
                        size: 13,
                        color: HaloColors.onAmber,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // the three words are the name
            Flexible(
              child: Text(
                id,
                textAlign: TextAlign.center,
                style: HaloType.mono(size: 16, color: HaloColors.warm),
              ),
            ),
            // the pill pops in on the house curve and out again
            EaseSize(
              child: AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : kHouseTime,
                switchInCurve: kHouseCurve,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (c, a) => FadeTransition(
                  opacity: a,
                  child: ScaleTransition(scale: a, child: c),
                ),
                child: hasBadge && _showSelf
                    ? Padding(
                        key: const ValueKey('pill'),
                        padding: const EdgeInsetsDirectional.only(start: 8),
                        child: _badgePill(_tier, glow: true),
                      )
                    : const SizedBox.shrink(key: ValueKey('none')),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _badgePill(SupporterTier t, {bool glow = false}) {
    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: HaloColors.amberSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HaloColors.amber.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TierMark(tier: t, color: HaloColors.amberText, size: 10),
          const SizedBox(width: 4),
          Text(
            tierLabel(t),
            style: HaloType.mono(size: 10, color: HaloColors.amberText),
          ),
        ],
      ),
    );
    if (!glow) return pill;
    return AnimatedBuilder(
      animation: _pulse,
      builder: (_, child) {
        final g = 0.25 + (_pulse.value * 0.45);
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: HaloColors.amber.withValues(alpha: g * 0.5),
                blurRadius: 8 + (_pulse.value * 8),
                spreadRadius: -2,
              ),
            ],
          ),
          child: child,
        );
      },
      child: pill,
    );
  }
}

// one copyable line: the whole row takes the tap, tints while pressed and
// shows a tick once it has copied
class _CopyRow extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final int copies;
  const _CopyRow({
    required this.child,
    required this.onTap,
    required this.copies,
  });
  @override
  State<_CopyRow> createState() => _CopyRowState();
}

class _CopyRowState extends State<_CopyRow> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: still
              ? Duration.zero
              : Duration(milliseconds: _down ? 60 : 220),
          curve: Curves.easeOut,
          color: HaloColors.amber.withValues(alpha: _down ? 0.07 : 0),
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 12, 14),
          child: Row(
            children: [
              Expanded(child: widget.child),
              const SizedBox(width: 10),
              CopiedMark(copies: widget.copies),
            ],
          ),
        ),
      ),
    );
  }
}

// the @name in the identity card, under a hairline: amber words that offer
// one, or the @name held and a way to its page
class _NameRow extends StatelessWidget {
  final String? handle;
  final VoidCallback onTap;
  const _NameRow({super.key, required this.handle, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final h = handle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(height: 0.5, color: HaloColors.line),
        ),
        PressScale(
          scale: 0.99,
          onTap: onTap,
          label: h == null ? l10n.nameOfferTitle : ltr('@$h'),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 13, 12, 13),
            child: Row(
              children: [
                Icon(
                  h == null ? Icons.badge : Icons.alternate_email,
                  size: 21,
                  color: HaloColors.amber,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        h == null ? l10n.nameOfferTitle : ltr('@$h'),
                        style: h == null
                            ? HaloType.sans(
                                size: 15,
                                weight: FontWeight.w600,
                                color: HaloColors.amberText,
                              )
                            : HaloType.mono(size: 14, color: HaloColors.text),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        h == null ? l10n.nameOfferLine : l10n.nameOfferYours,
                        style: HaloType.sans(
                          size: 12.5,
                          color: HaloColors.text,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: HaloColors.text2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// a section's surface
class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HaloColors.line, width: 0.5),
      ),
      child: child,
    );
  }
}

// the way to support, warmer than the rows around it
class _SupportCard extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _SupportCard({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return PressScale(
      scale: 0.98,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [
              HaloColors.amber.withValues(alpha: 0.16),
              HaloColors.amber.withValues(alpha: 0.06),
            ],
          ),
          border: Border.all(
            color: HaloColors.amber.withValues(alpha: 0.45),
            width: 0.8,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [HaloColors.amber, HaloColors.amberDeep],
                ),
              ),
              child: TierMark(
                tier: SupporterTier.guardian,
                color: HaloColors.onAmber,
                size: 16,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: HaloType.serif(
                  size: 16,
                  weight: FontWeight.w500,
                  color: HaloColors.text,
                  height: 1.25,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: HaloColors.amber, size: 20),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String label;
  const _Section(this.label);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(2, 0, 0, 10),
      child: Text(
        label,
        style: HaloType.mono(size: 10, color: HaloColors.text),
      ),
    );
  }
}

/// the settings gear's round ground on a touch screen, and its glyph
const kGearRound = 44.0;
const kGearIcon = 28.0;

/// how far the gear sits in from the bar's end
const kGearInset = 6.0;

/// the header's gear in the words' full colour on a soft round, like a
/// header button. the box around it keeps the plain icon button's 48, so
/// the bar keeps its height: a 44 round on a touch screen, 40 under a
/// computer's compact density
class _GearButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _GearButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final d = Theme.of(context).visualDensity.baseSizeAdjustment.dx;
    final ink = HaloColors.text;
    return IconButton(
      tooltip: l10n.commonSettings,
      iconSize: kGearIcon,
      padding: EdgeInsets.zero,
      style: IconButton.styleFrom(
        fixedSize: Size.square(kGearRound + d / 2),
        backgroundColor: HaloColors.surface3,
        foregroundColor: ink,
        highlightColor: ink.withValues(alpha: 0.12),
        hoverColor: hoverWash(),
        focusColor: ink.withValues(alpha: 0.12),
      ),
      icon: Icon(Icons.settings_outlined, color: ink),
      onPressed: onPressed,
    );
  }
}
