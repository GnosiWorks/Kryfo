// SPDX-License-Identifier: GPL-3.0-or-later
// one place for a person. the face and the three words, our name for them,
// how far we trust them, the media we shared, and the things you can do to
// the chat.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../contact_name.dart' show handleFor, shownName;
import '../chat_shots.dart' show ChatShots, ShotsPacer;
import '../contact_status.dart';
import '../devchat/dev_key.dart' show isDevChat;
import '../lock_state.dart' show lockState;
import '../widgets/tier_mark.dart';
import '../supporter.dart' show SupporterTier, tierLabel, tierOf;
import '../main.dart'
    show
        ownDeleteLine,
        ownBlockLine,
        linkedRole,
        appState,
        session,
        sessionQuiet,
        AppStateOutbox,
        AppStateHeal,
        AppStateMessages,
        AppStateScreen,
        AppStateContacts,
        AppStateSession,
        AppStatePhotos,
        AppStateRefresh,
        kNameShown,
        nameAsks,
        nameCheckOf;
import '../desktop/desktop_mode.dart' show onDesktop;
import '../photo_pick.dart';
import '../picture_lock.dart' show picturesShut;
import '../profile_photo.dart' show photoAddOffered, photoBook;
import '../theme.dart';
import '../widgets/face_view.dart';
import '../widgets/photo_sheet.dart';
import '../translate/auto_translate_row.dart';
import '../translate/hub_live.dart' show translationHubIfOn;
import '../widgets/halo_buttons.dart';
import '../widgets/halo_hero.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/hidden_mark.dart';
import '../widgets/kryfo_avatar.dart';
import '../widgets/motion.dart'
    show haloRoute, kHouseCurve, kHouseTime, motionStill;
import '../widgets/halo_rows.dart';
import '../widgets/page_head.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/stagger_in.dart';
import '../widgets/press_scale.dart';
import '../widgets/ease_size.dart';
import '../widgets/route_settled.dart';
import '../widgets/shared_media.dart';
import '../widgets/swap.dart';
import 'home_screen.dart' show ContactPreview;
import 'key_verification_screen.dart';
import '../widgets/key_held.dart';
import '../widgets/not_them.dart';
import 'vouchers_sheet.dart';
import '../widgets/confirm_sheet.dart';
import '../widgets/owned_text.dart';
import '../l10n/l10n.dart';
import '../widgets/shift_tap_guard.dart';
import '../wide/read_width.dart' show DeskPage;

/// the name we give a contact. '' to clear it, null when dismissed
@visibleForTesting
Future<String?> showRenameSheet(
  BuildContext context, {
  required String initial,
  required String haloId,
}) => showHaloSheet<String>(
  context,
  scroll: true,
  builder: (_) => OwnedText(
    initial: initial,
    builder: (ctx, ctrl) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 12),
              Text(
                l10n.contactYourNameForThem,
                style: HaloType.serif(size: 20, color: HaloColors.text),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.contactStaysOnThisPhoneShown,
                style: HaloType.sans(size: 12.5, color: HaloColors.text),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: HaloColors.surface3,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: HaloColors.line, width: 0.5),
                ),
                child: ShiftTapGuard(
                  controller: ctrl,
                  child: TextField(
                    controller: ctrl,
                    enableIMEPersonalizedLearning: false,
                    autofocus: true,
                    textCapitalization: TextCapitalization.none,
                    onSubmitted: (s) => Navigator.pop(ctx, s),
                    style: HaloType.sans(size: 15, color: HaloColors.text),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: haloId,
                      hintStyle: HaloType.mono(
                        size: 13,
                        color: HaloColors.text3,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: HaloGhostButton(
                      quiet: true,
                      label: l10n.contactClear,
                      onTap: () => Navigator.pop(ctx, ''),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: HaloPrimaryButton(
                      label: l10n.commonSave,
                      onTap: () => Navigator.pop(ctx, ctrl.text),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  ),
);

// what a person's page reads, read once
typedef _InfoRead = ({
  Map<String, Object?>? c,
  List<Map<String, Object?>> vs,
  SharedLists shared,
  int? since,
  bool held,
  bool mine,
  int? heal,
});

Future<_InfoRead> _readInfo(String id) async {
  final results = await Future.wait([
    session.getContact(id),
    session.vouchesFor(id),
    session.mediaFor(id),
    session.firstMessageAt(id),
    keyHeldShown(id),
    appState.photosOfContact(id),
    healHoldShown(id),
  ]);
  final held = results[4] as bool;
  final photos =
      results[5] as ({Uint8List? mine, Uint8List? theirs, int theirVer});
  return (
    c: results[0] as Map<String, Object?>?,
    vs: results[1] as List<Map<String, Object?>>,
    // a file that went missing draws as nothing; no stat per file up front
    shared: await sortSharedSoon(results[2] as List<Map<String, Object?>>),
    since: results[3] as int?,
    held: held,
    mine: photos.mine != null,
    heal: held ? results[6] as int? : null,
  );
}

// read just before the page slides in, taken by it on its first frame.
// one person at a time, and gone at the lock with the pictures
final Map<String, (_InfoRead, DateTime)> _infoWarm = {};
bool _warmHooked = false;

void _forgetWarmAtLock() {
  if (picturesShut.value) _infoWarm.clear();
}

// kept for the page about to open, unless the lock went up meanwhile
void _keepWarm(String haloId, _InfoRead r) {
  if (picturesShut.value) return;
  if (!_warmHooked) {
    _warmHooked = true;
    picturesShut.addListener(_forgetWarmAtLock);
  }
  _infoWarm
    ..clear()
    ..[haloId] = (r, DateTime.now());
}

@visibleForTesting
Set<String> get contactInfoWarmIds => _infoWarm.keys.toSet();

@visibleForTesting
void keepContactInfoWarmForTest(String haloId) => _keepWarm(haloId, (
  c: null,
  vs: const [],
  shared: const SharedLists(),
  since: null,
  held: false,
  mine: false,
  heal: null,
));

/// a person's page read before it opens, so it is drawn as it is from its
/// first frame and nothing on it moves after. given up on after [most]:
/// the page then reads it itself
Future<void> warmContactInfo(
  String haloId, {
  Duration most = const Duration(milliseconds: 450),
}) async {
  try {
    _keepWarm(haloId, await _readInfo(haloId).timeout(most));
  } catch (_) {
    // slow or unreadable: the page reads it as it opens
  }
}

class ContactScreen extends StatefulWidget {
  final String haloId;
  final String avatarSeed;
  final int? face;
  // the name the opening page shows, for the first frame
  final String? nickname;
  // the key the chat already holds, for the safety number page
  final String peerXPub;
  // a support chat on his phone: it came through the developer chat
  final bool support;
  const ContactScreen({
    super.key,
    required this.haloId,
    required this.avatarSeed,
    required this.peerXPub,
    this.face,
    this.nickname,
    this.support = false,
  });
  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _scroll = ScrollController();
  Map<String, Object?>? _c;
  List<String> _voucherNames = const [];
  int? _since;
  SharedLists _shared = const SharedLists();
  // the first read is in: until then the list's own row stands in
  bool _loaded = false;
  // what the chat list already knows about them, for the first frame
  late final ContactPreview? _seen = appState.contacts
      .where((c) => c.haloId == widget.haloId)
      .firstOrNull;
  // a switch moves on the tap; the write follows behind it
  bool? _mutedNow;
  bool? _pinnedNow;
  // verified under one key, holding another now: nothing goes to them
  bool _held = false;
  // a heal holds them, not a new key (heal.dart's line kind)
  int? _healHold;
  // a photo you set for them, on this phone only
  bool _mine = false;
  bool? _shotsNow;
  // the chat's media is here too: held while the chat blocks, from what
  // the list knows before the first read
  late final _shotsHold = ShotsPacer(appState.forceSecure);
  // read as the page opens: a change after that reads the rows again
  int _rev = 0;
  // the safety number asked for on this visit, the first to their page.
  // decided once, on the first read
  bool _compare = false;
  bool _compareRead = false;

  ChatShots get _shots => ChatShots.ofRow(_c, quiet: sessionQuiet);

  @override
  void initState() {
    super.initState();
    _shotsHold.want(appState.shotsBlocksChat(widget.haloId), now: true);
    _rev = appState.chatRevOf(widget.haloId);
    appState.addListener(_changed);
    // read just before it opened: drawn whole from the first frame
    final warm = _infoWarm.remove(widget.haloId);
    if (warm != null &&
        DateTime.now().difference(warm.$2) < const Duration(seconds: 3)) {
      _apply(warm.$1);
    }
    // read once the page is in: nothing it reads stalls the slide
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await routeSettled(context);
      if (mounted) unawaited(_load());
    });
  }

  // a change from their phone shows here while the page is open
  void _changed() {
    final rev = appState.chatRevOf(widget.haloId);
    if (rev == _rev) return;
    _rev = rev;
    _load();
  }

  @override
  void deactivate() {
    _shotsHold.release();
    super.deactivate();
  }

  @override
  void activate() {
    super.activate();
    _shotsHold.want(_shots.blocking, now: true);
  }

  @override
  void dispose() {
    appState.removeListener(_changed);
    _shotsHold.release();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _setShots(bool on) async {
    HapticFeedback.selectionClick();
    setState(() => _shotsNow = on);
    await appState.setChatShots(widget.haloId, on);
    await _load();
    if (!mounted) return;
    // this phone's own tap: at once either way
    _shotsHold.want(_shots.blocking, now: true);
    setState(() => _shotsNow = null);
  }

  Future<void> _load() async {
    final r = await _readInfo(widget.haloId);
    final compare = await _compareOnce(r.c, r.held);
    if (!mounted) return;
    setState(() {
      _apply(r);
      if (compare) _compare = true;
    });
    _shotsHold.want(_shots.blocking);
  }

  void _apply(_InfoRead r) {
    _c = r.c;
    _voucherNames = [
      for (final v in r.vs)
        (v['nickname'] as String?) ?? v['voucher_id'] as String,
    ];
    _shared = r.shared;
    _since = r.since;
    _held = r.held;
    _healHold = r.heal;
    _mine = r.mine;
    _loaded = true;
  }

  // the first visit to the page of someone added by a code or a link, or
  // taken in from a request, asks once for the safety number. the button
  // under the page reaches it after that. no key held, no number to show
  Future<bool> _compareOnce(Map<String, Object?>? c, bool held) async {
    if (_compareRead || c == null) return false;
    _compareRead = true;
    if (!nameAsks(c) ||
        (nameCheckOf(c) & kNameShown) != 0 ||
        held ||
        (c['key_changed'] as num?)?.toInt() == 1 ||
        (c['blocked'] as num?)?.toInt() == 1 ||
        widget.support ||
        isDevChat(widget.haloId)) {
      return false;
    }
    try {
      if (await session.heldKey(widget.haloId) == null) return false;
      await session.setNameCheck(widget.haloId, nameCheckOf(c) | kNameShown);
      return true;
    } catch (e) {
      return false;
    }
  }

  // a photo for them from the camera or the gallery, or yours taken off
  Future<void> _photoTapped() async {
    final id = widget.haloId;
    final c = await showPhotoSheet(
      context,
      title: l10n.photoForThem(_name),
      line: l10n.photoOnlyHereLineShown,
      seed: widget.avatarSeed,
      choice: widget.face ?? (_c?['avatar'] as num?)?.toInt(),
      add: photoAddOffered(desktop: onDesktop),
      has: _mine,
      // a chat that blocks screenshots shows the face, so nothing to look at
      look: _mine && faceOpens(id),
    );
    if (!mounted || c == null) return;
    switch (c) {
      case PhotoChoice.view:
        await openFace(context, id, label: l10n.photoOf(_name));
      case PhotoChoice.remove:
        HapticFeedback.mediumImpact();
        await appState.setContactPhoto(id, null);
        if (mounted) setState(() => _mine = false);
      case PhotoChoice.camera || PhotoChoice.gallery:
        final at = session;
        final r = await pickProfilePhoto(
          context,
          camera: c == PhotoChoice.camera,
          got: (photo) async {
            // a lock or another pin meanwhile: it goes nowhere
            if (!session.holdsSame(at)) return;
            final kept = await appState.setContactPhoto(id, photo);
            if (!mounted) return;
            if (kept) {
              setState(() => _mine = true);
            } else {
              showHaloToast(context, l10n.photoCouldNotUse);
            }
          },
        );
        if (r == PhotoPicked.unclean && mounted) {
          showHaloToast(context, l10n.photoCouldNotUse);
        }
      case PhotoChoice.faces:
        break;
    }
  }

  bool _flag(String k) {
    final c = _c;
    if (c != null) return (c[k] as int? ?? 0) == 1;
    final s = _seen;
    return switch (k) {
      'verified' => s?.verified ?? false,
      'blocked' => s?.blocked ?? false,
      'muted' => s?.muted ?? false,
      'pinned' => s?.pinned ?? false,
      _ => false,
    };
  }

  String? get _nickname => _c != null
      ? _c!['nickname'] as String?
      : widget.nickname ?? _seen?.nickname;
  String get _name => shownName(widget.haloId, _nickname);
  // where the page proves who they are: your name for them or their words,
  // never an @name, which can change owner
  String get _idName => _nickname ?? widget.haloId;

  Future<void> _openShared(SharedTab tab) => openShared(
    context,
    chatId: widget.haloId,
    title: _name,
    start: tab,
    blocking: _shots.blocking,
  );

  Future<void> _setMuted(bool on) async {
    HapticFeedback.selectionClick();
    setState(() => _mutedNow = on);
    if (on) {
      await appState.mute(widget.haloId);
    } else {
      await appState.unmute(widget.haloId);
    }
    await _load();
    if (mounted) setState(() => _mutedNow = null);
  }

  Future<void> _setPinned(bool on) async {
    HapticFeedback.selectionClick();
    setState(() => _pinnedNow = on);
    await session.setContactPinned(widget.haloId, on);
    await appState.refreshContacts();
    await _load();
    if (mounted) setState(() => _pinnedNow = null);
  }

  Future<void> _rename() async {
    final v = await showRenameSheet(
      context,
      initial: _c?['nickname'] as String? ?? '',
      haloId: widget.haloId,
    );
    if (v == null) return;
    final t = v.trim();
    await session.setNickname(widget.haloId, t.isEmpty ? null : t);
    await appState.refreshContacts();
    HapticFeedback.selectionClick();
    await _load();
  }

  Future<void> _checkNumber(bool verified, {bool notThem = false}) async {
    await Navigator.of(context).push(
      haloRoute(
        KeyVerificationScreen(
          peerHaloId: widget.haloId,
          peerName: _idName,
          myXpub: appState.sessionXPub,
          peerXpub: widget.peerXPub,
          initialVerified: verified,
          notThemOpen: notThem,
        ),
      ),
    );
    // a heal's hold ends once the number was looked at
    if (_healHold != null) await appState.releaseHealHold(widget.haloId);
    await _load();
    if (!_held) unawaited(appState.drainOutbox());
  }

  Future<void> _acceptNewKey() async {
    if (_healHold != null) {
      // a heal's way out: the mark stays, sending goes on
      HapticFeedback.mediumImpact();
      await appState.releaseHealHold(widget.haloId);
    } else if (!await acceptNewKeyAsked(context, widget.haloId, _idName)) {
      return;
    }
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    final verified = _flag('verified');
    final blocked = _flag('blocked');
    final muted = _mutedNow ?? _flag('muted');
    final pinned = _pinnedNow ?? _flag('pinned');
    final accepted = c == null || (c['accepted'] as int? ?? 1) == 1;
    final hidden = session.isHidden(widget.haloId);
    final status = contactStatusLine(
      verified: verified,
      voucherNames: _voucherNames,
      blocked: blocked,
      accepted: accepted,
    );
    final statusColor = blocked
        ? HaloColors.rose
        : verified
        ? HaloColors.green
        : _voucherNames.isNotEmpty
        ? HaloColors.amber
        : HaloColors.text;
    final note = c?['note'] as String?;
    // the tier they share, as their last message carried it
    final badge = c != null
        ? c['supporter_badge'] as String?
        : _seen?.supporterBadge;
    final still = motionStill(context);
    return Scaffold(
      backgroundColor: HaloColors.surface,
      appBar: AppBar(
        backgroundColor: HaloColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: HaloColors.text2),
        // the name comes up here once the big one has scrolled away
        title: HeadTitle(controller: _scroll, title: _name, from: 170),
        bottom: HeadLine(controller: _scroll),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Row(
            children: [
              Expanded(
                child: HaloPrimaryButton(
                  label: l10n.contactMessage,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HaloGhostButton(
                  label: verified
                      ? l10n.contactKeysVerified
                      : l10n.contactVerifyKeys,
                  onTap: () => _checkNumber(verified),
                ),
              ),
            ],
          ),
        ),
      ),
      body: DeskPage(
        child: ListView(
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: staggerAllIn(context, [
            ParallaxHead(
              controller: _scroll,
              child: Center(
                child: Column(
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: still ? 1 : 0.9, end: 1),
                      duration: kHouseTime,
                      curve: kHouseCurve,
                      builder: (_, v, child) =>
                          Transform.scale(scale: v, child: child),
                      // a photo opens larger, with nothing to save or share
                      child: ListenableBuilder(
                        listenable: photoBook,
                        builder: (context, child) =>
                            faceOpens(widget.avatarSeed)
                            ? PressScale(
                                label: l10n.photoView,
                                scale: 0.96,
                                onTap: () => openFace(
                                  context,
                                  widget.avatarSeed,
                                  label: l10n.photoOf(_name),
                                  tag: 'face-${widget.avatarSeed}',
                                  radius: 48,
                                ),
                                child: child!,
                              )
                            : child!,
                        child: HaloHero(
                          tag: 'face-${widget.avatarSeed}',
                          child: KryfoAvatar(
                            seed: widget.avatarSeed,
                            size: 96,
                            choice:
                                widget.face ?? (c?['avatar'] as num?)?.toInt(),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    PressScale(
                      onTap: _rename,
                      scale: 0.97,
                      haptic: false,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              _name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: HaloType.serif(
                                size: 26,
                                weight: FontWeight.w300,
                                color: HaloColors.text,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.edit_outlined,
                            size: 15,
                            color: HaloColors.text3,
                          ),
                        ],
                      ),
                    ),
                    // the names rule: their @name under a name you gave.
                    // the words sit with the safety number, below
                    if (_nickname != null &&
                        handleFor(widget.haloId) != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        '@${handleFor(widget.haloId)}',
                        style: HaloType.sans(
                          size: 14,
                          weight: FontWeight.w500,
                          color: HaloColors.text,
                        ),
                      ),
                    ],

                    EaseSize(
                      child: badge != null
                          ? Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: _Badge(tier: tierOf(badge)),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                    // a new status rises in over the last, and the note eases
                    // in once it loads instead of shoving the page down
                    EaseSize(
                      child: status != null
                          ? Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: RiseSwap(
                                alignment: Alignment.center,
                                child: Text(
                                  status,
                                  key: ValueKey(status),
                                  textAlign: TextAlign.center,
                                  style: HaloType.mono(
                                    size: 11,
                                    color: statusColor,
                                    letter: 0.04,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                    EaseSize(
                      child: note != null && note.isNotEmpty
                          ? Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Text(
                                note,
                                textAlign: TextAlign.center,
                                style: HaloType.serif(
                                  size: 14,
                                  italic: true,
                                  color: HaloColors.text,
                                ),
                              ),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
                ),
              ),
            ),
            // held: the notice and its two ways out, under the status
            EaseSize(
              child: FadeSwap(
                child: _held && !blocked
                    ? KeyHeldCard(
                        // a heal's card and a new key's card cross
                        key: ValueKey('held_${_healHold ?? 'key'}'),
                        peerName: _idName,
                        healKind: _healHold,
                        margin: const EdgeInsets.only(top: 18),
                        onCheck: () => _checkNumber(verified),
                        onAccept: _acceptNewKey,
                      )
                    : const SizedBox(
                        key: ValueKey('held_none'),
                        width: double.infinity,
                      ),
              ),
            ),
            // asked once, on the first visit: the number says who they are
            EaseSize(
              child: FadeSwap(
                child: _compare && !verified && !blocked && !_held
                    ? _CompareCard(
                        key: const ValueKey('compare'),
                        peerName: _idName,
                        onVerify: () => _checkNumber(verified),
                        onLater: () => setState(() => _compare = false),
                        onNotThem: () => _checkNumber(verified, notThem: true),
                      )
                    : const SizedBox(
                        key: ValueKey('compare_none'),
                        width: double.infinity,
                      ),
              ),
            ),
            // who they are: the only place the words show besides the
            // first line of one with no other name. the safety number is
            // behind verify keys
            if (!widget.support && !isDevChat(widget.haloId)) ...[
              HaloSection(l10n.contactWhoTheyAre),
              HaloGroup(
                children: [
                  HaloRow(
                    icon: Icons.verified_user_outlined,
                    label: widget.haloId,
                    labelStyle: HaloType.mono(
                      size: 13.5,
                      color: HaloColors.amberText,
                    ),
                    hint: l10n.contactWordsAreTheirs,
                  ),
                ],
              ),
            ],
            const SizedBox(height: 22),
            // the cards ease in once there is something to put on them
            EaseSize(
              child: FadeSwap(
                child: _loaded
                    ? _Stats(
                        key: const ValueKey('stats'),
                        verified: verified,
                        vouches: _voucherNames.length,
                        since: _since,
                        onVouches: () =>
                            showVouchersSheet(context, widget.haloId),
                      )
                    : const SizedBox(
                        key: ValueKey('no-stats'),
                        width: double.infinity,
                      ),
              ),
            ),
            EaseSize(
              child: _voucherNames.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: HaloGroup(
                        children: [
                          HaloRow(
                            icon: Icons.people_outline,
                            label: l10n.contactVouches,
                            hint: status,
                            onTap: () =>
                                showVouchersSheet(context, widget.haloId),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
            SharedMediaSection(
              paths: [for (final m in _shared.media) m.path!],
              videos: _shared.videos,
              spoilers: _shared.spoilers,
              count: _shared.media.length,
              loaded: _loaded,
              files: _shared.files.length,
              voice: _shared.voice.length,
              links: _shared.links.length,
              onOpen: _shared.media.isEmpty
                  ? null
                  : () => _openShared(SharedTab.media),
              onOpenTab: _openShared,
            ),
            const SizedBox(height: 18),
            // the chat itself: how loud it is, where it sits in the list
            HaloGroup(
              children: [
                HaloRow(
                  icon: muted
                      ? Icons.notifications_off_outlined
                      : Icons.notifications_none,
                  label: l10n.contactMute,
                  toggled: muted,
                  onTap: () => _setMuted(!muted),
                ),
                HaloRow(
                  icon: pinned ? Icons.push_pin : Icons.push_pin_outlined,
                  label: l10n.contactPinToTop,
                  toggled: pinned,
                  onTap: () => _setPinned(!pinned),
                ),
                // the same switch as "always translate this chat" in a chat
                if (translationHubIfOn() case final hub? when hub.on)
                  AutoTranslateRow(chatId: widget.haloId, hub: hub),
                // a photo of your own choosing for them, never sent
                if (accepted &&
                    !widget.support &&
                    !isDevChat(widget.haloId) &&
                    (_mine || photoAddOffered(desktop: onDesktop)))
                  HaloRow(
                    icon: Icons.add_a_photo_outlined,
                    label: _mine ? l10n.photoChangeTheirs : l10n.photoSetTheirs,
                    hint: l10n.photoOnlyHereShown,
                    onTap: _photoTapped,
                  ),
                // both phones or neither, once theirs knows how. the developer
                // chat never carries the block, so it is not offered there
                if (accepted &&
                    !blocked &&
                    !widget.support &&
                    !isDevChat(widget.haloId))
                  HaloRow(
                    icon: Icons.phonelink_lock_outlined,
                    label: l10n.chatBlockScreenshots,
                    hint: !_shots.peerCan
                        ? l10n.chatShotsWhenTheyUpdateShown
                        : (_shotsNow ?? _shots.on)
                        ? l10n.chatShotsBothPhones
                        : l10n.chatShotsBlocksBoth,
                    toggled: _shotsNow ?? _shots.blocking,
                    pending: !_loaded,
                    onTap: _shots.peerCan
                        ? () => _setShots(!(_shotsNow ?? _shots.on))
                        : null,
                  ),
                HaloRow(
                  icon: Icons.archive_outlined,
                  label: l10n.contactArchive,
                  hint: l10n.contactOutOfTheList,
                  onTap: () async {
                    await appState.archive(widget.haloId);
                    if (!context.mounted) return;
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  },
                ),
                // hidden chats open: out of the everyday list, or back in it.
                // its rows move, so the chat is left as an archived one is
                if (lockState.inVault && accepted && !blocked)
                  HaloRow(
                    icon: hidden
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    label: hidden ? l10n.chatShowInList : l10n.chatHide,
                    onTap: () async {
                      final moved = await moveHiddenChat(
                        context,
                        widget.haloId,
                        group: false,
                        hide: !hidden,
                      );
                      if (!moved || !context.mounted) return;
                      Navigator.of(context).popUntil((r) => r.isFirst);
                    },
                  ),
              ],
            ),
            // typing goes straight between phones: a linked computer neither
            // shows nor sends it
            if (linkedRole)
              Padding(
                key: const ValueKey('typing-phone-only'),
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: Text(
                  l10n.contactTypingPhoneOnly,
                  textAlign: TextAlign.center,
                  style: HaloType.mono(size: 11, color: HaloColors.text),
                ),
              ),
            const SizedBox(height: 12),
            // what cannot be taken back, apart and in rose
            HaloGroup(
              rose: true,
              children: [
                HaloRow(
                  icon: Icons.block,
                  label: blocked ? l10n.commonUnblock : l10n.commonBlock,
                  rose: !blocked,
                  onTap: () async {
                    if (blocked) {
                      await appState.unblock(widget.haloId);
                      _load();
                      return;
                    }
                    final ok = await showConfirmSheet(
                      context,
                      title: l10n.contactBlock(_name),
                      line: ownBlockLine(chat: false),
                      yes: l10n.commonBlock,
                    );
                    if (!ok) return;
                    await appState.block(widget.haloId);
                    if (!context.mounted) return;
                    HapticFeedback.mediumImpact();
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  },
                ),
                HaloRow(
                  icon: Icons.delete_outline,
                  label: l10n.contactDeleteChat,
                  hint: l10n.contactMessagesAndContactGoneShown,
                  rose: true,
                  onTap: () async {
                    final ok = await showConfirmSheet(
                      context,
                      title: l10n.contactDeleteThisChat,
                      line: ownDeleteLine,
                      yes: l10n.commonDelete,
                    );
                    if (!ok) return;
                    await appState.deleteConversation(widget.haloId);
                    await appState.refreshContacts();
                    if (!context.mounted) return;
                    HapticFeedback.mediumImpact();
                    showHaloToast(context, l10n.contactDeleted);
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  },
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}

// on the first visit to the page of someone added by a code or a link, or
// taken in from a request: three words prove nothing, the safety number
// does. later puts it away; the button under the page stays. a number read
// out that is another opens the safety number with "this isn't them" up
class _CompareCard extends StatelessWidget {
  final String peerName;
  final VoidCallback onVerify;
  final VoidCallback onLater;
  final VoidCallback onNotThem;
  const _CompareCard({
    super.key,
    required this.peerName,
    required this.onVerify,
    required this.onLater,
    required this.onNotThem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        border: Border.all(color: HaloColors.line, width: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: 15,
                color: HaloColors.amber,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l10n.chatCompareTitle,
                  style: HaloType.serif(size: 14, color: HaloColors.text),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.chatCompareLine(peerName),
            style: HaloType.sans(size: 13, color: HaloColors.text, height: 1.5),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: HaloGhostButton(
                  quiet: true,
                  label: l10n.chatCompareLater,
                  onTap: onLater,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: HaloPrimaryButton(
                  label: l10n.chatCompareNow,
                  onTap: onVerify,
                ),
              ),
            ],
          ),
          // compared already, and their number was another
          NotThemAsk(compact: true, onTap: onNotThem),
        ],
      ),
    );
  }
}

// the three facts about a person: a tick, a count, a duration. a card only
// exists when there is something to say, and a zero is never drawn. the
// vouch count is your own contacts who vouched, never a global number.
// their supporter badge, the tier with its glyph. a tier from a newer app
// reads as a plain supporter
class _Badge extends StatelessWidget {
  final SupporterTier tier;
  const _Badge({required this.tier});

  @override
  Widget build(BuildContext context) {
    final known = tier != SupporterTier.none;
    final label = known ? tierLabel(tier) : l10n.chatSupporter;
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: HaloColors.amber.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: HaloColors.amber.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (known) ...[
              TierMark(tier: tier, color: HaloColors.amberText, size: 11),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: HaloType.mono(size: 11, color: HaloColors.amberText),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  final bool verified;
  final int vouches;
  final int? since;
  final VoidCallback onVouches;
  const _Stats({
    super.key,
    required this.verified,
    required this.vouches,
    required this.since,
    required this.onVouches,
  });

  static String _age(int ms) {
    final d = DateTime.now().difference(
      DateTime.fromMillisecondsSinceEpoch(ms),
    );
    if (d.inDays < 1) return l10n.contactToday;
    if (d.inDays < 30) return l10n.contactD(d.inDays);
    if (d.inDays < 365) return l10n.contactMo(d.inDays ~/ 30);
    return l10n.contactY(d.inDays ~/ 365);
  }

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      if (verified)
        _StatCard(
          label: l10n.contactVerified,
          child: Icon(Icons.check_rounded, size: 24, color: HaloColors.green),
        ),
      if (vouches > 0)
        _StatCard(
          label: l10n.contactVouches,
          onTap: onVouches,
          child: Text(
            '$vouches',
            style: HaloType.serif(size: 24, color: HaloColors.amberText),
          ),
        ),
      if (since != null)
        _StatCard(
          label: l10n.contactChatting,
          child: Text(
            _age(since!),
            style: HaloType.serif(size: 24, color: HaloColors.text),
          ),
        ),
    ];
    if (cards.isEmpty) return const SizedBox.shrink();
    return Row(
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(child: cards[i]),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final Widget child;
  final VoidCallback? onTap;
  const _StatCard({required this.label, required this.child, this.onTap});
  @override
  Widget build(BuildContext context) {
    return PressScale(
      label: label,
      onTap: onTap,
      scale: 0.96,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: HaloColors.line, width: 0.5),
        ),
        child: Column(
          children: [
            // a value a language writes longer ("3 meses") shrinks to fit
            // its card rather than spilling out of it
            SizedBox(
              height: 30,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Center(
                  child: FittedBox(fit: BoxFit.scaleDown, child: child),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: HaloType.mono(
                size: 9.5,
                color: HaloColors.text,
                letter: 0.12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
