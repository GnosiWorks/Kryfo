// SPDX-License-Identifier: GPL-3.0-or-later
// group chat: text, media, replies, reactions and ghost mode, with the same
// gestures as the 1:1 chat.

import 'dart:async';
import 'dart:math' as math;
import '../contact_name.dart';
import '../widgets/paced_edit_scroll.dart';
import '../widgets/send_hold.dart';
import '../widgets/tick_mark.dart';
import '../lock_state.dart';
import '../capture_watch.dart';
import '../chat_find.dart';
import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../back_on_top.dart';
import '../forward.dart';
import '../photo_blur.dart' show makeBlurSoon;
import '../widgets/composer_hint.dart';
import '../widgets/desk_menu.dart';
import '../widgets/sealed_picture.dart';
import '../widgets/photo_shape.dart';
import 'forward_sheet.dart';
import '../picked.dart';
import '../picture_convert.dart' show kGifMostBytes, photoLaneBytes;
import '../album.dart';
import '../widgets/file_stack.dart';
import '../widgets/preview_bleed.dart' show BubbleWidth;
import '../widgets/spoiler_cover.dart';
import '../show_in_chat.dart';
import '../viewer_rules.dart';
import '../widgets/select_parts.dart';
import '../share_files.dart' show SharedCopy;
import 'share_files_sheet.dart' show landFiles;
import '../widgets/file_bubble.dart' show kFilePreviewWidth, warmSentPreview;
import '../widgets/say.dart' show sayArrivals;
import '../widgets/album_grid.dart';
import '../widgets/album_viewer.dart';
import 'media_send_screen.dart';
import '../sent_name.dart';
import '../photo_quality.dart' show loadPhotoQuality;
import '../video_shrink.dart' show shrinkVideo;
import '../widgets/press_scale.dart';
import '../widgets/confirm_sheet.dart';
import '../widgets/pins.dart';
import '../widgets/owned_text.dart';
import '../widgets/video_bubble.dart';
import '../widgets/kryfo_link_text.dart';
import '../open_file.dart';
import '../file_drop.dart' show dropDayDone, dropNeedsTor, dropTryLater;
import '../file_kind.dart'
    show
        FileShape,
        fileFactsRead,
        fileFits,
        fileShapeNow,
        knownInstaller,
        readFileFactsFresh;
import '../file_save.dart' show saveReceivedFile;
import '../media_save_set.dart' show MediaOut, saveMediaSet;
import '../sound_player.dart' show SoundItem, SoundPlayer;
import '../recent_files.dart';
import '../widgets/send_sheet.dart';
import '../widgets/plus_sheet.dart';
import '../widgets/file_viewer_parts.dart' show openWithAside;
import '../widgets/file_actions.dart'
    show
        FileView,
        canForwardFile,
        openWithOffered,
        fileHeroTag,
        fileFactsOrName,
        fileViewAt,
        fileViewOf,
        forwardFile,
        openFileOutside,
        viewInKryfo;
import '../widgets/media_bubbles.dart';
import '../translate/chat_translation.dart';
import '../translate/hub_live.dart' show translationHubIfOn;
import '../translate/translate_bubble.dart';
import '../translate/foreign.dart' show Offer;
import '../translate/translate_menu.dart' show neverOffer;
import '../translate/lang_names.dart' show langName;
import '../voice/chat_transcripts.dart';
import '../voice/voice_text.dart' show theirWordsLang;
import '../voice/ui/transcript_line.dart';
import '../voice/voice_transcripts.dart' show voiceTranscriptsIfOn;
import '../widgets/desk_select.dart';
import '../widgets/decode_px.dart';
import '../atmosphere.dart';
import '../notifications.dart' show clearNotificationsFor;
import 'dev_about_sheet.dart' show devForwardTarget;
import 'chat_screen.dart' show SearchHead, firstUrl;
import 'package:flutter/foundation.dart'
    show ValueListenable, listEquals, setEquals;
import 'package:flutter/material.dart';
import '../drafts.dart';
import '../wallpaper.dart';
import '../widgets/chat_backdrop.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import '../stickers/sticker_bubble.dart';
import '../stickers/sticker_flight.dart';
import '../stickers/sticker_pack.dart' show Sticker, StickerLibrary;
import '../stickers/sticker_sheet.dart'
    show GifPick, PhoneGifPick, StickerButton, StickerPick, showStickerSheet;
import '../gifs/gif_engine.dart' show appGifTabs, keepGifOf;
import '../gifs/gif_picture.dart';
import '../stickers/sticker_view.dart' show StickerBudget;
import '../stickers/sticker_wire.dart' show StickerWire;
import '../backup.dart' show outOfSpace;
import '../main.dart'
    show
        ChatHit,
        GroupPhotoLine,
        typeLeaf,
        linkedRole,
        deviceGroupWaits,
        appState,
        AppStateFiles,
        kNotSent,
        session,
        sessionQuiet,
        claimChat,
        releaseChat,
        newMsgUid,
        torStrictGetOnIsolate,
        torValve,
        shredFile,
        kAdminGone,
        themeRevision,
        AppStateOutbox,
        AppStateAsks,
        AppStateOldPeers,
        kOldPeerWait,
        AppStateMessages,
        AppStateRoute,
        AppStatePrefs,
        AppStateProfile,
        AppStateScreen,
        AppStateVault,
        AppStateGroups,
        AppStateSession,
        AppStateVoice,
        AppStateRefresh,
        AppStateRooms;
import '../widgets/reconnect_valve.dart';
import '../cjk_locale.dart' show withHan;
import '../theme.dart';
import '../link_view.dart' show sendReadsBlocked;
import '../media_progress.dart';
import '../transfers.dart' show fileWaitOf, fileWaits;
import '../widgets/file_wait.dart';
import '../msg_order.dart';
import '../widgets/earlier_chip.dart';
import '../group_send_watch.dart';
import '../devices/own_answer.dart' show kAnswerPhoneLate;
import '../media_send.dart' show cancelMediaSend, mediaInflight;
import '../clean_media.dart';
import '../doc_clean/doc_kinds.dart' show DocTrace;
import '../doc_clean/doc_words.dart' show askSendAsItIs, docCleanedLine;
import '../image_strip.dart';
import '../widgets/group_face.dart';
import '../widgets/kryfo_avatar.dart';
import '../widgets/burn_fade.dart';
import '../seen_timers.dart';
import '../read_burn.dart';
import '../widgets/row_anchor.dart'
    show HoldScrollController, RowAnchor, RowAnchors, holdRowsInView;
import 'group_info_screen.dart';
import '../group_end.dart' show GroupEnd, groupEndOf;
import '../widgets/motion.dart'
    show
        haloRoute,
        SendPill,
        PrivacyMode,
        TorStatus,
        motionStill,
        kHouseCurve,
        kHouseTime;
import '../widgets/chat_parts.dart';
import '../widgets/file_reach.dart';
import '../group_media_send.dart' show groupOwedTick;
import '../widgets/message_menu.dart';
import '../rooms.dart';
import '../widgets/notice_banner.dart';
import '../widgets/room_countdown.dart';
import '../widgets/room_join.dart';
import '../widgets/swipe_to_reply.dart';
import 'room_link_sheet.dart';
import '../dlog.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/enter_sends.dart';
import '../widgets/shift_tap_guard.dart';
import '../widgets/held_menu.dart';
import '../widgets/menu_backdrop.dart';
import '../widgets/menu_place.dart';
import '../mentions.dart';
import '../widgets/link_stub.dart';
import '../widgets/place_stub.dart';
import 'camera_screen.dart';
import '../link_preview.dart' show titleFromHtml, senderPreview, WordLinks;
import '../widgets/preview_strip.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/moved_strip.dart';
import '../widgets/empty_chat.dart';
import '../widgets/swap.dart' show FadeSwap, RiseSwap;
import '../widgets/ease_size.dart';
import '../l10n/l10n.dart';
import '../l10n/dates.dart';
import '../l10n/marked.dart';
import '../l10n/numbers.dart';
import '../widgets/video_viewer.dart';
import '../chat_shots.dart' show ShotsPacer, kShotsByMe, shotsKeeps;
import '../group_shots.dart';
import '../widgets/shots_line.dart';
import '../widgets/photo_viewer.dart' show photoHeroTag;
import '../widgets/voice_mic.dart';
import '../polls.dart';
import '../widgets/halo_hero.dart';
import '../widgets/new_poll_sheet.dart';
import '../widgets/poll_card.dart';
import '../widgets/stroke_icon.dart';
import '../widgets/written_field.dart';
import '../bidi_safe.dart';
import '../container.dart' show HaloContainer;
import '../lock_guard.dart' show LockDropped, lockGuard, onScreen;
import '../voice_format.dart' show isVoiceName, kVoiceWav;
import '../voice_length.dart' show voiceFileMs;
import '../voice_opus.dart' show voiceForWire;
import '../voice_speed.dart' show VoiceSpeed;
import '../widgets/react_taps.dart';
import '../widgets/row_ticks.dart';
import '../format/format_lane.dart';
import '../reactions/react_hint.dart';
import '../widgets/once_told.dart';
import '../widgets/burn_sheet.dart';
import '../widgets/voice_parts.dart' show voiceFileFree, voicePeaksSame;
import '../desktop/desktop_mode.dart' show canShareOut, onDesktop;
import '../desktop/attach_tray.dart';
import '../desktop/drag_in.dart' show DragInZone;
import '../wide/read_width.dart';
import '../wide/wide_pane.dart' show PaneBack, PaneFind;
import '../desktop/title_bar.dart' show deskBoxRect;

// our nickname for a member, or nothing so the id shows. a room member is a
// key, not a person we know, so it gets the short tag instead.
String? _senderLabel(Map<String, String> nickById, String peer) =>
    nickById[peer] ??
    (looksLikeRoomKey(peer)
        ? roomTag(peer)
        : handleFor(peer) == null
        ? null
        : '@${handleFor(peer)}');

/// the widest a group bubble is drawn: the 1:1 cap, so a long line leaves
/// a gap on the start side, or what its media is drawn at if that is wider
@visibleForTesting
double groupBubbleCap(double screenWidth, {double own = 0}) =>
    math.max(screenWidth * 0.78, own);

/// the row of a file of this phone's, kept by [save] only with its group
/// still here. a group that ended under the picker, the camera or the
/// recorder, or a row that could not be kept, takes the file at [path]
/// with it: nothing of it stays on the phone. false then
@visibleForTesting
Future<bool> keepOwnGroupFile(String path, Future<bool> Function() save) async {
  var kept = false;
  try {
    kept = await save();
  } catch (e) {
    dlog('group file: row not kept (${e.runtimeType})');
  }
  if (!kept) await shredFile(path);
  return kept;
}

// a group gone from here closes its screen. in front it goes at once; under
// other screens only when this phone was taken out, since a leave from the
// info screen pops both itself and one more pop would close the app.
// [above] is what stands over it, nearest first: what it opened goes with
// it, a chat opened over that from elsewhere stays with all above it
@visibleForTesting
bool closeGoneGroup(
  NavigatorState nav,
  Route<dynamic> route, {
  required bool removed,
  List<Route<dynamic>> above = const [],
}) {
  if (route.isCurrent) {
    nav.pop();
    return true;
  }
  if (!removed || !route.isActive) return false;
  final stop = above.indexWhere(isChatPage);
  if (stop < 0) {
    nav.popUntil((r) => r == route);
    nav.pop();
    return true;
  }
  for (final r in above.take(stop).toList().reversed) {
    if (r.isActive) nav.removeRoute(r);
  }
  nav.removeRoute(route);
  return true;
}

/// whether a bubble ends its sender's run: the next one drawn is someone
/// else's, another day, or two minutes on or more
bool endsSenderRun({
  required String sender,
  required bool out,
  required DateTime when,
  required ({String sender, bool out, DateTime when})? next,
}) {
  if (next == null) return true;
  if (next.out != out || (!out && next.sender != sender)) return true;
  if (next.when.year != when.year ||
      next.when.month != when.month ||
      next.when.day != when.day) {
    return true;
  }
  return next.when.difference(when).inSeconds.abs() >= 120;
}

/// an incoming bubble names its sender at the start of their run: after
/// someone else, after one of ours, under a new day's chip
@visibleForTesting
bool startsSenderRun({
  required String sender,
  required DateTime when,
  required ({String sender, bool inbound, DateTime when})? prev,
}) {
  if (prev == null) return true;
  if (prev.sender != sender || !prev.inbound) return true;
  return prev.when.year != when.year ||
      prev.when.month != when.month ||
      prev.when.day != when.day;
}

// the groups open in the stack, by id: a tap for one goes back to it
// rather than stacking a second copy whose draft would win
final Map<String, List<_GroupChatScreenState>> _openGroups = {};

/// what a group send answers, and what of a kept quote it leaves with the
/// words: only the bar that shows is answered. one still being looked up,
/// or one of someone blocked, is never sent, and goes only with the words
/// it was kept for
@visibleForTesting
({String? answers, String? pending, String? hidden}) quoteOnSend({
  String? shown,
  String? pending,
  String? hidden,
  required bool words,
}) => (
  answers: shown,
  pending: words ? null : pending,
  hidden: words ? null : hidden,
);

/// whether [id]'s group is the page in front, its own sheets over it or
/// not: its composer is being typed in, not a draft left behind
bool groupOnScreen(String id) => (_openGroups[id] ?? const []).any(
  (s) => s.mounted && pageInFront(ModalRoute.of(s.context)),
);

/// [id]'s timed draft in [c] went: a composer of it still open empties,
/// its quote too
void emptyGroupComposer(HaloContainer c, String id) {
  for (final s in _openGroups[id] ?? const <_GroupChatScreenState>[]) {
    if (s.mounted && s._memo == c.chatKey(id)) s._timedDraftGone();
  }
}

/// a group's unsent words go with it, from an open composer too: its screen
/// closing would write them back
Future<void> dropGroupDraft(String id) {
  for (final s in _openGroups[id] ?? const <_GroupChatScreenState>[]) {
    if (s.mounted) s._msgCtrl.clear();
  }
  return dropDraft(session.draftsOf(id), id, group: true);
}

/// pops [nav] back to [groupId]'s open screen. false when it is not open
/// there
bool backToOpenGroup(NavigatorState nav, String groupId) =>
    backToPage(nav, [...?_openGroups[groupId]]);

/// a group message's words to edit. null when cancelled or dismissed
@visibleForTesting
Future<String?> showGroupEditSheet(
  BuildContext context,
  String text,
) => showHaloSheet<String>(
  context,
  scroll: true,
  builder: (_) => OwnedText(
    initial: text,
    builder: (ctx, ctrl) => Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        // the keyboard, or the navigation bar when it is down
        bottom:
            math.max(
              MediaQuery.paddingOf(ctx).bottom,
              MediaQuery.viewInsetsOf(ctx).bottom,
            ) +
            20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SheetHandle(),
          Text(
            l10n.groupChatEditMessage,
            style: HaloType.serif(
              size: 20,
              italic: true,
              color: HaloColors.amberText,
            ),
          ),
          const SizedBox(height: 14),
          // enter saves on a computer, as it sends in the composer
          EnterSends(
            controller: ctrl,
            onSend: () => Navigator.pop(ctx, ctrl.text),
            child: ShiftTapGuard(
              controller: ctrl,
              child: TextField(
                controller: ctrl,
                enableIMEPersonalizedLearning: false,
                autofocus: true,
                // a long message scrolls in the field, so save stays in view
                minLines: 1,
                maxLines: 6,
                cursorColor: HaloColors.amber,
                style: HaloType.sans(size: 15),
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: HaloColors.line2),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: HaloColors.amber),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(
                  l10n.commonCancel,
                  style: HaloType.sans(size: 13, color: HaloColors.text),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.pop(ctx, ctrl.text),
                child: Text(
                  l10n.commonSave,
                  style: HaloType.sans(
                    size: 14,
                    weight: FontWeight.w500,
                    color: HaloColors.amberText,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ),
);

// the newest row id held when a group was last left, keyed by
// session.chatKey like the drafts
final Map<String, int> _lastRowPerGroup = {};

class GroupChatScreen extends StatefulWidget {
  final String groupId;
  // open at this message, lit for a moment (from search)
  final String? jumpToUid;
  const GroupChatScreen({super.key, required this.groupId, this.jumpToUid});
  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen>
    with
        WidgetsBindingObserver,
        BackOnTop<GroupChatScreen>,
        HeldMenu<GroupChatScreen> {
  final _msgCtrl = FormatController();
  // the people @ can offer, refreshed with the roster
  List<MentionCandidate> _mentionable = const [];
  final _scrollCtrl = HoldScrollController();
  final List<_GMsg> _messages = [];

  // when the oldest of ours still going was written. a file that is
  // plainly moving is not waiting, and neither is a row that already reads
  // as failed
  DateTime? _waitingSince() {
    DateTime? oldest;
    for (final m in _messages) {
      if (m.direction != 'out' || !m.pending) continue;
      if (appState.linkUp &&
          m.msgUid != null &&
          mediaInflight.contains(m.msgUid)) {
        continue;
      }
      if (oldest == null || m.when.isBefore(oldest)) oldest = m.when;
    }
    return oldest;
  }

  bool _showScrollDown = false;
  // others' messages that came in while reading back, for the jump button.
  // counted as they arrive: older pages and reloads add none
  int _unseenNew = 0;
  // came in written well before the bottom, up the thread (EarlierChip)
  final _earlier = EarlierArrivals();
  String _groupName = '';
  int _memberCount = 0;
  // who this phone is in this chat: its kryfo id, or its key in a room
  String _me = '';
  // nobody else is in it: a room before anyone joins, or a group everyone
  // else left. a send would reach nobody and only turn failed
  bool _alone = false;

  // true, and says so, when there is nobody to send to. a room not let in
  // yet has nobody either: no member reads its key
  bool _nobodyToRead() {
    if (_waiting) {
      HapticFeedback.lightImpact();
      return true;
    }
    if (!_alone) return false;
    HapticFeedback.lightImpact();
    showHaloToast(context, l10n.groupChatNobodyToReadIt);
    return true;
  }

  // the room did not answer: the join goes again and the wait starts over.
  // the panel turns back to waiting at once, the relays take their time
  void _knockAgain() {
    HapticFeedback.selectionClick();
    setState(() => _joiningAt = DateTime.now().millisecondsSinceEpoch);
    final id = widget.groupId;
    unawaited(() async {
      try {
        await appState.retryRoomJoin(id);
      } catch (e) {
        dlog('room join again: ${e.runtimeType}');
      }
    }());
  }

  // a group whose admin "this isn't them" took off this phone: left as
  // the group info page leaves one
  Future<void> _leaveAdminGone() async {
    final ok = await showConfirmSheet(
      context,
      title: l10n.groupInfoLeaveGroup,
      line: leaveLine(room: false, admin: false),
      yes: l10n.groupInfoLeave,
    );
    if (!ok || !mounted) return;
    await appState.leaveGroupAndAnnounce(widget.groupId);
    if (mounted) Navigator.of(context).pop();
  }

  // nothing in it to lose: the room goes from this phone, and the screen
  // with it
  void _leaveWaiting() {
    HapticFeedback.mediumImpact();
    final id = widget.groupId;
    Navigator.of(context).pop();
    unawaited(appState.leaveRoom(id));
  }

  // quoted messages above the rows held, read once by uid: what their
  // quote shows until they are brought in. null while asked
  final Map<String, _GMsg?> _farQuotes = {};
  // quoted uids the database no longer has
  final Set<String> _farGone = {};

  _GMsg? _farQuote(String uid) {
    if (_farGone.contains(uid)) return null;
    if (_farQuotes.containsKey(uid)) {
      final far = _farQuotes[uid];
      // one past its time is gone, read or not
      final burn = far?.burnAt;
      if (burn != null && burn <= DateTime.now().millisecondsSinceEpoch) {
        _farQuotes.remove(uid);
        _farGone.add(uid);
        return null;
      }
      return far;
    }
    _farQuotes[uid] = null;
    // after this frame: it is asked from a build
    Future.microtask(() async {
      Map<String, Object?>? r;
      try {
        r = await session.groupMessageIn(widget.groupId, uid);
      } catch (_) {
        r = null;
      }
      if (!mounted) return;
      setState(() {
        if (r == null) {
          _farQuotes.remove(uid);
          _farGone.add(uid);
          return;
        }
        final from = r['peer_id'] as String;
        _farQuotes[uid] = _GMsg(
          sender: from,
          senderName: _nameOf(from),
          direction: r['direction'] as String,
          text: (r['plaintext'] as String?) ?? '',
          when: DateTime.fromMillisecondsSinceEpoch(rowWrittenAt(r)),
          sticker: StickerWire.parse(r['sticker']),
          burnAt: r['burn_at'] as int?,
          burnSecs: (r['burn_secs'] as num?)?.toInt(),
          burnUnseen: r['burn_unseen'] == 1,
          msgUid: uid,
          mediaPath: r['media_path'] as String?,
          filePath: r['file_path'] as String?,
          fileName: r['file_name'] as String?,
        );
      });
    });
    return null;
  }

  String _nameOf(String id) {
    for (final c in appState.contacts) {
      final n = contactName(id, c.nickname);
      if (c.haloId == id && n.named) return n.main;
    }
    return _senderLabel(const {}, id) ?? id;
  }

  int? _faceOf(String id) {
    for (final c in appState.contacts) {
      if (c.haloId == id) return c.avatar;
    }
    return null;
  }

  // burner room state: when it ends, and whether this is the first open
  int? _roomExpiresAt;
  bool _roomBanner = false;
  bool get _isRoom => _roomExpiresAt != null;
  // joined off a link and not let in yet: when the join went
  int? _joiningAt;
  bool get _waiting => _isRoom && _joiningAt != null;
  bool _isAdmin = false;
  // its admin was taken off this phone ("this isn't them"): no change to
  // the group reaches it any more
  bool _adminGone = false;
  // on the phone: a linked computer had it made. the line says so until
  // the person closes it
  String? _madeFrom;
  // members on an older Kryfo whom no session here reaches: they get
  // nothing from this phone until they update
  List<String> _needUpdate = const [];

  // a member counts only after a while in the group: read again as it
  // passes
  Future<void> _needUpdateTick() async {
    final now = await appState.groupWaitsForUpdate(widget.groupId);
    if (!mounted || listEquals(now, _needUpdate)) return;
    setState(() => _needUpdate = now);
  }

  // its admin ended it: what it held is gone, and nothing is written here
  GroupEnd? _end;
  // its screenshot block, and this screen's hold on the window's flag:
  // from the list before the first frame, a room's or a group's
  GroupShots _shots = const GroupShots();
  // where the group's photo last changed, for its quiet line
  GroupPhotoLine? _photoLine;
  late final _shotsHold = ShotsPacer(appState.forceSecure);
  // who its lines name: the admin on record
  String? _adminId;
  bool _sending = false;
  // at most six stickers play at once in the whole chat
  final _stickers = StickerBudget(6);
  // stickers flying in from the sheet, by message uid. a bubble stays
  // hidden until its flight is down
  final Map<String, StickerLanding> _landings = {};
  final List<VoidCallback> _flights = [];
  _GMsg? _replyTo;
  final _composerFocus = FocusNode();
  // the quote a kept draft had, until the messages are here to find it in
  String? _draftReply;
  // a kept quote of someone blocked: out of sight, never sent, kept in the
  // draft, and shown again once they are not blocked
  String? _hiddenQuote;
  // the bubble under an open menu: hidden in the list, drawn lifted above
  // the blur
  String? _liftedUid;
  final GlobalKey _jumpKey = GlobalKey();
  String? _jumpUid;
  String? _rippleUid;
  // a bubble drawn again alone: a reaction and its ring
  final _rowTicks = RowTicks();
  // keyed by the uid of the row each divider precedes. index keys reparent
  // when rows shift (burns), and dayMs keys repeat when a late older message
  // splits a day into two runs: two dividers, one GlobalKey. the anchor uid
  // is unique per divider and stable.
  final Map<String, GlobalKey> _dayKeys = {};
  final Map<String, int> _dayMsOf = {};
  final GlobalKey _listKey = GlobalKey();

  // the day dividers key off "is this a different day from the message
  // before it", so an out-of-order list emits two dividers for one day and
  // both grab the same GlobalKey.
  void _normaliseMessages() {
    _messages.sort(
      (a, b) => byWritten(
        a.when.millisecondsSinceEpoch,
        a.rowid,
        b.when.millisecondsSinceEpoch,
        b.rowid,
      ),
    );
    final seen = <String>{};
    _messages.retainWhere((m) {
      final id = m.msgUid;
      if (id == null) return true;
      return seen.add(id);
    });
  }

  final ValueNotifier<String?> _stickyLabel = ValueNotifier(null);
  final ValueNotifier<bool> _stickyShown = ValueNotifier(false);
  int? _stickyDayMs;
  Timer? _stickyHideTimer;
  bool _suppressSticky = true;
  DateTime _lastSticky = DateTime.fromMillisecondsSinceEpoch(0);
  bool _searching = false;
  // ctrl+f on the desktop's pane
  final _find = PaneFind();
  final _searchCtrl = TextEditingController();
  // what was looked for; the hits over the whole group (chat_find.dart),
  // their row ids, and the one in view
  String _query = '';
  final _hits = ChatFind();
  Set<int> _matchSet = {};
  int _matchAt = -1;
  bool _finding = false;
  late final _slow = SlowLine((on) {
    if (mounted) setState(() => _finding = on);
  });
  // where a jump loads the thread from, while it does
  ChatHit? _reachFrom;
  // the last row held while the rows stop short of the newest: a window
  // around a message far up. null when the newest is held
  ChatHit? _windowEnd;
  bool _loadingNewer = false;
  // the next load is the newest page alone
  bool _freshPage = false;
  // theirs that came while the window was away, and the newest row then
  final Set<String> _windowNew = {};
  int _windowFloor = 0;
  Timer? _queryWait;
  // what this group shows behind it (wallpaper.dart)
  ChatWall _wall = ChatWall.none;
  static const _pageSize = 60;
  bool _hasMore = true;
  bool _loadingOlder = false;
  // the whole thread fit the first page: a reload reads it whole, it is
  // small. paging up or a jump never sets it
  bool _pagedOut = false;
  // ghost mode, kept as the 1:1 chats keep it. when on, new messages carry
  // a burn timer; receivers compute the burn deadline locally.
  bool _ghost = false;
  // the timed setting read: until then new words keep the draft's timer
  bool _ghostKnown = false;
  // this group's voice notes go out disguised
  bool _disguise = false;
  int _burnSeconds = 300; // 5 min default, same as 1:1
  // the burn and the auto retry run only while the group is in view, and
  // catch up the moment it is back
  final _timers = SeenTimers();
  late final SeenJob _burn;
  int _lastBurnSec = 0;
  bool _loading = false;
  // a message of ours some members still lack, by uid
  Map<String, ({int have, int of, int gaveUp})> _reach = const {};
  bool _reloadQueued = false;
  bool _loaded = false; // first full load done, gates the fast append
  int _seenRev = -1; // last group rev we reloaded for
  // this group in the session that opened it, for what is kept between
  // visits
  late final String _memo;
  // the group's voice notes as words, made on the phone
  late final ChatTranscripts? _transcripts = switch (voiceTranscriptsIfOn()) {
    final hub? => ChatTranscripts(
      hub,
      widget.groupId,
      theirLang: () => theirWordsLang([
        for (final m in _messages.reversed)
          if (m.direction == 'in' && m.text.isNotEmpty) m.text,
      ]),
    ),
    null => null,
  };

  // theirs in other languages, translated on the phone
  late final ChatTranslation? _translation = switch (translationHubIfOn()) {
    final hub? => ChatTranslation(hub, widget.groupId),
    null => null,
  };

  // a message that went: its translation and its note's words go from
  // memory now, a run for it stops
  void _forgetTranscript(_GMsg m) {
    _translation?.forget(trKeyOf(m.msgUid, m.came), m.text);
    final uid = m.msgUid;
    if (uid != null && isVoiceName(m.fileName)) _transcripts?.forget(uid);
  }

  // android's word that this chat was screenshotted or is recorded: one
  // quiet line here, on this phone alone
  VoidCallback? _unwatchCaptures;
  void _captured(Capture what) {
    if (!mounted || lockState.locked) return;
    // a secure window came out black: until a phone shows the callback
    // stays quiet there, nothing is said
    if (appState.windowSecure) return;
    if (ModalRoute.of(context)?.isCurrent == false) return;
    showHaloToast(context, captureLine(what));
  }

  // a quote's words wait for its spoilers to be read: shown once they are
  bool _formatsWait = false;
  void _formatsIn() {
    if (!_formatsWait || !mounted) return;
    _formatsWait = false;
    setState(() {});
  }

  // the lock let go of every range: read the chat's again at once, so its
  // bubbles do not wait one by one
  void _formatsAgain() {
    if (!lockState.locked && mounted) {
      unawaited(formatCache.loadChat(formatChatOf('', widget.groupId)));
    }
  }

  // [text] of [m] with its spoilers hidden, or a wait until they are read
  String _spoilerSafe(FormatKey? k, String text) {
    final shown = formatCache.masked(k, text);
    if (shown != null) return shown;
    _formatsWait = true;
    return '\u2026';
  }

  @override
  void initState() {
    super.initState();
    _unwatchCaptures = captureWatch.watch(_captured);
    // the hold menu's first-time pill asks without waiting
    OnceTold.warm(kReactHoldTold);
    formatCache.addListener(_formatsIn);
    lockState.addListener(_formatsAgain);
    _memo = session.chatKey(widget.groupId);
    _tray.addListener(_trayMoved);
    chatShown(widget.groupId);
    showInChat.addListener(_showAsked);
    // a computer: the chat opens ready to type
    if (onDesktop) _composerFocus.requestFocus();
    _loadWall();
    // set from its info page or under appearance: shown at once
    wallpaperRevision.addListener(_loadWall);
    // the chat list already knows the header: the tile flies in with its
    // letter and the count is right from the first frame
    for (final g in appState.groups) {
      if (g.groupId != widget.groupId) continue;
      _groupName = g.name;
      _memberCount = g.memberCount;
      _isAdmin = g.isAdmin;
      _roomExpiresAt = g.expiresAt;
      _joiningAt = g.joiningAt;
      if (g.endedBy != null) _end = (at: 0, by: g.endedBy!);
      // and the menus are kept from the first frame on
      if (g.shotsBlocking && g.expiresAt == null) {
        _shots = GroupShots(on: true, all: g.shotsForAll, known: true);
      }
      break;
    }
    // never drawn uncovered: the read below settles it
    _shotsHold.want(appState.shotsBlocksGroup(widget.groupId), now: true);

    claimChat('group:${widget.groupId}');
    (_openGroups[widget.groupId] ??= []).add(this);
    WidgetsBinding.instance.addObserver(this);
    // read once, before the first sticker row asks for it. a failure here is
    // the row's to show when it loads again
    StickerLibrary.load().ignore();
    lockState.addListener(_lockLifted);
    // a room is never in the app switcher and never screenshotted. the flag
    // is set the moment we know it is a room, if the list did not know it
    // yet, and cleared on the way out.
    session.getGroup(widget.groupId).then((g) async {
      if (!mounted || g == null || g['room_pub'] == null) return;
      setState(() {
        _roomExpiresAt = g['expires_at'] as int?;
        _roomBanner = (g['room_seen'] as int? ?? 0) == 0;
      });
      // gone already: nothing is held for a screen that let go
      if (!_left) _shotsHold.want(true);
      // the creator's first open: hand them the invite right away, that is
      // the only thing an empty room is for
      if (_roomBanner && (g['is_admin'] as int? ?? 0) == 1) {
        await Future.delayed(const Duration(milliseconds: 450));
        final link = await appState.roomLinkFor(widget.groupId);
        if (link != null && mounted) await showRoomLinkSheet(context, link);
      }
    });
    // opened under the lock: marked read once it lifts
    lockGuard.isLocked() ? _underLock = true : _markRead();
    // the draft left behind last time this group was open
    final rows = session.draftsOf(widget.groupId);
    final kept = heldDraft(rows.container, widget.groupId, group: true);
    _msgCtrl.text = kept?.text ?? '';
    _draftReply = kept?.replyTo;
    // after a stopped process it is only in its row
    if (kept == null) unawaited(_readDraft(rows));
    // kept on every keystroke, so it survives leaving the group and the app
    _msgCtrl.addListener(_keepDraft);
    _scrollCtrl.addListener(_updateSticky);
    _scrollCtrl.addListener(_onGroupScroll);
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) _suppressSticky = false;
    });
    _load();
    _loadDisguise();
    // received notes play at this identity's speed
    unawaited(VoiceSpeed.use(session.container));
    appState.loadChatBurn(widget.groupId, group: true).then((p) {
      if (mounted) {
        setState(() {
          _ghost = p.$1;
          _burnSeconds = p.$2;
          _ghostKnown = true;
        });
      }
    });
    appState.addListener(_onAppStateChanged);
    groupOwedTick.addListener(_reachMoved);
    fileWaits.addListener(_waitsMoved);
    _timers.every(const Duration(seconds: 30), _autoRetryTick);
    _timers.every(kOldPeerWait, () => unawaited(_needUpdateTick()));
    _burn = _timers.until(_burnWait, _burnTick);
    // back in view: what shows now has been read
    _reads.keepTime(_timers);
    _scrollCtrl.addListener(_reads.look);
    _scrollCtrl.addListener(_lookEarlier);
  }

  final RowAnchors _anchors = RowAnchors();

  // the route this chat is on: a sheet, a dialog or a see-through page over
  // it leaves it drawn but not read
  ModalRoute<Object?>? _route;

  // others' timed messages start counting once read here
  late final _reads = ReadBurns(
    anchors: _anchors,
    allowed: () => !lockGuard.isLocked() && !sessionQuiet,
    reading: () =>
        _timers.seen &&
        (_route?.isCurrent ?? true) &&
        !lockGuard.isLocked() &&
        !sessionQuiet,
    waiting: () => [
      for (final m in _messages)
        if (m.burnUnread && !m.removing && m.msgUid != null) m.msgUid!,
    ],
    light: _lightRead,
  );

  // what is acted on is read: opened, played, voted on, held or answered
  void _touched(_GMsg m) {
    if (m.burnUnread) _reads.touched(m.msgUid);
  }

  Future<Map<String, int>> _lightRead(List<String> uids) async {
    final at = await session.lightReadBurns(widget.groupId, uids);
    if (!mounted || at.isEmpty) return at;
    setState(() {
      // older rows lit along with them come back too
      for (final m in _messages) {
        final t = at[m.msgUid];
        if (t != null && m.burnUnread) {
          m.burnAt = t;
          m.burnUnseen = false;
        }
      }
    });
    // a pin that waited shows now
    unawaited(_refreshPinCount());
    return at;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timers.watch(context);
    _route = ModalRoute.of(context);
    _find.attach(context, () {
      if (!_searching && !_waiting && _end == null) _openSearch();
    });
    // what covered the chat has gone: what shows now is read
    _reads.look();
  }

  // when the burn looks again: the next deadline, or the countdown's next
  // second. nothing while no message here counts down
  Duration? _burnWait() {
    final now = DateTime.now().millisecondsSinceEpoch;
    // what waited its day counts from then, in the frame that asks
    _startWaited(now);
    var ghosts = false;
    int? soonest;
    // a row still waiting starts counting a day after it came
    final starts = <int>[];
    for (final m in _messages) {
      if (m.burnWaits) {
        starts.add(burnStartBy(m.came, now));
      }
      final at = m.burnAt;
      if (at == null) continue;
      ghosts = true;
      if (m.removing || m.sending || m.failed) continue;
      if (soonest == null || at < soonest) soonest = at;
    }
    return burnWaitStarts(
      now,
      ghosts: ghosts,
      soonest: soonest,
      starts: starts,
    );
  }

  // what waited a day unread counts from then, as the sweep writes it
  void _startWaited(int now) {
    for (final m in _messages) {
      if (!m.burnWaits) continue;
      final s = burnStartBy(m.came, now);
      if (s > now) continue;
      m.burnAt = s + m.burnSecs! * 1000;
      m.burnUnseen = true;
    }
  }

  void _burnTick(bool back) {
    if (!mounted) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    _startWaited(now);
    // one pass, and no list unless something actually burnt. most groups
    // carry no ghosts at all
    List<_GMsg>? expired;
    var anyGhost = false;
    for (final m in _messages) {
      if (m.burnAt == null) continue;
      anyGhost = true;
      if (m.burnAt! <= now && !m.removing && !m.sending && !m.failed) {
        (expired ??= []).add(m);
      }
    }
    if (!anyGhost) return;
    if (expired != null) {
      for (final m in expired) {
        m.removing = true;
        if (m.msgUid != null) _earlier.drop(m.msgUid!);
        _forgetTranscript(m);
      }
      if (back) {
        // it burned while the group was out of view: gone, as it would be
        // by now, with no burn played for it
        _messages.removeWhere(expired.contains);
        for (final m in expired) {
          if (m.msgUid != null) session.deleteMessage(m.msgUid!);
        }
      } else {
        for (final m in expired) {
          // it burns, then its row folds (LeaveFold); pulled sooner, the
          // animation is cut off and the messages around it jump
          Future.delayed(kLeaveGone, () {
            if (mounted) setState(() => _messages.remove(m));
            if (m.msgUid != null) session.deleteMessage(m.msgUid!);
          });
        }
        HapticFeedback.lightImpact();
      }
    }
    // repaint when something expired or the countdown changes second
    final sec = now ~/ 1000;
    if (expired != null || sec != _lastBurnSec) {
      _lastBurnSec = sec;
      setState(() {});
    }
  }

  // the line for what came up the thread, above the jump button
  Widget _earlierLine() => Positioned(
    left: 16,
    right: 16,
    bottom: 0,
    child: Center(
      child: EarlierChip(
        count: _earlier.count,
        lifted: _showScrollDown,
        onTap: _toEarlier,
      ),
    ),
  );

  // jump to newest, same control as 1:1
  Widget _scrollDownButton() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 12,
      child: Center(
        child: JumpDownButton(
          shown: _showScrollDown,
          count: _unseenNew,
          label: l10n.groupChatJumpToTheNewest,
          onTap: () {
            if (_windowEnd != null) {
              unawaited(_toNewest());
              return;
            }
            setState(() => _unseenNew = 0);
            _scrollToEnd();
          },
        ),
      ),
    );
  }

  void _onGroupScroll() {
    if (!_scrollReady) return;
    final show = !_nearNewest || _windowEnd != null;
    if (!show) _unseenNew = 0;
    if (show != _showScrollDown && mounted) {
      setState(() => _showScrollDown = show);
    }
    // the settle window also stops a stray pre-jump scroll event on open
    // from loading older and anchoring the view at the top.
    if (_suppressSticky) return;
    if (_pixels < 400) _loadOlder();
    // a window's next page down, near its bottom
    if (_windowEnd != null && _maxScroll - _pixels < 600) _loadNewer();
  }

  // the window's end moved a page down and the window read again; the
  // newest reached ends it
  Future<void> _loadNewer() async {
    final end = _windowEnd;
    if (end == null || _loadingNewer || _loading) return;
    _loadingNewer = true;
    try {
      final rows = await session.groupMessagesAfterAt(
        widget.groupId,
        end,
        limit: _pageSize + 1,
      );
      if (!mounted || !identical(_windowEnd, end)) return;
      if (rows.length <= _pageSize) {
        _windowEnd = null;
        _windowNew.clear();
        _unseenNew = 0;
      } else {
        final last = rows[_pageSize - 1];
        _windowEnd = (id: (last['rowid'] as int?) ?? 0, at: rowWrittenAt(last));
      }
      await _load();
    } catch (e) {
      dlog('window: next page not read (${e.runtimeType})');
    } finally {
      _loadingNewer = false;
    }
  }

  // back to the newest page: the window is let go
  Future<void> _toNewest() async {
    // the window ends inside that load, never before it
    _freshPage = true;
    await _load();
    if (mounted) _scrollToEnd(instant: true);
  }

  // who is blocked, refreshed with every load. appState.contacts is
  // accepted-only and would miss anyone blocked while still a stranger.
  Set<String> _blocked = {};

  List<Map<String, Object?>> _withoutBlocked(List<Map<String, Object?>> rows) {
    if (_blocked.isEmpty) return rows;
    return [
      for (final r in rows)
        if (!_blocked.contains(r['peer_id'])) r,
    ];
  }

  Future<void> _loadOlder() async {
    if (_loadingOlder || !_hasMore) return;
    _loadingOlder = true;
    try {
      final oldest = _oldestHeld();
      _blocked = await session.blockedIds();
      final rows0 = await session.groupMessagesPage(
        widget.groupId,
        beforeRowid: oldest?.rowid,
        beforeAt: oldest?.when.millisecondsSinceEpoch,
        limit: _pageSize + 1,
      );
      // a blocked member is out of sight here too, not only at the door.
      // the page size is judged before the filter, or one filtered row
      // ends paging for good.
      _hasMore = rows0.length > _pageSize;
      final rows = _withoutBlocked(rows0);
      if (!mounted) return;
      if (_hasMore && rows.isNotEmpty && rows.length == rows0.length) {
        rows.removeAt(0);
      }
      if (rows.isEmpty) return;
      final uids = rows
          .map((r) => r['msg_uid'] as String?)
          .where((u) => u != null && u.isNotEmpty)
          .cast<String>()
          .toList();
      final reactions = await session.loadReactionsFor(uids);
      final votes = await session.pollVotesFor(uids);
      if (!mounted) return;
      final nickById = <String, String>{};
      for (final c in appState.contacts) {
        final n = c.nickname;
        if (n != null && n.isNotEmpty) nickById[c.haloId] = n;
      }
      final older = <_GMsg>[];
      for (final r in rows) {
        final uid = r['msg_uid'] as String?;
        final rxMap = <String, String>{};
        if (uid != null && reactions[uid] != null) {
          for (final e in reactions[uid]!) {
            rxMap[e.key] = e.value;
          }
        }
        final dir = r['direction'] as String;
        final m = _GMsg(
          sender: r['peer_id'] as String,
          senderName: _senderLabel(nickById, r['peer_id'] as String),
          direction: dir,
          text: r['plaintext'] as String,
          when: DateTime.fromMillisecondsSinceEpoch(rowWrittenAt(r)),
          sticker: StickerWire.parse(r['sticker']),
          burnAt: r['burn_at'] as int?,
          burnSecs: (r['burn_secs'] as num?)?.toInt(),
          burnUnseen: r['burn_unseen'] == 1,
          msgUid: uid,
          replyTo: r['reply_to'] as String?,
          mediaPath: r['media_path'] as String?,
          filePath: r['file_path'] as String?,
          fileName: r['file_name'] as String?,
          voiceDisguised: ((r['voice_disguised'] as int?) ?? 0) == 1,
          pinned: ((r['pinned'] as int?) ?? 0) == 1,
          saved: ((r['saved'] as int?) ?? 0) == 1,
          edited: ((r['edited'] as int?) ?? 0) == 1,
          album: AlbumTag.ofRow(r),
          spoiler: r['spoiler'] == 1,
          reactions: rxMap,
        );
        m.preview = _decodePv(r['preview'] as String?);
        m.poll = PollSpec.parse(r['poll']);
        m.votes = votes[uid] ?? const {};
        m.reach = _reach[uid];
        m.rowid = (r['rowid'] as int?) ?? 0;
        m.cameAt = (r['sent_at'] as num?)?.toInt();
        older.add(m);
      }
      // divider anchors change after the prepend (day boundaries move), so
      // drop the maps, build fills them again.
      _dayKeys.clear();
      _dayMsOf.clear();
      setState(() {
        _messages.insertAll(0, older);
        _normaliseMessages();
      });
      // anchor: pull the previous top message back to the top of the view so
      // the prepend doesn't yank the scroll.
      final anchorUid = _messages[older.length].msgUid;
      setState(() => _jumpUid = anchorUid);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = _jumpKey.currentContext;
        if (ctx != null) {
          Scrollable.ensureVisible(
            ctx,
            duration: Duration.zero,
            alignment: 0.0,
          );
        }
        if (mounted && _jumpUid == anchorUid) {
          setState(() => _jumpUid = null);
        }
      });
    } finally {
      _loadingOlder = false;
    }
  }

  Map<String, String>? _decodePv(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final d = jsonDecode(raw) as Map<String, dynamic>;
      return d.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return null;
    }
  }

  void _loadWall() {
    chatWall(widget.groupId, group: true).then((w) {
      if (mounted && !w.sameAs(_wall)) setState(() => _wall = w);
    });
  }

  Future<void> _load() async {
    _loading = true;
    try {
      _dayKeys.clear();
      _dayMsOf.clear();
      // its formatted messages with its first page: no other bubble waits
      await formatCache.loadChat(formatChatOf('', widget.groupId));
      final g = await session.getGroup(widget.groupId);
      // a room that ended, or a group this phone was taken out of, is gone,
      // so is the screen
      if (g == null) {
        final removed = appState.takeRemovedFrom(widget.groupId);
        if (!mounted) return;
        final route = ModalRoute.of(context);
        if (route == null) return;
        final nav = Navigator.of(context);
        final closed = closeGoneGroup(
          nav,
          route,
          removed: removed != null,
          above: watchOf(route).stack.above(route),
        );
        if (closed && removed != null) {
          showHaloToast(nav.context, l10n.groupChatYouWereRemovedFrom(removed));
        }
        return;
      }
      final members = await session.getGroupMembers(widget.groupId);
      _me = await appState.meIn(widget.groupId);
      // keep the pages the user has scrolled in from their oldest, so a
      // mid-scroll reaction does not collapse the list back to one page; a
      // window around a far one keeps its ends
      _farQuotes.clear();
      _farGone.clear();
      final wantAll = _pagedOut && _windowEnd == null && !_freshPage;
      final fresh = _freshPage;
      _freshPage = false;
      if (fresh) {
        _windowEnd = null;
        _windowNew.clear();
        _unseenNew = 0;
        _pagedOut = false;
      }
      // a long thread is never read whole: from the oldest row held, which
      // is all of it only once it was all paged in
      final held = !_loaded || wantAll || fresh ? null : _oldestHeld();
      final windowEnd = _windowEnd;
      final keepFrom =
          _reachFrom ??
          (held == null
              ? null
              : (id: held.rowid, at: held.when.millisecondsSinceEpoch));
      _blocked = await session.blockedIds();
      var rows0 = wantAll
          ? await session.loadGroupMessages(widget.groupId)
          : keepFrom != null
          ? windowEnd != null
                ? await session.groupMessagesBetween(
                    widget.groupId,
                    keepFrom,
                    windowEnd,
                  )
                : await session.groupMessagesFrom(widget.groupId, keepFrom)
          : await session.groupMessagesPage(
              widget.groupId,
              limit: _pageSize + 1,
            );
      if (!wantAll && keepFrom == null) {
        _hasMore = rows0.length > _pageSize;
        if (_hasMore) rows0.removeAt(0);
        if (!_hasMore) _pagedOut = true;
      }
      final rows = _withoutBlocked(rows0);
      // gather reactions for every uid we have
      final uids = rows
          .map((r) => r['msg_uid'] as String?)
          .where((u) => u != null && u.isNotEmpty)
          .cast<String>()
          .toList();
      final reactions = await session.loadReactionsFor(uids);
      final votes = await session.pollVotesFor(uids);
      final reach = await session.groupFileReach(widget.groupId);
      await _readWaits(_unsentOut(rows));
      final needUpdate = await appState.groupWaitsForUpdate(widget.groupId);
      final madeFrom = await appState.groupMadeFrom(widget.groupId);
      // local nickname is the display source of truth. fall back to the 3-word
      // id when we have no nickname for that member.
      final nickById = <String, String>{};
      final faceById = <String, int?>{};
      for (final c in appState.contacts) {
        final n = c.nickname;
        if (n != null && n.isNotEmpty) nickById[c.haloId] = n;
        faceById[c.haloId] = c.avatar;
      }
      // a room has none. a store that cannot say shows none
      GroupPhotoLine? photoLine;
      if (g['room_pub'] == null) {
        try {
          photoLine = await session
              .groupDb(widget.groupId)
              .groupPhotoLineOf(widget.groupId);
        } catch (_) {
          photoLine = null;
        }
      }
      _mentionable = mentionable(
        members,
        me: _me,
        room: g['room_pub'] != null,
        names: nickById,
        faces: faceById,
      );
      if (!mounted) return;
      final joining = g['room_pub'] != null ? g['joining_at'] as int? : null;
      // let in while the room is open: a light tap as it comes alive
      if (_waiting && joining == null && _loaded) {
        HapticFeedback.lightImpact();
      }
      _holdSeen();
      setState(() {
        _groupName = (g['name'] as String?) ?? l10n.groupInfoGroup;
        // an ended group counts no one
        _memberCount = groupEndOf(g) != null ? 0 : members.length;
        _alone = !members.any((m) => m != _me && m != appState.sessionId);
        _roomExpiresAt = g['expires_at'] as int?;
        _joiningAt = joining;
        _isAdmin = ((g['is_admin'] as int?) ?? 0) == 1;
        _adminGone = g['admin_id'] == kAdminGone && g['room_pub'] == null;
        _madeFrom = madeFrom;
        _needUpdate = needUpdate;
        _end = groupEndOf(g);
        _shots = GroupShots.ofRow(g, quiet: sessionQuiet);
        _photoLine = photoLine;
        _adminId = g['admin_id'] as String?;
        _reach = reach;
        // a reload rebuilds every row; the retry count rides across, or a
        // failed send never reaches its cap and spins forever
        final carry = {
          for (final m in _messages)
            if (m.msgUid != null) m.msgUid!: (m.autoRetries, m.gaveUp),
        };
        final before = List<_GMsg>.of(_messages);
        _messages
          ..clear()
          ..addAll(
            rows.map((r) {
              final uid = r['msg_uid'] as String?;
              final rxMap = <String, String>{};
              if (uid != null && reactions[uid] != null) {
                for (final e in reactions[uid]!) {
                  rxMap[e.key] = e.value;
                }
              }
              final dir = r['direction'] as String;
              final m = _GMsg(
                sender: r['peer_id'] as String,
                senderName: _senderLabel(nickById, r['peer_id'] as String),
                direction: dir,
                text: r['plaintext'] as String,
                when: DateTime.fromMillisecondsSinceEpoch(rowWrittenAt(r)),
                sticker: StickerWire.parse(r['sticker']),
                burnAt: r['burn_at'] as int?,
                burnSecs: (r['burn_secs'] as num?)?.toInt(),
                burnUnseen: r['burn_unseen'] == 1,
                msgUid: uid,
                replyTo: r['reply_to'] as String?,
                mediaPath: r['media_path'] as String?,
                filePath: r['file_path'] as String?,
                fileName: r['file_name'] as String?,
                voiceDisguised: ((r['voice_disguised'] as int?) ?? 0) == 1,
                pinned: ((r['pinned'] as int?) ?? 0) == 1,
                saved: ((r['saved'] as int?) ?? 0) == 1,
                edited: ((r['edited'] as int?) ?? 0) == 1,
                album: AlbumTag.ofRow(r),
                spoiler: r['spoiler'] == 1,
                sending: dir == 'out' && (r['sent'] as int? ?? 1) == 0,
                reactions: rxMap,
              );
              m.preview = _decodePv(r['preview'] as String?);
              m.poll = PollSpec.parse(r['poll']);
              m.votes = votes[uid] ?? const {};
              m.reach = reach[uid];
              m.rowid = (r['rowid'] as int?) ?? 0;
              m.cameAt = (r['sent_at'] as num?)?.toInt();
              _placeLoadedSend(m);
              final c = carry[m.msgUid];
              if (c != null) {
                m.autoRetries = c.$1;
                m.gaveUp = c.$2;
              }
              _heldForTap(m, r);
              return m;
            }),
          );
        if (_loaded) _keepLeaving(before);
      });
      // only snap to the tail on first load or when the user is already
      // reading it, so a background reload (reaction, preview, burn) never
      // throws a pin jump or scrollback to the end of the chat
      final nearEnd = !_scrollReady || _maxScroll - _pixels < 240;
      final target = !_didJump && widget.jumpToUid != null
          ? _messages.indexWhere((m) => m.msgUid == widget.jumpToUid)
          : -1;
      // opened on a message further up than the newest page: it comes in
      // with a window around it once this load is done
      final far = !_didJump && target < 0 ? widget.jumpToUid : null;
      if (widget.jumpToUid != null) _didJump = true;
      if (far != null) unawaited(_jumpFar(far));
      if (target >= 0) {
        _jumpWhenReady(target, 0);
      } else if (!_loaded ||
          (nearEnd && _jumpUid == null && _windowEnd == null)) {
        _scrollToEnd(instant: true);
      }
      final after = _lastRowPerGroup[_memo];
      if (!_loaded && after != null) {
        try {
          await _earlierSince(after);
        } catch (e) {
          // the line is a help: a read that fails leaves the chat as it is
          dlog('earlier: not read (${e.runtimeType})');
        }
      }
      if (_earlier.count > 0) {
        await _pruneEarlier();
        _lookEarlierSoon();
      }
      _loaded = true;
      // the search asked again over the fresh rows, staying where it is
      if (_searching && _query.isNotEmpty) {
        // a window brought in around a hit: the hits stand as they are, and
        // nothing is looked through again
        if (_reachFrom == null) {
          unawaited(_onQueryChanged(_query, land: false));
        }
      }
      // a block turned on goes at once, one turned off five seconds after
      // the last change, so a fast flipper cannot flash the window
      if (!_left) _shotsHold.want(_isRoom || _shots.blocking);
      unawaited(_restoreReply());
      unawaited(_refreshPinCount());
    } finally {
      // a throw mid-load must not leave _loading stuck true, or every later
      // refresh freezes
      _loading = false;
      // if changes landed while we were loading, run exactly one catch-up.
      if (_reloadQueued) {
        _reloadQueued = false;
        _load();
      }
    }
  }

  // a reload rebuilds every row from the database. a message already leaving
  // keeps its row so the burn and fold carry on, and one gone from the
  // database since leaves the same way, placed by time, instead of popping out
  void _keepLeaving(List<_GMsg> before) {
    final old = {
      for (final m in before)
        if (m.msgUid != null) m.msgUid!: m,
    };
    final present = <String>{};
    for (var i = 0; i < _messages.length; i++) {
      final uid = _messages[i].msgUid;
      if (uid == null) continue;
      present.add(uid);
      final o = old[uid];
      if (o != null && o.removing) _messages[i] = o;
    }
    final oldest = _messages.isEmpty ? null : _messages.first.when;
    for (final o in before) {
      final uid = o.msgUid;
      if (uid == null || present.contains(uid) || o.sending) continue;
      if (oldest != null && o.when.isBefore(oldest)) continue;
      if (!o.removing) {
        o.removing = true;
        _forgetTranscript(o);
        Future.delayed(kLeaveGone, () {
          if (mounted) setState(() => _messages.remove(o));
        });
      }
      var at = _messages.indexWhere((m) => m.when.isAfter(o.when));
      if (at < 0) at = _messages.length;
      _messages.insert(at, o);
    }
  }

  // a message some members still lacked moved on: its line follows,
  // without a reload of the whole list
  void _reachMoved() => unawaited(_loadReach());

  // the files still to come: a bubble draws a card or its file by them, so
  // one read after the chat was drawn draws again. a ring moving does not
  Set<String> _waitUids = fileWaits.value.keys.toSet();
  void _waitsMoved() {
    final now = fileWaits.value.keys.toSet();
    if (setEquals(now, _waitUids)) return;
    _waitUids = now;
    if (mounted) setState(() {});
  }

  Future<void> _loadReach() async {
    final reach = await session.groupFileReach(widget.groupId);
    if (!mounted) return;
    setState(() {
      _reach = reach;
      for (final m in _messages) {
        final uid = m.msgUid;
        m.reach = uid == null ? null : reach[uid];
      }
    });
  }

  // whether the route was up at the last change, so a send left 'sending'
  // while it was down is looked at again once it comes up. a look that a
  // send in flight held back stays due until that send ends
  bool _wasReady = appState.torReady;
  bool _deadLookDue = false;

  // the creator found no seat for this phone's join
  late bool _full = appState.roomFull(widget.groupId);

  void _onAppStateChanged() {
    final full = appState.roomFull(widget.groupId);
    if (full != _full && mounted) setState(() => _full = full);
    final ready = appState.torReady;
    if (ready && !_wasReady) _deadLookDue = true;
    _wasReady = ready;
    if (_lookAtDeadSends()) return;
    // only react to our own group's traffic, or every 1:1 message reloads
    // this screen and churns every photo bubble
    final rev = appState.chatRevOf('group:${widget.groupId}');
    if (rev == _seenRev) return;
    _seenRev = rev;
    // ended while open: all of it went, read it whole again
    if (_end == null &&
        appState.groups.any((g) => g.groupId == widget.groupId && g.ended)) {
      _replyTo = null;
      if (_loading) {
        _reloadQueued = true;
      } else {
        unawaited(_load());
      }
      return;
    }
    unawaited(_settleOthersSends());
    // a single multicast fires notifyListeners() once per recipient, and a
    // full _load() per fire freezes the ui. if a load is already running,
    // queue at most one follow-up.
    if (_loading) {
      _reloadQueued = true;
      return;
    }
    _tryAppendNew();
  }

  // reloads when the route came up over a dead 'sending' row, so the
  // reload marks it failed and retryable. true when it reloaded
  bool _lookAtDeadSends() {
    if (!_deadLookDue || _sending) return false;
    _deadLookDue = false;
    if (!appState.torReady || !_messages.any(_deadSend)) return false;
    _seenRev = appState.chatRevOf('group:${widget.groupId}');
    if (_loading) {
      _reloadQueued = true;
    } else {
      _load();
    }
    return true;
  }

  // only a stale sending out-message is dead: a live send (<60s old) keeps
  // its pill, or a working media send flips to failed mid-flight. the same
  // rule as a 1:1 chat
  bool _deadSend(_GMsg m) =>
      m.direction == 'out' &&
      m.sending &&
      !_waitsHere(m) &&
      appState.sendLooksDead(m.when, msgUid: m.msgUid);

  // append-fast-path: pull only rows newer than our max rowid and add the
  // brand-new ones, instead of rebuilding the whole list on every multicast
  // fire. falls back to a full _load when nothing is brand-new, which covers
  // reactions/edits/burns/deletes and clock-skew.
  bool _appending = false;
  Future<void> _tryAppendNew() async {
    if (!_loaded) {
      _load();
      return;
    }
    if (_appending) {
      _reloadQueued = true;
      return;
    }
    _appending = true;
    try {
      await _appendNewInner();
    } finally {
      _appending = false;
      if (_reloadQueued && mounted) {
        _reloadQueued = false;
        _tryAppendNew();
      }
    }
  }

  // the oldest row on screen that the database has, in the chat's order
  _GMsg? _oldestHeld() {
    for (final m in _messages) {
      if (m.rowid > 0) return m;
    }
    return null;
  }

  Future<void> _appendNewInner() async {
    // the window is away from the newest: what came is counted on the
    // jump button, the rows held are read again for edits and receipts
    if (_windowEnd != null) {
      try {
        for (final r in _withoutBlocked(
          await session.groupMessagesAfter(widget.groupId, _windowFloor),
        )) {
          final uid = r['msg_uid'] as String?;
          if (uid != null && r['direction'] != 'out') _windowNew.add(uid);
        }
      } catch (e) {
        dlog('window: new not counted (${e.runtimeType})');
      }
      if (!mounted) return;
      setState(() => _unseenNew = _windowNew.length);
      await _load();
      return;
    }
    final lastRowid = _messages.isEmpty
        ? 0
        : _messages.map((m) => m.rowid).reduce((a, b) => a > b ? a : b);
    final rows = _withoutBlocked(
      await session.groupMessagesAfter(widget.groupId, lastRowid),
    );
    if (!mounted) return;
    final have = _messages.map((m) => m.msgUid).toSet();
    // one written before the pages held comes with the page it is in
    final oldest = _hasMore ? _oldestHeld() : null;
    final brandNew = rows
        .where(
          (r) =>
              (r['msg_uid'] as String?) != null &&
              !have.contains(r['msg_uid'] as String?) &&
              (oldest == null ||
                  byWritten(
                        rowWrittenAt(r),
                        (r['rowid'] as int?) ?? 0,
                        oldest.when.millisecondsSinceEpoch,
                        oldest.rowid,
                      ) >
                      0),
        )
        .toList();
    if (brandNew.isEmpty) {
      // no new rows: reactions, edits, unsends and burns need a full reload,
      // except while one of our own sends is in flight. a reload then
      // orphans the optimistic row and freezes its send pill, so it waits.
      // a group that ended or was left meanwhile closes the screen anyway
      final sendInFlight = _messages.any((m) => m.sending && !_waitsHere(m));
      if (!sendInFlight || !await session.groupExists(widget.groupId)) {
        if (mounted) _load();
      }
      return;
    }
    final nickById = <String, String>{};
    for (final c in appState.contacts) {
      final n = c.nickname;
      if (n != null && n.isNotEmpty) nickById[c.haloId] = n;
    }
    final uids = brandNew
        .map((r) => r['msg_uid'] as String?)
        .where((u) => u != null && u.isNotEmpty)
        .cast<String>()
        .toList();
    final reactions = await session.loadReactionsFor(uids);
    final votes = await session.pollVotesFor(uids);
    await _readWaits([
      for (final m in _messages)
        if (m.sending) m.msgUid,
      ..._unsentOut(brandNew),
    ]);
    if (!mounted) return;
    final fresh = <_GMsg>[];
    for (final r in brandNew) {
      final uid = r['msg_uid'] as String?;
      final rxMap = <String, String>{};
      if (uid != null && reactions[uid] != null) {
        for (final e in reactions[uid]!) {
          rxMap[e.key] = e.value;
        }
      }
      final dir = r['direction'] as String;
      final m = _GMsg(
        sender: r['peer_id'] as String,
        senderName: _senderLabel(nickById, r['peer_id'] as String),
        direction: dir,
        text: r['plaintext'] as String,
        when: DateTime.fromMillisecondsSinceEpoch(rowWrittenAt(r)),
        sticker: StickerWire.parse(r['sticker']),
        burnAt: r['burn_at'] as int?,
        burnSecs: (r['burn_secs'] as num?)?.toInt(),
        burnUnseen: r['burn_unseen'] == 1,
        msgUid: uid,
        replyTo: r['reply_to'] as String?,
        mediaPath: r['media_path'] as String?,
        filePath: r['file_path'] as String?,
        fileName: r['file_name'] as String?,
        voiceDisguised: ((r['voice_disguised'] as int?) ?? 0) == 1,
        pinned: ((r['pinned'] as int?) ?? 0) == 1,
        saved: ((r['saved'] as int?) ?? 0) == 1,
        edited: ((r['edited'] as int?) ?? 0) == 1,
        album: AlbumTag.ofRow(r),
        spoiler: r['spoiler'] == 1,
        sending: dir == 'out' && (r['sent'] as int? ?? 1) == 0,
        reactions: rxMap,
      );
      m.preview = _decodePv(r['preview'] as String?);
      m.poll = PollSpec.parse(r['poll']);
      m.votes = votes[uid] ?? const {};
      m.reach = _reach[uid];
      m.rowid = (r['rowid'] as int?) ?? 0;
      m.cameAt = (r['sent_at'] as num?)?.toInt();
      if (dir == 'in') m.fresh = true;
      _placeLoadedSend(m);
      _heldForTap(m, r);
      fresh.add(m);
    }
    final nowHave = _messages.map((m) => m.msgUid).toSet();
    fresh.removeWhere((m) => m.msgUid != null && nowHave.contains(m.msgUid));
    if (fresh.isEmpty) return;
    // someone reading back stays where they are, a late one put in above
    // them too. near the newest they are taken down to what lands at the
    // end; one that came late goes where it was written and is not counted
    final last = _messages.lastOrNull;
    bool below(_GMsg m) =>
        last == null ||
        byWritten(
              m.when.millisecondsSinceEpoch,
              m.rowid,
              last.when.millisecondsSinceEpoch,
              last.rowid,
            ) >
            0;
    final theirs = fresh.where((m) => m.direction != 'out' && below(m)).length;
    final ours = fresh.any((m) => m.direction == 'out');
    final follow = (_nearNewest && fresh.any(below)) || ours;
    for (final m in fresh) {
      if (m.direction != 'out' &&
          m.msgUid != null &&
          last != null &&
          cameEarlier(
            m.when.millisecondsSinceEpoch,
            last.when.millisecondsSinceEpoch,
          )) {
        _earlier.add(m.msgUid!);
      }
    }
    if (!follow) {
      holdRowsInView(
        ctrl: _scrollCtrl,
        anchors: _anchors,
        alive: () => mounted,
      );
    }
    setState(() {
      _messages.addAll(fresh);
      _normaliseMessages();
      if (!follow) _unseenNew += theirs;
    });
    if (mounted) sayArrivals(context, theirs);
    _lookEarlierSoon();
    if (follow) _scrollToEnd();
  }

  // what came in after row [after] and went up the thread, well above the
  // newest row read then: in the rows held or above them
  Future<void> _earlierSince(int after) async {
    _GMsg? read;
    for (final m in _messages) {
      if (m.rowid > 0 && m.rowid <= after) read = m;
    }
    if (read == null) return;
    final bottom = read.when.millisecondsSinceEpoch;
    final first = _oldestHeld();
    final rows = _withoutBlocked(
      await session.groupMessagesAfter(widget.groupId, after),
    );
    for (final r in rows) {
      final uid = r['msg_uid'] as String?;
      if (uid == null || r['direction'] == 'out') continue;
      final at = rowWrittenAt(r);
      final id = (r['rowid'] as int?) ?? 0;
      final held = _messages.any((m) => m.msgUid == uid);
      final up = held
          ? byWritten(at, id, bottom, read.rowid) < 0
          : first != null &&
                byWritten(
                      at,
                      id,
                      first.when.millisecondsSinceEpoch,
                      first.rowid,
                    ) <
                    0;
      if (up && cameEarlier(at, bottom)) _earlier.add(uid);
    }
  }

  // each one up the thread that is on screen now has been seen. one
  // leaving, taken back or burned, is no longer there to see
  void _lookEarlier() {
    if (!mounted || _earlier.count == 0) return;
    var went = false;
    for (final m in _messages) {
      if (m.removing && m.msgUid != null && _earlier.drop(m.msgUid!)) {
        went = true;
      }
    }
    if ((!_reloading && _earlier.seenIn(_anchors)) || went) setState(() {});
  }

  // a reload's first frame can lay rows out where they do not stay: none
  // counts as seen until the frame after
  bool _reloading = false;
  void _holdSeen() {
    _reloading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _reloading = false;
        _lookEarlier();
      });
      WidgetsBinding.instance.scheduleFrame();
    });
  }

  // a row that comes in, grows or folds moves the others without a scroll
  bool _threadResized(ScrollMetricsNotification n) {
    if (n.depth == 0) _lookEarlier();
    return false;
  }

  // after a reload: only what is still in the database stays counted
  Future<void> _pruneEarlier() async {
    if (_earlier.count == 0) return;
    final held = {
      for (final m in _messages)
        if (m.msgUid != null && !m.removing) m.msgUid!,
    };
    final gone = <String>[];
    for (final id in _earlier.ids) {
      if (held.contains(id)) continue;
      final leaving = _messages.any((m) => m.msgUid == id);
      var there = !leaving;
      if (there) {
        try {
          there = await session.messageExists(id);
        } catch (e) {
          dlog('earlier: not read (${e.runtimeType})');
        }
      }
      if (!there) gone.add(id);
    }
    if (gone.isEmpty || !mounted) return;
    setState(() {
      for (final id in gone) {
        _earlier.drop(id);
      }
    });
  }

  void _lookEarlierSoon() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _lookEarlier());

  // the line's tap: to the first one up the thread, the thread brought in
  // whole when it is above the pages held
  Future<void> _toEarlier() async {
    final uid = _earlier.first;
    if (uid == null) return;
    setState(() => _earlier.drop(uid));
    // one above the pages held comes in with a window around it
    if (!_messages.any((m) => m.msgUid == uid)) return _toQuoted(uid);
    final at = _messages.indexWhere((m) => m.msgUid == uid);
    if (at >= 0) _scrollToIndex(at);
  }

  // .position asserts exactly one attached scroll view, and during a route
  // transition two can be. hasClients is not enough on its own: the
  // controller attaches before the list has dimensions to read.
  bool get _scrollReady =>
      _scrollCtrl.positions.length == 1 &&
      _scrollCtrl.positions.first.hasContentDimensions;

  double get _maxScroll =>
      _scrollReady ? _scrollCtrl.positions.first.maxScrollExtent : 0.0;

  double get _pixels => _scrollReady ? _scrollCtrl.positions.first.pixels : 0.0;

  // not reversed here, unlike 1:1: the newest message lives at
  // maxScrollExtent. the jump button shows above this
  bool get _nearNewest => !_scrollReady || _maxScroll - _pixels <= 240;

  // the thread's albums, read again each time the thread is drawn
  AlbumIndex<_GMsg> _albums = _indexAlbums(const []);

  static AlbumIndex<_GMsg> _indexAlbums(Iterable<_GMsg> rows) =>
      AlbumIndex<_GMsg>(
        rows,
        tag: (m) => m.album,
        written: (m) => m.when.millisecondsSinceEpoch,
        // each member's own, and ours apart from theirs
        owner: (m) => m.direction == 'out' ? '' : m.sender,
        // a photo or a video; one of theirs whose file could not be kept
        // still holds its place
        media: (m) =>
            m.sticker == null &&
            m.poll == null &&
            (m.preparing ||
                m.mediaPath != null ||
                (m.filePath != null &&
                    !isVoiceName(m.fileName) &&
                    fileShapeNow(m.filePath, m.fileName) == FileShape.video) ||
                (m.direction == 'in' && m.filePath == null)),
        file: (m) =>
            m.sticker == null &&
            m.poll == null &&
            m.fileName != null &&
            !isVoiceName(m.fileName),
      );

  // one row standing for a whole album: the caption of its first item, the
  // send state of all of it, its reactions, and the earliest clock
  static _GMsg _albumFace(AlbumRun<_GMsg> run) {
    final ms = run.present;
    final a = run.anchor;
    String? replyTo;
    for (final x in ms) {
      replyTo ??= x.replyTo;
    }
    final face = _GMsg(
      sender: a.sender,
      senderName: a.senderName,
      direction: a.direction,
      text: run.caption((x) => x.text),
      when: a.when,
      burnSecs: a.burnSecs,
      burnUnseen: ms.any((x) => x.burnUnseen),
      burnAt: albumBurnAt([for (final x in ms) x.burnAt]),
      msgUid: a.msgUid,
      replyTo: replyTo,
      sending: ms.any((x) => x.sending),
      // a set of files is no picture: its rows draw each file
      mediaPath: run.tag.files ? null : a.mediaPath ?? a.filePath ?? '',
      filePath: run.tag.files ? a.filePath : null,
      fileName: run.tag.files ? a.fileName : null,
      pinned: ms.any((x) => x.pinned),
      saved: ms.any((x) => x.saved),
      album: a.album,
      reactions: albumReactions([for (final x in ms) x.reactions]),
    );
    face
      ..cameAt = a.cameAt
      ..rowid = a.rowid
      ..failed = ms.any((x) => x.failed)
      ..gaveUp = ms.any((x) => x.gaveUp)
      ..removing = ms.any((x) => x.removing);
    return face;
  }

  // the member a reaction from this phone goes on: the one already holding
  // it, or the album's first
  static _GMsg _reactOn(AlbumRun<_GMsg> run) {
    for (final x in run.present) {
      if (x.reactions.containsKey('')) return x;
    }
    return run.anchor;
  }

  // the row above as drawn: an album's other rows are not
  _GMsg? _drawnAfter(int i) {
    for (var j = i + 1; j < _messages.length; j++) {
      final o = _messages[j];
      if (!_albums.hidden(o) && !o.removing) return o;
    }
    return null;
  }

  _GMsg? _drawnBefore(int i) {
    for (var j = i - 1; j >= 0; j--) {
      final o = _messages[j];
      if (!_albums.hidden(o)) return o;
    }
    return null;
  }

  Widget _buildGroupRow(int i) {
    final row = _messages[i];
    // one alone still made ready shows as a waiting tile of its own
    final run =
        _albums.runOf(row) ??
        (row.preparing
            ? (AlbumRun<_GMsg>('', const AlbumTag('', 1, 0), row, 0)
                ..slots[0] = row)
            : null);
    // drawn by its album's first row
    if (run != null && !identical(run.lead, row)) {
      return SizedBox.shrink(key: ValueKey(row.msgUid ?? 'r${row.rowid}'));
    }
    final m = run == null ? row : _albumFace(run);
    final members = run?.present ?? [row];
    final making = members.any((x) => x.preparing);
    final prev = _drawnBefore(i);
    final next = _drawnAfter(run == null ? i : _messages.indexOf(members.last));
    final lastInRun = endsSenderRun(
      sender: m.sender,
      out: m.direction == 'out',
      when: m.when,
      next: next == null
          ? null
          : (
              sender: next.sender,
              out: next.direction == 'out',
              when: next.when,
            ),
    );
    final showSender =
        m.direction == 'in' &&
        startsSenderRun(
          sender: m.sender,
          when: m.when,
          prev: prev == null
              ? null
              : (
                  sender: prev.sender,
                  inbound: prev.direction == 'in',
                  when: prev.when,
                ),
        );
    String? quoted;
    String? quotedAuthor;
    StickerWire? quotedSticker;
    if (m.replyTo != null) {
      final orig =
          _messages.where((x) => x.msgUid == m.replyTo).firstOrNull ??
          _farQuote(m.replyTo!) ??
          _GMsg(
            sender: '',
            direction: '',
            // one still being read shows no words yet, not a wrong "gone"
            text: _farGone.contains(m.replyTo) ? '' : '…',
            when: DateTime.now(),
          );
      if (orig.direction.isNotEmpty) {
        quotedAuthor = orig.direction == 'out'
            ? l10n.groupChatYou
            : orig.senderName;
      }
      // a timed message not read yet says only that it is one: its words
      // show on its own bubble, where reading them starts its clock
      if (orig.burnUnread) {
        quoted = l10n.timedMessageLabel;
      } else if (orig.sticker != null) {
        quoted = l10n.stickerLabel;
        quotedSticker = orig.sticker;
      } else if (orig.poll != null) {
        quoted = l10n.pollPreview(orig.text);
      } else if (orig.text.isNotEmpty) {
        quoted = _spoilerSafe(
          bubbleFormatKey(
            orig.msgUid,
            widget.groupId,
            out: orig.direction == 'out',
            from: orig.sender,
            group: true,
          ),
          orig.text,
        );
      } else if (_albums.runOf(orig) != null) {
        quoted = l10n.albumQuoted;
      } else if (orig.mediaPath != null) {
        quoted = l10n.groupChatQuotedPhoto;
      } else if (isVoiceName(orig.fileName)) {
        quoted = l10n.groupChatVoiceMessage;
      } else if (orig.fileName != null) {
        quoted = orig.fileName;
      } else {
        quoted = l10n.groupChatMessageUnavailable;
        quotedAuthor = null;
      }
    }
    // an in-chat search marks its hits and dims the rest, as the 1:1 does.
    // an album is a hit when its caption is
    final searchActive = _searching && _query.isNotEmpty;
    final rowsAt = [
      for (final x in run == null ? [m] : members) x.rowid,
    ];
    final isMatch = searchActive && rowsAt.any(_matchSet.contains);
    final isCurrent = searchActive && rowsAt.contains(_matchAt);
    final animateIn = members.any((x) => x.fresh);
    for (final x in members) {
      x.fresh = false;
    }
    final landing = m.msgUid == null ? null : _landings[m.msgUid];
    final showDate = i == 0 || (prev != null && !_sameDay(prev.when, m.when));
    final react = run == null ? row : _reactOn(run);
    final answer = run == null ? row : run.anchor;
    final lifted = members.any(
      (x) => x.msgUid != null && x.msgUid == _liftedUid,
    );
    // its other rows are read, and landed on, where the album is
    Widget anchored(Widget child) {
      var w = child;
      for (final x in members) {
        if (!identical(x, row)) {
          w = RowAnchor(
            anchors: _anchors,
            id: x.msgUid ?? 'r${x.rowid}',
            child: w,
          );
        }
      }
      return w;
    }

    return Column(
      key: ValueKey(row.msgUid ?? 'r${row.rowid}'),
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showDate) _dateDivider(m.when, row.msgUid ?? 'r${row.rowid}'),
        ..._linesAt(i, below: false),
        // the bubble alone: what says it has been read
        RowAnchor(
          anchors: _anchors,
          id: row.msgUid ?? 'r${row.rowid}',
          child: anchored(
            RepaintBoundary(
              key: members.any((x) => x.msgUid != null && x.msgUid == _jumpUid)
                  ? _jumpKey
                  : null,
              child: BubbleEntrance(
                isOut: m.direction == 'out',
                // a sticker pops or flies in on its own
                active: animateIn && m.sticker == null,
                // the row is the width of the list: a glow would light all
                // of it
                glow: false,
                child: _pickable(
                  row,
                  SwipeToReply(
                    onReply: () {
                      for (final x in members) {
                        _touched(x);
                      }
                      _hiddenQuote = null;
                      setState(() => _replyTo = answer);
                      _keepDraft();
                    },
                    // the lifted copy in the overlay is the one that animates;
                    // the row underneath just steps aside
                    child: Opacity(
                      opacity: lifted ? 0.0 : 1.0,
                      child: _GroupBubble(
                        m: m,
                        groupId: widget.groupId,
                        transcripts: _transcripts,
                        translation: _translation,
                        album: run,
                        openMedia: _openGroupMedia,
                        showSender: showSender,
                        lastInRun: lastInRun,
                        kept: _keeps(m),
                        keptIn: _isRoom ? KeptIn.room : KeptIn.group,
                        known: _knownSender(m.sender),
                        stickers: _stickers,
                        stickerOrder: _messages.length - 1 - i,
                        landing: landing,
                        arriving: animateIn && landing == null,
                        quotedSticker: quotedSticker,
                        me: _me,
                        nameOf: _nameOf,
                        faceOf: _faceOf,
                        onVote: m.poll == null || m.msgUid == null
                            ? null
                            : (c) {
                                _touched(m);
                                appState.votePoll(widget.groupId, m.msgUid!, c);
                              },
                        onAct: () {
                          for (final x in members) {
                            _touched(x);
                          }
                        },
                        onClosePoll: m.poll == null || m.msgUid == null
                            ? null
                            : () =>
                                  appState.closePoll(widget.groupId, m.msgUid!),
                        senderBadge: _badgeFor(m.sender),
                        linkTitle: _linkPreview(m)?['title'],
                        linkBySender: _linkPreview(m)?['by'] == 'sender',
                        quotedText: quoted,
                        quotedAuthor: quotedAuthor,
                        // nothing to act on while it is still made ready
                        onLongPress: making
                            ? null
                            : (ctx) => _showEmojiPickerAt(
                                ctx,
                                m,
                                album: run,
                                showSender: showSender,
                                quotedText: quoted,
                                quotedAuthor: quotedAuthor,
                                quotedSticker: quotedSticker,
                              ),
                        onLongPressTile: run == null || making
                            ? null
                            : (ctx, tile) => _showEmojiPickerAt(
                                ctx,
                                m,
                                album: run,
                                tile: tile,
                                showSender: showSender,
                                quotedText: quoted,
                                quotedAuthor: quotedAuthor,
                                quotedSticker: quotedSticker,
                              ),
                        onStop: () => _stopGroupSending(m),
                        onStopRow: _stopGroupSending,
                        onRetryRow: (x) {
                          x.autoRetries = 0;
                          x.gaveUp = false;
                          _retryGroup(x);
                        },
                        soundsAfter: () => _soundsAfter(m),
                        voiceAfter: () => _voiceAfter(m),
                        onRetry: m.looksFailed
                            ? () {
                                for (final x in members) {
                                  if (!x.failed) continue;
                                  x.autoRetries = 0;
                                  x.gaveUp = false;
                                  _retryGroup(x);
                                }
                              }
                            : null,
                        onReact: m.msgUid == null
                            ? null
                            : (e) {
                                final added = react.reactions[''] != e;
                                _toggleReaction(react, e);
                                if (added) _flashReaction(react);
                              },
                        onDoubleReact:
                            m.msgUid == null || making || _end != null
                            ? null
                            : () {
                                if (lockGuard.isLocked()) return false;
                                final e = kDoubleTapReaction;
                                final added = react.reactions[''] != e;
                                _toggleReaction(react, e);
                                if (added) _flashReaction(react);
                                return added;
                              },
                        ripple: members.any(
                          (x) => x.msgUid != null && x.msgUid == _rippleUid,
                        ),
                        query: searchActive ? _query : '',
                        isCurrentMatch: isCurrent,
                        dimmed: searchActive && !isMatch,
                        onReplyTap: m.replyTo == null
                            ? null
                            : () => _toQuoted(m.replyTo!),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        ..._linesAt(i, below: true),
      ],
    );
  }

  void _scrollToEnd({bool instant = false}) {
    // something of ours went: to the newest, the window let go
    if (_windowEnd != null) {
      unawaited(_toNewest());
      return;
    }
    // on first open the list isn't laid out yet, so maxScrollExtent is 0 and a
    // plain animateTo leaves us pinned at the top. jump after the frame, and if
    // extent is still growing (images sizing in), snap once more.
    void go() {
      if (!_scrollReady) return;
      final max = _maxScroll;
      if (instant) {
        _scrollCtrl.jumpTo(max);
      } else {
        _scrollCtrl.animateTo(
          max,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      go();
      // a second pass after media/layout settles catches the real bottom.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scrollReady) {
          _scrollCtrl.jumpTo(_maxScroll);
        }
      });
    });
  }

  // the sender side, as in a chat: fetched over tor on this phone, riding
  // inside the next message. never offered in a room
  Map<String, String>? _pendingPreview;
  bool _previewBusy = false;

  bool get _torUp {
    final s = appState.torStatus;
    return s == TorStatus.bootstrapped ||
        s == TorStatus.publishing ||
        s == TorStatus.reachable;
  }

  Future<void> _addPreview() async {
    final url = firstUrl(_msgCtrl.text);
    // a quiet session fetches nothing: what is typed there stays here
    if (url == null || _previewBusy || sessionQuiet || appState.everydayHeld) {
      return;
    }
    setState(() => _previewBusy = true);
    try {
      final html = await torStrictGetOnIsolate(url);
      final title = html.startsWith('error:') ? null : titleFromHtml(html);
      if (!mounted) return;
      if (title == null || title.trim().isEmpty) {
        // three different failures, said apart: tor itself, the site, or a
        // page that has no title to give
        showHaloToast(
          context,
          html.startsWith('error: tor')
              ? l10n.groupChatTorIsNotUp
              : html.startsWith('error:')
              ? l10n.groupChatCouldnTReachIt
              : l10n.groupChatNoTitleCameBack,
        );
        return;
      }
      HapticFeedback.selectionClick();
      setState(() => _pendingPreview = senderPreview(url, title));
    } catch (_) {
      if (mounted) {
        showHaloToast(context, l10n.groupChatCouldnTFetchIt);
      }
    } finally {
      if (mounted) setState(() => _previewBusy = false);
    }
  }

  // [silent]: held send, the members' phones post it without sound
  Future<void> _send({bool silent = false}) async {
    if (onDesktop && !_tray.isEmpty) {
      _composerFocus.requestFocus();
      return _sendTray();
    }
    final text = _msgCtrl.text.trim();
    if (text.isEmpty || _sending) return;
    // the words stay in the field until someone is here
    if (_nobodyToRead()) return;
    setState(() => _sending = true);
    // its formatting, before the composer is cleared
    final format = _msgCtrl.forSend();
    _msgCtrl.clear();
    // a computer: the next words go straight on, the send button's click
    // took the field's focus
    if (onDesktop) _composerFocus.requestFocus();
    final uid = newMsgUid();
    keepFormat(widget.groupId, uid, text, format, group: true);
    final replyToUid = _takeQuote(words: true);
    final burnSeconds = _ghost ? _burnSeconds : null;
    final url = firstUrl(text);
    final preview = url != null && _pendingPreview?['url'] == url
        ? _pendingPreview
        : null;
    final optimistic = _GMsg(
      sender: appState.sessionId,
      direction: 'out',
      text: text,
      when: DateTime.now(),
      msgUid: uid,
      replyTo: replyToUid,
      sending: true,
      burnSecs: burnSeconds,
    )..fresh = true;
    optimistic.preview = preview;
    setState(() {
      _messages.add(optimistic);
      _normaliseMessages();
      _replyTo = null;
      _pendingPreview = null;
    });
    _scrollToEnd();
    var ok = false;
    var waits = false;
    int? burnAt;
    final sendFut = _watch.owning(
      uid,
      () => appState.sendToGroup(
        widget.groupId,
        text,
        msgUid: uid,
        replyTo: replyToUid,
        burnSeconds: burnSeconds,
        preview: preview,
        silent: silent,
      ),
    );
    try {
      ok = await sendFut;
      waits = ok && await _stillWaits(uid);
      burnAt = await _burnFrom(uid, ok && !waits);
    } catch (e) {
      dlog('group send failed: $e');
      // once a screen: the auto retries would say it six times
      if (outOfSpace(e) && mounted && !_fullSaid) {
        _fullSaid = true;
        showHaloToast(context, l10n.commonPhoneFullShown);
      }
    } finally {
      // always release the composer: a throw must not leave _sending stuck
      // true and kill every later send
      if (mounted) {
        // re-find the live object; the notifyListeners at the end of
        // sendToGroup can trigger a reload that replaces `optimistic`, and
        // the orphan's send pill would stay stuck
        final live = _liveMsg(uid) ?? optimistic;
        setState(() {
          _sending = false;
          // on a computer: its clock, until a relay or the phone sends it
          live.sending = waits;
          live.failed = !ok; // no member acknowledged -> tap-to-retry
          if (burnAt != null) live.burnAt = burnAt;
        });
        // catch up any change deferred while this send was in flight.
        if (!_lookAtDeadSends() && !_messages.any((x) => x.sending)) {
          _tryAppendNew();
        }
      }
    }
  }

  // online, a failed send goes again on its own: half a minute apart, six
  // goes, then it is shown as failed with the tap
  void _autoRetryTick() {
    if (!mounted) return;
    // a row nobody is sending turns failed here once it is old enough
    unawaited(_settleOthersSends());
    if (_sending || _cannotSend()) return;
    for (final m in _messages) {
      if (m.direction != 'out' || !m.failed || m.gaveUp || m.msgUid == null) {
        continue;
      }
      if (m.autoRetries >= 6) {
        setState(() => m.gaveUp = true);
        continue;
      }
      m.autoRetries++;
      _retryGroup(m);
    }
  }

  // re-send a failed group message, reusing its uid/reply/burn so it stays
  // the same logical message. media rows re-read their saved file and go
  // back through the chunked multicast.
  Future<void> _retryGroup(_GMsg m) async {
    if (m.msgUid == null) return;
    setState(() {
      m.failed = false;
      m.sending = true;
    });
    // the group is gone: nothing goes, and the screen closes
    if (!await session.groupExists(widget.groupId)) {
      if (mounted) _load();
      return;
    }
    final mediaSrc = m.mediaPath ?? m.filePath;
    if (mediaSrc != null) {
      final f = File(mediaSrc);
      if (!await f.exists()) {
        if (mounted) {
          setState(() {
            m.sending = false;
            m.failed = true;
          });
        }
        return;
      }
      await _sendGroupMedia(
        m,
        () => appState.sendMediaToGroup(
          widget.groupId,
          f.path,
          msgUid: m.msgUid!,
          caption: m.text,
          fileName: m.mediaPath != null ? null : m.fileName,
          voice: isVoiceName(m.fileName),
          voiceDisguised: m.voiceDisguised,
          replyTo: m.replyTo,
          burnSeconds: m.burnSecs,
          // when it was written, not now
          writtenAt: m.when.millisecondsSinceEpoch,
          album: m.album,
          spoiler: m.spoiler,
        ),
      );
      return;
    }
    final uid = m.msgUid!;
    var ok = false;
    var waits = false;
    int? burnAt;
    try {
      ok = await _watch.owning(
        uid,
        () => appState.sendToGroup(
          widget.groupId,
          m.text,
          msgUid: m.msgUid,
          replyTo: m.replyTo,
          burnSeconds: m.burnSecs,
          preview: m.preview,
          writtenAt: m.when.millisecondsSinceEpoch,
        ),
      );
      waits = ok && await _stillWaits(uid);
      burnAt = await _burnFrom(uid, ok && !waits);
    } catch (e) {
      dlog('group retry failed: $e');
    } finally {
      if (mounted) {
        final live = _liveMsg(uid) ?? m;
        setState(() {
          live.sending = waits;
          live.failed = !ok;
          if (burnAt != null) live.burnAt = burnAt;
        });
        if (!_messages.any((x) => x.sending)) _tryAppendNew();
      }
    }
  }

  // its own choice, else on in a burner room, else the default. read again
  // when the group's page closes, where it is switched
  Future<void> _loadDisguise() async {
    final g = await session.getGroup(widget.groupId);
    final d = await appState.loadChatDisguise(
      widget.groupId,
      group: true,
      burner: g?['room_pub'] != null,
    );
    if (mounted) setState(() => _disguise = d);
  }

  void _onVoice(VoiceTake take) {
    // the chat went while the note was made: the raw voice goes, unsent
    if (!mounted) {
      take.making?.cancel();
      unawaited(dropTake(take.path, take.masked));
      return;
    }
    // the last one left while it recorded: the raw voice goes, unsent
    if (_nobodyToRead()) {
      take.making?.cancel();
      unawaited(dropTake(take.path, take.masked));
      return;
    }
    _sendGroupVoice(take);
  }

  Future<void> _showStickers() async {
    if (_nobodyToRead()) return;
    final pick = await showStickerSheet(
      context,
      container: session.container,
      gifs: appGifTabs(chat: widget.groupId),
    );
    // the sheet hands focus back to the composer; the keyboard stays down
    FocusManager.instance.primaryFocus?.unfocus();
    if (pick == null || !mounted) return;
    // a found gif goes the way a gif from the phone goes: inside the
    // message, cleaned, never fetched again by anyone
    if (pick is GifPick) return _sendGroupImage(pick.bytes, '');
    if (pick is PhoneGifPick) return _pickGroupGif();
    if (pick is! StickerPick) return;
    StickerLibrary lib;
    try {
      lib = StickerLibrary.ready ?? await StickerLibrary.load();
    } catch (e) {
      dlog('sticker pack: $e');
      return;
    }
    final pack = lib.pack(pick.ref.pack);
    final s = pack?.sticker(pick.ref.id);
    if (pack == null || s == null || !mounted) return;
    await _sendSticker(s, StickerWire.of(pack, s), pick);
  }

  // a sticker goes out like a typed message, its emoji as the words: the
  // same row, reply, burn timer, ticks and retry
  Future<void> _sendSticker(Sticker s, StickerWire w, StickerPick pick) async {
    final uid = newMsgUid();
    final replyToUid = _takeQuote();
    final burnSeconds = _ghost ? _burnSeconds : null;
    final optimistic = _GMsg(
      sender: appState.sessionId,
      direction: 'out',
      text: s.emoji,
      when: DateTime.now(),
      sticker: w,
      msgUid: uid,
      replyTo: replyToUid,
      sending: true,
      burnSecs: burnSeconds,
    )..fresh = true;
    _fly(uid, s, pick);
    setState(() {
      _messages.add(optimistic);
      _normaliseMessages();
      _replyTo = null;
    });
    // the quote is answered: the kept draft lets it go too
    _keepDraft();
    _scrollToEnd();
    var ok = false;
    try {
      ok = await _watch.owning(
        uid,
        () => appState.sendToGroup(
          widget.groupId,
          s.emoji,
          msgUid: uid,
          replyTo: replyToUid,
          burnSeconds: burnSeconds,
          sticker: w.value,
        ),
      );
    } catch (e) {
      dlog('group sticker send failed: $e');
    }
    final burnAt = await _burnFrom(uid, ok);
    if (!mounted) return;
    final live = _liveMsg(uid) ?? optimistic;
    setState(() {
      live.sending = false;
      live.failed = !ok;
      if (burnAt != null) live.burnAt = burnAt;
    });
    if (!_messages.any((x) => x.sending)) _tryAppendNew();
  }

  // the sticker flies from its cell to the new row. under reduced motion
  // there is no flight and the bubble fades in
  void _fly(String uid, Sticker s, StickerPick pick) {
    if (pick.from.isEmpty || MediaQuery.disableAnimationsOf(context)) return;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final landing = _landings[uid] = StickerLanding();
    VoidCallback? unguard;
    late final VoidCallback land;
    land = flySticker(
      context,
      sticker: s,
      from: pick.from,
      at: pick.at,
      landing: landing,
      fallback: () => _landingGuess(rtl) ?? pick.from,
      onGone: () {
        unguard?.call();
        _flights.remove(land);
      },
    );
    _flights.add(land);
    // the lock takes it down with everything else it covers
    unguard = lockGuard.closeOnLock(land);
  }

  // where a new sticker row lands before it has a layout: the bottom end of
  // the list
  Rect? _landingGuess(bool rtl) {
    final box = _listKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    final r = deskBoxRect(box);
    const side = kStickerBubble, pad = 14.0;
    return Rect.fromLTWH(
      rtl ? r.left + pad : r.right - pad - side,
      r.bottom - 12 - side,
      side,
      side,
    );
  }

  // what goes into the group, in one sheet: the gallery, the phone's
  // files, and files already in this container's chats
  Future<void> _showAttachSheet({SendTab start = SendTab.gallery}) async {
    if (_nobodyToRead()) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final most = await appState.fileLimitForGroup(widget.groupId);
    final spoilers = await appState.spoilersForGroup(widget.groupId);
    if (!mounted) return;
    final r = await showSendSheet(
      context,
      most: most,
      spoilers: spoilers,
      to: _groupName,
      start: start,
      pickGallery: () => galleryPicksForSheet(quiet: !onDesktop),
      pickPhoneGallery: onDesktop ? null : phoneGalleryPicksForSheet,
      pickFiles: filePicksForSheet,
      recent: () =>
          recentFilesIn(session.groupDb(widget.groupId), homeOf: sessionHomeOf),
      galleryLabel: l10n.groupChatGalleryShown,
      shortcuts: [
        // a computer has no camera to open
        if (!onDesktop)
          SendShortcut(
            (c) => Icon(Icons.photo_camera_outlined, color: c),
            l10n.groupChatCamera,
            HaloColors.amber,
            _openGroupCamera,
          ),
        SendShortcut(
          (c) => Icon(Icons.videocam_outlined, color: c),
          l10n.groupChatVideo,
          HaloColors.rose,
          _pickGroupVideo,
        ),
        SendShortcut(
          (c) => StrokeIcon(pollGlyph, color: c, stroke: 1.9),
          l10n.pollAttach,
          HaloColors.green,
          _newPoll,
        ),
      ],
    );
    if (r == null) return;
    await _sendFromSheet(r);
  }

  // the sheet's picks, in the order chosen: photos and videos through the
  // preview, unless they go as files; files each as the file tile sends
  // one, the caption on the first. the pickers' copies go once done
  Future<void> _sendFromSheet(SendSheetResult r) async {
    try {
      if (!mounted || _nobodyToRead()) return;
      // the sheet is the preview: one send, one caption, in the order
      // picked, with no second screen
      var caption = r.caption;
      for (final run in r.runs) {
        if (!mounted || lockState.locked) break;
        if (run.media) {
          final items = await readGalleryPicks(
            [for (final m in run.picks) m.source as XFile? ?? XFile(m.path)],
            spoilers: r.spoilers,
            quality: r.quality,
          );
          try {
            if (items.isEmpty || !mounted) break;
            await _sendPicked(
              MediaSendResult(
                items: items,
                caption: caption,
                quality: r.quality,
              ),
            );
          } finally {
            await shredPickedImages([for (final m in items) ?m.video]);
          }
        } else {
          await _sendGroupFileSet(
            [
              for (final f in run.picks)
                (
                  f.path,
                  f.media && f.from == SendTab.gallery
                      ? madeName(f.name, fallbackExt: f.video ? 'mp4' : 'jpg')
                      : f.name,
                ),
            ],
            caption,
            spoilers: r.spoilers,
          );
        }
        caption = '';
      }
    } finally {
      await r.release();
      await shredPicked(const []);
    }
  }

  // a poll goes out like a message: timed when the chat is, into a room as
  // into a group. nobody to read it, or a room still letting us in: no
  // sheet, from any way in
  Future<void> _newPoll() async {
    if (_nobodyToRead()) return;
    final d = await showNewPollSheet(context);
    if (d == null || !mounted) return;
    final uid = newMsgUid();
    final burnSeconds = _ghost ? _burnSeconds : null;
    final poll = PollSpec(options: d.options, multi: d.multi);
    // on screen at once, like a typed message, and settled by this send
    // when it is done, so a row stuck sending never blocks the reload
    final optimistic =
        _GMsg(
            sender: appState.sessionId,
            direction: 'out',
            text: d.question,
            when: DateTime.now(),
            msgUid: uid,
            sending: true,
            burnSecs: burnSeconds,
          )
          ..fresh = true
          ..poll = poll;
    setState(() {
      _messages.add(optimistic);
      _normaliseMessages();
    });
    _scrollToEnd();
    var ok = false;
    try {
      ok = await _watch.owning(
        uid,
        () => appState.sendToGroup(
          widget.groupId,
          d.question,
          msgUid: uid,
          poll: poll,
          burnSeconds: burnSeconds,
        ),
      );
    } catch (e) {
      dlog('group poll send failed: $e');
    }
    final burnAt = await _burnFrom(uid, ok);
    if (!mounted) return;
    final live = _liveMsg(uid) ?? optimistic;
    setState(() {
      live.sending = false;
      live.failed = !ok;
      if (burnAt != null) live.burnAt = burnAt;
    });
    if (!_messages.any((x) => x.sending)) _tryAppendNew();
  }

  // a video from the gallery, same reasoning as the one-to-one chat
  Future<void> _pickGroupVideo() async {
    final x = await lockState.hold(
      () => ImagePicker().pickVideo(source: ImageSource.gallery),
    );
    if (x == null) return;
    try {
      // a screen gone meanwhile sends nothing, and the copy still goes
      if (!mounted) return;
      // the send preview first, as every pick has it; named as a made
      // video on its way (madeVideoName), never as it was picked
      await sendGalleryPicks(
        [x],
        videos: true,
        pickMore: () => lockState.hold(pickGallery),
        preview: _preview,
        send: _sendPicked,
      );
    } finally {
      await shredPickedImages([x]);
    }
  }

  // the send preview: null when the person backed out. a group's items
  // carry no protect mark. what it was handed goes at once when it closes
  // with nothing sent, a lock or a session switch with it
  Future<MediaSendResult?> _preview(
    List<PickedMedia> items, [
    Future<List<PickedMedia>> Function()? more,
  ]) async {
    if (!mounted) return null;
    // a phone before spoilers would show one plain: no choice then
    final spoilers = await appState.spoilersForGroup(widget.groupId);
    if (!mounted) return null;
    return Navigator.of(context).push<MediaSendResult?>(
      haloRoute<MediaSendResult?>(
        MediaSendScreen(
          items: items,
          addMore: more,
          spoilers: spoilers,
          onGone: (videos) => unawaited(shredPickedImages(videos)),
        ),
      ),
    );
  }

  // what the send preview gave back. its bubbles show at once, waiting,
  // as albums of up to kAlbumMax with the caption on the first; then each
  // item is made ready in its order. one that will not go is taken out and
  // the rest counted again before anything is saved or sent
  Future<void> _sendPicked(MediaSendResult r) async {
    if (r.items.isEmpty || !mounted) return;
    final plan = albumPlan(r.items, r.caption);
    final reply = _takeReply();
    final now = DateTime.now().millisecondsSinceEpoch;
    final burn = _ghost ? _burnSeconds : null;
    final waiting = [
      for (final (k, go) in plan.indexed)
        _GMsg(
            sender: appState.sessionId,
            direction: 'out',
            text: go.caption,
            // a millisecond apart, so they keep their order
            when: DateTime.fromMillisecondsSinceEpoch(now + k),
            msgUid: newMsgUid(),
            replyTo: k == 0 ? reply : null,
            sending: true,
            burnSecs: burn,
            album: go.album,
            spoiler: go.item.spoiler,
          )
          ..preparing = true
          ..fresh = true,
    ];
    setState(() {
      _messages.addAll(waiting);
      _normaliseMessages();
    });
    _scrollToEnd();
    final ready = <(_GMsg, _GReady)>[];
    // the size the sheet picked for this send, the setting otherwise
    final quality = r.quality ?? await loadPhotoQuality();
    for (final (k, go) in plan.indexed) {
      if (!mounted) break;
      final m = waiting[k];
      final v = go.item.video;
      // smaller first, at the photos' size choice (video_shrink.dart)
      final shrunk = v == null
          ? null
          : await shrinkVideo(v.path, quality, uid: m.msgUid);
      final small = shrunk?.path;
      // stopped on its bubble while it was made smaller: it does not go
      if (shrunk?.stopped ?? false) continue;
      final one = v != null
          ? await _readyGroupFile(
              small ?? v.path,
              madeVideoName(small != null ? 'v.mp4' : v.name),
              uid: m.msgUid,
            )
          : await _readyGroupPhoto(go.item.photo!, uid: m.msgUid);
      if (small != null) await shredFile(small);
      if (one != null) ready.add((m, one));
    }
    if (!mounted) {
      for (final (_, x) in ready) {
        await shredFile(x.path);
      }
      return;
    }
    // the answer goes with the first that is ready
    if (ready.isNotEmpty && reply != null) ready.first.$1.replyTo = reply;
    if (ready.length < waiting.length) {
      // what would not go leaves, and the rest are counted again
      final again = albumPlan([for (final (m, _) in ready) m], r.caption);
      setState(() {
        _messages.removeWhere(
          (m) => waiting.contains(m) && !again.any((g) => identical(g.item, m)),
        );
        for (final g in again) {
          g.item
            ..album = g.album
            ..text = g.caption;
        }
      });
    }
    for (final (k, (m, x)) in ready.indexed) {
      // the chat went part way: what was made ready and not sent goes
      if (!mounted) {
        for (final (_, rest) in ready.skip(k)) {
          await shredFile(rest.path);
        }
        return;
      }
      await _sendGroupReady(x, m.text, shown: m);
    }
  }

  Future<void> _pickGroupGif() async {
    final PlatformFile? res;
    try {
      res = await lockState.hold(
        () => FilePicker.pickFile(
          type: FileType.custom,
          allowedExtensions: ['gif'],
        ),
      );
    } on LockDropped {
      return;
    } catch (e) {
      if (mounted) showHaloToast(context, l10n.groupChatCouldNotReadThat);
      return;
    }
    if (res == null) return;
    final path = res.path;
    final data = path == null ? null : await File(path).readAsBytes();
    await shredPicked([res]);
    if (data == null) return;
    if (data.length > kGifMostBytes) {
      if (mounted) showHaloToast(context, l10n.groupChatGifTooBig8);
      return;
    }
    // raw, but not with what rode along: a gif's comment and xmp blocks
    // go, its frames and its loop count stay. whatever was picked under
    // the gif filter is cleaned as the kind of file its bytes say it is.
    final clean = stripPictureBytes(data);
    if (clean == null) {
      if (mounted) showHaloToast(context, l10n.groupChatCouldNotCleanThat);
      return;
    }
    // raw bytes through the image lane: re-encoding kills the animation.
    await _sendGroupImage(clean, '');
  }

  Future<void> _sendGroupImage(Uint8List raw, String caption) async {
    final ready = await _readyGroupPhoto(raw);
    if (ready != null) await _sendGroupReady(ready, caption);
  }

  // a photo cleaned of what the gallery's re-encode copied across and
  // written under its own uid: nothing shows or leaves yet
  Future<_GReady?> _readyGroupPhoto(Uint8List raw, {String? uid}) async {
    // a jpeg, png or gif as it is; any other kind drawn again as a jpeg
    final bytes = await photoLaneBytes(raw);
    if (bytes == null) {
      if (mounted) showHaloToast(context, l10n.cameraCouldNotStripThat);
      return null;
    }
    // a gif from the gallery goes as one, animated, under the gif picker's
    // own cap: it is never drawn again, so its size is what goes
    if (pictureKind(bytes) == PictureKind.gif && bytes.length > kGifMostBytes) {
      if (mounted) showHaloToast(context, l10n.groupChatGifTooBig8);
      return null;
    }
    // ended while it was picked: nothing is written
    if (!await _stillHere()) return null;
    final made = uid ?? newMsgUid();
    final mediaDir = await session.mediaDirOf(widget.groupId);
    // a png or a gif keeps its own kind, and its name says so
    final f = File('${mediaDir.path}/$made.${pictureExt(bytes)}');
    if (!await writeMadeCopy(f, bytes)) {
      if (mounted) showHaloToast(context, l10n.cleanFreeSomeSpaceAnd);
      return null;
    }
    makeBlurSoon(f.path);
    // its glance ready before its bubble draws: no stand-in on our side
    if (mounted) await warmSentPreview(context, f.path, null);
    return _GReady(made, f.path);
  }

  // a ready photo or file shown, kept and sent
  Future<void> _sendGroupReady(
    _GReady ready,
    String caption, {
    AlbumTag? album,
    // its bubble, shown on send while it was made ready
    _GMsg? shown,
  }) async {
    final isFile = ready.fileName != null;
    final uid = ready.uid;
    final burn = shown == null
        ? (_ghost ? _burnSeconds : null)
        : shown.burnSecs;
    // the message being answered: taken now, or by the first bubble shown
    final reply = shown == null ? _takeReply() : shown.replyTo;
    final m =
        shown ??
        (_GMsg(
          sender: appState.sessionId,
          direction: 'out',
          text: caption,
          when: DateTime.now(),
          msgUid: uid,
          replyTo: reply,
          sending: true,
          burnSecs: burn,
          album: album,
          spoiler: ready.spoiler,
        )..fresh = true);
    album = m.album;
    caption = m.text;
    setState(() {
      m
        ..mediaPath = isFile ? null : ready.path
        ..filePath = isFile ? ready.path : null
        ..fileName = ready.fileName
        ..preparing = false;
      if (!_messages.contains(m)) _messages.add(m);
      _normaliseMessages();
    });
    if (shown == null) _scrollToEnd();
    HapticFeedback.lightImpact();
    final kept = await keepOwnGroupFile(
      ready.path,
      () => session.saveInGroup(
        appState.sessionId,
        caption,
        groupId: widget.groupId,
        msgUid: uid,
        replyTo: reply,
        mediaPath: m.mediaPath,
        filePath: m.filePath,
        fileName: m.fileName,
        burnSecs: burn,
        album: album,
        spoiler: m.spoiler,
        // the time its bubble shows, kept by a resend after a restart
        writtenAt: m.when.millisecondsSinceEpoch,
      ),
    );
    if (!kept) return _unkept(m);
    unawaited(
      _sendGroupMedia(
        m,
        () => appState.sendMediaToGroup(
          widget.groupId,
          ready.path,
          msgUid: uid,
          caption: caption,
          replyTo: reply,
          fileName: ready.fileName,
          burnSeconds: burn,
          album: album,
          spoiler: m.spoiler,
        ),
      ),
    );
  }

  // the message being answered goes with the next file, and its bar with it
  String? _takeReply() {
    final r = _takeQuote();
    if (_replyTo != null && mounted) setState(() => _replyTo = null);
    // the quote is answered: the kept draft lets it go too
    if (r != null) _keepDraft();
    return r;
  }

  Future<void> _sendGroupVoice(VoiceTake take) async {
    final srcPath = take.path;
    final disguise = take.disguise;
    final making = take.making;
    if (!await File(srcPath).exists()) {
      making?.cancel();
      return dropTake(srcPath, take.masked);
    }
    final group = widget.groupId;
    // where the group is as the note leaves: one hidden or brought back
    // while it is made keeps none of it
    final home = session.chatKey(group);
    // said wherever the person is once the lock is down, and only where
    // the group is still there to see
    void say(String line) => showHaloToastAnywhere(
      line,
      still: () => session.chatKey(group) == home,
    );
    final uid = newMsgUid();
    final burn = _ghost ? _burnSeconds : null;
    // sent is sent: leaving the chat does not stop it. the lock does, and
    // nothing of it outlives the lock
    var locked = false;
    final unguard = lockGuard.closeOnLock(() {
      locked = true;
      making?.cancel();
    });
    _GMsg? pending;
    String? reply;
    void unpend() {
      final m = pending;
      if (m == null || !mounted) return;
      setState(() => _messages.remove(m));
    }

    // the lock stopped it: its bubble goes, and once the lock is down the
    // person hears it did not go
    Future<void> lockedOut(String? masked, {String? placed}) async {
      unpend();
      if (placed != null) await shredFile(placed);
      await dropTake(srcPath, masked);
      say(l10n.voiceLockedNotSent);
    }

    _GMsg bubble() => _GMsg(
      sender: appState.sessionId,
      direction: 'out',
      text: '',
      when: DateTime.now(),
      msgUid: uid,
      replyTo: reply,
      sending: true,
      fileName: kVoiceWav,
      voiceDisguised: disguise,
      burnSecs: burn,
    )..fresh = true;

    try {
      var masked = take.masked;
      if (making != null) {
        // its bubble shows at once, waiting for its disguise
        reply = _takeReply();
        final m = pending = bubble()..making = making.progress;
        if (mounted) {
          setState(() {
            _messages.add(m);
            _normaliseMessages();
          });
          _scrollToEnd();
        }
        masked = await making.file;
        if (locked) return lockedOut(masked);
      }
      // not made yet: made now, if the disk has room for it
      if (disguise && masked == null && !await roomForVoice(take.ms)) {
        unpend();
        await dropTake(srcPath, null);
        say(l10n.voiceNoRoomNotSent);
        return;
      }
      final File dest;
      try {
        if (session.chatKey(group) != home) throw StateError('moved');
        final mediaDir = await session.mediaDirOf(group);
        dest = File('${mediaDir.path}/vn_$uid.wav');
      } catch (e) {
        dlog('group voice: no media folder (${e.runtimeType})');
        unpend();
        await dropTake(srcPath, masked);
        return;
      }
      // the recorder's file is the voice before any disguise: it is the copy
      // kept with the message, or it goes once the disguise is there
      final placed = await placeVoice(
        srcPath,
        dest.path,
        disguise: disguise,
        masked: masked,
      );
      // never sent as recorded when it was to go disguised
      if (!placed) {
        unpend();
        if (locked) {
          say(l10n.voiceLockedNotSent);
        } else if (disguise) {
          final room = await roomForVoice(take.ms);
          say(room ? l10n.voiceNotDisguised : l10n.voiceNoRoomNotSent);
        }
        return;
      }
      if (locked) return lockedOut(null, placed: dest.path);
      // ended while it was recorded: nothing is kept
      if (!await _stillHere()) {
        unpend();
        return shredFile(dest.path);
      }
      if (pending == null) reply = _takeReply();
      final m = pending ?? bubble();
      m
        ..filePath = dest.path
        ..making = null;
      if (mounted) {
        setState(() {
          if (!_messages.contains(m)) _messages.add(m);
          _normaliseMessages();
        });
        _scrollToEnd();
        HapticFeedback.lightImpact();
      }
      // the bubble, the row and the wire all say when it was begun
      final writtenAt = m.when.millisecondsSinceEpoch;
      // from here a lock takes it off the screen as one still being made
      pending = m;
      // what goes: opus when every member's phone plays it, else the wav.
      // the bubble shows the wav until the opus copy is there, then that
      if (locked) return lockedOut(null, placed: dest.path);
      // a lock under way stops the encode, and both files go
      final (wirePath, wireName) = await voiceForWire(
        dest.path,
        opus: await appState.opusForGroup(group),
        stop: () => locked,
      );
      if (wirePath != dest.path) {
        voicePeaksSame(dest.path, wirePath);
        final ms = await voiceFileMs(wirePath);
        if (ms != null) voiceLengthKnown(wirePath, ms);
        m
          ..filePath = wirePath
          ..fileName = wireName;
        if (mounted) setState(() {});
        unawaited(voiceFileFree(dest.path).then((_) => shredFile(dest.path)));
      }
      if (locked) return lockedOut(null, placed: wirePath);
      final kept = await keepOwnGroupFile(
        wirePath,
        () => appState.keepOwn(group, () async {
          // a lock while it waited for a move: nothing is written
          if (locked) return false;
          return session.saveInGroup(
            appState.sessionId,
            '',
            groupId: group,
            msgUid: uid,
            replyTo: reply,
            filePath: wirePath,
            fileName: wireName,
            voiceDisguised: disguise,
            burnSecs: burn,
            writtenAt: writtenAt,
            home: home,
          );
        }),
      );
      // the file is shredded already
      if (!kept && locked) return lockedOut(null);
      if (!kept) {
        say(l10n.voiceNotSent);
        return _unkept(m);
      }
      // left while it was made: the screen showing the group now hears of it
      if (!mounted) appState.chatChanged('group:$group');
      unawaited(
        _sendGroupMedia(
          m,
          () => appState.sendMediaToGroup(
            group,
            wirePath,
            msgUid: uid,
            replyTo: reply,
            fileName: wireName,
            voice: true,
            voiceDisguised: disguise,
            burnSeconds: burn,
            writtenAt: writtenAt,
          ),
        ),
      );
    } finally {
      unguard();
    }
  }

  // the in-app camera: a stripped photo or a clip goes through the send
  // preview; the clip's private copy is shredded once it is done with
  Future<void> _openGroupCamera() async {
    if (_nobodyToRead()) return;
    // over the whole app, as on a phone: never in a tablet's pane
    final r = await Navigator.of(
      context,
      rootNavigator: true,
    ).push<CaptureResult>(haloRoute<CaptureResult>(const CameraScreen()));
    if (r == null || !mounted) return;
    if (r.photo != null) {
      final sent = await _preview([PickedMedia.photo(r.photo!)]);
      if (sent != null) await _sendPicked(sent);
      return;
    }
    final path = r.videoPath;
    if (path == null) return;
    try {
      if (!mounted) return;
      // the preview too, as every pick has it
      final sent = await _preview([
        PickedMedia.video(XFile(path, name: madeVideoName())),
      ]);
      if (sent != null) await _sendPicked(sent);
    } finally {
      await shredCapture(path);
    }
  }

  // files picked together go as one bubble (file_stack.dart): each made
  // ready first, so a set never names a place nothing fills, then sent in
  // sets of up to kAlbumMax with the caption on the first
  Future<void> _sendGroupFileSet(
    List<(String, String)> files,
    String caption, {
    // the photos among them marked as spoilers, by their path
    Set<String> spoilers = const {},
  }) async {
    if (files.isEmpty) return;
    if (files.length == 1) {
      await _sendGroupFileFrom(
        files.first.$1,
        files.first.$2,
        caption: caption,
      );
      return;
    }
    final ready = <_GReady>[];
    final cleaned = <DocTrace>{};
    for (final (path, name) in files) {
      if (!mounted || lockState.locked) break;
      if (await _readyGroupFile(path, name, cleaned: cleaned) case final r?) {
        ready.add(
          spoilers.contains(path)
              ? _GReady(r.uid, r.path, fileName: r.fileName, spoiler: true)
              : r,
        );
      }
    }
    if (!mounted || lockState.locked) {
      for (final r in ready) {
        await shredFile(r.path);
      }
      return;
    }
    if (ready.isNotEmpty) _sayCleaned(cleaned);
    for (final x in albumPlan(ready, caption, files: true)) {
      if (!mounted) break;
      await _sendGroupReady(x.item, x.caption, album: x.album);
    }
  }

  // the one toast for what came off a file, or a set of them
  void _sayCleaned(Set<DocTrace> removed) {
    final line = docCleanedLine(removed);
    if (line != null && mounted) showHaloToast(context, line);
  }

  // true when it went. [caption]: the words under it
  Future<bool> _sendGroupFileFrom(
    String src,
    String picked, {
    String caption = '',
  }) async {
    final ready = await _readyGroupFile(src, picked);
    if (ready == null) return false;
    await _sendGroupReady(ready, caption);
    return true;
  }

  // a file checked, copied into the media folder under its own uid and
  // cleaned there: nothing shows or leaves yet. null when it will not go,
  // and the toast has said why
  Future<_GReady?> _readyGroupFile(
    String src,
    String picked, {
    // its bubble's, when it shows before it is ready
    String? uid,
    // one of a set: what came off is gathered here for one toast after
    Set<DocTrace>? cleaned,
  }) async {
    final name = sentFileName(picked);
    final int size;
    try {
      size = await File(src).length();
    } catch (_) {
      if (mounted) showHaloToast(context, l10n.groupChatCouldNotReadThat);
      return null;
    }
    // an empty file would read as sent with nothing gone
    if (size == 0) {
      if (mounted) showHaloToast(context, l10n.groupChatCouldNotReadThat);
      return null;
    }
    final most = await appState.fileLimitForGroup(widget.groupId);
    if (!fileFits(size, most)) {
      if (mounted) showHaloToast(context, fileTooBigLine(size, most));
      return null;
    }
    // a picture the lane cannot clean is drawn again as a clean jpeg
    // (copyForSend)
    final raw = (await readFileFactsFresh(src, name))?.raw ?? false;
    // ended while it was picked: nothing is copied
    if (!await _stillHere()) return null;
    final made = uid ?? newMsgUid();
    final mediaDir = await session.mediaDirOf(widget.groupId);
    // its type only: the name it was given lives in the database
    final dest = File('${mediaDir.path}/f_$made${typeLeaf(name)}');
    // a gallery video carries where, on what and when, like a photo, and a
    // picture sent as a file is cleaned like one sent as a photo. both are
    // told by their bytes and cleaned on our own copy by the one cleaner;
    // one that cannot be read through, or still reads as anything after,
    // is not sent. a raw picture is never walked as a video. the copy is
    // made and cleaned out of the media folder and only moved in clean
    var done = await copyForSend(src, dest.path, name: name, raw: raw);
    // a document, a song or a picture that cannot be cleaned goes only
    // when asked
    if (done.asks) {
      if (!mounted ||
          !await askSendAsItIs(context, done.fail, photo: done.photo)) {
        return null;
      }
      if (!await _stillHere()) return null;
      done = await copyForSend(src, dest.path, name: name, asItIs: true);
    }
    final at = done.path;
    if (at == null) {
      if (mounted) {
        showHaloToast(
          context,
          done.video
              ? l10n.groupChatCouldNotCleanThatVideo
              : l10n.groupChatCouldNotReadThat,
        );
      }
      return null;
    }
    if (cleaned != null) {
      cleaned.addAll(done.removed);
    } else {
      _sayCleaned(done.removed);
    }
    makeBlurSoon(at);
    // its glance ready before its bubble draws: no stand-in on our side
    if (mounted) await warmSentPreview(context, at, done.name);
    return _GReady(made, at, fileName: done.name);
  }

  // the group is still here to send into. one gone closes the screen
  Future<bool> _stillHere() async {
    if (await session.groupExists(widget.groupId)) return true;
    if (mounted) _load();
    return false;
  }

  // a row of ours that was not kept: off the screen, and the screen reads
  // the group again, closing when it is gone
  void _unkept(_GMsg m) {
    if (!mounted) return;
    setState(() => _messages.remove(m));
    _load();
  }

  String? _badgeFor(String id) {
    for (final c in appState.contacts) {
      if (c.haloId == id) return c.supporterBadge;
    }
    return null;
  }

  // a timed message's clock, started by the send that went. null for one
  // that did not go or has no timer
  // on a computer: whether my [uid], gone to a member, still waits for a
  // relay or for the phone
  Future<bool> _stillWaits(String uid) async {
    if (!linkedRole) return false;
    try {
      if ((await session.sendState(uid)).sent) return false;
    } catch (_) {
      return false;
    }
    await _readWaits([
      for (final m in _messages)
        if (m.sending) m.msgUid,
      uid,
    ]);
    return _waitRelay.contains(uid) || _waitPhone.contains(uid);
  }

  Future<int?> _burnFrom(String uid, bool ok) async {
    if (!ok) return null;
    try {
      return await session.lightBurn(uid);
    } catch (e) {
      dlog('group burn: $e');
      return null;
    }
  }

  // after a send completes, the optimistic object may have been replaced by
  // a reload (notifyListeners -> _tryAppendNew). always re-find the live one
  // by uid so we mutate what's actually on screen, never an orphan.
  _GMsg? _liveMsg(String? uid) {
    if (uid == null) return null;
    for (final m in _messages) {
      if (m.msgUid == uid) return m;
    }
    return null;
  }

  // stop a photo or file mid-send. the workers end between slices, the row
  // goes here, and the group is told to drop what it has.
  // the voice note after [m] in the group, by its bubble's key: it plays on.
  // a timed one or one still on its way is passed over: a timer starts only
  // with a tap
  String? _voiceAfter(_GMsg m) {
    final at = _messages.indexOf(m);
    if (at < 0) return null;
    for (final x in _messages.skip(at + 1)) {
      if (x.making != null || !isVoiceName(x.fileName) || x.filePath == null) {
        continue;
      }
      if (x.burnAt != null || x.burnSecs != null) continue;
      if (fileWaitOf(x.msgUid) != null) continue;
      return 'gvb_${x.msgUid ?? x.filePath}';
    }
    return null;
  }

  // the sounds and voice notes under [m], in the order they came: what
  // the player plays after it
  List<SoundItem> _soundsAfter(_GMsg m) {
    final at = _messages.indexOf(m);
    if (at < 0) return const [];
    return [
      for (final x in _messages.skip(at + 1))
        if (x.filePath != null &&
            (isVoiceName(x.fileName) ||
                fileViewOf(fileFactsOrName(x.filePath!, x.fileName)) ==
                    FileView.audio))
          SoundItem(
            x.filePath!,
            name: x.fileName,
            from: x.direction == 'out' ? null : x.senderName,
            when: x.when,
            voice: isVoiceName(x.fileName),
            kept: _keeps(x),
          ),
    ];
  }

  Future<void> _stopGroupSending(_GMsg m) async {
    final uid = m.msgUid;
    if (uid == null) return;
    // no send behind the strip: the file may be across, so only the strip goes
    if (!mediaInflight.contains(uid)) {
      mediaProgressEnd(uid);
      return;
    }
    cancelMediaSend(uid);
    mediaProgressEnd(uid);
    if (mounted) setState(() => m.removing = true);
    await Future.delayed(kLeaveGone);
    await appState.takeDropBackOf(uid);
    await session.deleteMessage(uid);
    if (mounted) setState(() => _messages.remove(m));
    // the unsend goes to each member once the send has let go
    unawaited(appState.unsendInGroup(widget.groupId, uid));
  }

  final _watch = GroupSendWatch();

  // on a computer: my rows whose copies wait for a relay, and the ones
  // handed to the phone. they show their clock, never failed
  var _waitRelay = <String>{};
  var _waitPhone = <String>{};

  bool _waitsHere(_GMsg m) =>
      m.msgUid != null &&
      (_waitRelay.contains(m.msgUid) || _waitPhone.contains(m.msgUid));

  Future<void> _readWaits(Iterable<String?> uids) async {
    if (!linkedRole) return;
    final w = await deviceGroupWaits(uids.whereType<String>());
    _waitRelay = w.relay;
    _waitPhone = w.phone;
  }

  // the unsent rows of mine in [rows]
  static Iterable<String?> _unsentOut(Iterable<Map<String, Object?>> rows) => [
    for (final r in rows)
      if (r['direction'] == 'out' && (r['sent'] as int? ?? 1) == 0)
        r['msg_uid'] as String?,
  ];

  // a row of mine handed to the phone that it has not sent after
  // kAnswerPhoneLate. the timer's turn marks the next ones late
  final _phoneLate = <String>{};
  var _phoneNext = <String>{};
  Timer? _phoneLateTimer;

  bool _phoneWait() {
    final now = DateTime.now();
    var late = false;
    Duration? next;
    final young = <String, Duration>{};
    for (final m in _messages) {
      final uid = m.msgUid;
      if (m.direction != 'out' ||
          !m.sending ||
          uid == null ||
          !_waitPhone.contains(uid)) {
        continue;
      }
      final left = kAnswerPhoneLate - now.difference(m.when);
      if (left <= Duration.zero || _phoneLate.contains(uid)) {
        late = true;
        continue;
      }
      young[uid] = left;
      if (next == null || left < next) next = left;
    }
    if (next != null && !(_phoneLateTimer?.isActive ?? false)) {
      final at = next;
      _phoneNext = {
        for (final e in young.entries)
          if (e.value - at < const Duration(seconds: 1)) e.key,
      };
      _phoneLateTimer = Timer(at, () {
        if (!mounted) return;
        setState(() => _phoneLate.addAll(_phoneNext));
      });
    }
    return late;
  }

  // a photo, voice note or file of this screen's, settled by it once done
  Future<void> _sendGroupMedia(_GMsg m, Future<String> Function() send) =>
      _watch.owning(m.msgUid!, () async {
        String r;
        try {
          r = await send();
        } catch (e) {
          r = 'error: $e';
        }
        await _finishGroupMediaSend(m, r);
      });

  // one a restore brought still waiting to go: not sent, and never tried
  // on its own. a tap sends it
  void _heldForTap(_GMsg m, Map<String, Object?> r) {
    if (m.direction != 'out' || r['sent'] != kNotSent) return;
    m
      ..sending = false
      ..failed = true
      ..gaveUp = true;
  }

  void _placeLoadedSend(_GMsg m) {
    final uid = m.msgUid;
    if (uid == null || m.direction != 'out') return;
    final seen = _watch.loaded(
      uid,
      sending: m.sending,
      dead: _deadSend(m),
      inflight: mediaInflight.contains(uid),
    );
    if (seen == SendSeen.failed) {
      m.sending = false;
      m.failed = true;
    }
  }

  // the phone-full toast was shown on this screen
  bool _fullSaid = false;
  bool _settling = false;
  bool _settleAgain = false;
  Future<void> _settleOthersSends() async {
    if (_settling) {
      _settleAgain = true;
      return;
    }
    _settling = true;
    var changed = false;
    try {
      // a relay's copies let go, or the phone's copy come: read again
      await _readWaits([
        for (final m in _messages)
          if (m.sending) m.msgUid,
      ]);
      if (!mounted) return;
      for (final m in List<_GMsg>.of(_messages)) {
        final uid = m.msgUid;
        if (uid == null || m.direction != 'out') continue;
        final check = _watch.needsCheck(
          uid,
          sending: m.sending,
          failed: m.failed,
          inflight: mediaInflight.contains(uid),
        );
        if (!check) continue;
        final s = await session.sendState(uid);
        if (!mounted) return;
        final live = _liveMsg(uid);
        if (live == null) continue;
        final seen = _watch.verdict(
          uid,
          sending: live.sending,
          sent: s.sent,
          dead: _deadSend(live),
          inflight: mediaInflight.contains(uid),
        );
        if (seen == SendSeen.keep) continue;
        final failed = seen == SendSeen.failed;
        if (live.sending || live.failed != failed) changed = true;
        live.sending = false;
        live.failed = failed;
      }
    } finally {
      _settling = false;
    }
    if (_settleAgain && mounted) {
      _settleAgain = false;
      unawaited(_settleOthersSends());
    }
    if (!changed || !mounted) return;
    setState(() {});
    if (!_messages.any((x) => x.sending)) _tryAppendNew();
  }

  Future<void> _finishGroupMediaSend(_GMsg m, String result) async {
    // a stopped send has no row left to finish
    if (result == 'cancelled') return;
    // another sender already has this one. its verdict is read off the row
    // once that send has ended
    if (result == 'busy') {
      if (m.msgUid != null) _watch.busy(m.msgUid!);
      return;
    }
    if (m.msgUid != null) mediaProgressEnd(m.msgUid!);
    final ok = result == 'ok';
    final uid = m.msgUid;
    if (ok && uid != null) await session.markSent(uid);
    int? ba;
    if (ok && m.burnSecs != null && uid != null) {
      ba = DateTime.now().millisecondsSinceEpoch + m.burnSecs! * 1000;
      // an album's item takes the clock the album already has
      ba = await session.setMsgBurnAt(uid, ba);
    }
    if (!mounted) {
      // left and reopened while it uploaded: tell the screen showing it now
      appState.chatChanged('group:${widget.groupId}');
      return;
    }
    if (dropTryLater(result)) showHaloToast(context, l10n.fileServerTryLater);
    if (dropDayDone(result)) showHaloToast(context, l10n.fileDayLimit);
    if (dropNeedsTor(result)) showHaloToast(context, l10n.fileNeedsTor);
    // re-find the on-screen object; a reload may have replaced m.
    final live = _liveMsg(uid) ?? m;
    setState(() {
      if (ba != null) live.burnAt = ba;
      live.sending = false;
      live.failed = !ok;
    });
    // a reaction/edit may have arrived while this was in flight (its reload
    // was deferred to protect the pill). catch it up now the send settled.
    if (!_messages.any((x) => x.sending)) _tryAppendNew();
  }

  // a one-shot amber ring on a bubble when a reaction lands on it
  void _flashReaction(_GMsg msg) {
    HapticFeedback.selectionClick();
    final uid = msg.msgUid;
    if (uid == null) return;
    final was = _rippleUid == null
        ? null
        : _messages.where((x) => x.msgUid == _rippleUid).firstOrNull;
    _rippleUid = uid;
    if (was != null && !identical(was, msg)) _redrawRow(was);
    _redrawRow(msg);
    Future.delayed(const Duration(milliseconds: 650), () {
      if (!mounted || _rippleUid != uid) return;
      _rippleUid = null;
      _redrawRow(msg);
    });
  }

  // only [m]'s bubble changed: it alone is built again. one whose row is
  // not built takes the whole thread
  void _redrawRow(_GMsg m) {
    if (!mounted) return;
    if (!_rowTicks.redraw(_leadKey(m))) setState(() {});
  }

  // [big]: held for its effect, which the others play once. it puts the
  // reaction on, never takes it off
  Future<void> _toggleReaction(
    _GMsg target,
    String emoji, {
    bool big = false,
  }) async {
    if (target.msgUid == null) return;
    final current = target.reactions[''];
    final isUnreact = current == emoji && !big;
    final newEmoji = isUnreact ? '' : emoji;
    // land the chip now, not after the db write and the send come back
    // through a full reload. '' is our own reaction slot.
    if (newEmoji.isEmpty) {
      target.reactions.remove('');
    } else {
      target.reactions[''] = newEmoji;
    }
    _redrawRow(target);
    await appState.reactInGroup(
      widget.groupId,
      target.msgUid!,
      newEmoji,
      big: big,
    );
  }

  // the flame: a tap picks how long, and while one is set "Off" is on top.
  // the choice stays until it is changed here
  Future<void> _showBurnPicker() async {
    final picked = await showBurnSheet(context, on: _ghost, secs: _burnSeconds);
    if (picked == null || !mounted) return;
    final on = picked != kBurnOff;
    setState(() {
      if (on) _burnSeconds = picked;
      _ghost = on;
    });
    // kept with this group alone
    unawaited(
      appState.saveChatBurn(widget.groupId, on, _burnSeconds, group: true),
    );
    // the draft takes the group's new clock
    _keepDraft(clock: true);
  }

  Future<void> _showEmojiPickerAt(
    BuildContext bubbleCtx,
    _GMsg target, {
    // an album: [target] stands for all of it, [tile] is the one held
    AlbumRun<_GMsg>? album,
    int? tile,
    bool showSender = false,
    String? quotedText,
    String? quotedAuthor,
    StickerWire? quotedSticker,
  }) async {
    // a menu reads its message's language afresh
    _asked = null;
    for (final x in album?.present ?? [target]) {
      _touched(x);
    }
    final anchor = album?.anchor ?? target;
    final reactOn = album == null ? target : _reactOn(album);
    final held = album != null && tile != null && tile < album.drawn.length
        ? album.drawn[tile]
        : null;
    // drop composer focus before anything opens: a route captures the
    // focused node at open and restores it at close, which would pull the
    // keyboard up after unsend, edit or forward
    await keyboardDown(context);
    if (target.msgUid == null ||
        !mounted ||
        !bubbleCtx.mounted ||
        lockGuard.isLocked() ||
        ModalRoute.isCurrentOf(context) == false) {
      return;
    }
    final renderBox = bubbleCtx.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    // a computer: the small menu at the mouse, nothing lifted or dimmed
    if (onDesktop) {
      HapticFeedback.selectionClick();
      await showDeskMenu<void>(
        bubbleCtx,
        label: l10n.a11yMessageActions,
        note: _menuNote(target),
        reactions: DeskReactions(
          emojis: kQuickReactions,
          selected: target.reactions[''],
          onPick: (e) {
            final added = reactOn.reactions[''] != e;
            _toggleReaction(reactOn, e);
            if (added) _flashReaction(reactOn);
          },
        ),
        groups: (_) => deskGroupsOf([
          // the phone's bar has reply beside the reactions
          MenuAction(
            icon: Icons.reply_rounded,
            label: l10n.groupChatReply,
            onTap: () {
              if (!mounted || lockGuard.isLocked()) return;
              _hiddenQuote = null;
              setState(() => _replyTo = anchor);
              _keepDraft();
            },
          ),
          ..._menuActions(
            target,
            target.direction == 'out',
            () {},
            album: album,
            held: held,
          ),
        ]),
      );
      return;
    }
    // in the overlay's own terms: the window's bar or a side inset moves
    // it from the screen's
    final over = Overlay.of(context).context.findRenderObject();
    Offset inOverlay(RenderBox b) => over is RenderBox
        ? b.localToGlobal(Offset.zero, ancestor: over)
        : deskBoxRect(b).topLeft;
    final pos = inOverlay(renderBox);
    final size = renderBox.size;
    // the row that holds the bubble, avatar and sender line: the lifted copy
    // is drawn over it at the same width so it lines up exactly
    final rowBox = bubbleCtx
        .findAncestorRenderObjectOfType<RenderRepaintBoundary>();
    final rowPos = rowBox == null ? pos : inOverlay(rowBox);
    final rowW = rowBox?.size.width ?? size.width;
    final isOut = target.direction == 'out';
    final mq = MediaQuery.of(context);
    final screenH = mq.size.height;
    // the card's height from how many rows it has
    final words = target.text.isNotEmpty && target.sticker == null;
    // pin, save and select, and copy and forward for words
    final rows =
        3 +
        (words ? 2 : 0) +
        (_trOffer(target) != null
            ? 3
            : _canAsk(target)
            ? 1
            : 0) +
        (target.filePath != null && !isVoiceName(target.fileName) ? 5 : 0) +
        (isOut ? (words ? 2 : 1) : 0);
    final rowH = 20 + math.max(17.0, mq.textScaler.scale(13.5) * 1.3);
    final menuH = rows * rowH + 16;
    // reactions above the bubble and actions under it, as in a 1:1 chat.
    // where there is no room for that, both go on the side that has it
    const pickerH = 58.0;
    final safeTop = mq.padding.top + 8;
    // above a keyboard that would not go, too
    final safeBottom =
        screenH - math.max(mq.padding.bottom, mq.viewInsets.bottom) - 12;
    final bubbleBottom = pos.dy + size.height;
    final aboveTop = pos.dy - pickerH - 10;
    // a first guess at the bar's place, for the pill over it: the bar and
    // the card themselves are placed from their measured sizes (MenuPlace)
    final reactTop = aboveTop >= safeTop ? aboveTop : bubbleBottom + 10;
    final cardAbove =
        aboveTop >= safeTop && safeBottom - bubbleBottom < menuH + 10;
    final still = motionStill(context);
    // the first time, with room: the pill over the bar
    final barKey = GlobalKey();
    final holdHint = reactHintNow(
      still: still,
      barTop: reactTop,
      safeTop: safeTop,
      cardAbove: cardAbove,
    );
    final overlay = Overlay.of(context);
    HapticFeedback.selectionClick();
    if (mounted) setState(() => _liftedUid = target.msgUid);
    late OverlayEntry entry;
    VoidCallback? unguard;
    // not entry.mounted: an entry closed before its first frame is not
    // mounted yet and has to go all the same
    var gone = false;
    // on its way out: the dim and the menu fade, the lifted copy settles
    final closing = ValueNotifier(false);
    late final void Function({bool now}) shut;
    void close() {
      if (gone) return;
      gone = true;
      unguard?.call();
      entry.remove();
      menuRemoved(shut);
    }

    void finish() {
      close();
      if (menuMayTouch) setState(() => _liftedUid = null);
    }

    void dismiss() {
      if (gone || closing.value) return;
      if (still) return finish();
      closing.value = true;
      menuFolding(shut);
      // the row comes back once the copy above it has settled on it
      Future.delayed(const Duration(milliseconds: 170), finish);
    }

    Widget fading(Widget child) => ValueListenableBuilder<bool>(
      valueListenable: closing,
      child: child,
      builder: (_, out, child) => AnimatedOpacity(
        opacity: out ? 0 : 1,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeIn,
        child: child,
      ),
    );

    entry = OverlayEntry(
      builder: (_) {
        return ValueListenableBuilder<bool>(
          valueListenable: closing,
          builder: (context, out, _) => IgnorePointer(
            ignoring: out,
            child: MenuScope(
              onDismiss: dismiss,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: MenuCloser(
                      onDismiss: dismiss,
                      child: fading(const MenuBackdrop()),
                    ),
                  ),
                  // the position is from the left edge, in either direction
                  Positioned(
                    left: rowPos.dx,
                    top: rowPos.dy,
                    width: rowW,
                    // a copy of the bubble: heard once, on the chat
                    child: IgnorePointer(
                      child: ExcludeSemantics(
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: still || out ? 0 : 1),
                          duration: out
                              ? const Duration(milliseconds: 160)
                              : kHouseTime,
                          curve: out ? Curves.easeOut : kHouseCurve,
                          child: Material(
                            type: MaterialType.transparency,
                            child: _GroupBubble(
                              m: target,
                              groupId: widget.groupId,
                              transcripts: _transcripts,
                              translation: _translation,
                              album: album,
                              showSender: showSender,
                              faceOf: _faceOf,
                              senderBadge: _badgeFor(target.sender),
                              quotedText: quotedText,
                              quotedAuthor: quotedAuthor,
                              quotedSticker: quotedSticker,
                            ),
                          ),
                          builder: (_, t, child) => Transform.scale(
                            scale: 1.0 + 0.04 * t,
                            alignment: isOut
                                ? AlignmentDirectional.centerEnd
                                : AlignmentDirectional.centerStart,
                            child: child,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // the bar and the card, measured and kept inside the
                  // safe part of the screen
                  Positioned.fill(
                    child: MenuPlace(
                      bubble: pos & size,
                      atEnd: isOut,
                      barSlot: pickerH,
                      rise: 10,
                      bar: KeyedSubtree(
                        key: const ValueKey('group-menu-reactions'),
                        child: fading(
                          MenuPop(
                            key: barKey,
                            fromRight: isOut,
                            child: ReactionPicker(
                              replyLabel: l10n.groupChatReply,
                              emojis: kQuickReactions,
                              selected: target.reactions[''],
                              onPick: (e) {
                                dismiss();
                                final added = reactOn.reactions[''] != e;
                                _toggleReaction(reactOn, e);
                                if (added) _flashReaction(reactOn);
                              },
                              // held for its big effect: it stays on
                              onHold: (e) {
                                dismiss();
                                _toggleReaction(reactOn, e, big: true);
                                _flashReaction(reactOn);
                              },
                              onReply: () {
                                dismiss();
                                _hiddenQuote = null;
                                setState(() => _replyTo = anchor);
                                _keepDraft();
                              },
                            ),
                          ),
                        ),
                      ),
                      hint: holdHint
                          ? ValueListenableBuilder<bool>(
                              valueListenable: closing,
                              builder: (_, c, _) =>
                                  ReactHoldHint(bar: barKey, closing: c),
                            )
                          : null,
                      onHintShown: reactHintSeen,
                      card: KeyedSubtree(
                        key: const ValueKey('group-menu-actions'),
                        child: fading(
                          MenuPop(
                            fromRight: isOut,
                            child: Material(
                              color: Colors.transparent,
                              child: _menuCard(
                                target,
                                isOut,
                                dismiss,
                                album: album,
                                held: held,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    overlay.insert(entry);
    shut = ({bool now = false}) => now ? finish() : dismiss();
    menuOpened(shut);
    // the lock closes it at once, with what it shows
    unguard = lockGuard.closeOnLock(finish);
  }

  // someone else's, in a room, which always blocks, or in a group that
  // does: not copied, forwarded, shared, saved or opened elsewhere
  // (shotsKeeps)
  // a contact of this phone, not blocked
  bool _knownSender(String id) =>
      appState.contacts.any((c) => c.haloId == id && !c.blocked);

  bool _keeps(_GMsg m) => shotsKeeps(
    blocking: _isRoom || _shots.blocking,
    mine: m.direction == 'out',
  );

  // where the block last changed: over the first row since, or under the
  // newest one when nothing came after it. an album's member is drawn by
  // its lead, so the line goes with the lead's row. a room has none
  Widget? _shotsLineAt(int ix, {required bool below}) {
    final s = _shots;
    if (_isRoom || s.line == kGroupLineNone || s.when <= 0) return null;
    if (_messages.isEmpty || _end != null) return null;
    final admin = _adminId;
    final text = groupShotsLineText(
      s.line,
      mine: s.by == kShotsByMe,
      name: admin == null ? null : _nameOf(admin),
    );
    if (text == null) return null;
    final at = DateTime.fromMillisecondsSinceEpoch(s.when);
    final run = _albums.runOf(_messages[ix]);
    final here = run == null
        ? _shotsLineBy(ix, at, below: below)
        : run.present.any(
            (x) => _shotsLineBy(
              _messages.lastIndexWhere((m) => identical(m, x)),
              at,
              below: below,
            ),
          );
    if (!here) return null;
    return ShotsLine(
      key: const ValueKey('shots-line'),
      on: s.on && s.line != kGroupLinePaused,
      text: text,
    );
  }

  // the quiet lines over row [ix], or under it, the older first
  List<Widget> _linesAt(int ix, {required bool below}) {
    final shots = _shotsLineAt(ix, below: below);
    final photo = _photoLineAt(ix, below: below);
    if (photo == null) return [?shots];
    if (shots == null) return [photo];
    return _shots.when <= _photoLine!.at ? [shots, photo] : [photo, shots];
  }

  // where its admin last set or took back the group's photo, placed as
  // the screenshot line is. a room has none, an ended group says so alone
  Widget? _photoLineAt(int ix, {required bool below}) {
    final p = _photoLine;
    if (_isRoom || p == null || p.at <= 0) return null;
    if (_messages.isEmpty || _end != null) return null;
    final at = DateTime.fromMillisecondsSinceEpoch(p.at);
    final run = _albums.runOf(_messages[ix]);
    final here = run == null
        ? _shotsLineBy(ix, at, below: below)
        : run.present.any(
            (x) => _shotsLineBy(
              _messages.lastIndexWhere((m) => identical(m, x)),
              at,
              below: below,
            ),
          );
    if (!here) return null;
    final admin = _adminId;
    final who = admin == null ? '' : _nameOf(admin);
    return ShotsLine(
      key: const ValueKey('photo-line'),
      on: true,
      icon: p.removed
          ? Icons.hide_image_outlined
          : Icons.add_photo_alternate_outlined,
      text: p.removed
          ? (p.mine
                ? l10n.groupPhotoYouRemoved
                : l10n.groupPhotoTheyRemoved(who))
          : (p.mine
                ? l10n.groupPhotoYouChanged
                : l10n.groupPhotoTheyChanged(who)),
    );
  }

  // whether the line falls over row [ix], or under it
  bool _shotsLineBy(int ix, DateTime at, {required bool below}) {
    if (ix < 0) return false;
    final m = _messages[ix];
    if (below) return ix == _messages.length - 1 && m.when.isBefore(at);
    if (m.when.isBefore(at)) return false;
    return ix == 0 ? !_hasMore : _messages[ix - 1].when.isBefore(at);
  }

  // what can be done to one message, under it while the menu is open
  Widget _menuCard(
    _GMsg target,
    bool isOut,
    VoidCallback dismiss, {
    // an album's pin goes on its first item, a save on the one held
    AlbumRun<_GMsg>? album,
    _GMsg? held,
  }) => MessageMenuCard(
    note: _menuNote(target),
    actions: _menuActions(target, isOut, dismiss, album: album, held: held),
  );

  // the one quiet line under the actions, for what a kept chat holds back
  String? _menuNote(_GMsg target) => !_keeps(target)
      ? null
      : _isRoom
      ? l10n.roomShotsMenuNote
      : l10n.groupShotsMenuNote;

  // theirs in a language the person does not read, when translation is on
  Offer? _trOffer(_GMsg t) {
    final tr = _translation;
    if (tr == null || t.direction == 'out' || t.sticker != null) return null;
    if (t.text.isEmpty) return null;
    final words = _trText(t);
    return words == null ? null : tr.offer(words);
  }

  // any message with words, ours too, while translation runs: the menu's
  // Translate, hidden for one already in the language translations go into
  // or in one the person reads
  bool _canAsk(_GMsg t) => _menuAsk(t) != null;

  // the message the open menu is for, so its size and rows read it once
  (_GMsg, MenuAsk?)? _asked;

  // a short message reads as the language its sender mostly writes here
  MenuAsk? _menuAsk(_GMsg t) {
    final was = _asked;
    if (was != null && identical(was.$1, t)) return was.$2;
    final tr = _translation;
    MenuAsk? a;
    final w = _trText(t);
    if (tr != null &&
        t.sticker == null &&
        t.text.isNotEmpty &&
        tr.hub.on &&
        !tr.hub.locked &&
        w != null &&
        w.trim().isNotEmpty) {
      a = tr.shown(trKeyOf(t.msgUid, t.came), w)
          ? const MenuAsk(null, null)
          : tr.menuAsk(w, [
              for (final m in _messages)
                if (m.direction == t.direction && m.sender == t.sender)
                  ?_trText(m),
            ]);
    }
    _asked = (t, a);
    return a;
  }

  // the menu's Translate
  Future<void> _translateAsked(ChatTranslation tr, _GMsg t, String key) async {
    final words = _trText(t);
    if (words == null) return;
    if (tr.shown(key, words)) return askTranslate(context, tr, key, words);
    final now = tr.offer(words);
    final ask = _menuAsk(t) ?? MenuAsk(now?.seen, now);
    final o = ask.offer;
    if (o == null) {
      showHaloToast(context, notTranslated(ask.lang));
      return;
    }
    await askTranslate(context, tr, key, words, asked: o);
  }

  // the words a translation is made from: no spoiler's, as the bubble's line.
  // null while they are not read
  String? _trText(_GMsg t) => formatCache.masked(
    bubbleFormatKey(
      t.msgUid,
      widget.groupId,
      out: t.direction == 'out',
      from: t.sender,
      group: true,
    ),
    t.text,
  );

  // what the menu can do, the phone's card and the computer's menu alike
  List<MenuAction> _menuActions(
    _GMsg target,
    bool isOut,
    VoidCallback dismiss, {
    AlbumRun<_GMsg>? album,
    _GMsg? held,
  }) {
    // theirs, in a group that blocks: not even saved in here
    final theirsKept = _keeps(target);
    // in a group that blocks or a room nothing leaves, ours included
    final kept = theirsKept || _isRoom || _shots.blocking;
    final words = target.text.isNotEmpty && target.sticker == null && !kept;
    final anchor = album?.anchor ?? target;
    final saveOn = held ?? anchor;
    final shareOn = album == null ? target : held;
    final translation = _translation;
    final trOffer = _trOffer(target);
    final trKey = trKeyOf(target.msgUid, target.came);
    // a file of its own, not a voice note: looked at, sent on and handed
    // out from here
    // in a set of files, the one held
    final fileAt = album == null
        ? target
        : album.tag.files
        ? held
        : null;
    final fileOn =
        fileAt != null &&
        canForwardFile(fileAt.filePath, fileAt.fileName, kept: kept);
    final fileView =
        fileAt != null &&
        fileAt.filePath != null &&
        !isVoiceName(fileAt.fileName) &&
        fileViewAt(
              fileAt.filePath!,
              fileFactsOrName(fileAt.filePath!, fileAt.fileName),
            ) !=
            null;
    // a photo or video saved to the device as the viewer saves it. an
    // album saves all of its own
    final mediaSave = kept
        ? null
        : (album == null ? null : _albumSave(album)) ??
              (shareOn == null || !_isMedia(shareOn)
                  ? null
                  : _mediaSave(shareOn));
    // a gif, anyone's, can be kept in the favourites, never one under the
    // group's rules
    final gifPath = shareOn?.mediaPath;
    // a timed one goes with its time: never kept past it
    final gifOn =
        !kept &&
        shareOn?.burnSecs == null &&
        gifPath != null &&
        knownGifFile(gifPath) == true;
    return [
      if (gifOn)
        MenuAction(
          icon: Icons.star_outline_rounded,
          label: l10n.gifFavAdd,
          tint: HaloColors.amber,
          onTap: () {
            dismiss();
            keepGifOf(context, gifPath, widget.groupId);
          },
        ),
      // a file kryfo can show opens here first, before any way out
      if (fileView)
        MenuAction(
          icon: Icons.visibility_outlined,
          label: l10n.fileViewInKryfo,
          tint: HaloColors.amber,
          onTap: () {
            dismiss();
            viewInKryfo(
              context,
              fileAt.filePath!,
              fileAt.fileName,
              kept: kept,
              from: isOut ? null : fileAt.senderName,
            );
          },
        ),
      MenuAction(
        icon: anchor.pinned ? Icons.push_pin : Icons.push_pin_outlined,
        label: anchor.pinned ? l10n.groupChatUnpin : l10n.groupChatPin,
        onTap: () {
          dismiss();
          _togglePinGroup(anchor);
        },
      ),
      MenuAction(
        icon: saveOn.saved ? Icons.bookmark : Icons.bookmark_outline,
        label: saveOn.saved ? l10n.groupChatUnsave : l10n.commonSave,
        tint: saveOn.saved ? HaloColors.amber : null,
        // one saved before stays, and can be let go
        onTap: theirsKept && !saveOn.saved
            ? null
            : () {
                dismiss();
                _toggleSavedGroup(saveOn);
              },
      ),
      // a sticker is not copied, forwarded or edited
      MenuAction(
        icon: Icons.copy_rounded,
        label: l10n.commonCopy,
        onTap: !words
            ? null
            : () {
                dismiss();
                copySensitive(target.text, kept: true);
                showHaloToast(context, l10n.commonCopied);
              },
      ),
      // more than this one: a tap on each row picks it
      MenuAction(
        icon: Icons.check_circle_outline_rounded,
        label: l10n.selectStart,
        onTap: () {
          dismiss();
          _pick(target);
        },
      ),
      if (translation != null && (trOffer != null || _canAsk(target)))
        MenuAction(
          icon: Icons.translate_rounded,
          label: translation.shown(trKey, _trText(target)!)
              ? l10n.translateShowOriginal
              : l10n.translateAction,
          onTap: () {
            dismiss();
            unawaited(_translateAsked(translation, target, trKey));
          },
        ),
      if (translation != null && trOffer != null) ...[
        // the translate line's own menu, in rows of their own here
        MenuAction(
          icon: Icons.all_inclusive_rounded,
          label: l10n.translateAlwaysChat,
          checked: translation.auto == true,
          onTap: () {
            dismiss();
            unawaited(
              translation.setAuto(translation.auto != true).catchError((_) {}),
            );
          },
        ),
        MenuAction(
          icon: Icons.do_not_disturb_on_outlined,
          label: l10n.translateBarNever(langName(trOffer.seen)),
          onTap: () {
            dismiss();
            unawaited(neverOffer(context, translation.hub, trOffer));
          },
        ),
      ],
      MenuAction(
        icon: Icons.forward_rounded,
        label: l10n.groupChatForward,
        onTap:
            kept ||
                !canForward(
                  text: target.text,
                  mediaPath: target.mediaPath,
                  filePath: target.filePath,
                  sticker: target.sticker != null,
                )
            ? (fileOn
                  ? () {
                      dismiss();
                      forwardFile(context, fileAt.filePath!, fileAt.fileName);
                    }
                  : null)
            : () {
                dismiss();
                _forwardGroupMessage(target);
              },
      ),
      MenuAction(
        icon: Icons.download_rounded,
        label: l10n.fileSaveToDevice,
        // in an album, all of it. nothing a room keeps leaves it. a
        // photo or video goes as the viewer saves it
        onTap: mediaSave != null
            ? () {
                dismiss();
                mediaSave();
              }
            : (kept ||
                  shareOn == null ||
                  _isMedia(shareOn) ||
                  shareOn.filePath == null ||
                  shareOn.fileName == null ||
                  isVoiceName(shareOn.fileName))
            ? null
            : () {
                dismiss();
                saveReceivedFile(context, shareOn.filePath!, shareOn.fileName);
              },
      ),
      // a tap opens a file, so sharing it lives here. an app installer is
      // only ever saved
      if (canShareOut)
        MenuAction(
          icon: Icons.ios_share_rounded,
          label: l10n.commonShare,
          apart: true,
          onTap:
              (kept ||
                  shareOn == null ||
                  shareOn.filePath == null ||
                  isVoiceName(shareOn.fileName) ||
                  knownInstaller(shareOn.filePath!, shareOn.fileName))
              ? null
              : () {
                  dismiss();
                  lockState.hold(
                    () =>
                        shareFileOut(shareOn.filePath!, name: shareOn.fileName),
                  );
                },
        ),
      // the way out: another app sees the file, and the note says so
      MenuAction(
        icon: Icons.open_in_new_rounded,
        label: l10n.fileOpenWith,
        apart: true,
        aside: openWithAside,
        onTap:
            (kept ||
                shareOn == null ||
                shareOn.filePath == null ||
                isVoiceName(shareOn.fileName) ||
                knownInstaller(shareOn.filePath!, shareOn.fileName) ||
                !openWithOffered(shareOn.filePath))
            ? null
            : () {
                dismiss();
                openFileOutside(context, shareOn.filePath!, shareOn.fileName);
              },
      ),
      if (isOut) ...[
        MenuAction(
          icon: Icons.edit_outlined,
          label: l10n.commonEdit,
          tint: HaloColors.amber,
          // an album's caption stays as it went
          onTap: words && album == null
              ? () {
                  dismiss();
                  _editGroupMessage(target);
                }
              : null,
        ),
        MenuAction(
          icon: Icons.delete_outline,
          label: l10n.groupChatUnsend,
          danger: true,
          onTap: () {
            dismiss();
            if (album != null) {
              _unsendGroupAlbum(album);
            } else {
              _unsendGroupMessage(target);
            }
          },
        ),
      ],
    ];
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _dayLabel(DateTime when) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(when.year, when.month, when.day);
    final diff = today.difference(d).inDays;
    if (diff == 0) return l10n.groupChatToday;
    if (diff == 1) return l10n.groupChatYesterday;
    return dayMonthMaybeYear(when, now: now);
  }

  Widget _dateDivider(DateTime when, String anchor) {
    final dayMs = DateTime(
      when.year,
      when.month,
      when.day,
    ).millisecondsSinceEpoch;
    final key = _dayKeys.putIfAbsent(anchor, () => GlobalKey());
    _dayMsOf[anchor] = dayMs;
    return Padding(
      key: key,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(child: DayChip(_dayLabel(when))),
    );
  }

  void _updateSticky() {
    if (_suppressSticky || !_scrollReady) return;
    if (_maxScroll <= 0) return;
    // throttle, the raw scroll stream fires many times a frame.
    final now = DateTime.now();
    if (now.difference(_lastSticky).inMilliseconds < 100) return;
    _lastSticky = now;
    final listObj = _listKey.currentContext?.findRenderObject();
    if (listObj is! RenderBox) return;
    final top = listObj.localToGlobal(Offset.zero).dy;
    int? best;
    double bestDy = -1e9;
    _dayKeys.forEach((anchor, key) {
      final obj = key.currentContext?.findRenderObject();
      if (obj is! RenderBox) return;
      final dy = obj.localToGlobal(Offset.zero).dy;
      // the floating chip sits at the top of this list, so a divider only
      // counts as passed once it is off screen, or the day shows twice
      if (dy + obj.size.height <= top && dy > bestDy) {
        bestDy = dy;
        best = _dayMsOf[anchor];
      }
    });
    if (best != null) _stickyDayMs = best;
    if (_stickyDayMs != null) {
      _stickyLabel.value = _dayLabel(
        DateTime.fromMillisecondsSinceEpoch(_stickyDayMs!),
      );
    }
    _stickyShown.value = true;
    _stickyHideTimer?.cancel();
    _stickyHideTimer = Timer(
      const Duration(milliseconds: 900),
      () => _stickyShown.value = false,
    );
  }

  void _openSearch() => setState(() => _searching = true);

  void _closeSearch() {
    _queryWait?.cancel();
    setState(() {
      _searching = false;
      _searchCtrl.clear();
      _hits.clear();
      _query = '';
      _matchSet = {};
      _matchAt = -1;
    });
  }

  // the whole group is looked in through its index; the newest hit first
  // typing settles first: one question per pause, not per letter
  void _typedQuery(String q) {
    // the head shows its arrows row at once; the question waits
    setState(() {});
    _queryWait?.cancel();
    _queryWait = Timer(
      const Duration(milliseconds: 150),
      () => _onQueryChanged(q),
    );
  }

  Future<void> _onQueryChanged(String q, {bool land = true}) async {
    final fresh = await _hits.look(
      q,
      (match) => session.chatHits(match, groupId: widget.groupId),
      [
        // a sticker has no words; its emoji is not what was said
        for (final m in _messages)
          if (m.sticker == null)
            (id: m.rowid, at: m.when.millisecondsSinceEpoch, text: m.text),
      ],
      stay: !land,
    );
    if (!fresh || !mounted || !_searching) return;
    setState(() {
      _query = _hits.query;
      _relight();
    });
    if (land) unawaited(_toHit());
  }

  // the hits' row ids for the rows' test, after the hits changed
  void _relight() {
    _matchSet = _hits.ids;
    _matchAt = _hits.current ?? -1;
  }

  void _gotoMatch(int delta) {
    if (_hits.count == 0) return;
    HapticFeedback.selectionClick();
    _hits.step(delta);
    setState(_relight);
    unawaited(_toHit());
  }

  // to the hit in view: brought in first when it is above the rows held
  Future<void> _toHit() async {
    final id = _hits.current;
    if (id == null) return;
    final here = await _bringIn(id);
    if (here == null) return;
    if (!here) {
      if (!mounted) return;
      showHaloToast(context, l10n.chatMessageGone);
      setState(() {
        _hits.drop(id);
        _relight();
      });
      return;
    }
    if (!mounted || _hits.current != id) return;
    setState(_relight);
    final at = _messages.lastIndexWhere((m) => m.rowid == id);
    if (at >= 0) _scrollToIndex(at);
  }

  // row [id] among the rows held: the group's thread comes in whole once
  // it is not: from a little above it to a page below it, or to the newest
  // when that is nearer. false when it is gone, null when it could not be
  // brought in now
  Future<bool?> _bringIn(int id) async {
    if (_messages.any((m) => m.rowid == id)) return true;
    if (!_loaded) return null;
    return _slow.over(() async {
      ChatHit? there;
      try {
        there = await session.chatStartAbove(id, groupId: widget.groupId);
      } catch (e) {
        dlog('find: start not read (${e.runtimeType})');
        return null;
      }
      if (!mounted) return null;
      if (there == null) return false;
      ChatHit? end;
      try {
        end = await session.chatEndBelow(id, groupId: widget.groupId);
      } catch (e) {
        end = null;
      }
      if (!mounted) return null;
      _reachFrom = there;
      if (end != null) {
        if (_windowEnd == null) {
          _windowFloor = _messages.fold(0, (a, m) => m.rowid > a ? m.rowid : a);
          _windowNew.clear();
        }
        _windowEnd = end;
        _showScrollDown = true;
      }
      try {
        await _load();
      } finally {
        _reachFrom = null;
      }
      if (!mounted) return null;
      return _messages.any((m) => m.rowid == id) ? true : null;
    });
  }

  // the message the screen was opened on, once the load that found it
  // missing is done
  Future<void> _jumpFar(String uid) async {
    for (var i = 0; mounted && _loading && i < 200; i++) {
      await Future.delayed(const Duration(milliseconds: 20));
    }
    if (!mounted || _loading) return;
    if (!_messages.any((m) => m.msgUid == uid)) {
      Map<String, Object?>? r;
      try {
        r = await session.groupMessageIn(widget.groupId, uid);
      } catch (e) {
        dlog('jump: not read (${e.runtimeType})');
        return;
      }
      final id = (r?['rowid'] as num?)?.toInt();
      if (!mounted) return;
      final here = id == null ? false : await _bringIn(id);
      if (!mounted || here == null) return;
      if (!here) {
        // the newest page stays, and says why
        showHaloToast(context, l10n.chatMessageGone);
        return;
      }
    }
    if (!mounted) return;
    // the list may not be laid out yet on a screen just opened
    final at = _messages.indexWhere((m) => m.msgUid == uid);
    if (at >= 0) _jumpWhenReady(at, 0);
  }

  // a quote's message, wherever it is in the group
  Future<void> _toQuoted(String uid) async {
    var held = _messages.where((x) => x.msgUid == uid).firstOrNull;
    if (held == null) {
      Map<String, Object?>? r;
      try {
        r = await session.groupMessageIn(widget.groupId, uid);
      } catch (e) {
        dlog('quote: not read (${e.runtimeType})');
        return;
      }
      final id = (r?['rowid'] as num?)?.toInt();
      if (!mounted) return;
      final here = id == null ? false : await _bringIn(id);
      if (!mounted || here == null) return;
      if (!here) {
        showHaloToast(context, l10n.chatMessageGone);
        return;
      }
      held = _messages.where((x) => x.msgUid == uid).firstOrNull;
      if (held == null) return;
    }
    _scrollToGroupMessage(held);
  }

  // after the rough jump, rows above the target keep resizing as images and
  // previews build in, so one ensureVisible can land shy of or past the pin.
  // re-align over a few frames until the target stops moving.
  void _settleJump(int attempt) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!_scrollCtrl.hasClients) return;
      final ctx = _jumpKey.currentContext;
      final ro = ctx == null || !ctx.mounted ? null : ctx.findRenderObject();
      if (ro != null && ro.attached) {
        try {
          // ensureVisible asserts if the viewport is mid-update. computing
          // the reveal offset and jumping is the safe equivalent.
          final vp = RenderAbstractViewport.of(ro);
          final want = vp
              .getOffsetToReveal(ro, 0.3)
              .offset
              .clamp(0.0, _maxScroll)
              .toDouble();
          if (!_scrollReady) return;
          if ((want - _pixels).abs() > 4) {
            _scrollCtrl.jumpTo(want);
          }
        } catch (_) {
          // element swapped by a reload mid-settle, the next pass finds it again.
        }
        if (attempt < 4) _settleJump(attempt + 1);
      } else if (attempt < 10) {
        _settleJump(attempt + 1);
      }
    });
  }

  // ---- several messages picked at once (select_parts.dart) ----

  // the rows picked, by the key of the row that draws each
  final Set<String> _picked = {};
  bool get _selecting => _picked.isNotEmpty;

  // one unbuildable message must not cost the whole conversation: a stub,
  // and the rest carries on. a row drawn again alone lands here too
  Widget _groupRowSafe(int i) {
    try {
      return _buildGroupRow(i);
    } catch (e) {
      dlog('group bubble failed: \$e');
      return _brokenRow();
    }
  }

  Widget _brokenRow() => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Text(
      l10n.groupChatThisMessageCanT,
      style: HaloType.sans(size: 12, color: HaloColors.text),
    ),
  );

  static String _keyOf(_GMsg x) => x.msgUid ?? 'r${x.rowid}';

  String _leadKey(_GMsg x) => _keyOf(_albums.runOf(x)?.lead ?? x);

  // a row picked or let go: an album or a set of files goes whole
  void _pick(_GMsg m) {
    final k = _leadKey(m);
    setState(() => _picked.contains(k) ? _picked.remove(k) : _picked.add(k));
  }

  // the row as the list draws it, picked by a tap while picking
  Widget _pickable(_GMsg row, Widget child) => _selecting
      ? SelectRow(
          on: _picked.contains(_leadKey(row)),
          onTap: () => _pick(row),
          child: child,
        )
      : child;

  List<_GMsg> get _pickedRows => [
    for (final x in _messages)
      if (_picked.contains(_leadKey(x))) x,
  ];

  bool _leaves(_GMsg x) => mayLeave(
    blocking: _shots.blocking,
    room: _isRoom,
    timed: x.burnSecs != null,
    spoiler: x.spoiler,
    hidden: session.isHidden(widget.groupId),
  );

  Widget _selectBar() {
    final rows = _pickedRows;
    final all = rows.isNotEmpty && rows.every(_leaves);
    final words =
        all &&
        rows.every(
          (x) =>
              x.sticker == null &&
              x.poll == null &&
              x.mediaPath == null &&
              x.filePath == null &&
              x.text.trim().isNotEmpty,
        );
    final files =
        all &&
        rows.every(
          (x) =>
              (x.mediaPath != null ||
                  canForwardFile(x.filePath, x.fileName, kept: false)) &&
              fileWaitOf(x.msgUid) == null,
        );
    return SelectBar(
      key: const ValueKey('select'),
      count: _picked.length,
      onClose: () => setState(_picked.clear),
      onCopy: words ? () => _copyPicked(rows) : null,
      onForward: words || files ? () => _forwardPicked(rows, words) : null,
    );
  }

  void _copyPicked(List<_GMsg> rows) {
    copySensitive(rows.map((x) => x.text.trim()).join('\n\n'), kept: true);
    showHaloToast(context, l10n.commonCopied);
    setState(_picked.clear);
  }

  Future<void> _forwardPicked(List<_GMsg> rows, bool words) async {
    final id = await pickWordsChat(
      context,
      title: l10n.chatForwardTo,
      empty: l10n.chatNoContactsToForward,
      dev: devForwardTarget,
    );
    if (id == null || !mounted) return;
    setState(_picked.clear);
    if (words) {
      final text = [
        for (final x in rows) (await _forwardWords(x)).trim(),
      ].join('\n\n');
      if (!mounted) return;
      final route = await wordsRoute(id, text);
      if (route == null || !mounted) return;
      await Navigator.of(context).push(route);
      return;
    }
    await landFiles(context, id, session.container.id, [
      for (final x in rows)
        SharedCopy(
          x.mediaPath ?? x.filePath!,
          name: x.fileName ?? savedPhotoName(x.mediaPath!, x.when),
        ),
    ]);
  }

  // a photo or video of the group is one item, the oldest first: those the
  // viewer can swipe through. a timed one, a spoiler and one still to come
  // stay out and open on their own
  bool _swipes(_GMsg m) =>
      !m.preparing &&
      !m.spoiler &&
      m.burnSecs == null &&
      m.sticker == null &&
      m.poll == null &&
      fileWaitOf(m.msgUid) == null &&
      (m.mediaPath != null ||
          (m.filePath != null &&
              !isVoiceName(m.fileName) &&
              fileShapeNow(m.filePath, m.fileName) == FileShape.video));

  // a photo or video of the group as itself, not a voice note, a sticker
  // or a poll: what the viewer shows once it is here
  bool _isMedia(_GMsg m) =>
      m.sticker == null &&
      m.poll == null &&
      (m.mediaPath != null ||
          (m.filePath != null &&
              !isVoiceName(m.fileName) &&
              fileShapeNow(m.filePath, m.fileName) == FileShape.video));

  // a photo or video saved to the device, from the viewer or a long press:
  // only one the viewer shows, under its rules (viewer_rules.dart)
  MediaOut? _mediaOut(_GMsg x) {
    if (!_swipes(x) || _blocked.contains(x.sender)) return null;
    return mediaSaveOf(
      mediaPath: x.mediaPath,
      filePath: x.filePath,
      fileName: x.fileName,
      when: x.when,
      blocking: _shots.blocking,
      room: _isRoom,
      timed: x.burnSecs != null,
      spoiler: x.spoiler,
      hidden: session.isHidden(widget.groupId),
    );
  }

  // an album saves every photo and video in it that may leave
  VoidCallback? _albumSave(AlbumRun<_GMsg> album) {
    final outs = [
      for (final x in album.present)
        if (_isMedia(x)) ?_mediaOut(x),
    ];
    if (outs.length < 2) return null;
    return () => saveMediaSet(context, outs);
  }

  VoidCallback? _mediaSave(_GMsg x) {
    final out = _mediaOut(x);
    if (out == null) return null;
    return () => saveReceivedFile(context, out.path, out.name);
  }

  // every photo and video of the group in the viewer, from [m], with save,
  // forward and unsend where the group lets them leave (viewer_rules.dart)
  bool _openGroupMedia(BuildContext c, _GMsg m, Object? tag) {
    if (!_swipes(m)) return false;
    final rows = [
      for (final x in _messages)
        if (_swipes(x) && !_blocked.contains(x.sender)) x,
    ];
    final at = rows.indexOf(m);
    if (at < 0) return false;
    final hidden = session.isHidden(widget.groupId);
    bool leaves(_GMsg x) => mayLeave(
      blocking: _shots.blocking,
      room: _isRoom,
      timed: x.burnSecs != null,
      spoiler: x.spoiler,
      hidden: hidden,
    );
    openAlbum(
      c,
      [
        for (final x in rows)
          AlbumItem(
            x.mediaPath ?? x.filePath!,
            video: x.mediaPath == null,
            fileName: x.fileName,
            heroTag: identical(x, m) ? tag : null,
          ),
      ],
      start: at,
      secure: _isRoom || _shots.blocking,
      actions: ViewerActions(
        save: (i) => _mediaSave(rows[i]),
        forward: (i) {
          final x = rows[i];
          if (!leaves(x)) return null;
          // a photo or video goes on as itself, read and never moved
          final path = x.mediaPath ?? x.filePath!;
          return () => forwardFile(
            context,
            path,
            x.fileName ?? savedPhotoName(path, x.when),
          );
        },
        unsend: (i) {
          final x = rows[i];
          if (x.direction != 'out' || x.sending || x.msgUid == null) {
            return null;
          }
          return () {
            Navigator.of(c).maybePop();
            final run = _albums.runOf(x);
            run != null ? _unsendGroupAlbum(run) : _unsendGroupMessage(x);
          };
        },
      ),
    );
    return true;
  }

  // the shared page asked for a message of this group: what is above the
  // chat goes, and the chat goes to it. an album's row stands for its own
  void _showAsked() {
    final v = showInChat.value;
    if (v == null || v.chat != widget.groupId || !mounted) return;
    showInChat.value = null;
    final me = ModalRoute.of(context);
    Navigator.of(context).popUntil((r) => r == me || r.isFirst);
    final row = _messages.where((m) => m.msgUid == v.uid).firstOrNull;
    if (row == null) return;
    final lead = _albums.runOf(row)?.lead ?? row;
    _scrollToIndex(_messages.indexOf(lead));
  }

  // rough-jump so the target gets built, then ensureVisible lands it. this
  // list is not reversed, unlike 1:1: older sits near offset 0.
  void _scrollToIndex(int idx) {
    if (idx < 0 || idx >= _messages.length || !_scrollReady) return;
    final m = _messages[idx];
    setState(() => _jumpUid = m.msgUid);
    // the key has just been asked for and lands with the next frame. if
    // the row is already built then, go straight to it: the rough jump is
    // a guess from whatever rows happen to be laid out, and guessing away
    // from a row that is on screen makes a second tap on a pin wander.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollReady) return;
      if (_jumpKey.currentContext == null) {
        final max = _maxScroll;
        final frac = idx / _messages.length;
        final vpDim = _scrollCtrl.positions.first.viewportDimension;
        final approx = (frac * max - vpDim * 0.3).clamp(0.0, max);
        _scrollCtrl.jumpTo(approx.clamp(0.0, max));
      }
      _settleJump(0);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (m.msgUid != null) {
        setState(() => _rippleUid = m.msgUid);
        Future.delayed(const Duration(milliseconds: 1300), () {
          if (mounted && _rippleUid == m.msgUid) {
            setState(() => _rippleUid = null);
          }
        });
      }
      // clear the jump target once the ripple settles so the key frees up.
      Future.delayed(const Duration(milliseconds: 1300), () {
        if (mounted && _jumpUid == m.msgUid) {
          setState(() => _jumpUid = null);
        }
      });
    });
  }

  bool _didJump = false;

  // the list has to be laid out before a jump can land: wait a few frames
  void _jumpWhenReady(int idx, int tries) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_scrollReady) {
        _scrollToIndex(idx);
      } else if (tries < 20) {
        _jumpWhenReady(idx, tries + 1);
      }
    });
  }

  void _scrollToGroupMessage(_GMsg m) {
    var idx = _messages.indexOf(m);
    if (idx < 0 && m.msgUid != null) {
      // a reload swapped the list objects since this reference was taken,
      // so the identity lookup fails: find it by uid
      idx = _messages.indexWhere((x) => x.msgUid == m.msgUid);
    }
    _scrollToIndex(idx);
  }

  // read from the database: a pin far up the thread is still a pin when
  // only the last page is loaded
  Future<List<PinEntry>> _loadPins() async {
    final rows = await _shownPins();
    final nickById = <String, String>{};
    final faceById = <String, int?>{};
    for (final c in appState.contacts) {
      final n = c.nickname;
      if (n != null && n.isNotEmpty) nickById[c.haloId] = n;
      faceById[c.haloId] = c.avatar;
    }
    return [
      for (final r in rows)
        () {
          final out = r['direction'] == 'out';
          final peer = r['peer_id'] as String;
          return PinEntry(
            uid: r['msg_uid'] as String,
            author: out
                ? l10n.groupChatYou2
                : (_senderLabel(nickById, peer) ?? peer),
            authorSeed: out ? appState.sessionId : peer,
            face: out ? appState.myAvatar : faceById[peer],
            when: DateTime.fromMillisecondsSinceEpoch(rowWrittenAt(r)),
            text: (r['plaintext'] as String?) ?? '',
            imagePath: r['media_path'] as String?,
            fileName: r['file_name'] as String?,
            sticker: StickerWire.parse(r['sticker']),
          );
        }(),
    ];
  }

  // a timed message not read yet stays out of the pins, as it does out of
  // the photos: it shows in the thread, where reading it starts its clock
  Future<List<Map<String, Object?>>> _shownPins() async => [
    for (final r in await session.pinnedIn(groupId: widget.groupId))
      if (!burnWaitsRow(r)) r,
  ];

  int _pinCount = 0;
  Future<void> _refreshPinCount() async {
    final n = (await _shownPins()).length;
    if (mounted && n != _pinCount) setState(() => _pinCount = n);
  }

  Future<void> _showGroupPinnedSheet() async {
    // the composer regains focus when a sheet closes, and the keyboard
    // coming up under a jump throws the landing off
    FocusManager.instance.primaryFocus?.unfocus();
    await showPinsSheet(
      context,
      load: _loadPins,
      // one far up the thread is brought in first
      onJump: (e) => _toQuoted(e.uid),
      onUnpin: (e) => _setPinnedGroup(e.uid, false),
    );
  }

  Future<void> _setPinnedGroup(String uid, bool on) async {
    if (mounted) {
      setState(() {
        for (final m in _messages) {
          if (m.msgUid == uid) m.pinned = on;
        }
      });
    }
    // ours first, so the list and the count are right at once; telling the
    // members is a send to each over tor and is not waited for
    await session.setPinned(uid, on);
    unawaited(appState.pinInGroup(widget.groupId, uid, on));
    await _refreshPinCount();
  }

  Future<void> _togglePinGroup(_GMsg m) async {
    if (m.msgUid == null) return;
    if (!m.pinned) {
      final count = (await session.pinnedIn(groupId: widget.groupId)).length;
      if (count >= kMaxPins) {
        if (mounted) {
          showHaloToast(context, l10n.groupChatThisChatHasPins(kMaxPins));
        }
        return;
      }
    }
    if (!mounted) return;
    final ok = await showConfirmSheet(
      context,
      title: m.pinned
          ? l10n.groupChatUnpinThisMessage
          : l10n.groupChatPinThisMessage,
      line: m.pinned
          ? l10n.groupChatItLeavesThePinned
          : l10n.groupChatItGoesUnderThe,
      yes: m.pinned ? l10n.groupChatUnpin : l10n.groupChatPinIt,
      keep: l10n.groupChatNotNow,
      rose: false,
    );
    if (!ok) return;
    await _setPinnedGroup(m.msgUid!, !m.pinned);
  }

  Future<void> _toggleSavedGroup(_GMsg m) async {
    if (m.msgUid == null) return;
    final next = !m.saved;
    setState(() => m.saved = next);
    await session.setSaved(m.msgUid!, next);
    if (mounted) {
      showHaloToast(
        context,
        next ? l10n.groupChatSaved : l10n.groupChatRemovedFromSaved,
      );
    }
  }

  Future<void> _forwardGroupMessage(_GMsg m) async {
    final id = await pickWordsChat(
      context,
      title: l10n.groupChatForwardTo,
      empty: l10n.groupChatNoContactsToForward,
      // the developer chat, once it has started
      dev: devForwardTarget,
    );
    if (id == null || !mounted) return;
    // its words go on plain: a spoiler's stay hidden
    final words = await _forwardWords(m);
    if (!mounted) return;
    final route = await wordsRoute(id, words);
    if (route == null || !mounted) return;
    Navigator.of(context).push(route);
  }

  // [m]'s words as they go on to another chat: no spoiler's
  Future<String> _forwardWords(_GMsg m) => formatCache.maskedNow(
    bubbleFormatKey(
      m.msgUid,
      widget.groupId,
      out: m.direction == 'out',
      from: m.sender,
      group: true,
    ),
    m.text,
  );

  // a page title only while the words still lead with its link: an edit
  // to another link leaves it behind
  static Map<String, String>? _linkPreview(_GMsg m) {
    final pv = m.preview;
    return pv != null && pv['url'] == m.url ? pv : null;
  }

  Future<void> _editGroupMessage(_GMsg m) async {
    if (m.msgUid == null) return;
    final result = await showGroupEditSheet(context, m.text);
    if (result == null) return;
    final newText = result.trim();
    if (newText.isEmpty || newText == m.text) return;
    setState(() {
      m.text = newText;
      m.edited = true;
    });
    await appState.editInGroup(widget.groupId, m.msgUid!, newText);
  }

  // an album taken back whole, ours only: each item's row and file go
  // here and each is unsent there, so a phone without albums drops them all.
  // one still going stops where it is
  Future<void> _unsendGroupAlbum(AlbumRun<_GMsg> run) async {
    final ms = [
      for (final x in run.present)
        if (x.direction == 'out' && x.msgUid != null) x,
    ];
    if (ms.isEmpty || !await _confirmUnsend(album: true)) return;
    for (final x in ms) {
      mediaProgressEnd(x.msgUid!);
    }
    if (mounted) {
      setState(() {
        for (final x in ms) {
          x.removing = true;
        }
      });
    }
    await Future.delayed(kLeaveGone);
    if (mounted) setState(() => _messages.removeWhere(ms.contains));
    // each stops a send still going, and goes from here and from them
    for (final x in ms) {
      await appState.unsendInGroup(widget.groupId, x.msgUid!);
    }
  }

  Future<void> _unsendGroupMessage(_GMsg m) async {
    if (m.msgUid == null) return;
    if (!await _confirmUnsend()) return;
    if (mounted) setState(() => m.removing = true);
    await Future.delayed(kLeaveGone);
    if (mounted) setState(() => _messages.remove(m));
    await appState.unsendInGroup(widget.groupId, m.msgUid!);
  }

  Future<bool> _confirmUnsend({bool album = false}) async {
    // the confirm sheet hands focus back to the composer, popping the
    // keyboard for no reason. drop it.
    FocusManager.instance.primaryFocus?.unfocus();
    final confirm = await showHaloSheet<bool>(
      context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SheetHandle(),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
              child: Text(
                album ? l10n.albumUnsendTitle : l10n.groupChatUnsendMessage,
                style: HaloType.serif(size: 18, color: HaloColors.text),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
              child: Text(
                album
                    ? l10n.groupChatAlbumItDisappearsWithNo
                    : l10n.groupChatItDisappearsWithNo,
                style: HaloType.sans(size: 13, color: HaloColors.text),
              ),
            ),
            InkWell(
              onTap: () => Navigator.pop(ctx, true),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.delete_outline,
                      size: 18,
                      color: HaloColors.rose,
                    ),
                    const SizedBox(width: 14),
                    Text(
                      l10n.groupChatUnsend,
                      style: HaloType.sans(
                        size: 14,
                        color: HaloColors.roseText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    return confirm == true;
  }

  // the lock lifted with this group on top: it is the one being read again
  // set while the lock is up, so its lifting is acted on once
  bool _underLock = false;

  void _lockLifted() {
    if (!mounted) return;
    if (lockGuard.isLocked()) {
      _underLock = true;
      return;
    }
    if (!_underLock) return;
    _underLock = false;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    claimChat('group:${widget.groupId}');
    _markRead();
    _catchUp();
  }

  // where this group's draft is kept, while the session still holds the
  // group where it did when it opened: one left behind by a lock or a hide
  // writes nothing
  DraftRows? get _draftRows {
    final rows = session.draftsOf(widget.groupId);
    return rows.container.chatKey(widget.groupId) == _memo ? rows : null;
  }

  // [clock]: the person changed the timer, the draft takes it
  void _keepDraft({bool clock = false}) {
    final rows = _draftRows;
    if (rows == null) return;
    typedDraft(
      rows,
      widget.groupId,
      Draft(
        _msgCtrl.text,
        replyTo: _replyTo?.msgUid ?? _draftReply ?? _hiddenQuote,
        at: DateTime.now().millisecondsSinceEpoch,
        // a timed group's draft goes as its messages would
        burnSecs: _ghost ? _burnSeconds : null,
      ),
      group: true,
      clock: clock,
      timedKnown: _ghostKnown,
    );
  }

  // the kept draft read back, unless something was typed meanwhile
  Future<void> _readDraft(DraftRows rows) async {
    final before = _msgCtrl.text;
    final d = await readDraft(rows, widget.groupId, group: true);
    if (!mounted || d == null || _msgCtrl.text != before) return;
    _draftReply = d.replyTo;
    _msgCtrl.value = TextEditingValue(
      text: d.text,
      selection: TextSelection.collapsed(offset: d.text.length),
    );
    unawaited(_restoreReply());
  }

  // the quote a kept draft had, once the messages are here: from the pages
  // held, else from its own row, as it may be older than them. only one
  // gone from the group, or from someone blocked, is let go; until then
  // the draft keeps its uid
  Future<void> _restoreReply() async {
    final uid = _draftReply ?? _hiddenQuote;
    if (uid == null || !_loaded || !mounted || _quoteLookup) return;
    if (_replyTo != null) {
      _draftReply = null;
      _hiddenQuote = null;
      return;
    }
    for (final m in _messages) {
      if (m.msgUid == uid) {
        _draftReply = null;
        _hiddenQuote = null;
        setState(() => _replyTo = m);
        return;
      }
    }
    Map<String, Object?>? row;
    _quoteLookup = true;
    try {
      row = await session.groupMessageIn(widget.groupId, uid);
    } catch (e) {
      // not read: the uid stays, and the next load tries again
      dlog('draft quote: not read (${e.runtimeType})');
      return;
    } finally {
      _quoteLookup = false;
    }
    if (!mounted || (_draftReply ?? _hiddenQuote) != uid) return;
    _draftReply = null;
    final from = row?['peer_id'] as String?;
    // a reply picked meanwhile wins over the kept one
    if (row == null || from == null || _replyTo != null) {
      _hiddenQuote = null;
      return;
    }
    // someone blocked: kept, out of sight, tried again on every load
    if (_blocked.contains(from)) {
      _hiddenQuote = uid;
      return;
    }
    _hiddenQuote = null;
    final m = _GMsg(
      sender: from,
      senderName: _nameOf(from),
      direction: row['direction'] as String,
      text: row['plaintext'] as String? ?? '',
      when: DateTime.fromMillisecondsSinceEpoch(rowWrittenAt(row)),
      sticker: StickerWire.parse(row['sticker']),
      msgUid: uid,
      mediaPath: row['media_path'] as String?,
      fileName: row['file_name'] as String?,
    );
    setState(() => _replyTo = m);
  }

  bool _quoteLookup = false;

  // what a send answers: only the quote bar that shows. [words]: the send
  // takes the composer's words, and a kept quote goes with them
  String? _takeQuote({bool words = false}) {
    final q = quoteOnSend(
      shown: _replyTo?.msgUid,
      pending: _draftReply,
      hidden: _hiddenQuote,
      words: words,
    );
    _draftReply = q.pending;
    _hiddenQuote = q.hidden;
    return q.answers;
  }

  // its timed draft went with the chat's timer: words and quote both
  void _timedDraftGone() {
    _draftReply = null;
    _hiddenQuote = null;
    if (_replyTo != null) setState(() => _replyTo = null);
    _msgCtrl.clear();
  }

  // a screen pushed over this one closed: this is the one being read again
  @override
  void backOnTop() {
    if (lockGuard.isLocked()) {
      _underLock = true;
      return;
    }
    claimChat('group:${widget.groupId}');
    _markRead();
    _catchUp();
  }

  void _markRead() {
    _reads.look();
    session
        .clearGroupUnread(widget.groupId)
        .then((_) => appState.refreshGroups());
    unawaited(clearNotificationsFor('group:${widget.groupId}'));
  }

  // back in front: what changed while it was away is read from the
  // database, whatever the notes on the way said
  void _catchUp() {
    _seenRev = appState.chatRevOf('group:${widget.groupId}');
    if (_loading) {
      _reloadQueued = true;
    } else {
      _load();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // backgrounded with the group open: drop the "open" marker so incoming
    // messages bump the unread badge instead of being treated as read.
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.inactive) {
      releaseChat('group:${widget.groupId}');
    } else if (state == AppLifecycleState.resumed) {
      // only re-claim the marker as the visible route with no lock over it,
      // else backing out and resuming later leaves the group marked open and
      // its badge dead. under the lock the claim waits for _lockLifted.
      if (!onScreen(context)) {
        releaseChat('group:${widget.groupId}');
        return;
      }
      claimChat('group:${widget.groupId}');
      // what rang while it was away has been seen now
      _markRead();
      _catchUp();
    }
  }

  @override
  void deactivate() {
    // popped or covered: stop claiming this group is being read.
    releaseChat('group:${widget.groupId}');
    _leaveRoomScreen();
    super.deactivate();
  }

  // the shield comes off here and not only in dispose: on some phones the
  // popped screen is deactivated but never disposed, and a shield nobody
  // lifts makes the whole app unscreenshottable until a restart.
  bool _left = false;
  void _leaveRoomScreen() {
    if (_left) return;
    _left = true;
    _shotsHold.release();
    // a room still waiting never showed its line
    if (_isRoom && _roomBanner && !_waiting) {
      session.markRoomSeen(widget.groupId);
    }
  }

  @override
  void activate() {
    super.activate();
    // came back after a deactivate that was only a reparent
    _left = false;
    _shotsHold.want(_isRoom || _shots.blocking, now: true);
  }

  @override
  void dispose() {
    _rowTicks.dispose();
    _phoneLateTimer?.cancel();
    formatCache.removeListener(_formatsIn);
    lockState.removeListener(_formatsAgain);
    chatGone(widget.groupId);
    showInChat.removeListener(_showAsked);
    _slow.dispose();
    _queryWait?.cancel();
    // a sound of this group stops with it
    final playing = SoundPlayer.instance.item?.path;
    if (playing != null && _messages.any((m) => m.filePath == playing)) {
      SoundPlayer.instance.stop();
    }
    // the row stays with the group for its next opening
    _tray.removeListener(_trayMoved);
    _composerFocus.dispose();
    _transcripts?.dispose();
    _translation?.dispose();
    _find.detach();
    _unwatchCaptures?.call();
    wallpaperRevision.removeListener(_loadWall);
    final open = _openGroups[widget.groupId]?..remove(this);
    if (open != null && open.isEmpty) _openGroups.remove(widget.groupId);
    for (final land in List.of(_flights)) {
      land();
    }
    _leaveRoomScreen();
    // left: what the composer holds is written now, not after the wait
    _msgCtrl.removeListener(_keepDraft);
    _keepDraft();
    final rows = _draftRows;
    if (rows != null) {
      unawaited(writeDraftNow(rows, widget.groupId, group: true));
    }
    _lastRowPerGroup[_memo] = _messages.fold(
      0,
      (a, m) => m.rowid > a ? m.rowid : a,
    );
    _searchCtrl.dispose();
    _scrollCtrl.removeListener(_onGroupScroll);
    _scrollCtrl.removeListener(_updateSticky);
    _stickyHideTimer?.cancel();
    _stickyLabel.dispose();
    _stickyShown.dispose();
    WidgetsBinding.instance.removeObserver(this);
    lockState.removeListener(_lockLifted);
    releaseChat('group:${widget.groupId}');
    appState.removeListener(_onAppStateChanged);
    groupOwedTick.removeListener(_reachMoved);
    fileWaits.removeListener(_waitsMoved);
    _timers.dispose();
    _reads.dispose();
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => menuBack(
    child: PopScope(
      canPop: !_escHolds && !_selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        // back first lets go of what is picked
        if (_selecting) {
          setState(_picked.clear);
          return;
        }
        _escOne();
      },
      child: DragInZone(
        enabled: _end == null && !_waiting,
        stage: _stage,
        couldNotRead: () => l10n.groupChatCouldNotReadThat,
        child: _page(context),
      ),
    ),
  );

  // this group's row of staged files on a computer, kept by group and
  // container so it can never go anywhere else
  late final AttachTray _tray = DeskTrays.of(
    '${session.container.id}|group:${widget.groupId}',
  );

  void _trayMoved() {
    if (mounted) setState(() {});
  }

  void _stage(List<String> files) {
    if (_end != null || _waiting) return;
    unawaited(
      _tray.add(files, most: () => appState.fileLimitForGroup(widget.groupId)),
    );
  }

  // a picture pasted from the clipboard waits there too, in memory only
  void _stagePicture(Uint8List png) {
    if (_end != null || _waiting) return;
    unawaited(
      _tray.addPicture(
        png,
        most: () => appState.fileLimitForGroup(widget.groupId),
      ),
    );
  }

  // enter with files staged: photos and videos as albums with the caption
  // on the first, as a pick goes, then each file. a file alone takes it
  Future<void> _sendTray() async {
    if (_sending || _nobodyToRead()) return;
    // a second enter while the first reads finds the row taken
    if (_trayBusy) return;
    _trayBusy = true;
    try {
      await _sendTrayNow();
    } finally {
      _trayBusy = false;
    }
  }

  bool _trayBusy = false;

  Future<void> _sendTrayNow() async {
    final caption = _msgCtrl.text.trim();
    final plan = trayPlan(_tray.items, caption);
    final picks = <PickedMedia>[];
    for (final x in plan.media) {
      if (x.kind == TrayKind.video) {
        picks.add(PickedMedia.video(XFile(x.path, name: x.name)));
        continue;
      }
      try {
        picks.add(PickedMedia.photo(await trayBytes(x)));
      } catch (_) {
        if (mounted) showHaloToast(context, l10n.groupChatCouldNotReadThat);
      }
    }
    // a lock while it read took the row: nothing goes
    if (!mounted || lockState.locked) return;
    _tray.clear();
    _msgCtrl.clear();
    _keepDraft();
    if (picks.isNotEmpty) {
      await _sendPicked(MediaSendResult(items: picks, caption: caption));
    }
    await _sendGroupFileSet([
      for (final (f, _) in plan.files) (f.path, f.name),
    ], plan.files.isEmpty ? '' : plan.files.first.$2);
  }

  // esc on a computer lets go of the staged files, then the quote, then
  // the search, and only then closes the chat
  bool get _escHolds =>
      onDesktop && (_tray.shown || _replyTo != null || _searching);

  void _escOne() {
    if (_tray.shown) {
      _tray.clear();
    } else if (_replyTo != null) {
      setState(() => _replyTo = null);
      _keepDraft();
    } else if (_searching) {
      _closeSearch();
    }
    if (onDesktop) _composerFocus.requestFocus();
  }

  Widget _page(BuildContext context) {
    // the albums as the thread stands now: a row of one is drawn by its lead
    _albums = _indexAlbums(_messages);
    // a message that just started counting down gets its burn on time
    _burn.poke();
    // and one that waits is read once this frame shows it
    _reads.look();
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // search and the head cross over both ways, as in a 1:1 chat
            FadeSwap(
              child: _selecting
                  ? _selectBar()
                  : _searching
                  ? SearchHead(
                      key: const ValueKey('search'),
                      controller: _searchCtrl,
                      matchCount: _hits.count,
                      matchPos: _hits.shown,
                      finding: _finding,
                      onChanged: _typedQuery,
                      onPrev: () => _gotoMatch(-1),
                      onNext: () => _gotoMatch(1),
                      onClose: _closeSearch,
                    )
                  : _Header(
                      key: const ValueKey('head'),
                      name: _groupName,
                      groupId: widget.groupId,
                      memberCount: _memberCount,
                      expiresAt: _roomExpiresAt,
                      joiningAt: _waiting ? _joiningAt : null,
                      ended: _end != null,
                      shotsForAll: !_isRoom && _end == null && _shots.forAll,
                      onBack: () => Navigator.of(context).pop(),
                      onSearch: _waiting || _end != null ? null : _openSearch,
                      pinnedCount: _end != null ? 0 : _pinCount,
                      onPinned: _waiting || _end != null
                          ? null
                          : _showGroupPinnedSheet,
                      onTapInfo: () async {
                        await Navigator.of(context).push(
                          haloRoute(GroupInfoScreen(groupId: widget.groupId)),
                        );
                        _load();
                        _loadDisguise();
                      },
                    ),
            ),
            ...readLines([
              // the room's first open: its line eases the thread down
              // instead of shoving it when the room is known
              EaseSize(
                child: _isRoom && _roomBanner && !_waiting
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          NoticeBanner(
                            glyph: NoticeGlyph.clock,
                            text: l10n.groupChatThisRoomAndEverything(
                              expiryWords(
                                DateTime.fromMillisecondsSinceEpoch(
                                  _roomExpiresAt!,
                                ).difference(DateTime.now()),
                              ),
                            ),
                            color: HaloColors.violet,
                            margin: const EdgeInsets.fromLTRB(12, 6, 12, 2),
                            delay: const Duration(milliseconds: 160),
                          ),
                          // every phone that opens a room holds the flag on
                          // it, since the first version with rooms
                          NoticeBanner(
                            glyph: NoticeGlyph.shield,
                            text: l10n.roomShotsBlockedShown,
                            color: HaloColors.violet,
                            margin: const EdgeInsets.fromLTRB(12, 4, 12, 2),
                            delay: const Duration(milliseconds: 220),
                          ),
                        ],
                      )
                    : const SizedBox(width: double.infinity, height: 0),
              ),
              // a member on an older Kryfo: no session here reaches them yet
              EaseSize(
                child: _needUpdate.isNotEmpty && _end == null && !_isRoom
                    ? NoticeBanner(
                        key: const ValueKey('group-old'),
                        glyph: NoticeGlyph.clock,
                        text: _needUpdate.length == 1
                            ? l10n.groupMemberNeedsUpdate(
                                _nameOf(_needUpdate.first),
                              )
                            : l10n.groupMembersNeedUpdate,
                        color: HaloColors.warn,
                        textColor: HaloColors.warnText,
                        margin: const EdgeInsets.fromLTRB(12, 6, 12, 2),
                      )
                    : const SizedBox(width: double.infinity, height: 0),
              ),
              // its admin went with "this isn't them": the group is frozen here
              EaseSize(
                child: _adminGone && _end == null
                    ? _AdminGoneLine(
                        // a linked device leaves on its phone (GroupOnPhone)
                        onLeave: linkedRole ? null : _leaveAdminGone,
                      )
                    : const SizedBox(width: double.infinity, height: 0),
              ),
              // a linked computer had this phone make it
              EaseSize(
                child: _madeFrom != null && _end == null
                    ? _MadeFromLine(
                        key: const ValueKey('made-from'),
                        line: _madeFrom!,
                        onClose: () {
                          setState(() => _madeFrom = null);
                          unawaited(appState.dropGroupMadeFrom(widget.groupId));
                        },
                      )
                    : const SizedBox(width: double.infinity, height: 0),
              ),
              // a send that has waited on tor a minute gets a way out
              ReconnectValve(
                valve: torValve,
                waitingSince: _waitingSince(),
                private: appState.sendMode == 'private',
                quiet: sessionQuiet,
                online: appState.online,
                linkUp: appState.linkUp,
                margin: const EdgeInsets.fromLTRB(12, 6, 12, 4),
              ),
              Divider(height: 0.5, color: HaloColors.line, thickness: 0.5),
              Expanded(
                // nothing until the first load lands, so an empty state
                // never flashes over a group that has messages. the words
                // cross over when the first person joins, when the room lets
                // this phone in, and into the first message
                child: FadeSwap(
                  child: !_loaded
                      ? const SizedBox.shrink(key: ValueKey('wait'))
                      : _waiting || _messages.isEmpty || _end != null
                      ? _end != null
                            // its admin ended it: the line alone
                            ? EmptyChat(
                                key: const ValueKey('ended'),
                                icon: Icons.stop_circle_outlined,
                                tint: HaloColors.text2,
                                title: endedLine(_end!),
                              )
                            : _waiting
                            ? RoomJoinPanel(
                                key: const ValueKey('joining'),
                                name: _groupName,
                                joiningAt: _joiningAt!,
                                full: _full,
                                onTryAgain: _knockAgain,
                                onLeave: _leaveWaiting,
                              )
                            : EmptyChat(
                                key: ValueKey(_alone),
                                icon: Icons.groups_outlined,
                                tint: _isRoom ? HaloColors.violet : null,
                                // a group everyone else left is no new group
                                title: _alone
                                    ? _isRoom
                                          ? l10n.groupChatNobodyHereYet
                                          : l10n.groupChatNoMessagesYet
                                    : _isRoom
                                    ? l10n.chatSayHi
                                    : _isAdmin
                                    ? l10n.groupChatGroupCreatedSayHi
                                    : l10n.groupChatNoMessagesYet,
                                line: !_alone
                                    ? l10n.groupChatEveryoneHereReads
                                    : _isRoom
                                    ? l10n.groupChatShareTheRoomLink
                                    : l10n.groupChatNobodyToReadIt,
                              )
                      : AtmoScope(
                          key: const ValueKey('list'),
                          atmo: _wall.atmo,
                          photo: _wall.photo != null,
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: ChatBackdrop(_wall, chat: _memo),
                              ),
                              NotificationListener<ScrollMetricsNotification>(
                                onNotification: _threadResized,
                                // the newest bubble's time rests above the line
                                child: EarlierRoom(
                                  shown: _earlier.count > 0,
                                  controller: _scrollCtrl,
                                  reversed: false,
                                  builder: (_, room) => ReadWidth(
                                    builder: (_, side) => ListView.builder(
                                      key: _listKey,
                                      controller: _scrollCtrl,
                                      padding: EdgeInsets.fromLTRB(
                                        14 + side,
                                        12,
                                        14 + side,
                                        12 + room,
                                      ),
                                      itemCount: _messages.length,
                                      itemBuilder: (_, i) {
                                        // one unbuildable message must not cost the
                                        // whole conversation.
                                        try {
                                          final row = _messages[i];
                                          final id = _keyOf(row);
                                          return KeyedSubtree(
                                            key: ValueKey(id),
                                            child: ListenableBuilder(
                                              listenable: _rowTicks.of(id),
                                              builder: (_, _) =>
                                                  _groupRowSafe(i),
                                            ),
                                          );
                                        } catch (e) {
                                          dlog('group bubble failed: \$e');
                                          return _brokenRow();
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 8,
                                left: 0,
                                right: 0,
                                child: IgnorePointer(
                                  child: Center(
                                    child: ValueListenableBuilder<bool>(
                                      valueListenable: _stickyShown,
                                      builder: (_, shown, _) => AnimatedOpacity(
                                        duration: const Duration(
                                          milliseconds: 220,
                                        ),
                                        opacity: shown ? 1.0 : 0.0,
                                        child: ValueListenableBuilder<String?>(
                                          valueListenable: _stickyLabel,
                                          builder: (_, label, _) =>
                                              label == null
                                              ? const SizedBox.shrink()
                                              : DayChip(label),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // over the list, or the list takes its taps
                              _scrollDownButton(),
                              _earlierLine(),
                            ],
                          ),
                        ),
                ),
              ),
              // on a computer: words handed to the phone, not sent by it yet
              GrowSwap(
                alignment: Alignment.topCenter,
                child: _phoneWait()
                    ? Padding(
                        key: const ValueKey('answers-wait'),
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                        child: Text(
                          l10n.chatInboxSendsWhenPhoneOnline,
                          textAlign: TextAlign.center,
                          style: HaloType.mono(
                            size: 10,
                            color: HaloColors.amberText,
                          ),
                        ),
                      )
                    : const SizedBox(
                        key: ValueKey('answers-wait-none'),
                        width: 0,
                      ),
              ),
              // grows in over the composer and folds away, as in the 1:1 chat
              GrowSwap(
                alignment: Alignment.topCenter,
                child: _replyTo != null
                    ? _ReplyQuoteBar(
                        target: _replyTo!,
                        shown: _spoilerSafe(
                          bubbleFormatKey(
                            _replyTo!.msgUid,
                            widget.groupId,
                            out: _replyTo!.direction == 'out',
                            from: _replyTo!.sender,
                            group: true,
                          ),
                          _replyTo!.text,
                        ),
                        onCancel: () {
                          setState(() => _replyTo = null);
                          _keepDraft();
                        },
                      )
                    : const SizedBox.shrink(),
              ),
              IncomingMediaBanner(
                chatKey: _memo,
                onPause: appState.pauseDownload,
                onCancel: (uid) {
                  final m = _liveMsg(uid);
                  if (m != null) _stopGroupSending(m);
                },
              ),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _msgCtrl,
                builder: (_, v, _) => PreviewStrip(
                  url: !_isRoom && !sessionQuiet && _torUp
                      ? firstUrl(v.text)
                      : null,
                  pending: _pendingPreview,
                  busy: _previewBusy,
                  onAdd: _addPreview,
                  onDrop: () => setState(() => _pendingPreview = null),
                ),
              ),
              // no composer while the room has not let this phone in: it
              // grows in once the room does
              GrowSwap(
                alignment: Alignment.topCenter,
                child: _end != null
                    ? const GroupEndedBar(key: ValueKey('ended'))
                    : _waiting
                    ? const SizedBox(
                        key: ValueKey('no-composer'),
                        width: double.infinity,
                      )
                    : KeyedSubtree(
                        key: const ValueKey('composer'),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TrayStrip(tray: _tray),
                            FormatBarAnchor(
                              controller: _msgCtrl,
                              focusNode: _composerFocus,
                            ),
                            PasteFiles(
                              onFiles: _stage,
                              onPicture: _stagePicture,
                              child: _Composer(
                                staged: !_tray.isEmpty,
                                controller: _msgCtrl,
                                focusNode: _composerFocus,
                                members: _mentionable,
                                sending: _sending,
                                ghost: _ghost,
                                burnSeconds: _burnSeconds,
                                disguise: _disguise,
                                onTimer: _showBurnPicker,
                                onSend: _send,
                                onSendSilent: () => _send(silent: true),
                                onAttach: _showAttachSheet,
                                onFile: () =>
                                    _showAttachSheet(start: SendTab.files),
                                onPoll: _newPoll,
                                onStickers: _showStickers,
                                onCamera: _openGroupCamera,
                                onVoice: _onVoice,
                                mayRecord: () => !_nobodyToRead(),
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

/// in place of the composer once the group has ended: what it is.
/// its colours are read again on a theme switch, const as it is
class GroupEndedBar extends StatelessWidget {
  const GroupEndedBar({super.key});

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: themeRevision, builder: (c, _) => _bar());

  Widget _bar() {
    return Semantics(
      container: true,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 52),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: HaloColors.line, width: 0.5)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ExcludeSemantics(
              child: Icon(
                Icons.stop_circle_outlined,
                size: 15,
                color: HaloColors.text2,
              ),
            ),
            const SizedBox(width: 9),
            Flexible(
              child: Text(
                l10n.groupEndedBar,
                textAlign: TextAlign.center,
                style: HaloType.serif(
                  size: 14,
                  italic: true,
                  color: HaloColors.text,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _fmtBurn(int s) {
  if (s < 60) return l10n.groupChatS(whole(s));
  if (s < 3600) return l10n.groupChatM(whole(s ~/ 60));
  if (s < 86400) return l10n.groupChatH(whole(s ~/ 3600));
  return l10n.groupChatD(whole(s ~/ 86400));
}

// the phone cannot send at all: no network, or onion mode without a route
bool _cannotSend() => !appState.online || !appState.torReady;

// tor still coming up is not a failure: what waits for it reads as sending
bool _readsBlocked() => sendReadsBlocked(
  online: appState.online,
  torReady: appState.torReady,
  link: appState.linkView,
);

// the time on a photo or a video with no caption: a small dark pill in the
// corner, since there is no bubble under it to carry it
Widget _groupStamp(_GMsg m) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
  decoration: BoxDecoration(
    color: Colors.black.withValues(alpha: 0.45),
    borderRadius: BorderRadius.circular(10),
  ),
  child: Text(
    hourMinute(m.when),
    style: TextStyle(
      fontFamily: HaloType.monoFamily,
      fontFamilyFallback: HaloType.monoFallbackNow,
      fontSize: 9,
      color: Colors.white,
      letterSpacing: track(0.4),
    ),
  ),
);

// a photo or a file in the media folder under its uid, cleaned and ready
// to go: nothing is shown or sent yet
class _GReady {
  final String uid;
  final String path;
  final String? fileName;
  // a photo inside a file set, blurred until tapped
  final bool spoiler;
  const _GReady(this.uid, this.path, {this.fileName, this.spoiler = false});
}

class _GMsg with WordLinks {
  final String sender;
  final String senderName;
  final String direction;
  @override
  String text;
  // when it was written: where it shows and what it shows
  final DateTime when;
  // when it came, the row's sent_at: what its burn counts from
  int? cameAt;
  int get came => cameAt ?? when.millisecondsSinceEpoch;
  int? burnAt;
  // the burn window: ours is lit into burnAt when it goes, theirs when it
  // is first read
  int? burnSecs;
  // theirs, counting since before it was read (kBurnWaitMost)
  bool burnUnseen;
  final String? msgUid;
  // set again on a pick's first bubble that is ready when the one before
  // would not go
  String? replyTo;
  bool sending;
  bool failed = false;
  // online, a failed row retries itself and reads as pending; the count
  // stops that after six goes
  int autoRetries = 0;
  bool gaveUp = false;
  bool get looksFailed => failed && (gaveUp || _readsBlocked());
  bool get pending => sending || (failed && !looksFailed);
  bool removing = false;
  bool fresh = false; // one-shot: animate entrance, then cleared on first build
  String? mediaPath;
  String? filePath;
  String? fileName;
  bool voiceDisguised;
  // a voice note sent while its disguise is made: how far it is
  ValueListenable<double?>? making;
  bool pinned;
  bool saved;
  bool edited;
  Map<String, String>? preview;
  int rowid = 0; // db insertion order, for append-fast-path
  final Map<String, String> reactions;
  // a poll: its answers on the row, the votes this phone holds for it
  PollSpec? poll;
  Map<String, PollVote> votes = const {};
  // a message of ours some members still lack: how many of them have it
  ({int have, int of, int gaveUp})? reach;
  // a sticker: drawn from our pack; text is its emoji
  final StickerWire? sticker;
  // its place in an album (album.dart). set again while it is still
  // being made ready, when one before it would not go
  AlbumTag? album;
  // shown at once on send, while its photo or video is still cleaned:
  // not saved, not sent yet
  bool preparing = false;
  // a photo sent as a spoiler: blurred until it is tapped
  bool spoiler;
  _GMsg({
    required this.sender,
    String? senderName,
    required this.direction,
    required this.text,
    required this.when,
    this.sticker,
    this.burnAt,
    this.burnSecs,
    this.burnUnseen = false,
    this.msgUid,
    this.replyTo,
    this.sending = false,
    this.mediaPath,
    this.filePath,
    this.fileName,
    this.voiceDisguised = false,
    this.pinned = false,
    this.saved = false,
    this.edited = false,
    this.album,
    this.spoiler = false,
    Map<String, String>? reactions,
  }) : reactions = reactions ?? {},
       senderName = senderName ?? sender;

  // came in timed and not read yet: its clock waits for the first read
  bool get burnWaits => direction == 'in' && burnAt == null && burnSecs != null;

  // not read yet, its clock waiting or running: reading it is still owed
  bool get burnUnread => burnWaits || (burnUnseen && burnAt != null);

  // what is left on its clock, or the whole window while it waits. null
  // for a message with no clock to show
  int? get burnLeftMs => burnAt != null
      ? burnAt! - DateTime.now().millisecondsSinceEpoch
      : burnWaits
      ? burnSecs! * 1000
      : null;
}

class _Header extends StatelessWidget {
  final String name;
  final String groupId;
  final int memberCount;
  final int? expiresAt; // a room: the subtitle is the clock, not the count
  // a room not let in yet: its subtitle says so, and there is no info page
  final int? joiningAt;
  // its admin ended it: no count under the name
  final bool ended;
  // every member's phone blocks screenshots: a small lock by the count
  final bool shotsForAll;
  final VoidCallback onBack;
  final VoidCallback onTapInfo;
  final VoidCallback? onSearch;
  final int pinnedCount;
  final VoidCallback? onPinned;
  const _Header({
    super.key,
    required this.name,
    required this.groupId,
    required this.memberCount,
    this.expiresAt,
    this.joiningAt,
    this.ended = false,
    this.shotsForAll = false,
    required this.onBack,
    required this.onTapInfo,
    this.onSearch,
    this.pinnedCount = 0,
    this.onPinned,
  });
  @override
  Widget build(BuildContext context) {
    final room =
        expiresAt != null ||
        appState.groups.any((g) => g.groupId == groupId && g.expiresAt != null);
    return Padding(
      // a computer's header stands a little roomier, a phone's as it was
      padding: onDesktop
          ? const EdgeInsetsDirectional.fromSTEB(8, 10, 12, 10)
          : const EdgeInsetsDirectional.fromSTEB(4, 6, 8, 6),
      child: Row(
        children: [
          PaneBack(
            child: IconButton(
              tooltip: l10n.commonBack,
              icon: Icon(Icons.chevron_left, color: HaloColors.text, size: 26),
              onPressed: onBack,
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: joiningAt == null ? onTapInfo : null,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  children: [
                    // a room's tile is violet, as on the chat list it
                    // flies from: known from that list before the load
                    HaloHero(
                      tag: 'group-$groupId',
                      child: GroupFace(
                        groupId: groupId,
                        size: onDesktop ? 40 : 36,
                        radius: 10,
                        on: !room && !ended,
                        child: Container(
                          width: onDesktop ? 40 : 36,
                          height: onDesktop ? 40 : 36,
                          decoration: BoxDecoration(
                            color: room
                                ? HaloColors.violet.withValues(alpha: 0.14)
                                : HaloColors.amberSoft,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color:
                                  (room ? HaloColors.violet : HaloColors.amber)
                                      .withValues(alpha: 0.35),
                              width: 0.6,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            name.isEmpty
                                ? '·'
                                : name.characters.first.toUpperCase(),
                            style: HaloType.serif(
                              size: onDesktop ? 20 : 18,
                              italic: true,
                              color: room
                                  ? HaloColors.violetText
                                  : HaloColors.amberText,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: HaloType.sans(
                              size: onDesktop ? 16 : 15,
                              weight: FontWeight.w500,
                              color: HaloColors.text,
                            ),
                          ),
                          // let in, the waiting line rises into the clock
                          Row(
                            children: [
                              Flexible(
                                child: RiseSwap(
                                  child: ended
                                      // the page and its bar say it: no count
                                      ? const SizedBox(key: ValueKey('ended'))
                                      : joiningAt != null
                                      ? RoomJoinLine(
                                          key: const ValueKey('joining'),
                                          joiningAt: joiningAt!,
                                          full: appState.roomFull(groupId),
                                        )
                                      : expiresAt != null
                                      ? SlotLine(
                                          key: const ValueKey('room'),
                                          msg: (t) => l10n.groupChatHere(
                                            memberCount,
                                            t,
                                          ),
                                          slot: RoomCountdown(
                                            expiresAt: expiresAt!,
                                            size: 10,
                                          ),
                                          style: HaloType.mono(
                                            size: 10,
                                            color: HaloColors.text,
                                          ),
                                        )
                                      : Text(
                                          l10n.groupChatMembers(memberCount),
                                          key: const ValueKey('members'),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: HaloType.mono(
                                            size: 10,
                                            color: HaloColors.text,
                                          ),
                                        ),
                                ),
                              ),
                              // every phone in it blocks: a lock by the count
                              AnimatedSwitcher(
                                duration: Duration(
                                  milliseconds: motionStill(context) ? 0 : 220,
                                ),
                                child: shotsForAll
                                    ? Padding(
                                        key: const ValueKey('shots'),
                                        padding:
                                            const EdgeInsetsDirectional.only(
                                              start: 6,
                                            ),
                                        child: Semantics(
                                          label:
                                              l10n.groupShotsBlockedHereShown,
                                          child: Icon(
                                            Icons.phonelink_lock_outlined,
                                            size: 11,
                                            color: HaloColors.text2,
                                          ),
                                        ),
                                      )
                                    : const SizedBox(
                                        key: ValueKey('no-shots'),
                                        width: 0,
                                      ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // nothing to search or pin before the room lets you in: the
          // actions fade in with it, their places kept
          AnimatedOpacity(
            duration: motionStill(context) ? Duration.zero : kHouseTime,
            curve: Curves.easeOut,
            opacity: joiningAt == null ? 1 : 0,
            child: IgnorePointer(
              ignoring: joiningAt != null,
              child: ExcludeSemantics(
                excluding: joiningAt != null,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PinHeaderButton(count: pinnedCount, onTap: onPinned),
                    IconButton(
                      tooltip: l10n.groupChatSearchThisChat,
                      icon: Icon(
                        Icons.search,
                        color: HaloColors.text2,
                        size: 21,
                      ),
                      onPressed: onSearch,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---- composer and reply bar ----

class _ReplyQuoteBar extends StatelessWidget {
  final _GMsg target;
  final VoidCallback onCancel;
  // its words as they may show: no spoiler's
  final String? shown;
  const _ReplyQuoteBar({
    required this.target,
    required this.onCancel,
    this.shown,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        border: Border(top: BorderSide(color: HaloColors.line, width: 0.5)),
      ),
      child: Row(
        children: [
          Container(width: 2.5, height: 32, color: HaloColors.amber),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  target.direction == 'out'
                      ? l10n.groupChatReplyingToYou
                      : l10n.groupChatReplyingTo(target.senderName),
                  style: HaloType.mono(
                    size: 9.5,
                    color: HaloColors.amberText,
                    letter: 0.6,
                  ),
                ),
                const SizedBox(height: 2),
                if (target.sticker case final st?)
                  StickerLine(
                    st,
                    style: HaloType.sans(size: 12.5, color: HaloColors.text),
                  )
                else
                  Text(
                    shown ?? target.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: HaloType.sans(size: 12.5, color: HaloColors.text),
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.commonClose,
            icon: Icon(Icons.close_rounded, size: 18, color: HaloColors.text2),
            onPressed: onCancel,
          ),
        ],
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final bool sending;
  final bool ghost;
  final int burnSeconds;
  final bool disguise;
  final VoidCallback onTimer;
  final VoidCallback onSend;
  // held send: posted without sound on the members' phones
  final VoidCallback? onSendSilent;
  // photos and videos: the send sheet on its gallery
  final VoidCallback onAttach;
  // the send sheet on its files
  final VoidCallback onFile;
  final VoidCallback onPoll;
  final VoidCallback onStickers;
  final VoidCallback onCamera;
  final void Function(VoiceTake take) onVoice;
  final bool Function() mayRecord;
  // who @ can offer
  final List<MentionCandidate> members;
  // files wait in the row above: send shows with nothing typed
  final bool staged;
  const _Composer({
    this.members = const [],
    this.staged = false,
    required this.controller,
    this.focusNode,
    required this.sending,
    required this.ghost,
    this.burnSeconds = 300,
    required this.disguise,
    required this.onTimer,
    required this.onSend,
    this.onSendSilent,
    required this.onAttach,
    required this.onFile,
    required this.onPoll,
    required this.onStickers,
    required this.onCamera,
    required this.onVoice,
    required this.mayRecord,
  });
  @override
  Widget build(BuildContext context) {
    // a phone whose identity has moved has no engine running: a message
    // typed here would sit in the outbox for good. nowhere to type it.
    if (appState.movedAway) return const MovedStrip();
    // a linked computer not confirmed as linked yet types as ever: what is
    // sent waits in the outbox until it is
    return Builder(builder: _composer);
  }

  Widget _composer(BuildContext context) => PlusBar(child: _bar(context));

  // what the + sheet holds in a group
  List<PlusTile> _tiles() => [
    for (final k in plusKinds(group: true, desktop: onDesktop))
      PlusTile(k, switch (k) {
        PlusKind.photos => onAttach,
        PlusKind.file => onFile,
        _ => onPoll,
      }),
  ];

  Widget _bar(BuildContext context) {
    final still = motionStill(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: ghost
                ? HaloColors.amber.withValues(alpha: 0.6)
                : HaloColors.line,
            width: ghost ? 0.8 : 0.5,
          ),
        ),
      ),
      padding: onDesktop
          ? const EdgeInsetsDirectional.fromSTEB(12, 12, 16, 16)
          : const EdgeInsetsDirectional.fromSTEB(8, 8, 12, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // timed messages on: a line over the field that grows in and out
          AnimatedSwitcher(
            duration: still ? Duration.zero : const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, anim) => SizeTransition(
              sizeFactor: anim,
              axisAlignment: -1,
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: ghost
                ? Padding(
                    key: const ValueKey('ghost-strip'),
                    padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 4, 10),
                    child: Row(
                      children: [
                        Icon(
                          Icons.local_fire_department_outlined,
                          size: 13,
                          color: HaloColors.amber,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            l10n.groupChatGhostModeOnBurns(
                              _fmtBurn(burnSeconds),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: HaloType.mono(
                              size: 10.5,
                              color: HaloColors.amberText,
                              letter: 0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(key: ValueKey('no-ghost-strip')),
          ),
          _MentionPicker(controller: controller, members: members),
          Row(
            children: [
              // the + takes the flame's circle: a tap opens its sheet, a
              // hold the timer
              SizedBox(
                width: 38,
                height: 38,
                child: Center(
                  child: ComposerPlus(
                    timerOn: ghost,
                    secs: burnSeconds,
                    onTimer: onTimer,
                    tiles: _tiles,
                  ),
                ),
              ),
              // how long, beside the + while a timer is on
              FlameTime(on: ghost, secs: burnSeconds),
              const SizedBox(width: 4),
              // the camera that keeps its photos inside kryfo. a computer
              // has none: its file button sits here. either folds away
              // while typing
              FoldWhileTyping(
                controller: controller,
                child: onDesktop
                    ? PressScale(
                        label: l10n.plusSendFile,
                        onTap: onFile,
                        scale: 0.86,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(end: 10),
                          child: StrokeIcon(
                            plusFileGlyph,
                            size: 22,
                            stroke: 1.9,
                            color: HaloColors.text2,
                          ),
                        ),
                      )
                    : PressScale(
                        label: l10n.groupChatOpenTheCamera,
                        onTap: onCamera,
                        scale: 0.86,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(end: 10),
                          child: Icon(
                            Icons.photo_camera_outlined,
                            size: 22,
                            color: HaloColors.text2,
                          ),
                        ),
                      ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsetsDirectional.only(
                    start: 14,
                    end: 2,
                    top: 4,
                    bottom: 4,
                  ),
                  decoration: BoxDecoration(
                    color: HaloColors.surface2,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: HaloColors.amber.withValues(alpha: 0.4),
                      width: 0.6,
                    ),
                  ),
                  // stickers sit inside the field: no width taken from the row
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: WrittenDir(
                          controller: controller,
                          builder: (dir) => EnterSends(
                            controller: controller,
                            onSend: onSend,
                            child: ShiftTapGuard(
                              controller: controller,
                              child: PacedEditScroll(
                                controller: controller,
                                builder: (scroll) => TextField(
                                  scrollController: scroll,
                                  textDirection: dir,
                                  inputFormatters: const [UnmarkedInput()],
                                  controller: controller,
                                  focusNode: focusNode,
                                  enableIMEPersonalizedLearning: false,
                                  style:
                                      HaloType.sans(
                                        size: 14,
                                        color: HaloColors.text,
                                      ).copyWith(
                                        locale: hanLocaleOf(controller.text),
                                      ),
                                  cursorColor: HaloColors.amber,
                                  decoration: InputDecoration(
                                    hint: ComposerHint(l10n.groupChatMessage),
                                    border: InputBorder.none,
                                    isCollapsed: true,
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: onDesktop ? 15 : 12,
                                    ),
                                  ),
                                  minLines: 1,
                                  maxLines: 5,
                                  onSubmitted: (_) => onSend(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: StickerButton(onTap: onStickers),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) {
                  final hasText = value.text.trim().isNotEmpty || staged;
                  // empty field: voice lane. text: the send pill. the two
                  // trade places with a small pop instead of a cut
                  return AnimatedSwitcher(
                    duration: still
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    switchInCurve: Curves.easeOutBack,
                    switchOutCurve: Curves.easeIn,
                    transitionBuilder: (child, anim) => ScaleTransition(
                      scale: anim,
                      child: FadeTransition(opacity: anim, child: child),
                    ),
                    child: !hasText && !sending
                        ? KeyedSubtree(
                            key: const ValueKey('mic'),
                            child: HoldToTalkMic(
                              disguise: disguise,
                              onSend: onVoice,
                              mayRecord: mayRecord,
                            ),
                          )
                        : KeyedSubtree(
                            key: const ValueKey('send'),
                            child: _sendPill(!sending && hasText),
                          ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sendPill(bool canSend) {
    // held: "Send without sound"
    return SendHold(
      onSilent: canSend ? onSendSilent : null,
      child: PressScale(
        label: l10n.commonSend,
        onTap: canSend ? onSend : null,
        scale: 0.86,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: canSend ? HaloColors.amber : HaloColors.surface3,
            shape: BoxShape.circle,
            boxShadow: canSend
                ? [
                    BoxShadow(
                      color: HaloColors.amber.withValues(alpha: 0.35),
                      blurRadius: 12,
                      spreadRadius: -1,
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.arrow_upward_rounded,
            color: canSend ? HaloColors.onAmber : HaloColors.text3,
            size: 20,
          ),
        ),
      ),
    );
  }
}

// ---- bubble ----

// stable accent per sender so each person reads as their own colour
Color _authorColor(String id) {
  final palette = [
    HaloColors.green,
    HaloColors.rose,
    HaloColors.violet,
    HaloColors.amber,
  ];
  var h = 0;
  for (final c in id.codeUnits) {
    h = (h * 31 + c) & 0x7fffffff;
  }
  return palette[h % palette.length];
}

// the names that come up when you type @. sits above the field, at most
// five, ours first. a tap drops the three words in and keeps typing.
class _MentionPicker extends StatelessWidget {
  final TextEditingController controller;
  final List<MentionCandidate> members;
  const _MentionPicker({required this.controller, required this.members});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, v, _) {
        final q = members.isEmpty
            ? null
            : mentionQuery(v.text, v.selection.baseOffset);
        final hits = q == null
            ? const <MentionCandidate>[]
            : mentionMatches<MentionCandidate>(
                q,
                members,
                (m) => m.id,
                (m) => m.name,
              ).take(5).toList();
        final picker = hits.isEmpty
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 0, 8),
                child: Container(
                  decoration: BoxDecoration(
                    color: HaloColors.surface2,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: HaloColors.line, width: 0.5),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final m in hits)
                        InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            HapticFeedback.selectionClick();
                            final r = insertMention(
                              v.text,
                              v.selection.baseOffset,
                              m.id,
                            );
                            controller.value = TextEditingValue(
                              text: r.text,
                              selection: TextSelection.collapsed(
                                offset: r.cursor,
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Row(
                              children: [
                                KryfoAvatar(
                                  seed: m.id,
                                  size: 26,
                                  choice: m.avatar,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    m.name ?? m.id,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: HaloType.sans(
                                      size: 13.5,
                                      color: HaloColors.text,
                                    ),
                                  ),
                                ),
                                if (m.name != null) ...[
                                  const SizedBox(width: 8),
                                  // never more than a third of the row, so
                                  // the name keeps its room at a big font
                                  ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.sizeOf(context).width / 3,
                                    ),
                                    child: Text(
                                      m.id,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: HaloType.mono(
                                        size: 10,
                                        color: HaloColors.text,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
        // an AnimatedSize given no time trips over its own layout: still, it
        // is left out
        if (motionStill(context)) return picker;
        return AnimatedSize(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          alignment: Alignment.bottomCenter,
          child: picker,
        );
      },
    );
  }
}

class _GroupBubble extends StatelessWidget {
  final _GMsg m;
  // the group's id, for the formatting's key
  final String groupId;

  // whose ranges the words are drawn with
  FormatKey? get _fkey => bubbleFormatKey(
    m.msgUid,
    groupId,
    out: m.direction == 'out',
    from: m.sender,
    group: true,
  );
  final bool showSender;
  final String? senderBadge;
  final String? quotedText;
  final String? quotedAuthor;
  final void Function(BuildContext)? onLongPress;
  // its photo, video or file opened, or its voice note played
  final VoidCallback? onAct;
  final VoidCallback? onRetry;
  // a file's ring: stops it on its way
  final VoidCallback? onStop;
  // a sound file: the sounds below it, which play after it
  final List<SoundItem> Function()? soundsAfter;
  // a voice note: the key of the one after it, which plays on
  final String? Function()? voiceAfter;
  // a double tap: the first quick reaction on or off, true when it went on
  final bool Function()? onDoubleReact;
  // a tap on a chip puts the same emoji on from here, or takes it off
  final void Function(String emoji)? onReact;
  final bool ripple;
  // an in-chat search: the words to mark, this is the hit in view, or it is
  // not a hit at all and steps back
  final String query;
  final bool isCurrentMatch;
  final bool dimmed;
  final VoidCallback? onReplyTap;
  final String? linkTitle;
  final bool linkBySender;
  // a poll: who this phone is in the chat, voting, closing, and names
  final String me;
  final void Function(List<int>)? onVote;
  final VoidCallback? onClosePoll;
  final String Function(String id)? nameOf;
  // the face a contact picked, so they look the same here as everywhere
  final int? Function(String id)? faceOf;
  // a sticker row: the chat's budget, its place in it, its entrance
  final StickerBudget? stickers;
  final int stickerOrder;
  final StickerLanding? landing;
  final bool arriving;
  // the quoted message is a sticker
  final StickerWire? quotedSticker;
  // an album: [m] stands for all of it, and its grid is drawn
  final AlbumRun<_GMsg>? album;
  // a photo or a video opened in the viewer with the rest of the group's,
  // under [tag]: false when it opens on its own
  final bool Function(BuildContext, _GMsg, Object? tag)? openMedia;
  // a row of a set of files: sent again, or stopped on its way
  final void Function(_GMsg)? onRetryRow;
  final void Function(_GMsg)? onStopRow;
  // a tile of the album held: the bubble's context and the tile
  final void Function(BuildContext, int)? onLongPressTile;
  // the group's voice note transcripts
  final ChatTranscripts? transcripts;
  // the last of a run from one sender: it takes the tail corner and the time
  final bool lastInRun;
  // theirs in other languages, translated on the phone
  final ChatTranslation? translation;
  const _GroupBubble({
    required this.m,
    this.groupId = '',
    this.lastInRun = true,
    this.transcripts,
    this.translation,
    this.album,
    this.openMedia,
    this.onRetryRow,
    this.onStopRow,
    this.onLongPressTile,
    required this.showSender,
    this.stickers,
    this.stickerOrder = 0,
    this.landing,
    this.arriving = false,
    this.quotedSticker,
    this.me = '',
    this.onVote,
    this.onClosePoll,
    this.nameOf,
    this.faceOf,
    this.senderBadge,
    this.quotedText,
    this.quotedAuthor,
    this.onLongPress,
    this.onAct,
    this.onRetry,
    this.onStop,
    this.soundsAfter,
    this.voiceAfter,
    this.onReact,
    this.onDoubleReact,
    this.ripple = false,
    this.query = '',
    this.isCurrentMatch = false,
    this.dimmed = false,
    this.onReplyTap,
    this.linkTitle,
    this.linkBySender = false,
    this.kept = false,
    this.keptIn = KeptIn.room,
    this.known = false,
  });

  // someone else's, in a room or a group that blocks: opened in no other
  // app, and said so in the words of where it is
  final bool kept;
  final KeptIn keptIn;
  // from one of this phone's contacts: a pdf's first page may be drawn
  final bool known;

  // a search steps what is not a hit back, as in the 1:1 chat
  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOut,
    opacity: dimmed ? 0.4 : 1.0,
    // a file is drawn by what its bytes are once they are read
    child: m.filePath == null || isVoiceName(m.fileName)
        ? _bubble(context)
        : ValueListenableBuilder<int>(
            valueListenable: fileFactsRead,
            builder: (context, _, _) => _bubble(context),
          ),
  );

  Widget _bubble(BuildContext context) {
    final isOut = m.direction == 'out';
    final shape = fileShapeNow(m.filePath, m.fileName);
    // a video with no caption sits on the chat like a photo: no bubble around
    // it, its time in its corner
    final isVideo =
        album == null &&
        m.filePath != null &&
        m.text.isEmpty &&
        !isVoiceName(m.fileName) &&
        shape == FileShape.video;
    final frameless = m.mediaPath != null || isVideo;
    // a file's preview reaches the bubble's edges, as a photo does
    final fileBleed =
        !frameless &&
        m.making == null &&
        !isVoiceName(m.fileName) &&
        ((album?.tag.files ?? false) ||
            (album == null && m.mediaPath == null && m.filePath != null));
    final reacted = m.reactions.isNotEmpty;
    final roomTime = motionStill(context) ? Duration.zero : kHouseTime;
    // the time is drawn on a run's last bubble; a file, a timer or an edit
    // keeps its own
    final timeHere =
        lastInRun ||
        m.mediaPath != null ||
        m.filePath != null ||
        m.burnLeftMs != null ||
        m.edited ||
        m.looksFailed;
    return LeaveFold(
      leaving: m.removing,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: isOut
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: [
            if (!isOut && showSender)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 6, bottom: 2),
                child: KryfoAvatar(
                  seed: m.sender,
                  size: 26,
                  choice: faceOf?.call(m.sender),
                ),
              ),
            if (!isOut && !showSender) const SizedBox(width: 32),
            Flexible(
              child: Column(
                crossAxisAlignment: isOut
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  if (!isOut && showSender)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 2,
                        bottom: 3,
                      ),
                      // the name gives way first; the tags keep their size
                      child: PageWords(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                m.senderName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: HaloType.mono(
                                  size: 9.5,
                                  color: HaloColors.wordsIn(
                                    _authorColor(m.sender),
                                  ),
                                  letter: 0.4,
                                ),
                              ),
                            ),
                            if (senderBadge != null) ...[
                              const SizedBox(width: 5),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 1,
                                ),
                                decoration: BoxDecoration(
                                  color: HaloColors.amber.withValues(
                                    alpha: 0.18,
                                  ),
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: HaloColors.amber.withValues(
                                      alpha: 0.4,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  l10n.groupChatSupporter,
                                  maxLines: 1,
                                  style: HaloType.mono(
                                    size: 9,
                                    color: HaloColors.amberText,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // the chip's room is inside the stack, so it can be
                      // tapped, and eases open
                      AnimatedPadding(
                        duration: roomTime,
                        curve: kHouseCurve,
                        padding: EdgeInsets.only(
                          bottom: reacted ? kChipRoom : 0,
                        ),
                        child: BurnFade(
                          active: m.removing,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: groupBubbleCap(
                                MediaQuery.sizeOf(context).width,
                                own: _ownWidth(isVideo),
                              ),
                            ),
                            child: Builder(
                              builder: (ctx) => DeskMenuFocus(
                                onMenu: onLongPress == null
                                    ? null
                                    : () => onLongPress!(ctx),
                                child: Builder(
                                  builder: (ctx) {
                                    if (m.sticker case final st?) {
                                      return ReactTaps(
                                        behavior: HitTestBehavior.deferToChild,
                                        onReact: m.failed
                                            ? null
                                            : onDoubleReact,
                                        onLongPress: onLongPress == null
                                            ? null
                                            : () => onLongPress!(ctx),
                                        onSecondaryTap:
                                            !onDesktop || onLongPress == null
                                            ? null
                                            : () => onLongPress!(ctx),
                                        child: _sticker(st),
                                      );
                                    }
                                    // a poll is its own card, on either side
                                    if (m.poll != null) {
                                      return GestureDetector(
                                        onTap: m.failed ? onRetry : null,
                                        onLongPress: onLongPress == null
                                            ? null
                                            : () => onLongPress!(ctx),
                                        onSecondaryTap:
                                            !onDesktop || onLongPress == null
                                            ? null
                                            : () => onLongPress!(ctx),
                                        child: _pollCard(),
                                      );
                                    }
                                    return ReactTaps(
                                      behavior: HitTestBehavior.deferToChild,
                                      onTap: m.failed ? onRetry : null,
                                      // a failed bubble's retry is at once
                                      onReact: m.failed ? null : onDoubleReact,
                                      onLongPress: onLongPress == null
                                          ? null
                                          : () => onLongPress!(ctx),
                                      // a right click on a computer: the menu
                                      onSecondaryTap:
                                          !onDesktop || onLongPress == null
                                          ? null
                                          : () => onLongPress!(ctx),
                                      child: Container(
                                        padding: frameless || fileBleed
                                            ? EdgeInsets.zero
                                            : const EdgeInsets.fromLTRB(
                                                12,
                                                8,
                                                12,
                                                9,
                                              ),
                                        decoration: BoxDecoration(
                                          // a photo or video goes edge to edge with no
                                          // bubble fill, so no amber or grey frame
                                          color: frameless || fileBleed
                                              ? Colors.transparent
                                              : (isOut
                                                    ? HaloColors.amber
                                                    : atmoBubbleIn(
                                                        context,
                                                        HaloColors.surface2,
                                                      )),
                                          borderRadius:
                                              BorderRadiusDirectional.only(
                                                topStart: const Radius.circular(
                                                  14,
                                                ),
                                                topEnd: const Radius.circular(
                                                  14,
                                                ),
                                                bottomStart: Radius.circular(
                                                  isOut || !lastInRun ? 14 : 4,
                                                ),
                                                bottomEnd: Radius.circular(
                                                  isOut && lastInRun ? 4 : 14,
                                                ),
                                              ),
                                          border: searchRing(isCurrentMatch),
                                          boxShadow: searchGlow(isCurrentMatch),
                                        ),
                                        clipBehavior: frameless || fileBleed
                                            ? Clip.antiAlias
                                            : Clip.none,
                                        child: BubbleWidth(
                                          file: fileBleed,
                                          top: quotedText == null,
                                          ground: isOut
                                              ? HaloColors.amber
                                              : atmoBubbleIn(
                                                  context,
                                                  HaloColors.surface2,
                                                ),
                                          pad: const EdgeInsets.fromLTRB(
                                            12,
                                            8,
                                            12,
                                            9,
                                          ),
                                          side: 12,
                                          above: 10,
                                          child: Column(
                                            crossAxisAlignment: isOut
                                                ? CrossAxisAlignment.end
                                                : CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              if (quotedText != null) ...[
                                                PressScale(
                                                  scale: 0.97,
                                                  haptic: false,
                                                  onTap: onReplyTap,
                                                  child: Container(
                                                    width: double.infinity,
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 6,
                                                        ),
                                                    padding:
                                                        const EdgeInsets.fromLTRB(
                                                          10,
                                                          6,
                                                          10,
                                                          7,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: isOut
                                                          ? Colors.black
                                                                .withValues(
                                                                  alpha: 0.12,
                                                                )
                                                          : HaloColors.surface3,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      border: BorderDirectional(
                                                        start: BorderSide(
                                                          color: isOut
                                                              ? HaloColors
                                                                    .onAmber
                                                                    .withValues(
                                                                      alpha:
                                                                          0.55,
                                                                    )
                                                              : HaloColors
                                                                    .amber,
                                                          width: 2.5,
                                                        ),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        if (quotedAuthor !=
                                                            null)
                                                          Text(
                                                            quotedAuthor!,
                                                            style: HaloType.mono(
                                                              size: 9.5,
                                                              color: isOut
                                                                  ? HaloColors
                                                                        .onAmber
                                                                        .withValues(
                                                                          alpha:
                                                                              0.7,
                                                                        )
                                                                  : HaloColors
                                                                        .amberText,
                                                              letter: 0.6,
                                                            ),
                                                          ),
                                                        if (quotedAuthor !=
                                                            null)
                                                          const SizedBox(
                                                            height: 2,
                                                          ),
                                                        if (quotedSticker
                                                            case final qs?)
                                                          StickerLine(
                                                            qs,
                                                            style: _quoteStyle(
                                                              isOut,
                                                            ),
                                                          )
                                                        else
                                                          Text(
                                                            quotedText!,
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: _quoteStyle(
                                                              isOut,
                                                            ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                              // here before its file: a card
                                              // that brings it
                                              if (album == null &&
                                                  !isOut &&
                                                  fileWaitOf(m.msgUid) != null)
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    bottom: m.text.isNotEmpty
                                                        ? 6
                                                        : 0,
                                                  ),
                                                  child: FileWaitOr(
                                                    uid: m.msgUid,
                                                    fileName: m.fileName,
                                                    onGet: appState.downloadNow,
                                                    onPause:
                                                        appState.pauseDownload,
                                                    child: () =>
                                                        const SizedBox.shrink(),
                                                  ),
                                                )
                                              else if (album case final run?)
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    bottom: m.text.isNotEmpty
                                                        ? 6
                                                        : 0,
                                                  ),
                                                  child: run.tag.files
                                                      ? _fileStack(context, run)
                                                      : SpoilerCover(
                                                          uid:
                                                              run.anchor.msgUid,
                                                          on: run.present.any(
                                                            (x) => x.spoiler,
                                                          ),
                                                          radius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          child: _grid(
                                                            context,
                                                            run,
                                                          ),
                                                        ),
                                                )
                                              else if (m.making != null)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 2,
                                                      ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional
                                                            .centerStart,
                                                    child: VoiceMakingBubble(
                                                      progress: m.making!,
                                                      isOut: isOut,
                                                    ),
                                                  ),
                                                )
                                              else if (isVoiceName(
                                                    m.fileName,
                                                  ) &&
                                                  m.filePath != null)
                                                // at the start under a wider
                                                // quote or name
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 2,
                                                      ),
                                                  child: Align(
                                                    alignment:
                                                        AlignmentDirectional
                                                            .centerStart,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        VoiceBubble(
                                                          key: ValueKey(
                                                            'gvb_${m.msgUid ?? m.filePath}',
                                                          ),
                                                          path: m.filePath!,
                                                          isOut: isOut,
                                                          disguised:
                                                              m.voiceDisguised,
                                                          onPlay: onAct,
                                                          playKey:
                                                              'gvb_${m.msgUid ?? m.filePath}',
                                                          next: voiceAfter,
                                                        ),
                                                        VoiceTranscript(
                                                          chat: transcripts,
                                                          uid: m.msgUid,
                                                          path: m.filePath!,
                                                          isOut: isOut,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              else if (m.filePath != null &&
                                                  shape == FileShape.video)
                                                VideoBubble(
                                                  key: ValueKey(
                                                    'vid_${m.filePath}',
                                                  ),
                                                  path: m.filePath!,
                                                  fileName: m.fileName!,
                                                  width: 240,
                                                  onOpen: () {
                                                    onAct?.call();
                                                    openVideo(
                                                      context,
                                                      path: m.filePath!,
                                                      fileName: m.fileName,
                                                      kept: kept,
                                                      where: keptIn,
                                                    );
                                                  },
                                                  stamp: m.failed
                                                      ? null
                                                      : _groupStamp(m),
                                                )
                                              else if (m.fileName != null)
                                                PressScale(
                                                  scale: 0.97,
                                                  haptic: false,
                                                  onTap: () {
                                                    onAct?.call();
                                                    if (m.filePath != null) {
                                                      openReceivedFile(
                                                        context,
                                                        m.filePath!,
                                                        m.fileName,
                                                        kept: kept,
                                                        where: keptIn,
                                                        from: isOut
                                                            ? null
                                                            : m.senderName,
                                                        heroTag: fileHeroTag(
                                                          m.filePath!,
                                                          'group',
                                                        ),
                                                      );
                                                    }
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 2,
                                                        ),
                                                    child: fileCard(
                                                      m.filePath,
                                                      m.fileName,
                                                      isOut,
                                                      shape: shape,
                                                      sendingUid:
                                                          isOut && m.sending
                                                          ? m.msgUid
                                                          : null,
                                                      onCancel: onStop,
                                                      heroTag:
                                                          m.filePath == null
                                                          ? null
                                                          : fileHeroTag(
                                                              m.filePath!,
                                                              'group',
                                                            ),
                                                      from: isOut
                                                          ? null
                                                          : m.senderName,
                                                      when: m.when,
                                                      upNext: soundsAfter,
                                                      kept: kept,
                                                      glance: known,
                                                      failed: m.failed,
                                                    ),
                                                  ),
                                                ),
                                              if (album == null &&
                                                  m.mediaPath != null &&
                                                  (isOut ||
                                                      fileWaitOf(m.msgUid) ==
                                                          null))
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    bottom: m.text.isNotEmpty
                                                        ? 6
                                                        : 0,
                                                  ),
                                                  child: SpoilerCover(
                                                    uid: m.msgUid,
                                                    on: m.spoiler,
                                                    radius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    child: PressScale(
                                                      scale: 0.97,
                                                      haptic: false,
                                                      onTap: m.failed
                                                          ? onRetry
                                                          : () {
                                                              onAct?.call();
                                                              final tag =
                                                                  photoHeroTag(
                                                                    m.mediaPath!,
                                                                    'chat',
                                                                  );
                                                              if (openMedia
                                                                      ?.call(
                                                                        context,
                                                                        m,
                                                                        tag,
                                                                      ) ??
                                                                  false) {
                                                                return;
                                                              }
                                                              openFullImage(
                                                                context,
                                                                m.mediaPath!,
                                                                tag: tag,
                                                                radius: 10,
                                                              );
                                                            },
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                        child: Stack(
                                                          children: [
                                                            // the photo's own shape, its blur
                                                            // the same, before the file decodes
                                                            PhotoShape(
                                                              path:
                                                                  m.mediaPath!,
                                                              image: mediaImage(
                                                                m.mediaPath!,
                                                                decodePx(
                                                                  context,
                                                                  240,
                                                                ),
                                                              ),
                                                              maxWidth: 240,
                                                              maxHeight: 280,
                                                              child: HaloHero(
                                                                tag: photoHeroTag(
                                                                  m.mediaPath!,
                                                                  'chat',
                                                                ),
                                                                child: ChatPicture(
                                                                  path: m
                                                                      .mediaPath!,
                                                                  child: SealedPicture(
                                                                    path: m
                                                                        .mediaPath!,
                                                                    shaped:
                                                                        false,
                                                                    decodeWidth:
                                                                        decodePx(
                                                                          context,
                                                                          240,
                                                                        ),
                                                                    image: mediaImage(
                                                                      m.mediaPath!,
                                                                      decodePx(
                                                                        context,
                                                                        240,
                                                                      ),
                                                                    ),
                                                                    semanticLabel:
                                                                        l10n.appPhoto,
                                                                    // the file is gone:
                                                                    // say so, not a gap
                                                                    errorBuilder:
                                                                        (
                                                                          _,
                                                                          _,
                                                                          _,
                                                                        ) =>
                                                                            const _MissingPhoto(),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            // ours on its way: a
                                                            // ring that fills with
                                                            // the bytes, over it
                                                            if (isOut &&
                                                                m.sending &&
                                                                m.msgUid !=
                                                                    null)
                                                              Positioned.fill(
                                                                child: MediaSendRing(
                                                                  uid:
                                                                      m.msgUid!,
                                                                ),
                                                              ),
                                                            // caption-less photo: float the
                                                            // time in a pill on the corner,
                                                            // same as 1:1. captioned photos
                                                            // keep the time in the row below.
                                                            if (m
                                                                    .text
                                                                    .isEmpty &&
                                                                !m.failed)
                                                              PositionedDirectional(
                                                                // the reaction chip hangs
                                                                // at the end on out, the
                                                                // start on in; the time
                                                                // takes the free corner
                                                                end: isOut
                                                                    ? null
                                                                    : 8,
                                                                start: isOut
                                                                    ? 8
                                                                    : null,
                                                                bottom: 8,
                                                                child:
                                                                    _groupStamp(
                                                                      m,
                                                                    ),
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              if (m.text.isNotEmpty)
                                                DeskSelectable(
                                                  // a click on these words is the bubble's while it retries
                                                  enabled: !m.failed,
                                                  onMenu: onLongPress == null
                                                      ? null
                                                      : () => onLongPress!(ctx),
                                                  child: writtenStart(
                                                    m.text,
                                                    spoilerFree(
                                                      _fkey,
                                                      m.text,
                                                      (src) => TranslatedBody(
                                                        chat: translation,
                                                        msgKey: trKeyOf(
                                                          m.msgUid,
                                                          m.came,
                                                        ),
                                                        came: m.came,
                                                        text: src ?? m.text,
                                                        // not while a search marks its hits
                                                        enabled:
                                                            src != null &&
                                                            query.isEmpty &&
                                                            m.sticker == null,
                                                        // ours only once the menu asked
                                                        offers: !isOut,
                                                        onAmber:
                                                            isOut &&
                                                            m.mediaPath == null,
                                                        original: _words(
                                                          m.text,
                                                          isOut,
                                                        ),
                                                        translated: (t) =>
                                                            _words(
                                                              t,
                                                              isOut,
                                                              translated: true,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              if (m.url case final u?) ...[
                                                const SizedBox(height: 6),
                                                LinkStub(
                                                  url: u,
                                                  isOut: isOut,
                                                  title: linkTitle,
                                                  bySender: linkBySender,
                                                ),
                                              ],
                                              if (m.place case final p?) ...[
                                                const SizedBox(height: 6),
                                                PlaceStub(
                                                  place: p,
                                                  isOut: isOut,
                                                ),
                                              ],
                                              // theirs mid-run draw no time, so they skip its gap
                                              if (isOut || timeHere)
                                                const SizedBox(height: 2),
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  if (m.burnLeftMs
                                                      case final left?) ...[
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 5,
                                                            vertical: 1,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        // an outgoing photo sits on a
                                                        // transparent bubble where
                                                        // onAmber (dark) is invisible,
                                                        // so media rows take amber
                                                        color:
                                                            (isOut &&
                                                                m.mediaPath ==
                                                                    null)
                                                            ? HaloColors.onAmber
                                                                  .withValues(
                                                                    alpha: 0.15,
                                                                  )
                                                            : HaloColors
                                                                  .amberSoft,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              4,
                                                            ),
                                                      ),
                                                      child: _burnPill(
                                                        left,
                                                        waits: m.burnWaits,
                                                        color:
                                                            (isOut &&
                                                                m.mediaPath ==
                                                                    null)
                                                            ? HaloColors.onAmber
                                                            : HaloColors.amber,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 6),
                                                  ],
                                                  if (m.edited) ...[
                                                    Text(
                                                      '${l10n.groupChatEdited} ',
                                                      style: HaloType.mono(
                                                        size: 9,
                                                        color:
                                                            (isOut &&
                                                                m.mediaPath ==
                                                                    null)
                                                            ? HaloColors.onAmber
                                                            : isOut
                                                            ? HaloColors.text2
                                                            : HaloColors.text3,
                                                      ),
                                                    ),
                                                  ],
                                                  // caption-less photo shows its time on the
                                                  // image overlay, so skip it here to avoid
                                                  // a doubled timestamp.
                                                  if (!(frameless &&
                                                          m.text.isEmpty &&
                                                          !m.looksFailed) &&
                                                      !timeHere)
                                                    // read out on every bubble, drawn on a run's last
                                                    Semantics(
                                                      label: _fmtTime(m.when),
                                                      child:
                                                          const SizedBox.shrink(),
                                                    )
                                                  else if (!(frameless &&
                                                      m.text.isEmpty &&
                                                      !m.looksFailed))
                                                    Text(
                                                      _fmtTime(m.when),
                                                      style: HaloType.mono(
                                                        size: 9.5,
                                                        // out photo bubble is transparent:
                                                        // onAmber (dark) vanishes there
                                                        color:
                                                            (isOut &&
                                                                !frameless)
                                                            ? HaloColors.onAmber
                                                            : isOut
                                                            ? HaloColors.text2
                                                            : HaloColors.text3,
                                                      ),
                                                    ),
                                                  // sent tick: outgoing and delivered,
                                                  // only where the row time shows. a
                                                  // photo bubble is transparent, so it
                                                  // takes a readable colour.
                                                  // it pops in when the send ends
                                                  // with the chat open
                                                  if (isOut)
                                                    AnimatedSwitcher(
                                                      duration:
                                                          motionStill(context)
                                                          ? Duration.zero
                                                          : const Duration(
                                                              milliseconds: 260,
                                                            ),
                                                      transitionBuilder:
                                                          (
                                                            c,
                                                            a,
                                                          ) => FadeTransition(
                                                            opacity: a,
                                                            child:
                                                                ScaleTransition(
                                                                  scale: Tween(
                                                                    begin: 0.4,
                                                                    end: 1.0,
                                                                  ).animate(a),
                                                                  child: c,
                                                                ),
                                                          ),
                                                      child:
                                                          !m.pending &&
                                                              !m.looksFailed &&
                                                              !(frameless &&
                                                                  m
                                                                      .text
                                                                      .isEmpty)
                                                          ? Padding(
                                                              key:
                                                                  const ValueKey(
                                                                    'tick',
                                                                  ),
                                                              padding:
                                                                  const EdgeInsetsDirectional.only(
                                                                    start: 3,
                                                                  ),
                                                              child: TickMark(
                                                                color:
                                                                    m.mediaPath !=
                                                                        null
                                                                    ? HaloColors
                                                                          .text2
                                                                    : HaloColors
                                                                          .onAmber
                                                                          .withValues(
                                                                            alpha:
                                                                                0.7,
                                                                          ),
                                                              ),
                                                            )
                                                          : const SizedBox.shrink(
                                                              key: ValueKey(
                                                                'no-tick',
                                                              ),
                                                            ),
                                                    ),
                                                  if (m.looksFailed) ...[
                                                    const SizedBox(width: 6),
                                                    Text(
                                                      l10n.groupChatTapToRetryShown,
                                                      style: HaloType.mono(
                                                        size: 9,
                                                        color: isOut
                                                            ? HaloColors.onAmber
                                                            : HaloColors
                                                                  .roseText,
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // hangs at the bubble's bottom edge on the sender's side
                      PositionedDirectional(
                        bottom: 0,
                        end: isOut ? 10 : null,
                        start: isOut ? null : 10,
                        child: _reactionRow(context, isOut),
                      ),
                      // the ring keeps to the bubble as the room opens
                      if (ripple)
                        AnimatedPositionedDirectional(
                          duration: roomTime,
                          curve: kHouseCurve,
                          top: 0,
                          start: 0,
                          end: 0,
                          bottom: reacted ? kChipRoom : 0,
                          child: IgnorePointer(
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: const Duration(milliseconds: 820),
                              curve: Curves.easeOut,
                              builder: (context, t, child) => Opacity(
                                opacity: motionStill(context)
                                    ? 0.92
                                    : (1 - t) * 0.92,
                                child: Transform.scale(
                                  scale: motionStill(context)
                                      ? 1
                                      : 1 + t * 0.16,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadiusDirectional.only(
                                            topStart: const Radius.circular(14),
                                            topEnd: const Radius.circular(14),
                                            bottomStart: Radius.circular(
                                              isOut || !lastInRun ? 14 : 4,
                                            ),
                                            bottomEnd: Radius.circular(
                                              isOut && lastInRun ? 4 : 14,
                                            ),
                                          ),
                                      border: Border.all(
                                        color: HaloColors.amber,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  // the sending pill folds away as the tick comes in. a
                  // message some members still lack says how many have it
                  // until they all do, or how many did not get it once
                  // only those past their tries are left
                  if (isOut)
                    GrowSwap(
                      // a set of files shows each row's own ring: no pill
                      child: !m.pending || (album?.tag.files ?? false)
                          ? switch (m.reach) {
                              final r? => Padding(
                                // one key while it counts: the pill rolls
                                // its words in place instead of folding
                                key: const ValueKey('reach'),
                                padding: const EdgeInsetsDirectional.only(
                                  top: 4,
                                  end: 4,
                                ),
                                child: FileReachPill(
                                  have: r.have,
                                  of: r.of,
                                  gaveUp: r.gaveUp,
                                ),
                              ),
                              null => const SizedBox.shrink(
                                key: ValueKey('no-pill'),
                              ),
                            }
                          : Padding(
                              key: const ValueKey('pill'),
                              padding: const EdgeInsetsDirectional.only(
                                top: 4,
                                end: 4,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // a file card shows its own in its ring, a
                                  // voice note has none
                                  if (m.msgUid != null &&
                                      (m.mediaPath != null ||
                                          (m.filePath != null &&
                                              (shape != FileShape.card ||
                                                  isVoiceName(
                                                    m.fileName,
                                                  ))))) ...[
                                    SendProgressLabel(msgUid: m.msgUid!),
                                    const SizedBox(width: 6),
                                  ],
                                  SendPill(mode: _groupSendMode()),
                                ],
                              ),
                            ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // the words of a message, or of its translation in their place
  // [translated]: the words of a translation, drawn plain, as the ranges
  // were put on other words
  Widget _words(String text, bool isOut, {bool translated = false}) {
    final onAmberText = isOut && m.mediaPath == null;
    final fkey = translated ? null : _fkey;
    return Padding(
      padding: m.mediaPath != null
          ? const EdgeInsets.fromLTRB(4, 6, 4, 0)
          : EdgeInsets.zero,
      // a search marks its hits; else
      // a kryfo link is drawn as one,
      // otherwise @three-words in amber
      child: query.isNotEmpty
          ? ListenableBuilder(
              listenable: formatCache,
              builder: (context, _) {
                // a hit shows no spoiler's words
                final shown = formatCache.masked(fkey, text) ?? '';
                return Text.rich(
                  TextSpan(
                    style: withHan(_bodyStyle(isOut), shown),
                    children: searchLit(shown, query, onAmber: onAmberText),
                  ),
                  textDirection: writtenDir(shown),
                );
              },
            )
          : FormattedBody(
              fkey: fkey,
              text: text,
              style: _bodyStyle(isOut),
              onAmber: onAmberText,
              linkColor: onAmberText ? HaloColors.onAmber : HaloColors.amber,
              plain: text.contains('kryfo://')
                  ? KryfoLinkText(
                      text: text,
                      style: _bodyStyle(isOut),
                      onAmber: isOut && m.mediaPath == null,
                      linkColor: (isOut && m.mediaPath == null)
                          ? HaloColors.onAmber
                          : HaloColors.amber,
                    )
                  : Text.rich(
                      mentionRich(
                        text,
                        withHan(_bodyStyle(isOut), text),
                        accent: (isOut && m.mediaPath == null)
                            ? HaloColors.onAmber
                            : null,
                      ),
                      textDirection: writtenDir(text),
                    ),
            ),
    );
  }

  // a caption is the words of a text bubble; under a photo there is no
  // amber behind them
  TextStyle _bodyStyle(bool isOut) =>
      HaloType.message(onAmber: isOut && m.mediaPath == null, height: 1.35);

  TextStyle _quoteStyle(bool isOut) => HaloType.sans(
    size: 12.5,
    color: isOut ? HaloColors.onAmber : HaloColors.text,
    height: 1.3,
  );

  // files sent together: a row each, as each would draw alone
  Widget _fileStack(BuildContext context, AlbumRun<_GMsg> run) {
    final isOut = m.direction == 'out';
    final hold = onLongPressTile;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: FileStack(
        isOut: isOut,
        onGet: appState.downloadNow,
        onPause: appState.pauseDownload,
        rows: [
          for (final (i, x) in run.drawn.indexed)
            if (x != null)
              _stackRow(
                context,
                x,
                hold == null ? null : () => hold(context, i),
              ),
        ],
      ),
    );
  }

  FileStackRow _stackRow(BuildContext context, _GMsg x, VoidCallback? hold) {
    final isOut = x.direction == 'out';
    final path = x.filePath;
    final shape = fileShapeNow(path, x.fileName);
    final from = isOut ? null : x.senderName;
    return FileStackRow(
      id: x.msgUid ?? 'r${x.rowid}',
      name: x.fileName,
      waitUid: isOut ? null : x.msgUid,
      until: x.when.add(kFileKeptFor),
      failed: isOut && x.looksFailed,
      onRetry: onRetryRow == null ? null : () => onRetryRow!(x),
      onLongPress: hold,
      spoiler: x.spoiler,
      ready: () => path != null && shape == FileShape.video && !x.sending
          ? VideoBubble(
              key: ValueKey('vid_$path'),
              path: path,
              fileName: x.fileName!,
              width: kFilePreviewWidth,
              onOpen: () {
                onAct?.call();
                openVideo(
                  context,
                  path: path,
                  fileName: x.fileName,
                  kept: kept,
                  where: keptIn,
                );
              },
            )
          : PressScale(
              scale: 0.97,
              haptic: false,
              onTap: () {
                onAct?.call();
                if (path != null) {
                  openReceivedFile(
                    context,
                    path,
                    x.fileName,
                    kept: kept,
                    where: keptIn,
                    from: from,
                    heroTag: fileHeroTag(path, 'group'),
                  );
                }
              },
              child: fileCard(
                path,
                x.fileName,
                isOut,
                shape: shape,
                sendingUid: isOut && x.sending ? x.msgUid : null,
                onCancel: onStopRow == null ? null : () => onStopRow!(x),
                heroTag: path == null ? null : fileHeroTag(path, 'group'),
                from: from,
                when: x.when,
                kept: kept,
                glance: known,
                queued: true,
                failed: x.failed,
              ),
            ),
    );
  }

  // no bubble: the sticker alone, its time in a pill
  // the album's grid: a tile a place, each opening the viewer at itself.
  // the time sits in the corner the reaction chip leaves free
  Widget _grid(BuildContext context, AlbumRun<_GMsg> run) {
    final shown = run.drawn;
    final hold = onLongPressTile;
    final isOut = m.direction == 'out';
    return AlbumGrid(
      tiles: [
        for (final x in shown)
          x == null
              ? null
              : AlbumTile(
                  path: x.mediaPath ?? x.filePath,
                  video: x.mediaPath == null && x.filePath != null,
                  lost:
                      !x.preparing && x.mediaPath == null && x.filePath == null,
                  sendingUid: isOut && x.sending ? x.msgUid : null,
                  waitUid: x.direction == 'in' && fileWaitOf(x.msgUid) != null
                      ? x.msgUid
                      : null,
                ),
      ],
      width: 260,
      captioned: m.text.isNotEmpty,
      stamp: m.text.isEmpty && !m.failed ? _groupStamp(m) : null,
      // the reaction chip hangs at the end on ours, the start on theirs
      stampAtStart: isOut,
      onOpen: (i) {
        onAct?.call();
        final held = i < shown.length ? shown[i] : null;
        if (held != null && (openMedia?.call(context, held, null) ?? false)) {
          return;
        }
        // one still to come has nothing to show yet
        String? here(_GMsg? x) => x == null || fileWaitOf(x.msgUid) != null
            ? null
            : x.mediaPath ?? x.filePath;
        final items = <AlbumItem>[
          for (final x in shown)
            if (here(x) case final p?)
              AlbumItem(p, video: x!.mediaPath == null, fileName: x.fileName),
        ];
        final paths = [for (final x in shown) here(x)];
        final start = albumOpenAt(paths, i);
        if (start != null) openAlbum(context, items, start: start);
      },
      onGet: appState.downloadNow,
      onPause: appState.pauseDownload,
      onLongPress: hold == null ? null : (i) => hold(context, i),
    );
  }

  Widget _sticker(StickerWire st) {
    final isOut = m.direction == 'out';
    final quoted = quotedText;
    final burn = m.burnLeftMs;
    return StickerBubble(
      wire: st,
      emoji: m.text,
      isOut: isOut,
      seed: m.msgUid ?? '',
      budget: stickers,
      order: stickerOrder,
      arriving: arriving,
      landing: landing,
      onTap: onRetry,
      quote: quoted == null
          ? null
          : StickerQuoteCard(
              author: quotedAuthor,
              text: quoted,
              sticker: quotedSticker,
              onTap: onReplyTap,
            ),
      stamp: StickerStamp(
        time: _fmtTime(m.when),
        sent: isOut && !m.pending && !m.looksFailed,
        burn: burn == null ? null : burnLeft(burn),
        burnWaits: m.burnWaits,
        alert: m.looksFailed ? l10n.groupChatTapToRetryShown : null,
        alertColor: HaloColors.rose,
      ),
    );
  }

  // what a photo, video, album, sticker or poll is drawn at, so the cap
  // never squeezes it on a narrow screen
  double _ownWidth(bool isVideo) {
    if (album != null) return 260;
    if (m.sticker != null) return kStickerBubble;
    if (m.poll != null) return 220;
    if (m.mediaPath != null || isVideo) return 240;
    return 0;
  }

  Widget _pollCard() {
    final isOut = m.direction == 'out';
    return PollCard(
      key: ValueKey('poll_${m.msgUid}'),
      question: m.text,
      poll: m.poll!,
      votes: m.votes,
      me: me,
      mine: isOut,
      isOut: isOut,
      onVote: (c) => onVote?.call(c),
      onClose: isOut ? onClosePoll : null,
      nameOf: nameOf ?? (id) => id,
      // their own chosen faces, and this phone's for its own vote
      faceOf: (id) => id == me ? appState.myAvatar : faceOf?.call(id),
      burn: m.burnLeftMs == null
          ? null
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: HaloColors.amberSoft,
                borderRadius: BorderRadius.circular(4),
              ),
              // the flame low while the clock waits, as on a bubble
              child: _burnPill(
                m.burnLeftMs!,
                waits: m.burnWaits,
                color: HaloColors.amber,
              ),
            ),
      stamp: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _fmtTime(m.when),
            style: HaloType.mono(size: 9.5, color: HaloColors.text),
          ),
          if (isOut && !m.pending && !m.looksFailed) ...[
            const SizedBox(width: 3),
            TickMark(color: HaloColors.amberText),
          ],
          if (m.looksFailed) ...[
            const SizedBox(width: 6),
            Text(
              l10n.groupChatTapToRetryShown,
              style: HaloType.mono(size: 9, color: HaloColors.roseText),
            ),
          ],
        ],
      ),
    );
  }

  PrivacyMode _groupSendMode() =>
      appState.sendMode == 'private' ? PrivacyMode.private : PrivacyMode.fast;

  List<Widget> _buildReactionChips(_GMsg m) {
    final counts = <String, int>{};
    for (final emoji in m.reactions.values) {
      counts[emoji] = (counts[emoji] ?? 0) + 1;
    }
    final selfEmoji = m.reactions[''];
    final react = onReact;
    return [
      for (final e in counts.entries)
        ReactionChip(
          key: ValueKey(e.key),
          emoji: e.key,
          count: e.value,
          mine: e.key == selfEmoji,
          popKey: '${m.msgUid}:${e.key}',
          onTap: react == null ? null : () => react(e.key),
        ),
    ];
  }

  // the chips under the bubble, as in a chat: the last one to go scales back
  // out, a fade alone when the phone asks for no movement
  Widget _reactionRow(BuildContext context, bool isOut) {
    final still = motionStill(context);
    final reacted = m.reactions.isNotEmpty;
    return AnimatedSwitcher(
      duration: Duration(milliseconds: still ? 150 : 200),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      // a new row springs its own chips in: only the way out is drawn here
      transitionBuilder: (c, a) {
        if (c.key != const ValueKey('chips') || reacted) return c;
        final fade = FadeTransition(opacity: a, child: c);
        return still ? fade : ScaleTransition(scale: a, child: fade);
      },
      layoutBuilder: (top, gone) => Stack(
        clipBehavior: Clip.none,
        alignment: isOut
            ? AlignmentDirectional.bottomEnd
            : AlignmentDirectional.bottomStart,
        children: [...gone, ?top],
      ),
      child: !reacted
          ? const SizedBox.shrink(key: ValueKey('no-chips'))
          : ReactionChipWrap(
              key: const ValueKey('chips'),
              spacing: 3,
              children: _buildReactionChips(m),
            ),
    );
  }

  String _fmtTime(DateTime t) => hourMinute(t);

  // the flame and what is left, the flame low while the clock waits
  Widget _burnPill(int left, {required bool waits, required Color color}) =>
      BurnLine(burnLeft(left), waits: waits, color: color);
}

// a photo whose file is gone: a quiet tile in the bubble's place
class _MissingPhoto extends StatelessWidget {
  const _MissingPhoto();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 120,
      color: HaloColors.surface2,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.image_not_supported_outlined,
            size: 26,
            color: HaloColors.text3,
          ),
          const SizedBox(height: 6),
          Text(
            l10n.chatPhotoUnavailable,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: HaloType.mono(size: 11, color: HaloColors.text),
          ),
        ],
      ),
    );
  }
}

// the line in a group a linked computer had this phone make, and a way to
// close it
class _MadeFromLine extends StatelessWidget {
  final String line;
  final VoidCallback onClose;
  const _MadeFromLine({super.key, required this.line, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 2),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 4, 4, 4),
      decoration: BoxDecoration(
        color: HaloColors.amber.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: HaloColors.amber.withValues(alpha: 0.3),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.computer_outlined, size: 15, color: HaloColors.amber),
          const SizedBox(width: 9),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                line,
                style: HaloType.sans(
                  size: 12.5,
                  color: HaloColors.text,
                  height: 1.4,
                ),
              ),
            ),
          ),
          Semantics(
            button: true,
            label: l10n.commonClose,
            child: PressScale(
              onTap: onClose,
              child: Container(
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                alignment: Alignment.center,
                color: Colors.transparent,
                child: Icon(
                  Icons.close_rounded,
                  size: 16,
                  color: HaloColors.text2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// the line in a group whose admin "this isn't them" took off this phone:
// nothing it changes reaches here, and the way out
class _AdminGoneLine extends StatelessWidget {
  final VoidCallback? onLeave;
  const _AdminGoneLine({required this.onLeave});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 2),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 4, 4, 4),
      decoration: BoxDecoration(
        color: HaloColors.rose.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: HaloColors.rose.withValues(alpha: 0.3),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.gpp_bad_outlined, size: 15, color: HaloColors.rose),
          const SizedBox(width: 9),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                l10n.groupAdminGoneLineShown,
                style: HaloType.sans(
                  size: 12.5,
                  color: HaloColors.text,
                  height: 1.4,
                ),
              ),
            ),
          ),
          if (onLeave != null)
            Semantics(
              button: true,
              child: PressScale(
                onTap: onLeave,
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 44,
                    minHeight: 44,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.center,
                  color: Colors.transparent,
                  child: Text(
                    l10n.groupInfoLeave,
                    style: HaloType.sans(
                      size: 13,
                      weight: FontWeight.w600,
                      color: HaloColors.roseText,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
