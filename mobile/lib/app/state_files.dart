// SPDX-License-Identifier: GPL-3.0-or-later
// AppState: files through the files service (file_drop.dart). a file goes
// up once and its frame goes out like a message; a frame that comes in is
// kept until its file is fetched, then filed as if the file had come with
// it, and the service is told it can let the file go

part of '../main.dart';

// one fetch pass at a time: a big file on tor takes minutes, and two
// passes would fetch it twice
bool _dropFetchRunning = false;

// this phone's day of big files, a container's own, in memory
final Map<String, String> _dropDays = {};
bool _dropFetchAgain = false;

// small files first: a lane of their own beside the pass, so a photo never
// waits behind a big download. at most two fetches at once
bool _smallFetchRunning = false;
bool _smallFetchAgain = false;

typedef _Fetching = ({
  HaloDb d,
  String key,
  String chat,
  String uid,
  bool wifiOnly,
});

// the fetches under way, one per lane: each its database, its engine key
// and its chat, so a vault that closes stops its own; its message, and
// whether it came on its own under a wi-fi only setting, so leaving wi-fi
// stops it
final _fetchings = <_Fetching>[];

// the network as the last change found it: metered or not, null before one
bool? _filesUnmetered;

// asks for a contact's caps list, and answers to theirs (caps_ask.dart)
final _capsAsks = CapsAskPacer();
final _capsAnswers = CapsAskPacer();

extension AppStateFiles on AppState {
  // ---- which phones fetch from the files service ----

  /// a file to [peer] may go through the files service
  Future<bool> dropsFor(String peer) async {
    if (isDevId(peer)) return false;
    try {
      // a computer's file the phone sends: it goes whole to the phone
      if (await handsToPhone(peer)) return false;
      return await peerTakesDrops(await session.chatDb(peer), peer);
    } catch (e) {
      dlog('files: word not read (${e.runtimeType})');
      return false;
    }
  }

  /// a photo to [peer] may go as a spoiler: their phone blurs it. a phone
  /// before spoilers would show it plain, so the choice is not offered
  Future<bool> spoilersFor(String peer) async {
    if (isDevId(peer)) return false;
    try {
      return await peerHasCap(await session.chatDb(peer), peer, kCapSpoilers);
    } catch (e) {
      dlog('spoilers: word not read (${e.runtimeType})');
      return false;
    }
  }

  /// every other member of [groupId] blurs a spoiler
  Future<bool> spoilersForGroup(String groupId) async {
    try {
      return await groupHasCap(
        await session.chatDb(groupId),
        groupId,
        sessionId,
        kCapSpoilers,
      );
    } catch (e) {
      dlog('spoilers: group word not read (${e.runtimeType})');
      return false;
    }
  }

  /// a file to group [groupId] may go through the files service: every
  /// other member's phone fetches from it
  Future<bool> dropsForGroup(String groupId) async {
    try {
      return await groupTakesDrops(
        await session.chatDb(groupId),
        groupId,
        sessionId,
      );
    } catch (e) {
      dlog('files: group word not read (${e.runtimeType})');
      return false;
    }
  }

  /// the most a file to this 1:1 chat may be: what their phone takes.
  /// never the route of the moment: off the private route tor may be
  /// asleep or still starting, and a file past the relay's slices waits
  /// for it (sendDrop) rather than being refused for a reason that is not
  /// theirs
  Future<int> fileLimitFor(String peer) async =>
      fileLimit(drops: await dropsFor(peer));

  Future<int> fileLimitForGroup(String groupId) async =>
      fileLimit(drops: await dropsForGroup(groupId));

  // ---- their caps list, asked for (caps_ask.dart) ----

  /// a file of [bytes] to [peer] is past what their row says they take:
  /// one small frame asks their phone for its list, at most every
  /// [kCapsAskEvery]. their answer moves the row as any frame does, and the
  /// limit is read again from it. true when an ask went
  Future<bool> askCapsFor(String peer, int bytes) async {
    if (bytes <= kOldFileBytes || isDevId(peer) || linkedRole) return false;
    if (inDecoyView || everydayHeld) return false;
    try {
      final db = session.peerDb(peer);
      final row = await db.getContact(peer);
      if (row == null || row['accepted'] != 1) return false;
      if (await peerTakesDrops(await session.chatDb(peer), peer)) return false;
      if (await blockedAnywhere(peer)) return false;
      // only a phone that takes the screenshot block's word, a frame of
      // nothing like this one: from 0.5, which drops a frame with no uid
      // and nothing to draw. an older one could show it as an empty row
      if (!(await db.shotsOf(peer)).peerCan) return false;
      if (!_capsAsks.take(peer)) return false;
      dlog('caps: asked');
      await _frameNow(peer, capsAskUid(peer), kFrameCapsAsk, '');
      return true;
    } catch (e) {
      dlog('caps: not asked (${e.runtimeType})');
      return false;
    }
  }

  /// an ask from [peer]'s phone: a frame of nothing goes back, which the
  /// seal puts this phone's list on. an accepted contact's alone, at most
  /// every [kCapsAskEvery], and never from a linked computer
  Future<void> _answerCapsAsk(String peer, HaloDb db) async {
    if (isDevId(peer) || linkedRole || inDecoyView) return;
    try {
      final row = await db.getContact(peer);
      if (row == null || row['accepted'] != 1 || row['blocked'] == 1) return;
      if (!_capsAnswers.take(peer)) return;
      await _frameNow(peer, capsAskUid(peer), kFrameShots, '');
    } catch (e) {
      dlog('caps: not answered (${e.runtimeType})');
    }
  }

  /// the files service can be reached now, or within [wait]. fast goes
  /// straight to it, tor or not; private, and a hidden chat's file on fast,
  /// go through tor and wait for it here. a held tor is woken, and on fast
  /// the engine is told tor is wanted. [uid]'s bubble says it waits on the
  /// network meanwhile, and a stop ends the wait
  Future<bool> filesLaneUp(
    String uid, {
    Duration wait = const Duration(minutes: 5),
  }) async {
    if (_dropsStraight) return true;
    if (servicesReady) return true;
    if (torHeld) unawaited(_torWake());
    torWanted();
    mediaWaitingNetSet(uid, true);
    try {
      final until = DateTime.now().add(wait);
      while (!servicesReady && DateTime.now().isBefore(until)) {
        if (mediaCancelled.contains(uid)) return false;
        await Future<void>.delayed(const Duration(milliseconds: 400));
      }
    } finally {
      mediaWaitingNetSet(uid, false);
    }
    return servicesReady;
  }

  // fast is direct: an upload goes straight to the
  // files service, as fast's messages do. a hidden chat's keeps tor
  bool get _dropsStraight =>
      sendMode != 'private' && !session.container.wrapped;

  bool get _dropsRoute =>
      _dropsStraight || sendMode == 'private' || servicesReady;

  // ---- sending ----

  /// [path] sealed and sent up for [members], the strip of [uid] following
  /// it when [progress]. the frame and each member's token, or the
  /// engine's word for why not. past this container's day of big files it
  /// is 'error: limit', and a stop asked once it was up takes it back
  Future<(DropSent?, String)> sendDrop({
    required String path,
    required String uid,
    required List<String> members,
    bool progress = true,
  }) async {
    // in memory only: a count on disk would say what this container sent,
    // and a restart that starts the day over binds an honest app as well
    final dayKey = session.container.id;
    final day = dropDayOf(_dropDays[dayKey], DateTime.now());
    final int size;
    try {
      size = await File(path).length();
    } catch (_) {
      return (null, 'error: read');
    }
    if (!dropDayFits(day, size)) return (null, 'error: limit');
    final key = 's:$uid';
    final watch = Timer.periodic(const Duration(milliseconds: 400), (_) {
      if (mediaCancelled.contains(uid)) engine.fileCancel(key);
      final p = engine.fileProgressOf(key);
      if (p == null || !progress) return;
      mediaPreparingSet(uid, p.preparing);
      // the last few percent are the frame's own send
      mediaProgressUpdate(uid, 0.97 * p.done / p.total);
    });
    try {
      // the engine reads the file by path: a sealed one goes in as memory
      final r = await withNativeFiles(
        [path],
        const [],
        (i, _) => engine.fileSend(
          dropSendJob(
            path: i[0],
            uid: uid,
            members: members,
            tor: session.container.wrapped,
          ),
        ),
      );
      final sent = dropSentOf(r);
      if (sent != null && sent.sent) _dropDays[dayKey] = dropDayAdd(day, size);
      // stopped in the last of it, after the file was up: it comes down
      // again, as one stopped part way does in the engine
      if (sent != null && mediaCancelled.contains(uid)) {
        unawaited(takeDropBack(path, uid));
        return (null, 'error: cancelled');
      }
      return (sent, sent == null ? r : 'ok');
    } finally {
      watch.cancel();
      mediaPreparingSet(uid, false);
    }
  }

  @visibleForTesting
  String? get dropDayForTest => _dropDays[session.container.id];
  @visibleForTesting
  set dropDayForTest(String? kept) => kept == null
      ? _dropDays.remove(session.container.id)
      : _dropDays[session.container.id] = kept;

  /// a file sent through the service taken back from it: an unsend. the
  /// service lets it go on its own a week on, so a miss here costs nothing
  /// but that week
  Future<void> takeDropBack(String path, String uid) async {
    // a linked computer not confirmed as linked sends nothing
    if (linkSendsHeld) return;
    try {
      final r = await withNativeFiles(
        [path],
        const [],
        (i, _) => engine.fileTakeBack(
          dropSendJob(
            path: i[0],
            uid: uid,
            members: const ['-'],
            tor: session.container.wrapped,
          ),
        ),
      );
      if (r != 'ok') dlog('files: not taken back ($r)');
    } catch (e) {
      dlog('files: not taken back (${e.runtimeType})');
    }
  }

  /// a file this phone sent through the service, taken back from it before
  /// its row and its file go here: an unsend, or a stop after it was up.
  /// its values are read from the file now, while it is on disk; the take
  /// back itself goes after. one that went as slices is not on the service
  /// and the take back finds nothing
  Future<void> takeDropBackOf(String uid) async {
    if (linkSendsHeld) return;
    try {
      // the hidden chats' rows first while they are open, as the delete
      // finds them
      Map<String, Object?>? r;
      var hidden = false;
      for (final d in [?_openVault, live]) {
        if (r != null) break;
        r = await d.sentMediaRow(uid);
        hidden = r != null && d.container.wrapped;
      }
      // mine: one I sent, or a note to self kept here
      if (r == null ||
          (r['direction'] != 'out' && r['peer_id'] != kOwnNotes.id)) {
        return;
      }
      final path = (r['file_path'] ?? r['media_path']) as String?;
      if (path == null) return;
      final bytes = await File(path).length();
      // the app file went up in parts: each comes down
      if (bytes > kFreeFileBytes && appFileOf(uid)?.out == true) {
        await _takeAppPartsBack(path, uid);
        return;
      }
      if (!dropFits(bytes)) return;
      final v = jsonDecode(
        await withNativeFiles(
          [path],
          const [],
          (i, _) => engine.fileValues(
            dropSendJob(path: i[0], uid: uid, members: const ['-']),
          ),
        ),
      );
      if (v is! Map) return;
      unawaited(
        engine
            .fileTakeBack(
              jsonEncode({
                'host': kDropHost,
                'id': v['id'],
                'own': v['own'],
                if (hidden) 'tor': true,
              }),
            )
            .then((r) {
              if (r != 'ok') dlog('files: not taken back ($r)');
            }),
      );
    } catch (e) {
      dlog('files: not taken back (${e.runtimeType})');
    }
  }

  // the app file's parts cut again as they went up, each taken back: their
  // values come from their bytes and the message's uid
  Future<void> _takeAppPartsBack(String path, String uid) async {
    final dir = p.join((await getTemporaryDirectory()).path, 'app_back', uid);
    try {
      await withNativeFiles([path], const [], (i, _) async {
        final sizes = appPartSizes(await File(i[0]).length());
        final parts = await splitAppFile(i[0], dir, sizes);
        for (var n = 0; n < parts.length; n++) {
          await takeDropBack(parts[n], '$uid-p$n');
        }
      });
    } catch (e) {
      dlog('files: app file not taken back (${e.runtimeType})');
    } finally {
      try {
        await Directory(dir).delete(recursive: true);
      } catch (_) {}
    }
  }

  // ---- a frame coming in ----

  /// what the chat files for a frame whose file is on the service: its
  /// path once it is in, '' when it will not come, null while it is still
  /// coming (the frame is kept and fetched, and filed again once it is in).
  /// [waits]: the message is filed now and its file comes later, on a tap
  /// or on wi-fi, at the path given
  Future<(String?, {bool waits})> _dropArrived(
    String sender,
    UnwrappedMessage env,
    HaloDb db, {
    required String wire,
    required bool fromBackPair,
  }) async {
    final uid = env.msgUid!;
    final frame = env.drop!;
    // the app file: a 1:1 chat's, on a phone that takes and checks it
    if (frame.whole &&
        (env.groupId != null ||
            !appFilesTakenHere ||
            !isAppFileName(env.fileName))) {
      return ('', waits: false);
    }
    final d = await db.open();
    final f = await fetchOf(d, uid);
    if (f == null) {
      // a file is fetched once, and what comes in at once has a ceiling
      // never in silence: a frame not kept shows as its message with the
      // line that its file could not be saved, in a group as in a 1:1
      final why = await fetchRefused(d, sender: sender, fileId: frame.id);
      if (why != null) {
        dlog('files: a frame not kept ($why)');
        return ('', waits: false);
      }
      final now = DateTime.now().millisecondsSinceEpoch;
      final media = await db.container.mediaDir();
      final path = await fetchPathIn(media);
      // the sealed bytes fetched while hidden chats were closed: the fetch
      // goes on from them
      // the app file is never held blind and never comes on its own
      final held = !frame.whole && await takeHeld(media, frame.token!, path);
      // what comes on its own comes now; the rest is filed and waits
      final kind = getKindOf(env.fileName, inSet: env.album?.files ?? false);
      final gets = held || !frame.whole && await _getsNow(kind);
      await noteSeen(d, frame.id, now);
      await noteFetch(
        d,
        uid: uid,
        sender: sender,
        groupId: env.groupId,
        wire: wire,
        backPair: fromBackPair,
        size: frame.size,
        path: path,
        now: now,
        state: gets ? kFetchWaiting : kFetchAsks,
      );
      if (!gets) {
        return (await _waitingPath(env, db, uid, kFetchAsks), waits: true);
      }
      // a gif or a voice note shows no share: it just appears
      if (!env.gif && !env.voice) {
        incomingMediaUpdate(
          db.container.chatKey(env.groupId ?? sender),
          0,
          frame.chunks,
          uid: uid,
          bytes: frame.size,
        );
      }
      unawaited(fetchDrops());
      return (null, waits: false);
    }
    if (f.state == kFetchWaiting) return (null, waits: false);
    // paused before it was filed: filed now, the rest on a tap
    if (fetchFiledFirst(f.state)) {
      return (await _waitingPath(env, db, uid, f.state), waits: true);
    }
    if (f.state != kFetchHave) return ('', waits: false);
    // the file moves into the media folder under a name of the chat's own
    final out = await _namedPath(env, db);
    try {
      await File(f.path).rename(out);
      makeBlurSoon(out);
      return (out, waits: false);
    } catch (e) {
      dlog('files: fetched file not moved (${e.runtimeType})');
      return ('', waits: false);
    }
  }

  // where a file from [env] lives in the chat's media, under a name of the
  // chat's own
  Future<String> _namedPath(UnwrappedMessage env, HaloDb db) async =>
      (env.fileName != null
              ? await receivedFileFor(env.fileName!, db.container)
              : await receivedImageFor(db.container))
          .path;

  // the path a waiting file will have, its bubble told what it waits for
  Future<String> _waitingPath(
    UnwrappedMessage env,
    HaloDb db,
    String uid,
    int state,
  ) async {
    final rules = await loadAutoGet(session.container);
    final kind = getKindOf(env.fileName, inSet: env.album?.files ?? false);
    setFileWait(
      uid,
      FileWait(
        size: env.drop!.size,
        state: _waitStateOf(state),
        rule: kind == null ? AutoGet.always : rules[kind]!,
        glance: zipGlanced(env.fileName) ? env.zipGlance : null,
        app: env.drop!.whole,
      ),
    );
    return _namedPath(env, db);
  }

  static WaitState _waitStateOf(int state) => switch (state) {
    kFetchComing => WaitState.coming,
    kFetchPaused => WaitState.paused,
    _ => WaitState.asks,
  };

  // ---- automatic download ----

  /// a file of [kind] comes on its own on the network the phone is on now
  Future<bool> _getsNow(GetKind? kind) async {
    if (kind == null) return true;
    return autoGets(
      await loadAutoGet(session.container),
      kind,
      await unmeteredNow(),
    );
  }

  // [kind] is set to come on its own over wi-fi only. a file always waits
  // for a tap, whatever it says
  static bool _wifiOnly(GetKind? kind, Map<GetKind, AutoGet> rules) =>
      kind != null && kind != GetKind.file && rules[kind] == AutoGet.wifi;

  /// the network changed. a file that came on its own under wi-fi only
  /// stops the moment the phone is off wi-fi or on a metered one; what
  /// waits for wi-fi comes once the phone is back on it
  Future<void> fileNetChanged() async {
    try {
      final u = await unmeteredNow();
      final was = _filesUnmetered;
      _filesUnmetered = u;
      if (!u) {
        for (final f in [..._fetchings]) {
          if (f.wifiOnly) engine.fileCancel(f.key);
        }
      } else if (was == false) {
        await fetchDrops();
      }
    } catch (e) {
      dlog('files: network change not weighed (${e.runtimeType})');
    }
    // the language and voice packs follow the same rule
    try {
      await ModelDownloads.netChangedAll();
    } catch (e) {
      dlog('packs: network change not weighed (${e.runtimeType})');
    }
  }

  // how much of [frame] is on this phone, 0..1, from its sealed .part
  Future<double> _partShare(DropFetch f, DropFrame frame) async {
    try {
      final all = frame.chunks * (kDropChunk + 16);
      if (all <= 0) return 0;
      final n = await File('${f.path}.part').length();
      return (n / all).clamp(0.0, 1.0);
    } catch (_) {
      return 0;
    }
  }

  // a file that came on its own under wi-fi only, the phone off wi-fi now:
  // its message is filed and waits for wi-fi, the bytes so far kept. no try
  // is spent, so it comes at once when wi-fi is back
  Future<void> _waitForWifi(
    HaloDb d,
    Database db,
    DropFetch f,
    UnwrappedMessage env,
    DropFrame frame,
    String chat,
  ) async {
    await fetchState(db, f.uid, kFetchAsks);
    incomingMediaDone(chat);
    await _fileNow(d, f, env);
    final share = await _partShare(f, frame);
    final w = fileWaitOf(f.uid);
    if (w != null && share > 0) setFileWait(f.uid, w.copyWith(share: share));
  }

  /// the person asked for a waiting file, or to go on with a paused one
  Future<void> downloadNow(String uid) async {
    for (final d in [live, ?_openVault]) {
      final db = await d.open();
      final f = await fetchOf(db, uid);
      if (f == null || !fetchFiledFirst(f.state)) continue;
      await fetchState(db, uid, kFetchComing);
      final w = fileWaitOf(uid);
      if (w != null) setFileWait(uid, w.copyWith(state: WaitState.coming));
      unawaited(fetchDrops());
      return;
    }
  }

  /// the person paused a file on its way in. one not filed yet is filed
  /// now, and waits for a tap to go on; its bytes so far are kept
  Future<void> pauseDownload(String uid) async {
    for (final d in [live, ?_openVault]) {
      final db = await d.open();
      final f = await fetchOf(db, uid);
      if (f == null) continue;
      // one that came on its own off a wi-fi wait keeps its row at asks
      final byRule =
          f.state == kFetchAsks &&
          (_fetchings.any((x) => x.uid == uid) ||
              fileWaitOf(uid)?.state == WaitState.coming);
      if (f.state != kFetchWaiting && f.state != kFetchComing && !byRule) {
        return;
      }
      await fetchState(db, uid, kFetchPaused);
      final w = fileWaitOf(uid);
      if (w != null) setFileWait(uid, w.copyWith(state: WaitState.paused));
      final frame = unwrapMessage(f.wire).drop;
      if (frame != null) dropFetchCancel(frame);
      return;
    }
  }

  /// stops [frame]'s fetch: for the app file, whichever part is under way
  void dropFetchCancel(DropFrame frame) {
    engine.fileCancel('f:${frame.id}');
    for (final p in frame.parts) {
      if (p.id != frame.id) engine.fileCancel('f:${p.id}');
    }
  }

  /// [uid] taken back by [sender] while its file was still coming: the
  /// fetch stops, what came of it goes, and the service hears this phone
  /// is done with it
  Future<void> _dropFetchTakenBack(String sender, String uid, HaloDb db) async {
    try {
      final d = await db.open();
      final f = await fetchOf(d, uid);
      final frame = f == null ? null : unwrapMessage(f.wire).drop;
      if (f == null || f.sender != sender || frame == null) return;
      dropFetchCancel(frame);
      await _letFetchGo(d, f, frame, db.container.chatKey(f.groupId ?? sender));
    } catch (e) {
      dlog('files: a fetch taken back stayed (${e.runtimeType})');
    }
  }

  /// a frame for hidden chats while they are closed: its file is fetched
  /// now and kept sealed, with no key to open it, in the hidden chats' own
  /// folder. it opens when they do, with no download then (takeHeld)
  Future<void> _holdDrop(DropFrame frame) async {
    if (frame.whole) return;
    final c = session.container == HaloContainer.decoy
        ? HaloContainer.decoyVault
        : HaloContainer.vault;
    try {
      final t = frame.token;
      if (t == null) return;
      final path = await heldPathIn(await c.mediaDir(), t);
      for (var t = 0; t < 3 && !haloWiping; t++) {
        if (t > 0) await Future<void>.delayed(const Duration(seconds: 30));
        final r = await engine.fileFetch(frame.fetchJob(path, blind: true));
        if (r == 'held' || r == 'error: gone' || r == 'error: denied') return;
      }
    } catch (e) {
      dlog('files: a hidden file not held (${e.runtimeType})');
    }
  }

  // ---- fetching ----

  /// fetches what is due, the open vault's too, one file at a time, and
  /// small ones beside it in their own lane
  Future<void> fetchDrops() async {
    // the bubbles of filed files know what they wait for before any link
    await _loadFileWaits();
    unawaited(_fetchSmallDrops());
    if (_dropFetchRunning) {
      _dropFetchAgain = true;
      return;
    }
    _dropFetchRunning = true;
    try {
      do {
        _dropFetchAgain = false;
        for (final d in [live, ?_openVault]) {
          if (everydayHeld || haloWiping || !linkUp) {
            _waitsHalted();
            return;
          }
          try {
            await _fetchDropsIn(d);
          } catch (e) {
            dlog('files: fetch pass stopped (${e.runtimeType})');
          }
        }
      } while (_dropFetchAgain);
    } finally {
      _dropFetchRunning = false;
    }
  }

  // the small files' lane: only what is under kSmallFetchBytes, so a big
  // download in the pass never holds a photo back
  Future<void> _fetchSmallDrops() async {
    if (_smallFetchRunning) {
      _smallFetchAgain = true;
      return;
    }
    _smallFetchRunning = true;
    try {
      do {
        _smallFetchAgain = false;
        for (final d in [live, ?_openVault]) {
          if (everydayHeld || haloWiping || !linkUp) return;
          try {
            await _fetchDropsIn(d, small: true);
          } catch (e) {
            dlog('files: small pass stopped (${e.runtimeType})');
          }
        }
      } while (_smallFetchAgain);
    } finally {
      _smallFetchRunning = false;
    }
  }

  // the waits as the databases hold them: new rows join, rows gone (a chat
  // cleared, a take back, a vault closed) leave. one on its way that no
  // fetch runs for waits until one does
  Future<void> _loadFileWaits() async {
    // a decoy never reads the everyday side
    if (sessionQuiet) return;
    try {
      final before = fileWaits.value.keys.toSet();
      final rules = await loadAutoGet(session.container);
      final seen = <String>{};
      for (final d in [live, ?_openVault]) {
        for (final f in await filedFetches(await d.open())) {
          seen.add(f.uid);
          if (fileWaitOf(f.uid) != null) continue;
          final env = unwrapMessage(f.wire);
          final kind = getKindOf(
            env.fileName,
            inSet: env.album?.files ?? false,
          );
          final state = _waitStateOf(f.state);
          setFileWait(
            f.uid,
            FileWait(
              size: f.size,
              state: state == WaitState.coming && !fileWaitMoves(f.uid)
                  ? WaitState.asks
                  : state,
              rule: kind == null ? AutoGet.always : rules[kind]!,
              glance: zipGlanced(env.fileName) ? env.zipGlance : null,
              app: env.drop?.whole ?? false,
            ),
          );
        }
        // the checked app files' bubbles
        await loadAppFiles(await d.open());
      }
      keepOnlyWaits(seen, before);
    } catch (e) {
      dlog('files: waits not read (${e.runtimeType})');
    }
  }

  @visibleForTesting
  Future<void> loadFileWaitsForTest() => _loadFileWaits();

  // no link, or held: what was on its way waits for the next pass
  void _waitsHalted() {
    for (final MapEntry(key: uid, value: w) in fileWaits.value.entries) {
      if (w.state == WaitState.coming && !fileWaitMoves(uid)) {
        setFileWait(uid, w.copyWith(state: WaitState.asks));
      }
    }
  }

  /// hidden chats closed: their fetch stops where it is (its .part stays
  /// for the next open) and their waits leave the registry
  void _vaultFetchStops(HaloDb v) {
    for (final f in [..._fetchings]) {
      if (!identical(f.d, v)) continue;
      engine.fileCancel(f.key);
      incomingMediaDone(f.chat);
    }
    unawaited(_loadFileWaits());
  }

  @visibleForTesting
  void vaultClosedForTest(HaloDb v) => _vaultFetchStops(v);

  @visibleForTesting
  Future<void> fetchDropsInForTest(HaloDb d) =>
      _fetchDropsIn(d, stop: () => false);

  Future<void> _fetchDropsIn(
    HaloDb d, {
    bool Function()? stop,
    bool small = false,
  }) async {
    final db = await d.open();
    final halt = stop ?? () => everydayHeld || haloWiping || !linkUp;
    // a vault shut part way keeps what it holds for its next open
    bool shut() => !identical(d, live) && !identical(d, _openVault);
    for (var f in await dueFetches(db, DateTime.now().millisecondsSinceEpoch)) {
      if (halt() || shut()) return;
      if (small && f.size > kSmallFetchBytes) continue;
      // the open's seal of left files has it this moment, or the other lane
      final uid = f.uid;
      if (!_fetchRowsBusy.add(uid)) continue;
      try {
        // the other lane may have brought it, or tried it, since the list
        // was read: the row as it is now, and only while it is due
        final fresh = await dueFetchOf(db, uid);
        if (fresh == null) continue;
        f = fresh;
        final env = unwrapMessage(f.wire);
        final frame = env.drop;
        final chat = d.container.chatKey(f.groupId ?? f.sender);
        final now = DateTime.now().millisecondsSinceEpoch;
        if (frame == null) {
          await dropFetchRow(db, f.uid);
          continue;
        }
        if (f.state == kFetchFiled) {
          await _sayGot(db, f, frame);
          continue;
        }
        if (fetchFiledFirst(f.state)) {
          await _fetchFiled(d, db, f, env, frame, chat);
          continue;
        }
        if (f.state == kFetchWaiting) {
          if (await d.isBlocked(f.sender)) {
            await _letFetchGo(db, f, frame, chat);
            continue;
          }
          if (now - f.at > kFetchKeptFor.inMilliseconds) {
            await fetchState(db, f.uid, kFetchGone);
          } else {
            // a blind fetch may have finished since the frame was kept
            await takeHeld(await d.container.mediaDir(), frame.token!, f.path);
            final kind = getKindOf(
              env.fileName,
              inSet: env.album?.files ?? false,
            );
            final wifiOnly = _wifiOnly(
              kind,
              await loadAutoGet(session.container),
            );
            // wi-fi only, and the phone is off it: one held whole still
            // opens, with no download
            if (wifiOnly &&
                !await unmeteredNow() &&
                await _partShare(f, frame) < 1) {
              // the hidden chats shut meanwhile: it waits for their open
              if (shut()) return;
              await _waitForWifi(d, db, f, env, frame, chat);
              continue;
            }
            final r = await _fetchOne(
              d,
              f,
              frame,
              chat,
              quiet: env.gif || env.voice,
              wifiOnly: wifiOnly,
            );
            // the chat was cleared or put away while it came: nothing of it
            // is filed, and the service hears this phone is done with it
            final after = await fetchOf(db, f.uid);
            if (after == null) {
              await _letFetchGo(db, f, frame, chat);
              continue;
            }
            // paused part way: its message is filed now and waits for a tap.
            // one whose last byte was in before the pause is simply in
            if (r != 'ok' && after.state == kFetchPaused) {
              incomingMediaDone(chat);
              if (shut()) return;
              await _fileNow(d, f, env);
              continue;
            }
            // cut as the phone left wi-fi: never on with mobile data
            if (r != 'ok' && wifiOnly && !await unmeteredNow()) {
              if (shut()) return;
              await _waitForWifi(d, db, f, env, frame, chat);
              continue;
            }
            if (r == 'ok') {
              await fetchState(db, f.uid, kFetchHave);
            } else if (r == 'error: gone' ||
                r == 'error: bad' ||
                r == 'error: denied') {
              dlog('files: a file did not come ($r)');
              await fetchState(db, f.uid, kFetchGone);
            } else {
              dlog('files: fetch to try again ($r)');
              await fetchTried(db, f.uid, f.tries + 1, now);
              continue;
            }
          }
        }
        // what came is sealed now, before a shut vault leaves it for later
        if ((await fetchOf(db, f.uid))?.state == kFetchHave) {
          final sealed = await _sealFetched(db, f);
          if (sealed == null) continue;
          f = sealed;
        }
        incomingMediaDone(chat);
        if (shut()) return;
        if (await fetchOf(db, f.uid) == null) {
          await _letFetchGo(db, f, frame, chat);
          continue;
        }
        // filed as if it had just come, the file with it
        await _fileNow(d, f, env);
        if (shut()) return;
        await _letFetchGo(db, f, frame, chat);
      } finally {
        _fetchRowsBusy.remove(uid);
      }
    }
  }

  // a fetched file a stop (or 0.5.3) left plain in the fetch folder, sealed
  // as its container opens instead of at the next pass with the link up.
  // one whose message is filed already goes into the place it names. only
  // files from before [before], and no row a pass is on
  Future<void> sealLeftFetches(HaloDb d, DateTime before) async {
    if (restoreRunning || backupRunning) return;
    try {
      final db = await d.open();
      for (final r in await db.query('file_fetches')) {
        final uid = DropFetch.fromRow(r).uid;
        if (!_fetchRowsBusy.add(uid)) continue;
        try {
          await _sealLeft(d, db, uid, before);
        } finally {
          _fetchRowsBusy.remove(uid);
        }
      }
    } catch (e) {
      dlog('files: left fetches not sealed (${e.runtimeType})');
    }
  }

  Future<void> _sealLeft(
    HaloDb d,
    Database db,
    String uid,
    DateTime before,
  ) async {
    // the row as it is now, not as the listing had it
    final f = await fetchOf(db, uid);
    if (f == null || !inFetchFolder(f.path)) return;
    final file = File(f.path);
    if (!await file.exists()) {
      // sealed into got/ or moved into its place, a stop before the row
      // followed: the row is put right, so nothing sweeps the file
      if (f.state == kFetchHave) {
        await _sealFetched(db, f);
      } else if (fetchFiledFirst(f.state)) {
        final target = await d.incomingFilePath(uid);
        if (target != null && await _whole(target, f.size)) {
          await fetchState(db, uid, kFetchFiled);
          setFileWait(uid, null);
        }
      }
      return;
    }
    if (!(await file.lastModified()).isBefore(before)) return;
    if (f.state == kFetchWaiting) {
      // the engine's ok came and the row's change did not: it is in
      if (!await _isTheFile(f)) return;
      await fetchState(db, uid, kFetchHave);
      await _sealFetched(db, f);
    } else if (f.state == kFetchHave) {
      await _sealFetched(db, f);
    } else if (fetchFiledFirst(f.state)) {
      await _placeLeft(d, db, f);
    }
  }

  // a filed message's file a stop left whole here goes into the place the
  // message names; the next pass tells the service. one moved already
  // leaves only its leftovers, anything else goes and comes again
  Future<void> _placeLeft(HaloDb d, Database db, DropFetch f) async {
    final target = await d.incomingFilePath(f.uid);
    if (target == null || !await _whole(target, f.size)) {
      if (target == null || !await _isTheFile(f)) {
        await shredFile(f.path);
        return;
      }
      try {
        await File(f.path).rename(target);
      } catch (e) {
        dlog('files: a left file not moved (${e.runtimeType})');
        await shredFile(f.path);
        return;
      }
      makeBlurSoon(target);
    }
    for (final s in const ['', '.part', '.open']) {
      await shredFile('${f.path}$s');
    }
    await fetchState(db, f.uid, kFetchFiled);
    setFileWait(f.uid, null);
    chatChanged(f.groupId == null ? f.sender : 'group:${f.groupId}');
  }

  // the plain file is the one the sender sent: its length and its hash
  Future<bool> _isTheFile(DropFetch f) async {
    final frame = unwrapMessage(f.wire).drop;
    if (frame == null || !await _whole(f.path, frame.size)) return false;
    try {
      final h = await sha256.bind(File(f.path).openRead()).first;
      return h.toString() == frame.sum.toLowerCase();
    } catch (_) {
      return false;
    }
  }

  // the engine's plain file in the fetch folder moved through the seal
  // into got/, its row after. a stop between leaves the row on the fetch
  // path: the next pass finds the sealed copy and points the row at it.
  // one whose plain file could not be sealed (its hidden chats shut that
  // moment) is shredded and fetched again: null, and it waits
  Future<DropFetch?> _sealFetched(Database db, DropFetch f) async {
    if (!inFetchFolder(f.path)) return f;
    if (!await File(f.path).exists()) {
      final got = gotPathFor(f.path);
      if (await File(got).exists()) {
        await db.update(
          'file_fetches',
          {'path': got},
          where: 'msg_uid = ?',
          whereArgs: [f.uid],
        );
        return f.withPath(got);
      }
      // shredded unsealed before: in again from the service
      await fetchState(db, f.uid, kFetchWaiting);
      return null;
    }
    final to = gotPathFor(f.path);
    try {
      // sealed whole already: what is left here is a stop's, maybe zeroed,
      // and never goes over it
      if (await _whole(to, f.size)) {
        await shredFile(f.path);
      } else {
        await Directory(p.dirname(to)).create(recursive: true);
        await File(f.path).rename(to);
      }
    } catch (e) {
      dlog('files: a fetched file not sealed (${e.runtimeType})');
      desk_trace.trace('media seal failed: ${e.runtimeType}');
      await shredFile(f.path);
      try {
        await fetchState(db, f.uid, kFetchWaiting);
      } catch (_) {
        // its database shut too: the next open finds it gone and asks again
      }
      return null;
    }
    await db.update(
      'file_fetches',
      {'path': to},
      where: 'msg_uid = ?',
      whereArgs: [f.uid],
    );
    // the engine's parts of it go with it
    for (final s in const ['.part', '.open']) {
      await shredFile('${f.path}$s');
    }
    desk_trace.trace('media seal ok');
    return f.withPath(to);
  }

  // [path] holds all [size] bytes, as a rename across keys leaves only
  // a whole file
  static Future<bool> _whole(String path, int size) async {
    try {
      final f = File(path);
      return await f.exists() && await f.length() == size;
    } catch (_) {
      return false;
    }
  }

  // the kept envelope filed as if it had just come
  Future<void> _fileNow(HaloDb d, DropFetch f, UnwrappedMessage env) async {
    // a note of mine from another device of mine: into note to self
    if (f.sender == kOwnNotes.id) {
      try {
        await _fileNoteFetched(d, f, env);
      } catch (e) {
        dlog('notes: fetched file not filed (${e.runtimeType})');
      }
      return;
    }
    try {
      await _applyIncomingPayload(
        f.sender,
        env,
        wire: f.wire,
        fromBackPair: f.backPair,
        into: identical(d, live) ? null : d,
      );
    } catch (e) {
      // a stranger past their two, a sender blocked since: not filed
      dlog('files: fetched file not filed (${e.runtimeType})');
    }
  }

  // a file whose message is filed already: it waits for a tap or for
  // wi-fi, or comes now and takes the place its message names
  Future<void> _fetchFiled(
    HaloDb d,
    Database db,
    DropFetch f,
    UnwrappedMessage env,
    DropFrame frame,
    String chat,
  ) async {
    // its message is being filed this moment
    if (_inflightUids.contains(f.uid)) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    var target = await d.incomingFilePath(f.uid);
    if (target == null &&
        f.state == kFetchPaused &&
        !await d.messageExists(f.uid)) {
      // paused before it was filed: filed now. one the gates turn away, or
      // the person deleted, is let go below
      await _fileNow(d, f, env);
      target = await d.incomingFilePath(f.uid);
    }
    if (target == null) {
      setFileWait(f.uid, null);
      await _letFetchGo(db, f, frame, chat);
      return;
    }
    // in its place already, a stop before the row said so: only the got
    if (!await File(f.path).exists() && await _whole(target, f.size)) {
      await fetchState(db, f.uid, kFetchFiled);
      setFileWait(f.uid, null);
      await _letFetchGo(db, f, frame, chat);
      chatChanged(f.groupId == null ? f.sender : 'group:${f.groupId}');
      return;
    }
    // a week on the service and it is gone from there
    if (now - f.at > kFetchKeptFor.inMilliseconds ||
        await d.isBlocked(f.sender)) {
      await _neverCame(d, db, f, frame);
      return;
    }
    final state = f.state;
    final rules = await loadAutoGet(session.container);
    final kind = getKindOf(env.fileName, inSet: env.album?.files ?? false);
    // one that waits for wi-fi comes once it is on wi-fi. its row stays at
    // asks: coming is a tap's alone, which no network change stops. the app
    // file only on a tap
    final byRule =
        state == kFetchAsks &&
        !frame.whole &&
        autoGets(rules, kind, await unmeteredNow());
    final wifiOnly = byRule && _wifiOnly(kind, rules);
    final w = fileWaitOf(f.uid);
    setFileWait(
      f.uid,
      FileWait(
        size: frame.size,
        state: byRule ? WaitState.coming : _waitStateOf(state),
        rule: kind == null ? AutoGet.always : rules[kind]!,
        share: w?.share ?? 0,
        app: frame.whole,
      ),
    );
    if (state != kFetchComing && !byRule) return;
    final r = await _fetchOne(
      d,
      f,
      frame,
      chat,
      waiting: true,
      quiet: env.gif || env.voice,
      wifiOnly: wifiOnly,
    );
    final after = await fetchOf(db, f.uid);
    if (after == null || await d.incomingFilePath(f.uid) == null) {
      setFileWait(f.uid, null);
      await _letFetchGo(db, f, frame, chat);
      return;
    }
    // a pause that came after the last byte pauses nothing
    if (r != 'ok' && after.state == kFetchPaused) {
      final w = fileWaitOf(f.uid);
      if (w != null) setFileWait(f.uid, w.copyWith(state: WaitState.paused));
      return;
    }
    // cut as the phone left wi-fi: it waits for wi-fi again, no try spent
    if (r != 'ok' && wifiOnly && !await unmeteredNow()) {
      final w = fileWaitOf(f.uid);
      if (w != null) setFileWait(f.uid, w.copyWith(state: WaitState.asks));
      return;
    }
    if (r == 'ok') {
      try {
        // a hidden chat's is in got/ sealed already
        final from = await File(f.path).exists() ? f.path : gotPathFor(f.path);
        await File(from).rename(target);
      } catch (e) {
        dlog('files: fetched file not moved (${e.runtimeType})');
        await _neverCame(d, db, f, frame);
        return;
      }
      // in its place: a stop from here on only owes the got
      await fetchState(db, f.uid, kFetchFiled);
      makeBlurSoon(target);
      setFileWait(f.uid, null);
      await _letFetchGo(db, f, frame, chat);
      chatChanged(f.groupId == null ? f.sender : 'group:${f.groupId}');
    } else if (r == 'error: sig') {
      // not kryfo's own: deleted, and its message says so
      dlog('files: an app file refused');
      await _neverCame(d, db, f, frame, line: l10n.shareChatRefused);
    } else if (r == 'error: space') {
      // the phone is full: it waits for a tap, its bubble says why
      final w = fileWaitOf(f.uid);
      if (w != null) {
        setFileWait(f.uid, w.copyWith(state: WaitState.asks, full: true));
      }
      await fetchState(db, f.uid, kFetchAsks);
    } else if (r == 'error: gone' ||
        r == 'error: bad' ||
        r == 'error: denied') {
      dlog('files: a file did not come ($r)');
      await _neverCame(d, db, f, frame);
    } else {
      dlog('files: fetch to try again ($r)');
      await fetchTried(db, f.uid, f.tries + 1, now);
      // it waits for its next try, or a tap
      final w = fileWaitOf(f.uid);
      if (w != null) setFileWait(f.uid, w.copyWith(state: WaitState.asks));
    }
  }

  // a filed file that will not come: its message says so, the rest goes
  Future<void> _neverCame(
    HaloDb d,
    Database db,
    DropFetch f,
    DropFrame frame, {
    String? line,
  }) async {
    setFileWait(f.uid, null);
    await d.fileNeverCame(f.uid, line ?? l10n.appAnAttachmentCouldNotShown);
    await _letFetchGo(db, f, frame, d.container.chatKey(f.groupId ?? f.sender));
    chatChanged(f.groupId == null ? f.sender : 'group:${f.groupId}');
  }

  // one fetch, its progress on the chat's strip, or on its own bubble for
  // a file whose message is filed already
  Future<String> _fetchOne(
    HaloDb d,
    DropFetch f,
    DropFrame frame,
    String chat, {
    bool waiting = false,
    // a gif or a voice note: no share shows
    bool quiet = false,
    // it came on its own under wi-fi only: leaving wi-fi stops it
    bool wifiOnly = false,
  }) async {
    if (frame.whole) return _fetchAppFile(d, f, frame, chat);
    final key = 'f:${frame.id}';
    final mine = (d: d, key: key, chat: chat, uid: f.uid, wifiOnly: wifiOnly);
    _fetchings.add(mine);
    if (waiting) fileWaitFetching(f.uid, true);
    final watch = Timer.periodic(const Duration(milliseconds: 500), (_) {
      final p = engine.fileProgress(key);
      if (p == null || quiet) return;
      if (waiting) {
        fileWaitShare(f.uid, p.$1 / p.$2);
      } else {
        incomingMediaUpdate(
          chat,
          p.$1 * frame.chunks ~/ p.$2,
          frame.chunks,
          uid: f.uid,
          bytes: frame.size,
        );
      }
    });
    final t0 = DateTime.now();
    desk_trace.trace('media fetch start');
    var r = '';
    try {
      if (d.container.wrapped) return r = await _fetchSealedIn(f, frame);
      // not a hidden chat's: the way the mode goes
      return r = await engine.fileFetch(frame.fetchJob(f.path, tor: false));
    } catch (e) {
      return r = 'error: ${e.runtimeType}';
    } finally {
      final took = DateTime.now().difference(t0).inMilliseconds / 1000;
      desk_trace.trace(
        r == 'ok'
            ? 'media fetch ok +${took.toStringAsFixed(1)}s'
            : 'media fetch failed: ${traceCode(r)} '
                  '+${took.toStringAsFixed(1)}s',
      );
      watch.cancel();
      if (waiting) fileWaitFetching(f.uid, false);
      _fetchings.removeWhere((x) => identical(x, mine));
    }
  }

  // a hidden chat's file: its sealed bytes fetched blind, then opened
  // straight through the seal into got/, so nothing plain is ever left in
  // the fetch folder. a chunk that does not open comes again from it on
  Future<String> _fetchSealedIn(DropFetch f, DropFrame frame) async {
    final part = '${f.path}.part';
    for (var round = 0; round <= 2; round++) {
      final r = await engine.fileFetch(frame.fetchJob(f.path, blind: true));
      if (r != 'held') return r;
      switch (await openHeldInto(part, gotPathFor(f.path), frame)) {
        case HeldIn():
          await shredFile(part);
          return 'ok';
        case HeldNotTheFile():
          await shredFile(part);
          return 'error: bad';
        case HeldNotWritten():
          return 'error: file';
        case HeldBadChunk(:final index):
          final raf = await File(part).open(mode: FileMode.append);
          try {
            await raf.truncate(index * kDropSealed);
          } finally {
            await raf.close();
          }
      }
    }
    return 'error: bad';
  }

  // the fetch is done with, filed or not: what is left of it on this phone
  // goes, and the service hears this phone has it
  Future<void> _letFetchGo(
    Database db,
    DropFetch f,
    DropFrame frame,
    String chat,
  ) async {
    incomingMediaDone(chat);
    for (final p in [
      f.path,
      '${f.path}.part',
      '${f.path}.open',
      appJoinPathOf(f.path),
      for (var i = 0; i < frame.parts.length; i++)
        for (final s in const ['', '.part', '.open'])
          '${partPathOf(f.path, i)}$s',
    ]) {
      try {
        await shredFile(p);
      } catch (_) {
        // shredFile logs its own failure
      }
    }
    await _sayGot(db, f, frame);
  }

  // a got that does not land waits for the next pass, the row kept for it
  // alone. the service lets the file go in a week whatever happens
  Future<void> _sayGot(Database db, DropFetch f, DropFrame frame) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    // the app file: each part is a file of its own on the service
    for (final part in frame.whole ? frame.parts : [frame]) {
      final t = part.token;
      if (t == null || now - f.at >= kFetchKeptFor.inMilliseconds) continue;
      final r = await engine.fileGot(part.host, part.id, t);
      // denied: this phone's token is not one the file names (a member
      // added after it went up). nothing to say then, now or later
      if (r != 'ok' && r != 'error: denied') {
        dlog('files: got not said ($r)');
        await fetchState(db, f.uid, kFetchFiled);
        await fetchTried(db, f.uid, f.tries + 1, now);
        return;
      }
    }
    await dropFetchRow(db, f.uid);
  }

  // ---- kryfo's own app file (share_offline/app_file.dart) ----

  /// a contact's phone takes kryfo's app file in a chat
  Future<bool> appFileFor(String peer) async {
    if (isDevId(peer)) return false;
    try {
      return await peerHasCap(await session.chatDb(peer), peer, kCapAppFile);
    } catch (_) {
      return false;
    }
  }

  /// the app file at [path] checked against the pinned key, cut into parts
  /// and sent up for [peer]: one frame for all of them. a file that does
  /// not check out never goes ('error: sig')
  Future<(DropFrame?, String)> sendAppFileDrop({
    required String path,
    required String uid,
    required String peer,
  }) async {
    final dir = p.join((await getTemporaryDirectory()).path, 'app_parts', uid);
    try {
      // checked, cut and summed while a plain copy is at hand; the upload
      // goes on from the parts alone
      final (parts, sizes, sum, why) = await withNativeFiles([path], const [], (
        i,
        _,
      ) async {
        final plain = i[0];
        final info = await appFileOk(plain);
        if (info == null) return (<String>[], <int>[], '', 'error: sig');
        final sizes = appPartSizes(await File(plain).length());
        if (sizes.isEmpty) return (<String>[], <int>[], '', 'error: big');
        final parts = await splitAppFile(plain, dir, sizes);
        final sum = await sha256.bind(File(plain).openRead()).first;
        return (parts, sizes, sum.toString(), '');
      });
      if (why.isNotEmpty) return (null, why);
      final total = sizes.fold(0, (n, s) => n + s);
      final frames = <DropFrame>[];
      // a stop part way: what went up comes down again
      Future<void> takeBack() async {
        for (var k = 0; k < frames.length; k++) {
          await takeDropBack(parts[k], '$uid-p$k');
        }
      }

      var before = 0;
      for (var n = 0; n < parts.length; n++) {
        if (mediaCancelled.contains(uid)) {
          await takeBack();
          return (null, 'error: cancelled');
        }
        final key = 's:$uid-p$n';
        final at = before;
        final watch = Timer.periodic(const Duration(milliseconds: 400), (_) {
          if (mediaCancelled.contains(uid)) engine.fileCancel(key);
          final q = engine.fileProgressOf(key);
          if (q == null) return;
          mediaPreparingSet(uid, q.preparing);
          final inPart = sizes[n] * q.done / q.total;
          mediaProgressUpdate(uid, 0.97 * (at + inPart) / total);
        });
        final (DropSent?, String) r;
        try {
          r = await sendDrop(
            path: parts[n],
            uid: '$uid-p$n',
            members: [peer],
            progress: false,
          );
        } finally {
          watch.cancel();
          mediaPreparingSet(uid, false);
        }
        final sent = r.$1;
        if (sent == null || mediaCancelled.contains(uid)) {
          if (sent != null) frames.add(sent.frameFor(peer));
          await takeBack();
          return (null, sent == null ? r.$2 : 'error: cancelled');
        }
        frames.add(sent.frameFor(peer));
        before += sizes[n];
      }
      return (DropFrame.whole(frames, sum: sum), 'ok');
    } catch (e) {
      dlog('files: app file not sent (${e.runtimeType})');
      return (null, 'error: read');
    } finally {
      try {
        await Directory(dir).delete(recursive: true);
      } catch (_) {}
    }
  }

  // the app file's row still wants it: not paused, taken back or let go,
  // its hidden chats not shut and nothing being erased
  Future<bool> _appFetchGoesOn(HaloDb d, String uid) async {
    if (haloWiping) return false;
    if (!identical(d, live) && !identical(d, _openVault)) return false;
    final row = await fetchOf(await d.open(), uid);
    return row != null &&
        (row.state == kFetchWaiting || row.state == kFetchComing);
  }

  // the app file's parts, one after the other into the fetch folder, then
  // joined and checked: its sum, then its signature against the pinned
  // key. only a file that passes stays; its facts are kept for its bubble
  Future<String> _fetchAppFile(
    HaloDb d,
    DropFetch f,
    DropFrame frame,
    String chat,
  ) async {
    // joined under a name of its own: nothing that finds a whole file at
    // the fetch's path files this one before it passed
    final joined = appJoinPathOf(f.path);
    final have = await _whole(joined, frame.size);
    // the plain file and its sealed copy side by side a moment, and a part
    final free = await appFileFreeBytes();
    if (!have &&
        free != null &&
        free < 2 * frame.size + kAppPartBytes + (16 << 20)) {
      appFileFree[f.uid] = free;
      return 'error: space';
    }
    fileWaitFetching(f.uid, true);
    try {
      if (!have) {
        var before = 0;
        final paths = <String>[];
        for (var n = 0; n < frame.parts.length; n++) {
          final part = frame.parts[n];
          final to = partPathOf(f.path, n);
          paths.add(to);
          // paused, taken back or gone since the last part: no more come
          if (!await _appFetchGoesOn(d, f.uid)) return 'error: cancelled';
          if (await _whole(to, part.size)) {
            before += part.size;
            continue;
          }
          final key = 'f:${part.id}';
          final mine = (
            d: d,
            key: key,
            chat: chat,
            uid: f.uid,
            wifiOnly: false,
          );
          _fetchings.add(mine);
          final at = before;
          final watch = Timer.periodic(const Duration(milliseconds: 500), (_) {
            final q = engine.fileProgress(key);
            if (q == null) return;
            fileWaitShare(f.uid, (at + part.size * q.$1 / q.$2) / frame.size);
          });
          String r;
          try {
            r = await engine.fileFetch(
              part.fetchJob(to, tor: d.container.wrapped),
            );
          } catch (e) {
            r = 'error: ${e.runtimeType}';
          } finally {
            watch.cancel();
            _fetchings.removeWhere((x) => identical(x, mine));
          }
          if (r != 'ok') return r;
          before += part.size;
          fileWaitShare(f.uid, before / frame.size);
        }
        if (!await _appFetchGoesOn(d, f.uid)) return 'error: cancelled';
        await joinAppParts(paths, joined);
      }
      final (info, why) = await checkJoinedAppFile(joined, frame.sum);
      if (info == null) return why;
      await keepAppFile(
        await d.open(),
        f.uid,
        AppFileFacts(
          version: info.version,
          size: frame.size,
          words: appFileWords(info.cert),
          out: false,
        ),
        cert: info.cert,
      );
      await File(joined).rename(f.path);
      return 'ok';
    } catch (e) {
      dlog('files: app file not joined (${e.runtimeType})');
      return 'error: check';
    } finally {
      fileWaitFetching(f.uid, false);
    }
  }
}
