// SPDX-License-Identifier: GPL-3.0-or-later
// group info: name and member changes for the admin, leave for everyone

import 'dart:async';

import 'package:flutter/material.dart';
import '../devices/own_ask.dart' show kAskGroupAdd, kAskGroupName;
import '../lock_state.dart' show lockState;
import '../main.dart'
    show
        AppStateNames,
        ownClearLine,
        linkedRole,
        phoneGroups,
        AppStateAsks,
        appState,
        session,
        sessionQuiet,
        GroupFull,
        AppStateGroupShots,
        AppStateGroupPhotos,
        AppStateScreen,
        AppStateMessages,
        AppStatePrefs,
        AppStateGroups,
        AppStateSession,
        AppStateRooms;
import '../atmosphere.dart' show Atmo;
import '../contact_name.dart';
import '../theme.dart';
import '../widgets/halo_hero.dart';
import '../desktop/desktop_mode.dart' show onDesktop;
import '../widgets/group_face.dart';
import '../widgets/face_view.dart' show faceOpens, openFace;
import '../widgets/photo_sheet.dart';
import '../group_photo.dart' show groupPhotoKey;
import '../photo_pick.dart' show PhotoPicked, pickProfilePhoto;
import '../profile_photo.dart' show photoAddOffered, photoBook;
import '../widgets/kryfo_avatar.dart';
import '../rooms.dart';
import 'room_link_sheet.dart';
import '../widgets/motion.dart' show haloRoute;
import 'package:flutter/services.dart';
import 'contact_screen.dart';
import 'home_screen.dart' show ContactPreview;
import '../widgets/contact_pick_row.dart';
import '../widgets/ease_size.dart';
import '../widgets/halo_buttons.dart';
import '../widgets/route_settled.dart';
import '../widgets/shared_media.dart';
import '../widgets/swap.dart';
import 'wallpaper_sheet.dart';
import '../wallpaper.dart';
import '../widgets/stagger_in.dart';
import '../widgets/halo_rows.dart';
import '../widgets/page_head.dart';
import '../widgets/press_scale.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/hidden_mark.dart';
import '../widgets/key_held.dart';
import '../lock_guard.dart' show lockGuard;
import '../widgets/burn_fade.dart' show FadeFold;
import '../widgets/row_motion.dart';
import '../widgets/confirm_sheet.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart';
import '../group_end.dart';
import '../dlog.dart';
import '../chat_shots.dart' show ShotsPacer;
import '../group_shots.dart';
import '../widgets/group_shots_sheet.dart';
import '../wide/read_width.dart' show DeskPage;
import '../translate/auto_translate_row.dart';
import '../translate/hub_live.dart' show translationHubIfOn;

// a member as the screens name them: a room key by its short tag
String memberLabel(String id) => looksLikeRoomKey(id) ? roomTag(id) : id;

/// how an ended group's line names who ended it: your name for them, else
/// their three words
String endedLine(GroupEnd end) {
  String name = memberLabel(end.by);
  for (final c in appState.contacts) {
    final n = contactName(end.by, c.nickname);
    if (c.haloId == end.by && n.named) name = n.main;
  }
  return endLine(end, me: appState.sessionId, name: name);
}

/// what a group's screenshot row says under its label: to its admin, what
/// the switch does or where it is; to a member, where it is and that only
/// the admin changes it
String groupShotsHint(GroupShots s, {required bool admin}) => admin
    ? (!s.on
          ? l10n.groupShotsBlocksAllShown
          : s.forAll
          ? l10n.groupShotsOnForAllShown
          : l10n.groupShotsStartsWhenAll)
    : (!s.on
          ? l10n.groupShotsOffAdminOnly
          : s.forAll
          ? l10n.groupShotsOnAdminOnlyShown
          : l10n.groupShotsWaitAdminOnly);

// what leaving costs. everything here goes; a group's admin leaves it with
// no one to change it, and a room's maker takes its link along
String leaveLine({required bool room, required bool admin}) => room
    ? (admin
          ? l10n.groupInfoLeaveRoomMakerShown
          : l10n.groupInfoEverythingInItIsShown)
    : (admin
          ? l10n.groupInfoLeaveGroupAdminShown
          : l10n.groupInfoLeaveGroupLineShown);

class GroupInfoScreen extends StatefulWidget {
  final String groupId;
  const GroupInfoScreen({super.key, required this.groupId});
  @override
  State<GroupInfoScreen> createState() => _GroupInfoScreenState();
}

class _GroupInfoScreenState extends State<GroupInfoScreen> {
  final _scroll = ScrollController();
  String _name = '';
  bool _isAdmin = false;
  // a group's controls are its phone's on a linked device (GroupOnPhone):
  // the admin's ways to change it are not offered here
  bool get _changes => _isAdmin && !_ended && !linkedRole;

  // a linked device asks its phone to rename the group or add people; the
  // phone makes the change and it comes back as all do. removing someone,
  // the block, the photo and the end stay the phone's
  bool get _asks => _isAdmin && !_ended && linkedRole && phoneGroups.value;
  // room fields, null for a plain group
  String? _roomPub;
  bool get _isRoom => _roomPub != null;
  // known before the load, so the tile lands violet out of the room's header
  late final bool _roomAtOpen = appState.groups.any(
    (g) => g.groupId == widget.groupId && g.expiresAt != null,
  );
  List<String> _members = [];
  // members verified under one key who hold another now
  Set<String> _held = const {};
  // a link reset running from this page
  bool _resetting = false;
  // the first read is in. until then the page draws from the chat list's
  // row, so the tile can fly in and only the members fill in
  bool _loaded = false;
  int _seenCount = 0;
  SharedLists _shared = const SharedLists();
  bool _mediaLoaded = false;
  // this group's voice notes go out disguised. null while it is read
  bool? _disguise;
  // its admin ended it, null while it runs
  GroupEnd? _end;
  bool get _ended => _end != null;
  // this phone may end it: its admin, on record as such
  bool _mayEnd = false;
  // an end running from this page
  bool _ending = false;
  // its screenshot block, and this page's hold on the window's flag: the
  // shared media and the viewers open over it
  GroupShots _shots = const GroupShots();
  late final _shotsHold = ShotsPacer(appState.forceSecure);
  // this phone may turn it: the admin on record, still in it
  bool _mayShots = false;
  // the switch moves on the tap; the write follows behind it
  bool? _shotsNow;
  // what each member's app can do, and who is blocked here, for the
  // admin's lists
  Map<String, Set<String>> _caps = const {};
  Set<String> _blockedHere = const {};
  final _waiting = ValueNotifier<List<ShotsWaiter>>(const []);

  @override
  void initState() {
    super.initState();
    for (final g in appState.groups) {
      if (g.groupId != widget.groupId) continue;
      _name = g.name;
      _isAdmin = g.isAdmin;
      _seenCount = g.memberCount;
      if (g.endedBy != null) _end = (at: 0, by: g.endedBy!);
      if (g.expiresAt == null) {
        _shots = GroupShots(
          on: g.shotsBlocking,
          all: g.shotsForAll,
          known: true,
        );
      }
      break;
    }
    _shotsHold.want(appState.shotsBlocksGroup(widget.groupId), now: true);
    _seenRev = appState.chatRevOf('group:${widget.groupId}');
    appState.addListener(_onApp);
    // read once the page is in: nothing it reads stalls the slide
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await routeSettled(context);
      if (!mounted) return;
      _load();
      _loadMedia();
    });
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
    appState.removeListener(_onApp);
    _shotsHold.release();
    _waiting.dispose();
    _scroll.dispose();
    super.dispose();
  }

  // the group changed from elsewhere while this page is open: read it again
  int _seenRev = 0;
  void _onApp() {
    final rev = appState.chatRevOf('group:${widget.groupId}');
    if (rev == _seenRev) return;
    _seenRev = rev;
    _load();
    _loadMedia();
  }

  // the newest read wins: an older one landing late changes nothing
  int _loadGen = 0;
  int _mediaGen = 0;

  Future<void> _load() async {
    final gen = ++_loadGen;
    final g = await session.getGroup(widget.groupId);
    final members = await session.getGroupMembers(widget.groupId);
    final held = await keysHeldShown();
    // who can block, for the admin's lists: a read that fails leaves
    // everyone as not known, which only ever says less
    var caps = const <String, Set<String>>{};
    var blocked = const <String>{};
    if (g?['room_pub'] == null) {
      try {
        caps = await session.groupDb(widget.groupId).capsOfPeople(members);
        blocked = await session.blockedIds();
      } catch (e) {
        dlog('group shots: not read (${e.runtimeType})');
      }
    }
    if (!mounted || gen != _loadGen) return;
    // members on screen: a name they sent may be read now
    if (g?['room_pub'] == null) {
      unawaited(appState.askNamesOf(widget.groupId, members, opening: this));
    }
    setState(() {
      _held = held;
      _name = (g?['name'] as String?) ?? l10n.groupInfoGroup;
      _isAdmin = ((g?['is_admin'] as int?) ?? 0) == 1;
      _roomPub = g?['room_pub'] as String?;
      _members = members;
      _end = groupEndOf(g);
      _mayEnd = mayEndGroup(g, appState.sessionId);
      _shots = GroupShots.ofRow(g, quiet: sessionQuiet);
      _mayShots = mayTurnGroupShots(g, appState.sessionId, members);
      _caps = caps;
      _blockedHere = blocked;
      _loaded = true;
    });
    // on at once, off five seconds after the last change
    _shotsHold.want(_shots.blocking);
    _waiting.value = _waitersNow();
    final d = await appState.loadChatDisguise(
      widget.groupId,
      group: true,
      burner: g?['room_pub'] != null,
    );
    if (mounted) setState(() => _disguise = d);
  }

  // the members the block waits for, as the admin's sheet lists them
  List<ShotsWaiter> _waitersNow() {
    if (!_mayShots || !_shots.waiting) return const [];
    return [
      for (final m in groupShotsWaitsFor(_members, appState.sessionId, _caps))
        ShotsWaiter(
          id: m,
          name: _nameOf(m),
          named: contactName(m, _contactOf(m)?.nickname).named,
          face: _contactOf(m)?.avatar,
          blocked: _blockedHere.contains(m),
        ),
    ];
  }

  Future<void> _flipShots() async {
    if (!_mayShots) return;
    final on = !(_shotsNow ?? _shots.on);
    HapticFeedback.selectionClick();
    setState(() => _shotsNow = on);
    // this phone's own tap: at once either way
    _shotsHold.want(on, now: true);
    await appState.setGroupShots(widget.groupId, on);
    await _load();
    if (!mounted) return;
    _shotsHold.want(_shots.blocking, now: true);
    setState(() => _shotsNow = null);
  }

  Future<void> _openWaiting() async {
    final id = await showShotsWaiting(context, _waiting);
    if (id == null || !mounted || !_members.contains(id)) return;
    await _confirmRemove(id);
  }

  // remembered in the container that holds the group
  Future<void> _flipDisguise() async {
    final on = !(_disguise ?? false);
    setState(() => _disguise = on);
    await appState.saveChatDisguise(widget.groupId, on, group: true);
  }

  // apart from the members, so a long history never holds the list back.
  // newest first, a blocked member's out of sight as in the chat; a file
  // that went missing draws as a missing tile, so nothing is stat'ed up front
  Future<void> _loadMedia() async {
    final gen = ++_mediaGen;
    final shared = await loadShared(widget.groupId, group: true);
    if (!mounted || gen != _mediaGen) return;
    setState(() {
      _shared = shared;
      _mediaLoaded = true;
    });
  }

  // your name for a member, else their three words or the room's tag
  String _nameOf(String id) {
    final n = contactName(id, _contactOf(id)?.nickname);
    return n.named ? n.main : memberLabel(id);
  }

  ContactPreview? _contactOf(String id) {
    for (final c in appState.contacts) {
      if (c.haloId == id) return c;
    }
    return null;
  }

  // a held member: the notice and its two ways out
  Future<void> _openHeld(String id) async {
    final name = _nameOf(id);
    await showKeyHeldSheet(context, id, name);
    await _load();
  }

  // a member you know opens as anyone you know does
  Future<void> _openMember(String id) async {
    final c = _contactOf(id);
    if (c == null) return;
    final row = await session.getContact(id);
    if (row == null || !mounted) return;
    await Navigator.of(context).push(
      haloRoute(
        ContactScreen(
          haloId: id,
          avatarSeed: c.avatarSeed,
          peerXPub: (row['xpub'] as String?) ?? '',
          face: c.avatar,
          nickname: c.nickname,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _rename() async {
    final newName = (await showInputSheet(
      context,
      title: l10n.groupInfoRenameGroup,
      initial: _name,
      save: l10n.groupInfoRename,
    ))?.trim();
    if (newName != null && newName.isNotEmpty && newName != _name) {
      if (linkedRole) {
        final line = await appState.askPhoneForGroup(
          kAskGroupName,
          group: widget.groupId,
          name: newName,
        );
        if (mounted) showHaloToast(context, line);
        return;
      }
      await appState.renameGroupAndAnnounce(widget.groupId, newName);
      await _load();
    }
  }

  Future<void> _addMembers() async {
    // the members are not read yet: anyone could look addable
    if (!_loaded) return;
    final available = appState.contacts
        .where((c) => !c.blocked && !_members.contains(c.haloId))
        .toList();
    if (available.isEmpty) {
      showHaloToast(context, l10n.groupInfoNoContactsToAdd);
      return;
    }
    // while the block is on, someone whose app cannot yet says so. one
    // that will not read is as not known
    Map<String, Set<String>>? caps;
    if (_shots.on && !sessionQuiet) {
      try {
        caps = await session.groupDb(widget.groupId).capsOfPeople([
          for (final c in available) c.haloId,
        ]);
      } catch (e) {
        caps = const {};
      }
    }
    if (!mounted) return;
    final cantYet = {
      if (caps != null)
        for (final c in available)
          if (!groupShotsCan(caps, c.haloId)) c.haloId,
    };
    final picked = await showHaloSheet<Set<String>>(
      context,
      scroll: true,
      builder: (c) => _AddMemberSheet(available: available, cantYet: cantYet),
    );
    if (picked != null && picked.isNotEmpty && picked.any(cantYet.contains)) {
      if (!mounted) return;
      final ok = await showConfirmSheet(
        context,
        title: l10n.groupShotsAddTitle,
        line: l10n.groupShotsAddPauses,
        yes: l10n.commonAdd,
      );
      if (!ok) return;
    }
    if (picked != null && picked.isNotEmpty && linkedRole) {
      // an add that would pause the block is asked on the phone
      if (_shots.on) {
        if (mounted) showHaloToast(context, l10n.linkedDoOnPhone);
        return;
      }
      final line = await appState.askPhoneForGroup(
        kAskGroupAdd,
        group: widget.groupId,
        members: picked.toList(),
      );
      if (mounted) showHaloToast(context, line);
      return;
    }
    if (picked != null && picked.isNotEmpty) {
      try {
        await appState.addMembersToGroup(widget.groupId, picked.toList());
      } catch (e) {
        // group full toast
        if (mounted) {
          showHaloToast(
            context,
            e is GroupFull ? e.message : l10n.groupInfoCouldNotAdd,
          );
        }
        return;
      }
      await _load();
    }
  }

  Future<void> _confirmRemove(String haloId) async {
    final title = l10n.groupInfoRemove(_nameOf(haloId));
    if (!_isRoom) {
      final ok = await showConfirmSheet(
        context,
        title: title,
        line: l10n.groupInfoTheyWillStopReceiving,
        yes: l10n.commonRemove,
      );
      if (!ok) return;
      await appState.removeMembersFromGroup(widget.groupId, [haloId]);
      await _load();
      return;
    }
    // a room key taken out can come back under a new one off the link
    final r = await showConfirmOrMoreSheet(
      context,
      title: title,
      line: l10n.groupInfoRemoveRoomLine,
      yes: l10n.commonRemove,
      more: l10n.groupInfoRemoveAndResetLink,
    );
    if (r == null) return;
    // out first, so the new link never reaches them
    await appState.removeMembersFromGroup(widget.groupId, [haloId]);
    await _load();
    if (r == 'more') await _resetLink();
  }

  // the maker's: the link anyone may hold stops working, a new one comes
  Future<void> _confirmResetLink() async {
    // one is running: its row says so, and its link sheet is on its way
    if (_resetting) return;
    final ok = await showConfirmSheet(
      context,
      title: l10n.groupInfoResetTheRoomLink,
      line: l10n.groupInfoResetLinkLine,
      yes: l10n.groupInfoResetLink,
    );
    if (ok) await _resetLink();
  }

  Future<void> _resetLink() async {
    if (_resetting) return;
    setState(() => _resetting = true);
    final RoomLink? link;
    try {
      link = await appState.resetRoomLink(widget.groupId);
    } finally {
      if (mounted) setState(() => _resetting = false);
    }
    if (!mounted) return;
    if (link == null) {
      showHaloToast(context, l10n.groupInfoCouldNotResetLink);
      return;
    }
    HapticFeedback.mediumImpact();
    await showRoomLinkSheet(context, link, fresh: true);
  }

  Future<void> _pickAtmosphere() async {
    final id = widget.groupId;
    final follows = await followsDefault(id, group: true);
    final now = await chatWall(id, group: true);
    final byDefault = follows ? now : await defaultWall();
    if (!mounted) return;
    final picked = await showWallpaperSheet(
      context,
      now.atmo,
      allowPhoto: true,
      allowDefault: true,
      followsDefault: follows,
      hasPhoto: !follows && now.photo != null,
      photo: now.photo,
      defaultPhoto: byDefault.photo,
      defaultAtmo: byDefault.atmo,
    );
    if (!mounted) return;
    if (picked is WallpaperFromPhotos) {
      final r = await pickWallpaperPhoto(
        context,
        save: (at, photo) => at.setChatPhoto(id, photo, group: true),
        failed: (r) {
          if (!mounted) return;
          showHaloToast(
            context,
            r == Picked.missed
                ? l10n.wallpaperNotSet
                : l10n.cameraCouldNotStripThat,
          );
        },
      );
      if (r != Picked.kept) return;
    } else if (picked is WallpaperDefault) {
      await session.setChatAtmosphere(id, null, group: true);
    } else if (picked is Atmo) {
      await session.setChatAtmosphere(id, picked.name, group: true);
    } else {
      return;
    }
    HapticFeedback.selectionClick();
    wallpaperRevision.value++;
  }

  Future<void> _openShared(SharedTab tab) => openShared(
    context,
    chatId: widget.groupId,
    title: _name,
    group: true,
    start: tab,
    // as the chat holds it: a room always keeps, and so does a group that
    // blocks, before this page has read its row too
    blocking:
        _isRoom || _shots.blocking || appState.shotsBlocksGroup(widget.groupId),
    room: _isRoom,
    nameOf: (id) => id == null ? null : _nameOf(id),
  );

  Future<void> _confirmClear() async {
    final ok = await showConfirmSheet(
      context,
      title: l10n.groupInfoClearChat,
      line: ownClearLine(group: true),
      yes: l10n.groupInfoClear,
    );
    if (ok == true) {
      await session.clearGroupConversation(widget.groupId);
      await _loadMedia();
      if (!mounted) return;
      showHaloToast(context, l10n.groupInfoChatCleared);
    }
  }

  // its rows move, so the group is left as a left one is
  Future<void> _moveHidden() async {
    final moved = await moveHiddenChat(
      context,
      widget.groupId,
      group: true,
      hide: !session.isHidden(widget.groupId),
    );
    if (!moved || !mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  // for everyone, and for good: every member's copy goes, this one's too
  Future<void> _confirmEnd() async {
    if (_ending) return;
    final ok = await showConfirmSheet(
      context,
      title: l10n.groupInfoEndThisGroup,
      line: l10n.groupInfoEndGroupLineShown,
      detail: l10n.groupInfoEndGroupDetailShown,
      yes: l10n.groupInfoEndGroup,
      keep: l10n.commonCancel,
    );
    if (!ok || !mounted) return;
    setState(() => _ending = true);
    try {
      if (await appState.endGroupAndAnnounce(widget.groupId)) {
        HapticFeedback.heavyImpact();
      }
    } finally {
      if (mounted) setState(() => _ending = false);
    }
    await _load();
    await _loadMedia();
  }

  Future<void> _confirmLeave() async {
    final ok = await showConfirmSheet(
      context,
      title: _ended
          ? l10n.groupInfoDeleteThisGroup
          : _isRoom
          ? l10n.groupInfoLeaveRoom
          : l10n.groupInfoLeaveGroup,
      line: _ended
          ? l10n.groupInfoDeleteGroupLine
          : leaveLine(room: _isRoom, admin: _isAdmin),
      // nobody can change it once its admin has gone
      detail: !_ended && !_isRoom && _mayShots && _shots.on
          ? l10n.groupShotsLeaveStays
          : null,
      yes: _ended ? l10n.commonDelete : l10n.groupInfoLeave,
    );
    if (ok == true) {
      await appState.leaveGroupAndAnnounce(widget.groupId);
      if (!mounted) return;
      // pop info + chat in one go
      Navigator.of(context).pop();
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final myId = appState.sessionId;
    return Scaffold(
      backgroundColor: HaloColors.surface,
      appBar: AppBar(
        backgroundColor: HaloColors.surface,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 4,
        title: Row(
          children: [
            IconButton(
              tooltip: l10n.commonBack,
              icon: Icon(Icons.chevron_left, color: HaloColors.text, size: 26),
              onPressed: () => Navigator.of(context).pop(),
            ),
            Expanded(
              child: Text(
                l10n.groupInfoGroupInfo,
                style: HaloType.serif(
                  size: 18,
                  italic: true,
                  color: HaloColors.text,
                ),
              ),
            ),
          ],
        ),
        bottom: HeadLine(controller: _scroll),
      ),
      body: DeskPage(
        child: ListView(
          controller: _scroll,
          padding: EdgeInsets.fromLTRB(
            16,
            4,
            16,
            28 + MediaQuery.paddingOf(context).bottom,
          ),
          children: staggerAllIn(context, [
            // big group identity
            ParallaxHead(
              controller: _scroll,
              child: Center(
                child: Column(
                  children: [
                    // the same tile flies here from the chat's header
                    ListenableBuilder(
                      listenable: photoBook,
                      builder: (context, child) => _photoTaps
                          ? PressScale(
                              label: _photoAdds
                                  ? l10n.groupPhotoTitle
                                  : l10n.photoView,
                              scale: 0.96,
                              onTap: _photoTapped,
                              child: child!,
                            )
                          : child!,
                      child: HaloHero(
                        tag: 'group-${widget.groupId}',
                        flightShuttleBuilder: (_, _, _, _, _) =>
                            FittedBox(child: _face(_name)),
                        child: _face(_name),
                      ),
                    ),
                    const SizedBox(height: 14),
                    PressScale(
                      onTap: (_changes || _asks) && !_isRoom ? _rename : null,
                      scale: 0.97,
                      haptic: false,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              _name,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: HaloType.serif(
                                size: 24,
                                weight: FontWeight.w300,
                                color: HaloColors.text,
                              ),
                            ),
                          ),
                          if ((_changes || _asks) && !_isRoom) ...[
                            const SizedBox(width: 8),
                            Icon(
                              Icons.edit_outlined,
                              size: 15,
                              color: HaloColors.text3,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    // an ended group counts no one: its line says what it is
                    if (!_ended)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.groupInfo1Member(
                              _loaded ? _members.length : _seenCount,
                            ),
                            style: HaloType.mono(
                              size: 11,
                              color: HaloColors.text,
                              letter: 0.1,
                            ),
                          ),
                          if (_isAdmin && !_ended) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: HaloColors.amberSoft,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                l10n.groupInfoAdmin,
                                style: HaloType.mono(
                                  size: 9.5,
                                  color: HaloColors.amberText,
                                  weight: FontWeight.w600,
                                  letter: 0.1,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    // ended: who did, grown in under the count
                    EaseSize(
                      child: FadeSwap(
                        child: _end == null
                            ? const SizedBox(
                                key: ValueKey('running'),
                                width: double.infinity,
                              )
                            : Padding(
                                key: const ValueKey('ended'),
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  endedLine(_end!),
                                  textAlign: TextAlign.center,
                                  style: HaloType.sans(
                                    size: 13,
                                    color: HaloColors.text,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // an ended group holds nothing more: what was here folds away
            _fold(
              'media',
              Column(
                children: [
                  // the section brings its own 18 on top
                  const SizedBox(height: 4),
                  SharedMediaSection(
                    paths: [for (final m in _shared.media) m.path!],
                    videos: _shared.videos,
                    spoilers: _shared.spoilers,
                    count: _shared.media.length,
                    loaded: _mediaLoaded,
                    files: _shared.files.length,
                    voice: _shared.voice.length,
                    links: _shared.links.length,
                    onOpen: _shared.media.isEmpty
                        ? null
                        : () => _openShared(SharedTab.media),
                    onOpenTab: _openShared,
                  ),
                  const SizedBox(height: 18),
                ],
              ),
            ),
            _fold(
              'settings',
              HaloGroup(
                children: [
                  HaloRow(
                    icon: Icons.theater_comedy_outlined,
                    label: l10n.voiceDisguiseHere,
                    toggled: _disguise ?? false,
                    pending: _disguise == null,
                    onTap: _flipDisguise,
                  ),
                  HaloRow(
                    icon: Icons.palette_outlined,
                    label: l10n.groupInfoWallpaper,
                    onTap: _pickAtmosphere,
                  ),
                  // the same switch as "always translate this chat" in it
                  if (translationHubIfOn() case final hub? when hub.on)
                    AutoTranslateRow(chatId: widget.groupId, hub: hub),
                  // its admin's: a photo for everyone in it, as the
                  // contact page sets one. the tile's tap does the same
                  if (_photoRow)
                    ListenableBuilder(
                      listenable: photoBook,
                      builder: (context, _) => HaloRow(
                        icon: Icons.add_a_photo_outlined,
                        label: photoBook.has(_photoKey)
                            ? l10n.photoChangeTheirs
                            : l10n.photoSetTheirs,
                        hint: l10n.groupPhotoRowHint,
                        onTap: _photoTapped,
                      ),
                    ),
                  // a group's: its admin's switch, read only for the rest
                  if (!_isRoom && !_roomAtOpen) _shotsRow(),
                  // always on in a room, on every phone in it
                  if (_isRoom || _roomAtOpen)
                    HaloRow(
                      icon: Icons.phonelink_lock_outlined,
                      label: l10n.chatBlockScreenshots,
                      hint: l10n.roomShotsAlwaysOnShown,
                      toggled: true,
                    ),
                  // the maker's alone: known from the list's row, so it is
                  // there from the first frame
                  if ((_isRoom || _roomAtOpen) && _isAdmin)
                    HaloRow(
                      label: l10n.groupInfoResetLink,
                      // the glyph turns into a spinner while the reset runs
                      mark: FadeSwap(
                        child: _resetting
                            ? SizedBox(
                                key: const ValueKey('resetting'),
                                width: 15,
                                height: 15,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: HaloColors.amber,
                                ),
                              )
                            : Icon(
                                Icons.refresh_rounded,
                                key: const ValueKey('reset'),
                                size: 17,
                                color: HaloColors.amber,
                              ),
                      ),
                      onTap: _confirmResetLink,
                    ),
                  // hidden chats open: out of the everyday list, or back in it
                  // a room before its first read too
                  if (lockState.inVault && !_isRoom && !_roomAtOpen)
                    HaloRow(
                      icon: session.isHidden(widget.groupId)
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      label: session.isHidden(widget.groupId)
                          ? l10n.chatShowInList
                          : l10n.groupHide,
                      onTap: _moveHidden,
                    ),
                ],
              ),
            ),
            // an ended group's members are kept for its end alone: none show
            _fold(
              'members',
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PageSection(
                    l10n.groupInfoMembers2,
                    actions: [
                      if (_isRoom)
                        _Pill(
                          icon: Icons.qr_code_2_outlined,
                          label: l10n.groupInfoInvite,
                          color: HaloColors.violet,
                          onTap: () async {
                            final link = await appState.roomLinkFor(
                              widget.groupId,
                            );
                            if (link != null && context.mounted) {
                              await showRoomLinkSheet(context, link);
                            }
                          },
                        ),
                      if ((_changes || _asks) && !_isRoom)
                        _Pill(
                          icon: Icons.add_rounded,
                          label: l10n.commonAdd,
                          color: HaloColors.amber,
                          onTap: _addMembers,
                        ),
                    ],
                  ),
                  // the card comes in whole once the members are read, over a
                  // blank one the size the list said
                  EaseSize(
                    child: FadeSwap(
                      child: _loaded
                          ? MembersCard(
                              key: const ValueKey('members'),
                              // under the lock nothing is being watched
                              quiet: lockGuard.isLocked(),
                              members: _members,
                              isMe: (m) =>
                                  m == myId || (_isRoom && m == _roomPub),
                              canRemove: _changes,
                              onRemove: _confirmRemove,
                              contactOf: _contactOf,
                              onOpen: _openMember,
                              held: _held,
                              onHeld: _openHeld,
                            )
                          : _MembersWaiting(
                              key: const ValueKey('members-waiting'),
                              count: _seenCount,
                            ),
                    ),
                  ),
                  // where the admin's add, remove and rename would be
                  // with rename and add asked from here, removing is left
                  if (linkedRole && _isAdmin && !_ended && !_isRoom)
                    _OnPhoneLine(
                      key: const ValueKey('members-on-phone'),
                      line: _asks
                          ? l10n.linkedRemoveOnPhone
                          : l10n.linkedDoOnPhone,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // what cannot be taken back, apart and in rose
            HaloGroup(
              rose: true,
              children: [
                if (!_ended)
                  HaloRow(
                    icon: Icons.delete_sweep_outlined,
                    label: l10n.chatClearChatTitle,
                    rose: true,
                    onTap: _confirmClear,
                  ),
                // the admin's, while it runs and an admin is on record
                if (_mayEnd && !_ended && !linkedRole)
                  HaloRow(
                    icon: Icons.stop_circle_outlined,
                    label: l10n.groupInfoEndGroup,
                    rose: true,
                    pending: _ending,
                    onTap: _confirmEnd,
                  ),
                // a linked device leaves and ends on its phone; an ended
                // group still goes from here alone
                if (linkedRole && !_ended)
                  HaloRow(
                    key: const ValueKey('leave-on-phone'),
                    icon: Icons.smartphone_outlined,
                    label: _isRoom
                        ? l10n.groupInfoLeaveRoom2
                        : l10n.groupInfoLeaveGroup2,
                    hint: l10n.linkedDoOnPhone,
                  )
                else
                  HaloRow(
                    icon: _ended ? Icons.delete_outline : Icons.logout_rounded,
                    label: _ended
                        ? l10n.groupInfoDeleteGroup
                        : _isRoom
                        ? l10n.groupInfoLeaveRoom2
                        : l10n.groupInfoLeaveGroup2,
                    rose: true,
                    onTap: _confirmLeave,
                  ),
              ],
            ),
          ]),
        ),
      ),
    );
  }

  // the block's row, and under it the admin's way to who it waits for
  Widget _shotsRow() {
    final on = _shotsNow ?? _shots.on;
    // a tap shows where it lands before the write is back
    final shown = _shotsNow == null
        ? _shots
        : GroupShots(
            on: on,
            all: groupShotsAll(_members, appState.sessionId, _caps),
            quiet: _shots.quiet,
            known: true,
          );
    final waits = _waiting.value.length;
    final admin = _mayShots || (_isAdmin && !_loaded);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        HaloRow(
          icon: Icons.phonelink_lock_outlined,
          label: l10n.chatBlockScreenshots,
          // the admin's switch is the phone's on a linked device
          hint: admin && linkedRole
              ? l10n.linkedDoOnPhone
              : groupShotsHint(shown, admin: admin),
          toggled: on,
          pending: !_loaded,
          onTap: _mayShots && _shotsNow == null && !linkedRole
              ? _flipShots
              : null,
        ),
        EaseSize(
          child: FadeSwap(
            child: _mayShots && _shotsNow == null && shown.waiting && waits > 0
                ? Column(
                    key: const ValueKey('waiting'),
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(start: 58),
                        child: Container(height: 0.5, color: HaloColors.line),
                      ),
                      HaloRow(
                        icon: Icons.hourglass_empty_rounded,
                        label: l10n.groupShotsWaitingFor(waits),
                        onTap: _openWaiting,
                      ),
                    ],
                  )
                : const SizedBox(
                    key: ValueKey('no-waiting'),
                    width: double.infinity,
                  ),
          ),
        ),
      ],
    );
  }

  // a part of the page an ended group has no use for: it folds away
  Widget _fold(String key, Widget child) => EaseSize(
    child: FadeSwap(
      child: _ended
          ? SizedBox(key: ValueKey('$key-gone'), width: double.infinity)
          : KeyedSubtree(key: ValueKey(key), child: child),
    ),
  );

  // the group's photo where its admin set one, in the tile's place
  Widget _face(String name, {double size = 72}) => GroupFace(
    groupId: widget.groupId,
    size: size,
    radius: 20 * size / 72,
    on: !_isRoom && !_roomAtOpen && !_ended,
    child: size == 72 ? _tile(name) : FittedBox(child: _tile(name)),
  );

  String get _photoKey => groupPhotoKey(widget.groupId);

  // the admin may set or change it: a group that runs, on the phone
  bool get _photoAdds =>
      _changes &&
      !_isRoom &&
      !_roomAtOpen &&
      photoAddOffered(desktop: onDesktop);

  // the row on the page: the admin's, where a photo can be set, or one
  // set already can be changed or taken back
  bool get _photoRow =>
      _photoAdds ||
      (_changes && !_isRoom && !_roomAtOpen && photoBook.has(_photoKey));

  bool get _photoTaps =>
      _photoAdds || (!_isRoom && !_ended && faceOpens(_photoKey));

  // a look at the photo, and for its admin a new one or none
  Future<void> _photoTapped() async {
    final has = photoBook.has(_photoKey);
    final admin = _changes && !_isRoom && !_roomAtOpen;
    if (!admin) {
      if (has) {
        await openFace(
          context,
          _photoKey,
          label: l10n.photoOf(_name),
          tag: 'group-${widget.groupId}',
          radius: 20,
        );
      }
      return;
    }
    final c = await showPhotoSheet(
      context,
      title: l10n.groupPhotoTitle,
      line: l10n.groupPhotoLine,
      seed: widget.groupId,
      face: _face(_name, size: 52),
      add: photoAddOffered(desktop: onDesktop),
      has: has,
    );
    if (!mounted || c == null) return;
    switch (c) {
      case PhotoChoice.view:
        await openFace(context, _photoKey, label: l10n.photoOf(_name));
      case PhotoChoice.remove:
        HapticFeedback.mediumImpact();
        await appState.setGroupPhoto(widget.groupId, null);
      case PhotoChoice.camera || PhotoChoice.gallery:
        final at = session;
        final r = await pickProfilePhoto(
          context,
          camera: c == PhotoChoice.camera,
          got: (photo) async {
            // a lock or another pin meanwhile: it goes nowhere
            if (!session.holdsSame(at)) return;
            final kept = await appState.setGroupPhoto(widget.groupId, photo);
            if (!kept && mounted) {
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

  // the group's face: its first letter on an amber tile, square where a
  // person's is round. a room's is violet, as on the chat list
  Widget _tile(String name) {
    final tint = _isRoom || _roomAtOpen ? HaloColors.violet : HaloColors.amber;
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        color: tint == HaloColors.amber
            ? HaloColors.amberSoft
            : tint.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tint.withValues(alpha: 0.45), width: 0.8),
      ),
      alignment: Alignment.center,
      child: Text(
        name.isEmpty ? '·' : name.characters.first.toUpperCase(),
        style: HaloType.serif(size: 36, italic: true, color: tint),
      ),
    );
  }
}

// a small tinted pill at the end of a section heading
class _Pill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _Pill({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      label: label,
      onTap: onTap,
      scale: 0.92,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 0.5),
        ),
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 13, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: HaloType.mono(
                  size: 10,
                  color: color,
                  weight: FontWeight.w500,
                  letter: 0.06,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// everyone in the group, on one card: a face, your name for them over the
// three words, and for the admin a way to take someone out. someone added
// grows in, someone who went folds away where they were
class MembersCard extends StatefulWidget {
  final List<String> members;
  final bool Function(String id) isMe;
  final bool canRemove;
  final void Function(String id) onRemove;
  // take a change as it is, with no motion
  final bool quiet;
  // the contact behind an id, when it is someone you know
  final ContactPreview? Function(String id)? contactOf;
  // a tap on someone you know
  final void Function(String id)? onOpen;
  // members whose key is held, and a tap on one of them
  final Set<String> held;
  final void Function(String id)? onHeld;
  const MembersCard({
    super.key,
    required this.members,
    required this.isMe,
    required this.canRemove,
    required this.onRemove,
    this.quiet = false,
    this.contactOf,
    this.onOpen,
    this.held = const {},
    this.onHeld,
  });

  @override
  State<MembersCard> createState() => _MembersCardState();
}

class _MembersCardState extends State<MembersCard> {
  late final RowSet<String> _rows = RowSet(
    keyOf: (m) => m,
    onGone: () {
      if (mounted) setState(() {});
    },
  );

  @override
  void initState() {
    super.initState();
    _rows.start(widget.members);
  }

  @override
  void didUpdateWidget(MembersCard old) {
    super.didUpdateWidget(old);
    _rows.update(widget.members, quiet: widget.quiet);
  }

  @override
  void dispose() {
    _rows.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows.rows;
    WidgetsBinding.instance.addPostFrameCallback((_) => _rows.built());
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HaloColors.line, width: 0.5),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++)
            IgnorePointer(
              key: ValueKey(rows[i]),
              ignoring: _rows.leaving(rows[i]),
              child: FadeFold(
                leaving: _rows.leaving(rows[i]),
                child: GrowIn(
                  active: _rows.fresh(rows[i]),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (i > 0)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(start: 60),
                          child: Container(height: 0.5, color: HaloColors.line),
                        ),
                      _member(rows[i]),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _member(String m) {
    final me = widget.isMe(m);
    final room = looksLikeRoomKey(m);
    final c = me || room ? null : widget.contactOf?.call(m);
    final cn = contactName(m, c?.nickname);
    final name = cn.named ? cn.main : null;
    final held = !me && !room && widget.held.contains(m);
    final onHeld = widget.onHeld;
    final open = held && onHeld != null
        ? onHeld
        : c == null
        ? null
        : widget.onOpen;
    final row = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 4, 10),
      child: Row(
        children: [
          KryfoAvatar(seed: m, size: 36, choice: c?.avatar),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name ?? memberLabel(m),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: room
                      ? HaloType.mono(size: 13, color: HaloColors.text)
                      : HaloType.sans(
                          size: 14,
                          weight: FontWeight.w500,
                          color: HaloColors.text,
                        ),
                ),
                if (cn.under case final u?)
                  Text(
                    u,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: HaloType.mono(size: 10, color: HaloColors.text),
                  ),
                KeyHeldMark(on: held),
                if (me)
                  Text(
                    l10n.groupInfoYou,
                    style: HaloType.mono(
                      size: 10,
                      color: HaloColors.amberText,
                      letter: 0.3,
                    ),
                  ),
              ],
            ),
          ),
          if (widget.canRemove && !me)
            IconButton(
              tooltip: l10n.groupInfoRemoveFromGroup,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: Icon(
                Icons.remove_circle_outline,
                size: 18,
                color: HaloColors.text3,
              ),
              onPressed: () => widget.onRemove(m),
            )
          else
            const SizedBox(height: 40),
        ],
      ),
    );
    if (open == null) return row;
    return PressScale(
      scale: 0.98,
      label: name ?? m,
      onTap: () => open(m),
      child: row,
    );
  }
}

// the members card before the members are read: as many quiet rows as the
// chat list said, so the page does not jump when they land
class _MembersWaiting extends StatelessWidget {
  final int count;
  const _MembersWaiting({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    final n = count.clamp(1, 6);
    return Container(
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HaloColors.line, width: 0.5),
      ),
      child: Column(
        children: [
          for (var i = 0; i < n; i++) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 60),
                child: Container(height: 0.5, color: HaloColors.line),
              ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 4, 10),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: HaloColors.surface3,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 120,
                    height: 10,
                    decoration: BoxDecoration(
                      color: HaloColors.surface3,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AddMemberSheet extends StatefulWidget {
  final List<ContactPreview> available;
  // people whose app cannot block screenshots in groups yet
  final Set<String> cantYet;
  const _AddMemberSheet({required this.available, this.cantYet = const {}});
  @override
  State<_AddMemberSheet> createState() => _AddMemberSheetState();
}

// the same picker as an introduction: names over the three words, a check
// that pops in, and the button at the foot saying how many
class _AddMemberSheetState extends State<_AddMemberSheet> {
  final Set<String> _picked = {};
  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.of(context).size.height * 0.82;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxH),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
            child: Text(
              l10n.groupInfoAddMembers,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: HaloType.serif(
                size: 18,
                italic: true,
                color: HaloColors.text,
              ),
            ),
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(vertical: 6),
              itemCount: widget.available.length,
              itemBuilder: (_, i) {
                final c = widget.available[i];
                final picked = _picked.contains(c.haloId);
                return StaggerIn(
                  index: i,
                  child: ContactPickRow(
                    contact: c,
                    picked: picked,
                    note: widget.cantYet.contains(c.haloId)
                        ? l10n.groupShotsCantYet
                        : null,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        if (picked) {
                          _picked.remove(c.haloId);
                        } else {
                          _picked.add(c.haloId);
                        }
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              10,
              20,
              14 + MediaQuery.of(context).padding.bottom,
            ),
            child: HaloPrimaryButton(
              label: l10n.groupInfoAdd(whole(_picked.length)),
              onTap: _picked.isEmpty
                  ? null
                  : () => Navigator.pop(context, _picked),
            ),
          ),
        ],
      ),
    );
  }
}

// a linked device's line where a group's controls would be: they are the
// phone's (GroupOnPhone)
class _OnPhoneLine extends StatelessWidget {
  const _OnPhoneLine({super.key, required this.line});
  final String line;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(4, 10, 4, 0),
    child: Row(
      children: [
        Icon(Icons.smartphone_outlined, size: 15, color: HaloColors.text2),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            line,
            style: HaloType.sans(size: 12.5, color: HaloColors.text),
          ),
        ),
      ],
    ),
  );
}
