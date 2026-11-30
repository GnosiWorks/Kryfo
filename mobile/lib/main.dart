// SPDX-License-Identifier: GPL-3.0-or-later

import 'dart:async';
import 'accept_wait.dart' show noteAcceptWait;
import 'device_sessions.dart' show DeviceSessions, kOwnDevices;
import 'devices/device_receive.dart';
import 'devices/device_send.dart';
import 'devices/device_state.dart';
import 'devices/device_store.dart';
import 'devices/history_export.dart'
    show
        HistoryChatRef,
        HistoryNotHere,
        HistoryOutgoing,
        exportHistory,
        kHistoryContactCols,
        kHistoryGroupCols;
import 'devices/history_ffi.dart' show historyHex;
import 'devices/history_files.dart' show historyFilesComing;
import 'devices/history_link.dart';
import 'devices/history_open.dart' show endHistoryCopies;
import 'devices/link_calls.dart' show EngineLinkCalls;
import 'devices/link_flow.dart';
import 'devices/own_answer.dart';
import 'devices/own_ask.dart';
import 'devices/own_device_store.dart';
import 'devices/own_gone.dart';
import 'devices/own_sync.dart';
import 'devices/own_unlink.dart';
import 'devices/linked_lock.dart';
import 'devices/link_check.dart';
import 'devices/own_devices.dart'
    show DecoyDevices, DeviceKind, LinkHistory, OwnDevices, kMaxLinkedDevices;
import 'photo_blur.dart' show makeBlurSoon;
import 'picture_lock.dart' show capPictureCache, lockStep;
import 'secure_store.dart';
import 'share_targets.dart' show shareTargets;
import 'desktop/desk_catch_up.dart';
import 'desktop/desk_frames.dart' show deskRunApp;
import 'desktop/desktop_trace.dart' as desk_trace;
import 'desktop/desktop_mode.dart'
    show
        blockAiDefaultHere,
        computerLock,
        containerClosed,
        containerOpened,
        containerSettled,
        keepComputerDecoyNote,
        kComputerDecoyNote,
        deskQuitting,
        onDesktop,
        shotsHonouredHere,
        startEngineIn,
        takeDeskLaunchLink,
        withNativeFiles;
import 'store.dart' show kPlayBuild, playBuild;
import 'wide/wide_pane.dart' show chatNavigator, chatPush, deskPush, widePane;
import 'widgets/covered_rebuild.dart';
import 'widgets/boot_failed.dart';
import 'widgets/ease_size.dart';
import 'widgets/fade_over.dart';
import 'widgets/once_told.dart' show OnceTold, kBackupTipTold;
import 'widgets/tor_boot_splash.dart';
import 'widgets/tor_wait_line.dart';
import 'widgets/theme_refresh.dart';
import 'widgets/wall_images.dart';
import 'dart:convert';
import 'dart:math';
import 'package:ed25519_edwards/ed25519_edwards.dart' as ed;
import 'package:crypto/crypto.dart';
import 'dart:ffi';
import 'dart:io';
import 'clean_media.dart' show kSaveCopies;
import 'conn_check.dart' show connTrail;
import 'onion_seal.dart'
    show EngineOnionHold, dropSealedOnion, startWithSealedOnion;
import 'shred.dart';
import 'soak_log.dart';
import 'heal.dart';
import 'identities.dart';
import 'invites.dart';
import 'album.dart' show AlbumTag, albumGoneUid, albumInWindow, albumItemBurnAt;
export 'shred.dart' show shredFile, shredTree;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'image_strip.dart'
    show cleanSavedPhoto, photoToSendOffUi, pictureExt, pictureKind;
import 'picture_gate.dart' show kindMayDecode, pictureHeadOf;
import 'package:path_provider/path_provider.dart';
import 'notifications.dart';
import 'orientation.dart' show OrientationAsk, askAppOrientations, tabletsTurn;
import 'backup.dart'
    show
        backupRunning,
        identityReplaced,
        finishHeldRestores,
        heldRestoresBeforeOpen,
        outOfSpace,
        restoreRunning,
        sweepBackupLeftovers;
import 'picked.dart'
    show dropPickerCopies, sweepFilePickerCopies, sweepPickerLeftovers;
import 'package:qr_flutter/qr_flutter.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'phone_seal.dart' show fileKeyOf, openPhoneSeal;
import 'theme.dart';
import 'wipe.dart';
import 'group_end.dart';
import 'group_photo.dart';
import 'group_shots.dart';
import 'group_media_send.dart';
import 'media_names.dart' show mediaNamesAtOpen;
import 'media_progress.dart';
import 'media_trace.dart' show traceCode;
import 'transfers.dart';
import 'translate/downloads.dart' show ModelDownloads;
import 'transfer_note.dart';
import 'media_send.dart';
import 'msg_order.dart';
import 'send_order.dart';
import 'media_resend.dart';
import 'cover_traffic.dart';
import 'delivery_mode.dart';
import 'bridge_mode.dart';
import 'screens/bridges_screen.dart' show BridgesScreen;
import 'offline_gate.dart';
import 'in_front.dart';
import 'reopen.dart';
import 'link_view.dart';
import 'pill_fit.dart';
import 'app_icon.dart' show appFaceNow, readAppFace;
import 'screens/icon_screen.dart' show sayFaceChanged;
import 'pill_grace.dart';
import 'tor_valve.dart';
import 'auto_restart.dart';
import 'drafts.dart'
    show
        Draft,
        DraftRows,
        DraftsOnPause,
        KeptDraft,
        dropDraft,
        forgetDraft,
        forgetDrafts,
        holdDraftsOf,
        restartKeepingDrafts,
        restoreKeptDrafts,
        settleDrafts,
        sweepDrafts,
        writeDraftNow;
import 'google_push.dart';
import 'tips/tip_jar.dart' show TipJar;
import 'helper_delivery.dart';
import 'helper_push.dart';
import 'screens/notifications_screen.dart';
import 'screens/home_screen.dart';
import 'screens/new_group_screen.dart';
import 'screens/room_create_sheet.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'screens/group_chat_screen.dart';
import 'screens/requests_screen.dart' show RequestsScreen, backToRequests;
import 'screens/chat_door.dart' show openChatAt;
import 'screens/chat_screen.dart';
import 'screens/dev_about_sheet.dart' show devChatRoute;
import 'devchat/dev_start.dart' show DevCardOld, DevKeyCheckFailed, DevStart;
import 'screens/pair_code_screen.dart';
import 'screens/scan_screen.dart';
import 'screens/modes_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/my_kryfo_screen.dart';
import 'screens/onboarding_screen.dart';
import 'share_offline/desk/desk_screens.dart' show openDeskShare;
import 'share_offline/share_pick_screen.dart'
    show openShareKryfo, shareReady, warmSharePack;
import 'share_offline/receiver_check_screen.dart'
    show ReceiverCheck, ReceiverCheckScreen, decideReceiverCheck, receiverCheck;
import 'contact_card.dart' show sweepCardLeftovers;
import 'contact_name.dart' show contactHandles;
import 'old_display_name.dart' show dropOldDisplayName;
import 'container.dart';
import 'lock_state.dart';
import 'app_shell.dart';
import 'lock_guard.dart';
import 'pin_shield.dart';
import 'lock_layer.dart';
import 'screens/lock_screen.dart';
import 'screens/lock_setup_screen.dart';
import 'screens/moved_screen.dart';
import 'screens/unlinked_screen.dart';
import 'screens/restore_screen.dart' show RestoreScreen;
import 'pin_gate.dart';
import 'widgets/pins.dart' show kMaxPins;
import 'push_mode.dart';
import 'quiet_wait.dart';
import 'intro_prefs.dart';
import 'scam_prefs.dart';
import 'scam_shield.dart';
import 'rooms.dart';
import 'outbox.dart';
import 'supporter.dart';
import 'chat_shots.dart';
import 'clear_chat.dart';
import 'message_envelope.dart';
import 'request_name.dart';
import 'polls.dart';
import 'file_kind.dart' show extOf, nameSaysPicture;
import 'open_file.dart' show nameSaysVideo, shareGoesWithLock;
import 'files_index.dart';
import 'search.dart';
import 'search_bench.dart';
import 'session.dart';
import 'router.dart';
import 'vault_life.dart';
import 'voice_choice.dart';
import 'zip_glance.dart' show zipGlanced, zipGlanceOf;
import 'voice_format.dart';
import 'file_drop.dart';
import 'drop_seal_open.dart'
    show
        HeldBadChunk,
        HeldIn,
        HeldNotTheFile,
        HeldNotWritten,
        kDropSealed,
        openHeldInto;
import 'share_offline/app_file.dart';
import 'tools/tools_bridge.dart' show ToolsBridge;
import 'devchat/dev_chat.dart';
import 'devchat/dev_frame.dart' show DevSelf, devInFrame;
import 'devchat/dev_gate.dart';
import 'devchat/dev_key.dart';
import 'devchat/dev_lane.dart';
import 'devchat/support.dart';
import 'screens/support_screen.dart' show askMoveIntoChats, openSupportTap;
import 'stickers/sticker_pack.dart' show StickerLibrary;
import 'stickers/sticker_wire.dart' show StickerWire, stickerText;
import 'widgets/in_app_banner.dart';
import 'widgets/motion.dart';
import 'widgets/text_ground.dart' show AppTextGround;
import 'pair_flow.dart';
import 'widgets/kryfo_link_text.dart'
    show addScanned, askTakeNameSheet, takeOutsideLink, takeOwnLink;
import 'signal_ffi/kryfo_signal.dart';
import 'package:app_links/app_links.dart';
import 'signal_session.dart';
import 'signal_stores.dart' show kDevSignalPrefix, onPeerKeyChanged;
import 'dart:isolate';
import 'dlog.dart';
import 'read_burn.dart'
    show burnCameAt, burnStartBy, burnWaitsRow, burnWaitsSql, kBurnSkew;
import 'restore_undo.dart';
import 'stranger_gate.dart';
import 'first_contact.dart';
import 'text_send.dart' show kSendBlocked;
import 'route_merge.dart';
import 'relay_lists.dart' show relayListFor;
import 'mentions.dart';
import 'gifs/gif_source.dart' show sweepGifParts;
import 'notes_export.dart' show dropNotesExports, sweepNotesExports;
import 'handle_lookup.dart';
import 'find_name.dart' show exactByUrl, lookupExact;
import 'screens/find_name_sheet.dart' show FindNameSheet;
import 'handle_search.dart'
    show PeopleError, PublicHandle, kRegistryNotReached, peoplePostForTest;
import 'invite_share.dart' show kryfoInviteOf;
import 'handle_repoint.dart';
import 'widgets/sheet_handle.dart';
import 'widgets/halo_sheet.dart';
import 'widgets/owned_text.dart';
import 'bidi_safe.dart';
import 'engine_strings.dart';
import 'net_detail.dart';
import 'relay_poll.dart';
import 'l10n/l10n.dart';
import 'l10n/numbers.dart';
import 'l10n/app_locale.dart';
import 'native_libs.dart';
import 'widgets/shift_tap_guard.dart';
import 'wire_pad.dart';
import 'twin_triggers.dart';
import 'typing.dart';
import 'caps_ask.dart';
import 'profile_photo.dart';
import 'my_name.dart';
import 'reactions/react_hooks.dart';
import 'format/format_store.dart' show hookFormatWire;
import 'format/format_rows.dart' show maskSpoilerRows;
import 'format/format_spans.dart' show formatKey, formatChatOf, maskSpoilers;

part 'app/arrivals.dart';
part 'app/boot.dart';
part 'app/database.dart';
part 'app/database_blocks.dart';
part 'app/database_chat_settings.dart';
part 'app/database_contacts.dart';
part 'app/database_deletes.dart';
part 'app/database_drafts.dart';
part 'app/database_files.dart';
part 'app/database_group_shots.dart';
part 'app/database_first_contact.dart';
part 'app/database_group_owed.dart';
part 'app/database_groups.dart';
part 'app/database_media.dart';
part 'app/database_messages.dart';
part 'app/database_notifications.dart';
part 'app/database_outbox.dart';
part 'app/database_own_words.dart';
part 'app/database_photos.dart';
part 'app/database_names.dart';
part 'app/database_group_photos.dart';
part 'app/database_polls.dart';
part 'app/database_rooms.dart';
part 'app/database_search.dart';
part 'app/dev_screen.dart';
part 'app/devices_answer_app.dart';
part 'app/devices_ask_app.dart';
part 'app/devices_app.dart';
part 'app/devices_check_app.dart';
part 'app/devices_group_photo_app.dart';
part 'app/devices_inbox_app.dart';
part 'app/devices_own_app.dart';
part 'app/devices_receive_app.dart';
part 'app/devices_send_app.dart';
part 'app/devices_unlink_app.dart';
part 'app/devices_vault_app.dart';
part 'app/link_app.dart';
part 'app/notes_own_app.dart';
part 'app/history_app.dart';
part 'app/engine.dart';
part 'app/files.dart';
part 'app/gates.dart';
part 'app/group_hellos.dart';
part 'app/groups.dart';
part 'app/links.dart';
part 'app/old_peers.dart';
part 'app/invites_app.dart';
part 'app/pair_codes_app.dart';
part 'app/pairs.dart';
part 'app/pq_restart.dart';
part 'app/routing.dart';
part 'app/sending.dart';
part 'app/shell.dart';
part 'app/signal.dart';
part 'app/door.dart';
part 'app/state.dart';
part 'app/state_arrivals.dart';
part 'app/state_bench.dart';
part 'app/state_soak.dart';
part 'app/state_boot.dart';
part 'app/state_bridges.dart';
part 'app/state_clear.dart';
part 'app/state_contacts.dart';
part 'app/state_delivery.dart';
part 'app/state_devchat.dart';
part 'app/state_group_lanes.dart';
part 'app/state_groups.dart';
part 'app/state_group_shots.dart';
part 'app/state_heal.dart';
part 'app/state_identity.dart';
part 'app/state_messages.dart';
part 'app/state_outbox.dart';
part 'app/state_pairing.dart';
part 'app/state_photos.dart';
part 'app/state_names.dart';
part 'app/state_group_photos.dart';
part 'app/state_prefs.dart';
part 'app/state_profile.dart';
part 'app/state_receive.dart';
part 'app/state_refresh.dart';
part 'app/state_rooms.dart';
part 'app/state_route.dart';
part 'app/state_screen.dart';
part 'app/state_typing.dart';
part 'app/state_search.dart';
part 'app/state_session.dart';
part 'app/state_vault.dart';
part 'app/state_voice.dart';
part 'app/state_files.dart';

Future<void> _numberedNames() async {
  try {
    await moveToNumberedNames((await getApplicationDocumentsDirectory()).path);
  } catch (e) {
    dlog('names: not moved (${e.runtimeType})');
  }
}

void main() async {
  dlog('launch main');
  WidgetsFlutterBinding.ensureInitialized();
  quietUncaught();
  capPictureCache();
  // the media folders sealed before anything reads or writes them
  await openPhoneSeal();
  // the names from before the numbers, before anything opens a database
  await _numberedNames();
  // a key saved for someone that is not the one held before: open pages that
  // show it read again
  onPeerKeyChanged = appState.keyChanged;
  // a toast shown while the lock is up waits for it to lift
  haloWhenOpen = (act) => lockGuard.afterUnlock(act);
  // toasts live in the root overlay, over every route and sheet
  haloToastOverlay = () => rootNavKey.currentState?.overlay;
  // a banner for another chat drops there too, and opens it as its
  // notification would; it goes with the toasts when the lock comes up
  bannerOverlay = () => rootNavKey.currentState?.overlay;
  bannerOpens = (chat) =>
      lockGuard.afterUnlock(() => openNotifChat(chat, null), key: 'chat:$chat');
  haloClearBanner = clearInAppBanner;
  // a message's formatting rides its retries too
  hookFormatWire();
  // an unlock opens its session under the lock screen, before it lifts
  lockState.onOutcome = appState.sessionFor;
  lockState.sessionsReady = appState.containersReady;
  lockState.picksDropped = dropPickerCopies;
  identityReplaced = appState.mainKeysReplaced;
  // what a hidden chat or the decoy shares goes with the next lock
  shareGoesWithLock = () => sessionQuiet || session.vault != null;
  clipGoesWithLock = () => sessionQuiet || session.vault != null;
  // a restore cut short is finished before the lock reads its table, the
  // leftovers go or a database opens. one that fails stops those instead:
  // the lock and the start try it again
  lockState.settleFirst = finishHeldRestores;
  try {
    await finishHeldRestores();
  } catch (e) {
    dlog('launch: a restore not finished (${e.runtimeType})');
  }
  unawaited(_sweepNotesAtLaunch());
  unawaited(_sweepPlaintextLeftovers());
  // what a backup or a restore cut short left, before either can run again
  unawaited(sweepBackupLeftovers());
  // a phone stays upright, a tablet turns: asked once the screen has a size,
  // and again when it changes (a fold). not awaited: with no activity
  // attached the call never answers
  tabletsTurn = Platform.isAndroid && !onDesktop;
  askAppOrientations();
  WidgetsBinding.instance.addObserver(const OrientationAsk());
  // drawn under the bars on android 10 to 14 too, as 15 and later force.
  // older versions ignore it. android keeps this on the screen, which the
  // engine outlives: asked before one was attached, or of one since
  // replaced, it is lost, so it is asked again on every return
  unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
  WidgetsBinding.instance.addObserver(_underBars);
  // a draft waiting to be written goes down before android may stop us
  WidgetsBinding.instance.addObserver(const DraftsOnPause());
  // the periodic job knocks here every fifteen minutes. registered before
  // anything that could fail, and whether or not a screen is attached:
  // after a kill the system restarts the process for the service or the
  // job, and this handler is what is there to answer.
  const MethodChannel('halo/job').setMethodCallHandler((call) async {
    if (call.method != 'drain') return null;
    dlog('job: drain asked');
    appState.noteJobRun();
    final args = call.arguments;
    final ago = args is Map ? args['ago'] : null;
    // a knock from the helper app, or the timer: the same check-in, locked,
    // in a decoy or not
    final why = args is Map && args['why'] == 'push' ? 'push' : 'job';
    return appState.drainNow(
      serviceUp: args is Map && args['up'] == true,
      jobAgo: ago is int ? Duration(milliseconds: ago) : null,
      why: why,
    );
  });
  // debug and profile builds: the reliability harness's sender (state_bench)
  benchListen();
  // and the 48 h test's autopilot, only with its file there (state_soak)
  if (!kReleaseMode) unawaited(soakStart());
  // the language, before anything says a word: the first frame, or a
  // notification from a process the job started
  await loadAppLocale();
  // the theme pref sits in secure storage, and the first read on a new phone
  // creates the keystore key, which takes seconds. the splash paints dark
  // first. started before the window check so a headless start loads it too.
  unawaited(
    appState.loadThemePref().then((_) {
      if (HaloColors.isLight || HaloColors.accent != HaloAccent.yellow) {
        themeRevision.value++;
      }
    }),
  );
  // which icon the home screen shows, before the first frame, while the
  // theme's read runs: the pin pad's wordmark and the app switcher's title
  // follow it. a short wait at most
  try {
    await readAppFace().timeout(const Duration(milliseconds: 300));
  } catch (_) {
    // read on in the background; the title follows once it is
  }
  if (PlatformDispatcher.instance.implicitView == null) {
    dlog('launch headless');
    // no window: the service or the job brought the process back, and
    // runApp would throw without a view. only an engine with something to
    // serve boots here: samsung relaunches a recently used app's process
    // right after its data is cleared, and booting then would make a fresh
    // identity out of a panic wipe. the rest waits for a window.
    unawaited(() async {
      if (await _hasLocalData()) {
        await appState.boot();
      } else {
        dlog('launch headless with nothing here, waiting for a window');
      }
    }());
    Timer.periodic(const Duration(milliseconds: 400), (t) {
      if (PlatformDispatcher.instance.implicitView == null) return;
      t.cancel();
      dlog('launch window arrived');
      WidgetsBinding.instance.addObserver(lockBack);
      onDesktop ? deskRunApp(const HaloApp()) : runApp(const HaloApp());
      WidgetsBinding.instance.addPostFrameCallback((_) => _openFromNotif());
    });
    return;
  }
  WidgetsBinding.instance.addPostFrameCallback((_) => dlog('launch frame'));
  // before runApp, so it is asked about back before the app's navigator
  WidgetsBinding.instance.addObserver(lockBack);
  // desktop: a frame once the app replaces the lock screen's root
  onDesktop ? deskRunApp(const HaloApp()) : runApp(const HaloApp());
  dlog('launch runApp returned');
  // cold-start: if launched from a notification tap, open the chat
  // after the first frame so rootNavKey has a navigator.
  WidgetsBinding.instance.addPostFrameCallback((_) => _openFromNotif());
}

final _underBars = _UnderBars();

class _UnderBars with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
  }
}

final themeRevision = ValueNotifier<int>(0);

class HaloApp extends StatelessWidget {
  const HaloApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ThemeRefresh(
      revision: themeRevision,
      child: ListenableBuilder(
        listenable: Listenable.merge([
          themeRevision,
          localeRevision,
          navRevision,
        ]),
        builder: (context, _) => FacedShell(
          builder: (face, label) => haloAppShell(
            navigatorKey: rootNavKey,
            locale: l10nLocale,
            face: face,
            faceLabel: label,
            // the house text style under every entry and raw route too
            lock: (navigator) =>
                _LockGate(child: AppTextGround(child: navigator)),
            home: _LocaleScope(child: _OnboardingGate(child: RootShell())),
          ),
        ),
      ),
    );
  }
}

// true when the phone asks for reduced motion. widgets check this before
// running anything decorative.
bool reduceMotion(BuildContext c) => MediaQuery.of(c).disableAnimations;
