// SPDX-License-Identifier: GPL-3.0-or-later
// what goes into a chat, in one sheet: photos and videos from the phone's
// own picker, files from its file browser, and files already in kryfo's
// chats. each pick is numbered in the order it was chosen, a caption goes
// with them, and "Send as file" sends photos and videos as they are, in
// full quality. every send is cleaned of what the camera wrote, as always.
// the pickers' copies are let go with the sheet, sent or not, and the lock
// closes it
import 'dart:async';
import 'dart:math' as math;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../dlog.dart';
import '../file_kind.dart';
import '../l10n/dates.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../lock_guard.dart' show LockGuard, lockGuard;
import '../theme.dart';
import 'ease_size.dart';
import 'file_badge.dart';
import 'file_bubble.dart' show fileNameDir;
import 'halo_sheet.dart';
import 'halo_switch.dart';
import 'media_bubbles.dart' show humanFileSize, splitFileName;
import 'motion.dart' show kHouseCurve, motionStill;
import 'pictures_gate.dart' show PicturesGate;
import 'pill_tabs.dart';
import 'press_scale.dart';
import 'sheet_handle.dart';
import 'send_tray.dart';
import 'confirm_sheet.dart' show showConfirmSheet, showInputSheet;
import '../file_drop.dart' show kFreeFileBytes;
import '../open_file.dart' show VideoInfo, videoInfoFor, videoLength;
import '../photo_quality.dart';
import '../sent_name.dart' show nameIsOnlyId;
import '../video_shrink.dart' show videoShrinkHere, videoSizeAbout;
import '../photo_sizes.dart';
import 'photo_quality_pick.dart';

enum SendTab { gallery, files, recent }

/// whether the send lane cleans a pick's file, read from its bytes as the
/// lane reads it
@visibleForTesting
Future<bool> Function(String path, String name) trayCleans = sendLaneCleans;

/// one thing that may go: a pick's copy or a file already in a chat
class SendPick {
  final String path;
  final String name;
  final int size;
  final DateTime? when;
  // a photo or a video from the gallery: goes through the photo preview
  // unless it is sent as a file
  final bool media;
  final bool video;
  final SendTab from;
  // lets the pick's copy go; null for a file kryfo keeps itself
  final Future<void> Function()? release;
  // what the picker gave, for the photo preview
  final Object? source;

  /// the same pick under another name: what the person typed for it
  SendPick named(String to) => SendPick(
    path: path,
    name: to,
    size: size,
    from: from,
    when: when,
    media: media,
    video: video,
    release: release,
    source: source,
  );

  const SendPick({
    required this.path,
    required this.name,
    required this.size,
    required this.from,
    this.when,
    this.media = false,
    this.video = false,
    this.release,
    this.source,
  });
}

class SendSheetResult {
  final List<SendPick> picks;
  final bool asFiles;
  final String caption;
  // the photos marked as spoilers, by their path: blurred until tapped
  final Set<String> spoilers;
  // the size the photos go at; the setting when null
  final PhotoQuality? quality;
  // what each pick weighs as it goes, by its path: a video made smaller
  // is its guess
  final Map<String, int> goesAs;
  const SendSheetResult(
    this.picks, {
    this.asFiles = false,
    this.caption = '',
    this.spoilers = const {},
    this.quality,
    this.goesAs = const {},
  });

  /// what goes through the photo preview, in order
  List<SendPick> get media => asFiles
      ? const []
      : [
          for (final p in picks)
            if (p.media) p,
        ];

  /// what goes as files, in order
  List<SendPick> get files => [
    for (final p in picks)
      if (asFiles || !p.media) p,
  ];

  /// what goes, in the order picked. one send is one bubble: only photos
  /// and videos go as an album, anything with a file in it goes as one
  /// set, its photos rows inside it. the caption goes once
  List<({bool media, List<SendPick> picks})> get runs {
    if (picks.isEmpty) return const [];
    final media = !asFiles && picks.every((p) => p.media);
    return [
      (media: media, picks: [...picks]),
    ];
  }

  /// every pick's size together: the tray's total, which its time over tor
  /// and the question before a big send are both of
  int get total => picks.fold(0, (a, p) => a + (goesAs[p.path] ?? p.size));

  /// the copies let go, once the chat is done with them
  Future<void> release() async {
    for (final p in picks) {
      await p.release?.call();
    }
  }
}

// a gif picked as a file goes as the gif it is, moving, as one from the
// gallery or the gif picker does
const _photoExts = {'.jpg', '.jpeg', '.png', '.webp', '.heic', '.heif', '.gif'};

/// [p] as the photo it is, when it was picked as a file
SendPick asPhotoPick(SendPick p) {
  if (p.media) return p;
  final n = p.name.toLowerCase();
  final dot = n.lastIndexOf('.');
  if (dot < 0 || !_photoExts.contains(n.substring(dot))) return p;
  return SendPick(
    path: p.path,
    name: p.name,
    size: p.size,
    from: p.from,
    when: p.when,
    media: true,
    release: p.release,
    source: p.source,
  );
}

/// a quick way in from the gallery tab: the camera, a gif
class SendShortcut {
  final Widget Function(Color color) icon;
  final String label;
  final Color tint;
  final VoidCallback onTap;
  const SendShortcut(this.icon, this.label, this.tint, this.onTap);
}

@visibleForTesting
LockGuard sendSheetGuard = lockGuard;

/// the guess of how big the photos are at each quality, fixed by the tests
@visibleForTesting
Future<Map<PhotoQuality, int>> Function(List<SizedPhoto> photos)
sendSheetSizes = guessSizes;

/// the clock the day lines read, fixed by the goldens
@visibleForTesting
DateTime Function() sendSheetNow = DateTime.now;

/// the sheet, up over the chat [to]. null when it was closed without a send
Future<SendSheetResult?> showSendSheet(
  BuildContext context, {
  required String to,
  required Future<List<SendPick>> Function() pickGallery,
  required Future<List<SendPick>> Function() pickFiles,
  required Future<List<SendPick>> Function() recent,
  // the phone's own gallery app, for a photo the picker cannot load
  Future<List<SendPick>> Function()? pickPhoneGallery,
  List<SendShortcut> shortcuts = const [],
  SendTab start = SendTab.gallery,
  // the gallery tab's name: "Pictures" on a computer
  String? galleryLabel,
  // the most one file may be, for the tray's line
  int most = kFreeFileBytes,
  // photos may be marked spoilers: every phone on the other end blurs one
  bool spoilers = false,
  // a pick past [most]: their phone is asked for its list, true when it
  // was; [mostAgain] reads the limit again after
  Future<bool> Function(int bytes)? askBigger,
  Future<int> Function()? mostAgain,
}) {
  HapticFeedback.selectionClick();
  return showHaloSheet<SendSheetResult>(
    context,
    scroll: true,
    builder: (ctx) => SendSheet(
      to: to,
      pickGallery: pickGallery,
      pickFiles: pickFiles,
      recent: recent,
      pickPhoneGallery: pickPhoneGallery,
      shortcuts: shortcuts,
      start: start,
      galleryLabel: galleryLabel,
      most: most,
      spoilers: spoilers,
      askBigger: askBigger,
      mostAgain: mostAgain,
    ),
  );
}

class SendSheet extends StatefulWidget {
  final String to;
  final Future<List<SendPick>> Function() pickGallery;
  final Future<List<SendPick>> Function() pickFiles;
  final Future<List<SendPick>> Function() recent;
  final Future<List<SendPick>> Function()? pickPhoneGallery;
  final List<SendShortcut> shortcuts;
  final SendTab start;
  final String? galleryLabel;
  final int most;
  final bool spoilers;
  final Future<bool> Function(int bytes)? askBigger;
  final Future<int> Function()? mostAgain;
  const SendSheet({
    super.key,
    required this.to,
    required this.pickGallery,
    required this.pickFiles,
    required this.recent,
    this.pickPhoneGallery,
    this.shortcuts = const [],
    this.start = SendTab.gallery,
    this.galleryLabel,
    this.most = kFreeFileBytes,
    this.spoilers = false,
    this.askBigger,
    this.mostAgain,
  });

  @override
  State<SendSheet> createState() => SendSheetState();
}

class SendSheetState extends State<SendSheet> {
  late SendTab _tab = widget.start;
  final _gallery = <SendPick>[];
  final _files = <SendPick>[];
  List<SendPick>? _recent;
  // chosen, in the order chosen
  final _chosen = <SendPick>[];
  // what the send lane does with each chosen file, by its path, once its
  // bytes are read
  final Map<String, bool> _cleans = {};
  final Set<String> _reading = {};

  void _readCleans() {
    for (final p in _chosen) {
      final k = p.path;
      if (_cleans.containsKey(k) || !_reading.add(k)) continue;
      trayCleans(p.path, p.name).catchError((_) => false).then((v) {
        _reading.remove(k);
        if (mounted) setState(() => _cleans[k] = v);
      });
    }
  }

  // "cleaned" said only once every chosen file's bytes said so
  bool get _everyCleaned =>
      _chosen.isNotEmpty && _chosen.every((p) => _cleans[p.path] == true);
  bool _asFiles = false;
  // the most one file may be: their phone's list, read again after an ask
  late int _most = widget.most;
  bool _asked = false;
  // a video's frame and length, read once it is picked
  final Map<String, VideoInfo?> _videoInfos = {};

  void _readVideos() {
    for (final p in {..._chosen, ..._gallery}) {
      if (!p.video || _videoInfos.containsKey(p.path)) continue;
      _videoInfos[p.path] = null;
      videoInfoFor(p.path).then((i) {
        if (mounted && i != null) setState(() => _videoInfos[p.path] = i);
      }, onError: (Object _) {});
    }
  }

  /// what [p] weighs as it goes: a video made smaller at the chosen
  /// quality is guessed from its length, anything else is its own size
  int _goesAs(SendPick p) {
    if (!p.video || _asFiles) return p.size;
    final q = _quality;
    final secs = _videoInfos[p.path]?.length.inMilliseconds;
    if (q == null || secs == null || secs <= 0) return p.size;
    final about = videoSizeAbout(secs / 1000, q);
    return about == null ? p.size : math.min(about, p.size);
  }

  // the size choice, scrolled into view when a pick will not go: it is
  // the way out
  final _qualityKey = GlobalKey();
  bool _wasOver = false;

  void _showWayOut() {
    final over = _over.isNotEmpty;
    if (over && !_wasOver) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final c = _qualityKey.currentContext;
        if (c == null || !mounted) return;
        Scrollable.ensureVisible(
          c,
          duration: motionStill(context)
              ? Duration.zero
              : const Duration(milliseconds: 260),
          curve: kHouseCurve,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        );
      });
    }
    _wasOver = over;
  }

  /// the picks that will not go as they stand
  List<SendPick> get _over => [
    for (final p in _chosen)
      if (_goesAs(p) > _most) p,
  ];

  // a pick past the old limit asks their phone once; a newer list lifts it
  void _askIfOver() {
    final over = _over;
    if (over.isEmpty || _asked || widget.askBigger == null) return;
    _asked = true;
    final big = over.map(_goesAs).reduce(math.max);
    widget.askBigger!(big).then((went) async {
      if (!went || widget.mostAgain == null) return;
      for (final wait in const [3, 6, 12]) {
        await Future<void>.delayed(Duration(seconds: wait));
        if (!mounted) return;
        final m = await widget.mostAgain!();
        if (m > _most) {
          if (mounted) setState(() => _most = m);
          return;
        }
      }
    }, onError: (Object _) {});
  }

  /// the name a pick shows: a gallery video whose name is only an id
  /// shows as a video, with its length once it is read
  String _shownName(SendPick p) {
    final typed = _names[p];
    if (typed != null) return typed;
    if (!p.video || !nameIsOnlyId(p.name)) return p.name;
    final len = _videoInfos[p.path]?.length;
    return len == null || len <= Duration.zero
        ? l10n.videoBubbleVideo
        : '${l10n.videoBubbleVideo} · ${videoLength(len)}';
  }

  // the size photos go at, the setting until one is picked here
  PhotoQuality? _quality;
  // about how big the chosen photos are at each, for the chosen set
  Map<PhotoQuality, int>? _sizes;
  String? _sizesOf;
  // names typed in the tray, and the photos marked as spoilers
  final _names = <SendPick, String>{};
  final _spoilers = <SendPick>{};
  bool _picking = false;
  // the last gallery pick came back with nothing
  bool _noneCame = false;
  // the gallery app is the one open: its row spins, not the picker's
  bool _pickingPhone = false;
  bool _sent = false;
  final _caption = TextEditingController();
  VoidCallback? _unguard;

  @visibleForTesting
  List<SendPick> get chosen => List.unmodifiable(_chosen);

  @visibleForTesting
  PhotoQuality? get quality => _quality;

  // the chosen photos, the ones a quality is for
  List<SendPick> get _photos => [
    for (final p in _chosen)
      if (p.media && !p.video) p,
  ];

  // and the videos, which a quality makes smaller on a phone
  List<SendPick> get _videos => [
    for (final p in _chosen)
      if (p.video) p,
  ];

  // what the photos and the videos weigh together at each quality, once
  // every one is known
  Map<PhotoQuality, int>? get _mediaSizes {
    final photos = _photos.isEmpty ? <PhotoQuality, int>{} : _sizes;
    if (photos == null) return null;
    final vids = videoShrinkHere ? _videos : const <SendPick>[];
    final out = <PhotoQuality, int>{};
    for (final q in PhotoQuality.values) {
      var n = photos[q] ?? 0;
      for (final v in vids) {
        final secs = _videoInfos[v.path]?.length.inMilliseconds;
        if (secs == null) return null;
        final about = videoSizeAbout(secs / 1000, q);
        n += about == null ? v.size : math.min(about, v.size);
      }
      out[q] = n;
    }
    return out;
  }

  // the sizes guessed again whenever the chosen photos change
  void _guessSizes() {
    final photos = _photos;
    final key = [for (final p in photos) p.path].join('\n');
    if (key == _sizesOf) return;
    _sizesOf = key;
    _sizes = null;
    if (photos.isEmpty) return;
    sendSheetSizes([for (final p in photos) (path: p.path, size: p.size)]).then(
      (v) {
        if (mounted && _sizesOf == key) setState(() => _sizes = v);
      },
      onError: (Object e) {
        dlog('send sheet: sizes (${e.runtimeType})');
      },
    );
  }

  @override
  void initState() {
    super.initState();
    loadPhotoQuality().then((q) {
      if (mounted) setState(() => _quality ??= q);
    });
    _unguard = sendSheetGuard.closeOnLock(() {
      _unguard = null;
      // the lock takes it down whatever was picked: no question first. a
      // photo opened from the tray sits above it and goes with it
      if (!mounted) return;
      final me = ModalRoute.of(context);
      if (me == null || !me.isActive) return;
      final nav = Navigator.of(context);
      nav.popUntil((r) => r == me);
      nav.pop();
    });
    widget.recent().then(
      (r) {
        if (mounted) setState(() => _recent = r);
      },
      onError: (Object e) {
        dlog('send sheet: recent not read (${e.runtimeType})');
        if (mounted) setState(() => _recent = const []);
      },
    );
  }

  @override
  void dispose() {
    _unguard?.call();
    _caption.dispose();
    // what was picked and not sent goes now
    if (!_sent) {
      for (final p in [..._gallery, ..._files]) {
        unawaited(p.release?.call());
      }
    }
    super.dispose();
  }

  Future<void> _pick(SendTab tab, {bool phone = false}) async {
    if (_picking) return;
    _picking = true;
    if (phone) setState(() => _pickingPhone = true);
    try {
      final picked = await (phone
          ? widget.pickPhoneGallery!()
          : tab == SendTab.gallery
          ? widget.pickGallery()
          : widget.pickFiles());
      // a photo picked as a file is a photo here too: its thumb, its spoiler
      // and "Send as file" for it
      final got = [for (final p in picked) asPhotoPick(p)];
      if (!mounted) {
        for (final p in got) {
          await p.release?.call();
        }
        return;
      }
      // the picker gave nothing on the gallery tab: the line with its way
      // out shows (android only, where the gallery app can be opened)
      if (tab == SendTab.gallery) {
        setState(() => _noneCame = !phone && got.isEmpty);
      }
      if (got.isEmpty) return;
      HapticFeedback.selectionClick();
      setState(() {
        (tab == SendTab.gallery ? _gallery : _files).addAll(got);
        _chosen.addAll(got);
      });
    } finally {
      _picking = false;
      if (phone && mounted) setState(() => _pickingPhone = false);
    }
  }

  void _toggle(SendPick p) {
    HapticFeedback.selectionClick();
    setState(() => _chosen.contains(p) ? _chosen.remove(p) : _chosen.add(p));
  }

  // the cards lift off toward the chat before the sheet goes
  bool _leaving = false;

  Future<void> _send() async {
    if (_chosen.isEmpty || _leaving || _over.isNotEmpty) return;
    HapticFeedback.mediumImpact();
    // what was picked and not chosen goes now; the chosen go after the send
    for (final p in [..._gallery, ..._files]) {
      if (!_chosen.contains(p)) unawaited(p.release?.call());
    }
    _sent = true;
    if (!motionStill(context)) {
      setState(() => _leaving = true);
      await Future<void>.delayed(SendTray.liftTime);
      if (!mounted) return;
    }
    Navigator.of(context).pop(
      SendSheetResult(
        [for (final p in _chosen) _names[p] == null ? p : p.named(_names[p]!)],
        asFiles: _asFiles,
        caption: _caption.text.trim(),
        quality: _quality,
        goesAs: {for (final p in _chosen) p.path: _goesAs(p)},
        // a photo that goes as a file is no spoiler
        spoilers: _asFiles || !widget.spoilers
            ? const {}
            : {
                for (final p in _spoilers)
                  if (_chosen.contains(p)) p.path,
              },
      ),
    );
  }

  SendPick? _byKey(Object key) =>
      _chosen.where((p) => identical(p, key)).firstOrNull;

  void _remove(Object key) {
    final p = _byKey(key);
    if (p == null) return;
    setState(() => _chosen.remove(p));
  }

  void _spoiler(Object key) {
    final p = _byKey(key);
    if (p == null) return;
    setState(
      () => _spoilers.contains(p) ? _spoilers.remove(p) : _spoilers.add(p),
    );
  }

  // a file's name, typed again. its extension stays: what kind it is is
  // read from its bytes and its name keeps saying so
  Future<void> _rename(Object key) async {
    final p = _byKey(key);
    if (p == null) return;
    final now = _names[p] ?? p.name;
    final (stem, ext) = splitFileName(now);
    final typed = await showInputSheet(
      context,
      title: l10n.trayRenameTitle,
      initial: stem,
      maxLength: 120,
    );
    final t = typed?.trim() ?? '';
    if (!mounted || t.isEmpty) return;
    setState(() => _names[p] = '$t$ext');
  }

  List<TrayCard> get _cards => [
    for (final p in _chosen)
      TrayCard(
        key: p,
        name: _shownName(p),
        size: _goesAs(p),
        path: p.path,
        photo: p.media && !p.video && !_asFiles,
        video: p.video,
        still: _videoInfos[p.path]?.jpeg,
        length: _videoInfos[p.path]?.length,
        smaller: _goesAs(p) < p.size,
        spoiler: _spoilers.contains(p),
        tooBig: _goesAs(p) > _most,
      ),
  ];

  @override
  Widget build(BuildContext context) {
    _readCleans();
    _readVideos();
    _askIfOver();
    _showWayOut();
    final every = _everyCleaned;
    final mq = MediaQuery.of(context);
    final still = motionStill(context);
    final full = mq.size.height * 0.86;
    // nothing picked and nothing listed on this tab: a short sheet with its
    // one way in, not a tall empty one
    final listed = switch (_tab) {
      SendTab.gallery => _gallery,
      SendTab.files => _files,
      SendTab.recent => _recent ?? const <SendPick>[],
    };
    final compact = _chosen.isEmpty && listed.isEmpty && _tab != SendTab.recent;
    final short =
        ((_tab == SendTab.gallery && widget.shortcuts.isNotEmpty
                    ? 330.0
                    : 250.0) +
                (_tab == SendTab.gallery && _noneCame ? 140.0 : 0.0)) *
            mq.textScaler.scale(10) /
            10 +
        mq.padding.bottom;
    final height = compact ? math.min(full, short) : full;
    final anyMedia = _chosen.any((p) => p.media);
    _guessSizes();
    final quality = _quality;
    // back with picks in the tray asks before they go
    return PopScope(
      canPop: _chosen.isEmpty || _sent,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) _askDiscard();
      },
      child: Padding(
        padding: EdgeInsets.only(bottom: mq.viewInsets.bottom),
        child: AnimatedContainer(
          duration: still ? Duration.zero : const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          height: height,
          child: Column(
            children: [
              const SheetHandle(),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: l10n.sendSheetTo),
                                const TextSpan(text: ' '),
                                TextSpan(
                                  text: widget.to,
                                  style: const TextStyle(
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: HaloType.serif(
                              size: 22,
                              color: HaloColors.text,
                            ),
                          ),
                          const SizedBox(height: 4),
                          // green only while it holds for every pick: a
                          // zip goes as it is
                          Text(
                            every
                                ? l10n.sendSheetCleaned
                                : l10n.sendSheetCleanedSome,
                            style: HaloType.mono(
                              size: 10,
                              color: every
                                  ? HaloColors.greenText
                                  : HaloColors.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: PillTabs(
                  labels: [
                    widget.galleryLabel ?? l10n.chatGalleryShown,
                    l10n.sendSheetFiles,
                    l10n.sendSheetRecent,
                  ],
                  at: _tab.index,
                  onTap: (i) {
                    HapticFeedback.selectionClick();
                    setState(() => _tab = SendTab.values[i]);
                  },
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: AnimatedSwitcher(
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 220),
                  switchInCurve: kHouseCurve,
                  transitionBuilder: (c, a) => FadeTransition(
                    opacity: a,
                    child: SlideTransition(
                      position: Tween(
                        begin: const Offset(0, 0.03),
                        end: Offset.zero,
                      ).animate(a),
                      child: c,
                    ),
                  ),
                  child: KeyedSubtree(key: ValueKey(_tab), child: _body()),
                ),
              ),
              _Foot(
                lifting: _leaving,
                tray: _chosen.isEmpty
                    ? null
                    : SendTray(
                        everyCleaned: every,
                        lifting: _leaving,
                        cards: _cards,
                        most: _most,
                        // the one that will not go, said whole
                        over: _over.isEmpty ? null : _over.first.size,
                        deskVideos: !videoShrinkHere && _videos.isNotEmpty,
                        onRemove: _remove,
                        onRename: _rename,
                        onSpoiler: widget.spoilers ? _spoiler : null,
                      ),
                count: _chosen.length,
                showAsFiles: anyMedia,
                blocked: _over.isNotEmpty,
                asFiles: _asFiles,
                onAsFiles: (v) => setState(() => _asFiles = v),
                // photos as files go as they are: no size to pick
                quality:
                    _asFiles ||
                        quality == null ||
                        (_photos.isEmpty &&
                            (_videos.isEmpty || !videoShrinkHere))
                    ? null
                    : PhotoQualityPick(
                        key: _qualityKey,
                        on: quality,
                        sizes: _mediaSizes,
                        title: _photos.isEmpty
                            ? l10n.videoQualityTitle
                            : _videos.isEmpty || !videoShrinkHere
                            ? null
                            : l10n.mediaQualityTitle,
                        onPick: (q) => setState(() => _quality = q),
                      ),
                caption: _caption,
                onSend: _send,
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _asking = false;

  Future<void> _askDiscard() async {
    if (_asking || _chosen.isEmpty) return;
    _asking = true;
    try {
      final n = _chosen.length;
      final yes = await showConfirmSheet(
        context,
        title: l10n.sendSheetDiscardTitle(n, whole(n)),
        line: l10n.sendSheetDiscardLine,
        yes: l10n.sendSheetDiscard,
        keep: l10n.sendSheetKeep,
      );
      if (yes && mounted) {
        setState(_chosen.clear);
        Navigator.of(context).pop();
      }
    } finally {
      _asking = false;
    }
  }

  Widget _body() {
    switch (_tab) {
      case SendTab.gallery:
        return _list(
          head: [
            if (widget.shortcuts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    for (final s in widget.shortcuts)
                      Expanded(child: _Shortcut(s)),
                  ],
                ),
              ),
            _BigPick(
              icon: Icons.photo_library_outlined,
              label: l10n.sendSheetChoosePhotos,
              busy: _picking && !_pickingPhone,
              off: _picking,
              onTap: () => _pick(SendTab.gallery),
            ),
            // nothing came back from the picker: the phone's own gallery
            // app is the way out, inside the line that says so
            if (_noneCame && widget.pickPhoneGallery != null) ...[
              const SizedBox(height: 10),
              _NoneCame(
                busy: _pickingPhone,
                onGallery: _picking
                    ? null
                    : () => _pick(SendTab.gallery, phone: true),
              ),
            ],
          ],
          items: _gallery,
          empty: null,
        );
      case SendTab.files:
        return _list(
          head: [
            _BigPick(
              icon: Icons.folder_open_rounded,
              label: l10n.sendSheetBrowseFiles,
              busy: _picking,
              onTap: () => _pick(SendTab.files),
            ),
          ],
          items: _files,
          empty: null,
        );
      case SendTab.recent:
        final r = _recent;
        return _list(
          head: const [],
          items: r ?? const [],
          empty: r == null ? null : l10n.sendSheetNoRecent,
        );
    }
  }

  Widget _list({
    required List<Widget> head,
    required List<SendPick> items,
    required String? empty,
  }) => ListView(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    children: [
      ...head,
      if (head.isNotEmpty && items.isNotEmpty) const SizedBox(height: 8),
      if (items.isEmpty && empty != null)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 12),
          child: Text(
            empty,
            textAlign: TextAlign.center,
            style: HaloType.sans(size: 14, color: HaloColors.text),
          ),
        ),
      for (final p in items)
        _PickRow(
          pick: p,
          order: _chosen.indexOf(p),
          onTap: () => _toggle(p),
          label: p.video ? _shownName(p) : null,
        ),
    ],
  );
}

class _Shortcut extends StatelessWidget {
  final SendShortcut s;
  const _Shortcut(this.s);

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: s.label,
    excludeSemantics: true,
    child: PressScale(
      scale: 0.92,
      onTap: () {
        Navigator.of(context).pop();
        s.onTap();
      },
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: s.tint.withValues(alpha: 0.16),
            ),
            alignment: Alignment.center,
            child: s.icon(s.tint),
          ),
          const SizedBox(height: 6),
          Text(
            s.label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: HaloType.sans(size: 12, color: HaloColors.text),
          ),
        ],
      ),
    ),
  );
}

class _BigPick extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool busy;
  // another pick is open: no tap, no spinner
  final bool? off;
  final VoidCallback onTap;
  const _BigPick({
    required this.icon,
    required this.label,
    required this.busy,
    required this.onTap,
    this.off,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: PressScale(
      scale: 0.98,
      onTap: (off ?? busy) ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: HaloColors.surface3,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: HaloColors.line),
        ),
        child: Row(
          children: [
            Icon(icon, color: HaloColors.amber, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: HaloType.sans(
                  size: 14.5,
                  weight: FontWeight.w600,
                  color: HaloColors.text,
                ),
              ),
            ),
            if (busy)
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: HaloColors.amber,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// "today", "yesterday", or the day
String _whenLine(DateTime d) {
  final now = sendSheetNow();
  final day = DateTime(d.year, d.month, d.day);
  final today = DateTime(now.year, now.month, now.day);
  final n = today.difference(day).inDays;
  if (n == 0) return l10n.chatToday;
  if (n == 1) return l10n.chatYesterday;
  return dayMonthMaybeYear(d, now: now);
}

class _PickRow extends StatelessWidget {
  final SendPick pick;
  // its place among the chosen, -1 when it is not
  final int order;
  final VoidCallback onTap;
  // a video's own words: "Video · 0:41" once its length is read
  final String? label;
  const _PickRow({
    required this.pick,
    required this.order,
    required this.onTap,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    final facts = FileFacts(
      kindOfName(pick.name),
      extOf(safeFileName(pick.name)),
    );
    final named = safeFileName(pick.name, facts: facts);
    // a gallery pick is named by the phone's own number for it: it reads
    // as the photo or video it is, its kind beside its size
    final media =
        pick.media &&
        (RegExp(r'^\d+\.\w+$').hasMatch(named) || nameIsOnlyId(named));
    final shown = media
        ? (pick.video ? (label ?? l10n.videoBubbleVideo) : l10n.appPhoto)
        : named;
    final (stem, ext) = media ? (shown, '') : splitFileName(shown);
    final on = order >= 0;
    final sub = [
      if (media && facts.ext.isNotEmpty) facts.ext.toUpperCase(),
      humanFileSize(pick.size),
      if (pick.when != null) _whenLine(pick.when!),
    ].join(' · ');
    final nameStyle = HaloType.sans(
      size: 14,
      weight: FontWeight.w600,
      color: HaloColors.text,
    );
    return Semantics(
      button: true,
      selected: on,
      label: [
        shown,
        sub,
        if (on) l10n.sendSheetChosen(whole(order + 1)),
      ].join(', '),
      excludeSemantics: true,
      child: PressScale(
        scale: 0.98,
        haptic: false,
        onTap: onTap,
        child: AnimatedContainer(
          duration: still ? Duration.zero : const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.fromLTRB(10, 9, 12, 9),
          decoration: BoxDecoration(
            color: on ? HaloColors.amberSoft : HaloColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: on ? HaloColors.amber : HaloColors.line,
              width: on ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              pick.media && !pick.video
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: PicturesGate(
                        shut: FileBadge(facts: facts, size: 40),
                        child: Image.file(
                          File(pick.path),
                          width: 40,
                          height: 40,
                          cacheWidth: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              FileBadge(facts: facts, size: 40),
                        ),
                      ),
                    )
                  : FileBadge(facts: facts, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      textDirection: fileNameDir(stem),
                      children: [
                        Flexible(
                          child: Text(
                            stem,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textDirection: fileNameDir(stem),
                            style: nameStyle,
                          ),
                        ),
                        if (ext.isNotEmpty)
                          Text(
                            ext,
                            maxLines: 1,
                            textDirection: TextDirection.ltr,
                            style: nameStyle,
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      sub,
                      maxLines: 2,
                      style: HaloType.mono(size: 10.5, color: HaloColors.text),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              _Order(order: order),
            ],
          ),
        ),
      ),
    );
  }
}

/// the round mark of a pick: empty, or its number in the order chosen
class _Order extends StatelessWidget {
  final int order;
  const _Order({required this.order});

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    final on = order >= 0;
    return AnimatedContainer(
      duration: still ? Duration.zero : const Duration(milliseconds: 180),
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: on ? HaloColors.amber : Colors.transparent,
        border: Border.all(
          color: on ? HaloColors.amber : HaloColors.line2,
          width: 2,
        ),
      ),
      child: AnimatedSwitcher(
        duration: still ? Duration.zero : const Duration(milliseconds: 180),
        transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
        child: on
            ? Text(
                whole(order + 1),
                key: ValueKey(order),
                textScaler: TextScaler.noScaling,
                style: HaloType.mono(
                  size: 11.5,
                  weight: FontWeight.w700,
                  color: HaloColors.onAmber,
                ),
              )
            : const SizedBox.shrink(key: ValueKey(-1)),
      ),
    );
  }
}

class _Foot extends StatelessWidget {
  final Widget? tray;
  // the cards lift off above it: nothing clips them on their way
  final bool lifting;
  final int count;
  final bool showAsFiles;
  final bool asFiles;
  final ValueChanged<bool> onAsFiles;
  // the photos' size, while there are photos that go as photos
  final Widget? quality;
  final TextEditingController caption;
  final VoidCallback onSend;
  // something in the tray will not go: send waits until it is changed
  final bool blocked;
  const _Foot({
    required this.tray,
    this.lifting = false,
    required this.count,
    required this.showAsFiles,
    required this.asFiles,
    required this.onAsFiles,
    this.quality,
    required this.caption,
    required this.onSend,
    this.blocked = false,
  });

  @override
  Widget build(BuildContext context) {
    final pad = MediaQuery.paddingOf(context).bottom;
    return EaseSize(
      duration: const Duration(milliseconds: 240),
      alignment: Alignment.bottomCenter,
      child: count == 0
          ? SizedBox(width: double.infinity, height: pad + 8)
          : Container(
              padding: EdgeInsets.fromLTRB(16, 10, 16, pad + 12),
              decoration: BoxDecoration(
                color: HaloColors.surface,
                border: Border(top: BorderSide(color: HaloColors.line)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // the cards and the switch scroll when the text is large;
                  // the caption and the send stay in view
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight:
                          MediaQuery.sizeOf(context).height *
                          (MediaQuery.textScalerOf(context).scale(10) > 13
                              ? 0.16
                              : 0.3),
                    ),
                    child: SingleChildScrollView(
                      clipBehavior: lifting ? Clip.none : Clip.hardEdge,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (tray != null) ...[
                            tray!,
                            const SizedBox(height: 12),
                          ],
                          EaseSize(
                            duration: const Duration(milliseconds: 220),
                            alignment: Alignment.topCenter,
                            child: quality == null
                                ? const SizedBox(width: double.infinity)
                                : Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: quality,
                                  ),
                          ),
                          if (showAsFiles)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: MergeSemantics(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    HapticFeedback.selectionClick();
                                    onAsFiles(!asFiles);
                                  },
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              l10n.sendSheetAsFile,
                                              style: HaloType.sans(
                                                size: 14.5,
                                                weight: FontWeight.w600,
                                                color: HaloColors.text,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              l10n.sendSheetAsFileLine,
                                              style: HaloType.sans(
                                                size: 12.5,
                                                color: HaloColors.text,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      HaloSwitch(
                                        value: asFiles,
                                        onChanged: onAsFiles,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: HaloColors.surface2,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: TextField(
                            controller: caption,
                            enableIMEPersonalizedLearning: false,
                            minLines: 1,
                            maxLines: 4,
                            textCapitalization: TextCapitalization.sentences,
                            style: HaloType.sans(
                              size: 14.5,
                              color: HaloColors.text,
                            ),
                            cursorColor: HaloColors.amber,
                            decoration: InputDecoration(
                              hintText: l10n.mediaBubblesAddACaption,
                              hintStyle: HaloType.sans(
                                size: 14.5,
                                color: HaloColors.text2,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Semantics(
                        button: true,
                        label: l10n.sendSheetSend(count, whole(count)),
                        excludeSemantics: true,
                        enabled: !blocked,
                        child: PressScale(
                          scale: 0.94,
                          haptic: false,
                          onTap: blocked ? null : onSend,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            height: 46,
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              // off: the surface's own colour, its words
                              // still in full ink
                              color: blocked
                                  ? HaloColors.surface3
                                  : HaloColors.amber,
                              borderRadius: BorderRadius.circular(23),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  l10n.sendSheetSend(count, whole(count)),
                                  style: HaloType.sans(
                                    size: 14.5,
                                    weight: FontWeight.w700,
                                    color: blocked
                                        ? HaloColors.text
                                        : HaloColors.onAmber,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Icon(
                                  Directionality.of(context) ==
                                          TextDirection.rtl
                                      ? Icons.arrow_back_rounded
                                      : Icons.arrow_forward_rounded,
                                  size: 18,
                                  color: blocked
                                      ? HaloColors.text
                                      : HaloColors.onAmber,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}

/// the line for a pick that came back empty, with the phone's own gallery
/// app as its way out
class _NoneCame extends StatelessWidget {
  final bool busy;
  final VoidCallback? onGallery;
  const _NoneCame({required this.busy, required this.onGallery});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 8, 12),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HaloColors.line2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.pickNotOnPhone,
              style: HaloType.sans(size: 13, color: HaloColors.text),
            ),
          ),
          const SizedBox(width: 8),
          PressScale(
            label: l10n.sendSheetOpenInGallery,
            onTap: onGallery,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: HaloColors.amber.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: busy
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: HaloColors.amberText,
                      ),
                    )
                  : Text(
                      l10n.sendSheetOpenInGallery,
                      style: HaloType.sans(
                        size: 13,
                        weight: FontWeight.w600,
                        color: HaloColors.amberText,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
