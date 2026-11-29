// SPDX-License-Identifier: GPL-3.0-or-later
// AppState: my @name to the people who know me, and theirs checked before
// they show (my_name.dart, database_names.dart)

part of '../main.dart';

class _NamePace {
  Timer? run;
  // one sweep at a time: a start, a new handle and new caps may come together
  Future<void> sweeping = Future.value();
  Future<void>? going;
  Future<void>? reading;
  // the next background read, when one waits for its time
  Timer? readRun;
  // the handle was read at start: before it, none would read as a release
  bool loaded = false;
  // names of people on a group's screen who are no contact, as they waited
  // when it opened (id -> name): read once, then forgotten. a name that
  // lands later waits for the next opening. kept for one session only
  final asked = <String, String>{};
  Session? askedIn;
  // the screen openings that asked already
  final openings = Expando<bool>();
  final rnd = Random.secure();
}

final _namePaces = Expando<_NamePace>();

extension AppStateNames on AppState {
  _NamePace get _namePace => _namePaces[this] ??= _NamePace();

  /// the handle is read: a sweep may now tell a release from a start
  void namesLoaded() => _namePace.loaded = true;

  @visibleForTesting
  set namesLoadedForTest(bool v) => _namePace.loaded = v;

  // nothing of mine goes and nothing of theirs is read: a decoy, a wipe, a
  // linked device (the phone sends and reads for the person)
  bool get _nameHeld =>
      everydayHeld ||
      haloWiping ||
      sessionQuiet ||
      linkedRole ||
      live.container.quiet;

  /// a read of an @name can go now: over tor on private; on fast through
  /// the registry's onion when it has one (tor's services lane), else
  /// straight
  bool get hintRegistryReady =>
      sendMode != 'private' && registryOnion.isNotEmpty
      ? servicesReady
      : registryReady;

  // ---- out ----

  /// what each person should hold of my name worked out again, and owed
  /// where it is not what they hold. a new owe goes at a random time up to
  /// hours out, so a change is no burst
  Future<void> nameSweep() {
    final p = _namePace;
    final run = p.sweeping.then((_) async {
      await _nameSweepNow();
      // theirs, with or without a name of mine: those that waited from an
      // earlier run
      if (_nameHeld) return;
      try {
        await _nameReadsRespread();
      } catch (e) {
        dlog('names: late reads not spread (${e.runtimeType})');
      }
      _nameReadSoon();
    });
    p.sweeping = run.catchError((Object _) {});
    return run;
  }

  Future<void> _nameSweepNow() async {
    final p = _namePace;
    // a handle that points at another phone's invite is no one's to send
    if (!p.loaded || _nameHeld || handleForeign) return;
    try {
      final now = DateTime.now().millisecondsSinceEpoch;
      final cur = myHandle ?? '';
      final sent = await live.myNameSent();
      // never had one: nothing to say
      if (sent == null && cur.isEmpty) return;
      var ver = sent?.ver ?? 0;
      if (sent == null || sent.handle != cur) {
        ver = nameVersion(ver, now);
        await live.putMyName(cur, ver);
      }
      for (final (:facts, :peer) in await live.namePeople(myId)) {
        // a release goes only to those who held a name of mine
        final goes = nameGoesTo(facts) && !(cur.isEmpty && peer.held == 0);
        final want = goes && peer.held != ver ? ver : null;
        // the group it goes through, and none once it needs none: a hidden
        // or left group's id never stays behind in these rows
        final via = want != null && facts.viaGroup ? peer.via : null;
        if (want == peer.want && via == peer.wasVia) continue;
        await live.oweName(
          peer.id,
          want,
          at: want == null
              ? 0
              : want == peer.want
              ? peer.nextAt
              : nameFirstAt(now, p.rnd),
          via: via,
        );
      }
    } catch (e) {
      dlog('names: not swept (${e.runtimeType})');
    }
    await _nameArm();
  }

  Future<void> _nameArm() async {
    final p = _namePace;
    p.run?.cancel();
    p.run = null;
    if (_nameHeld) return;
    int? at;
    try {
      at = await live.nextNameDue();
    } catch (e) {
      dlog('names: next not read (${e.runtimeType})');
    }
    if (at == null) return;
    final wait = max(0, at - DateTime.now().millisecondsSinceEpoch);
    p.run = Timer(Duration(milliseconds: wait), () {
      p.run = null;
      unawaited(nameSendDue());
    });
  }

  /// what is due goes now, one person at a time
  @visibleForTesting
  Future<void> nameSendDue() async {
    final p = _namePace;
    final before = p.going;
    if (before != null) return before;
    final run = p.going = _nameSendDueNow();
    try {
      await run;
    } finally {
      if (identical(p.going, run)) p.going = null;
    }
    await _nameArm();
  }

  Future<void> _nameSendDueNow() async {
    if (_nameHeld || handleForeign) return;
    final List<NamePeer> due;
    final ({String handle, int ver})? mine;
    try {
      due = await live.dueNamePeers(DateTime.now().millisecondsSinceEpoch);
      mine = await live.myNameSent();
    } catch (e) {
      dlog('names: due not read (${e.runtimeType})');
      return;
    }
    if (mine == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final peer in due) {
      if (_nameHeld) return;
      final want = peer.want;
      if (want == null) continue;
      // owed under an older name: the sweep owes the new one
      if (want != mine.ver) {
        await live.oweName(peer.id, null, at: 0);
        continue;
      }
      // its time passed while the app was not running: spread again, so a
      // start is no burst of sends (and of reads at the registry)
      if (now - peer.nextAt > kNameLate.inMilliseconds) {
        await live.oweName(
          peer.id,
          want,
          at: nameCatchUpAt(now, _namePace.rnd),
          via: peer.via,
        );
        continue;
      }
      bool ok;
      try {
        ok = await _sendNameTo(peer, NameFrame(mine.handle, mine.ver));
      } catch (e) {
        dlog('names: not sent (${e.runtimeType})');
        ok = false;
      }
      final at = DateTime.now().millisecondsSinceEpoch;
      ok
          ? await live.nameSent(peer.id, want)
          : await live.nameLater(
              peer.id,
              want,
              nameRetryAt(at, peer.tries, _namePace.rnd),
            );
    }
  }

  // [f] to [peer]: 1:1 to a contact, else as a member of the group it
  // goes through, while that still holds. the rows are read again: a
  // block, a hide or a group left since it was owed takes it back
  Future<bool> _sendNameTo(NamePeer peer, NameFrame f) async {
    if (isDevId(peer.id) || _nameHeld) return false;
    final row = await live.getContact(peer.id);
    if (row == null || row['blocked'] == 1) return false;
    // blocked in hidden chats too: a shared everyday group carries nothing
    if (await blockedAnywhere(peer.id)) return false;
    if (((row['ident'] as num?)?.toInt() ?? kMainIdent) != kMainIdent) {
      return false;
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    final via = peer.via;
    if (via == null) {
      if (row['accepted'] != 1 || row['back_paired'] != 1) return false;
      final wire = await shotsOnWire(peer.id, wrapNameFrame(f, writtenAt: now));
      return _sendOneEnvelope(peer.id, wire);
    }
    final g = await live.getGroup(via);
    if (g == null || g['room_pub'] != null || groupEndOf(g) != null) {
      return false;
    }
    final members = await live.getGroupMembers(via);
    if (!members.contains(myId) || !members.contains(peer.id)) return false;
    return _sendGroupEnvelope(
      via,
      peer.id,
      wrapGroupNameFrame(f, groupId: via, writtenAt: now, caps: myGroupCaps),
    );
  }

  // ---- in ----

  // someone's @name: from an accepted contact 1:1, or from a member of a
  // running group of mine that is no room. the everyday side only: a
  // hidden chat, a decoy, a linked device and the dev chat take none.
  // kept on the key their session runs on, and read a while later
  Future<void> _takeName(
    String sender,
    UnwrappedMessage env,
    HaloDb db, {
    required RouteTo to,
    required bool aside,
  }) async {
    final f = env.name;
    if (f == null || aside || isDevId(sender)) return;
    if (to != RouteTo.everyday || !identical(db, live)) return;
    if (_nameHeld || looksLikeRoomKey(sender)) return;
    try {
      final row = await db.getContact(sender);
      if (row == null || row['blocked'] == 1) return;
      final gid = env.groupId;
      if (gid == null) {
        if (row['accepted'] != 1) return;
      } else {
        final g = await db.getGroup(gid);
        if (g == null || g['room_pub'] != null || groupEndOf(g) != null) {
          return;
        }
        final members = await db.getGroupMembers(gid);
        if (!members.contains(sender) || !members.contains(myId)) return;
      }
      // the key their session runs on, and the one their row holds: both
      final x = (row['xpub'] as String?)?.toLowerCase();
      final bound = (await _io.sessionXPub(sender))?.toLowerCase();
      if (x == null || x.isEmpty || bound != x) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      final took = await db.takeName(
        sender,
        x,
        f,
        now: now,
        readAt: nameReadAt(now, _namePace.rnd),
      );
      if (!took) return;
      await refreshContacts();
      _nameReadSoon();
    } catch (e) {
      dlog('names: not taken (${e.runtimeType})');
    }
  }

  /// a group's members on screen: the names they sent before it opened
  /// may be read now, once. a hidden group, a room, a decoy asks nothing
  Future<void> askNamesOf(
    String groupId,
    Iterable<String> ids, {
    required Object opening,
  }) async {
    final p = _namePace;
    final s = _session;
    if (_nameHeld) return;
    // once per opening: a reload of the same screen (a message, a reaction)
    // asks nothing, or a name that came since would be read on its heels
    if (p.openings[opening] == true) return;
    p.openings[opening] = true;
    try {
      final g = await live.getGroup(groupId);
      if (g == null || g['room_pub'] != null || groupEndOf(g) != null) return;
      final want = {
        for (final i in ids)
          if (!looksLikeRoomKey(i)) i,
      };
      final waits = await live.namesToCheck(also: want);
      if (!identical(s, _session) || _nameHeld) return;
      if (!identical(p.askedIn, s)) p.asked.clear();
      p.askedIn = s;
      for (final w in waits) {
        if (want.contains(w.id)) p.asked[w.id] = w.handle;
      }
    } catch (e) {
      dlog('names: screen not read (${e.runtimeType})');
      return;
    }
    _nameReadSoon();
  }

  // what a screen asked for, in this session only
  Map<String, String> _askedNow() {
    final p = _namePace;
    if (!identical(p.askedIn, _session)) {
      p.asked.clear();
      p.askedIn = null;
    }
    return p.asked;
  }

  void _nameReadSoon() {
    final p = _namePace;
    if (p.reading != null) return;
    final run = p.reading = _nameReads();
    run.whenComplete(() {
      if (identical(p.reading, run)) p.reading = null;
    });
  }

  @visibleForTesting
  Future<void> nameReadsForTest() => _namePace.reading ?? Future.value();

  // the next background read armed for its time
  Future<void> _nameReadArm() async {
    final p = _namePace;
    p.readRun?.cancel();
    p.readRun = null;
    if (_nameHeld) return;
    int? at;
    try {
      // only reads that can still go this run: a spent one waits for the
      // next start, it never wakes the timer
      at = await live.nextNameRead(can: _requestLookups.canTake);
    } catch (e) {
      dlog('names: next read not read (${e.runtimeType})');
    }
    if (at == null) return;
    final wait = max(0, at - DateTime.now().millisecondsSinceEpoch);
    p.readRun = Timer(Duration(milliseconds: wait + 1000), () {
      p.readRun = null;
      _nameReadSoon();
    });
  }

  // background reads whose time passed while the app was not running get a
  // new one, so a start is no burst of reads at the registry
  Future<void> _nameReadsRespread() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final id in await live.lateNameReads(now - kNameLate.inMilliseconds)) {
      await live.setNameReadAt(id, nameReadAt(now, _namePace.rnd));
    }
  }

  // the names waiting, one read at a time: contacts in the background,
  // others only once on screen. every read counts toward the request
  // hint's caps, waits its random while and the gap between reads
  // (RegistryPace), and checks the rows again after
  Future<void> _nameReads() async {
    final s = _session;
    bool same() => identical(s, _session) && !_nameHeld;
    while (same() && hintRegistryReady) {
      final List<NameWait> waits;
      try {
        final asked = _askedNow();
        waits = [
          for (final c in await live.namesToCheck(also: asked.keys.toSet()))
            if (c.contact || asked[c.id] == c.handle) c,
        ];
      } catch (e) {
        dlog('names: waiting not read (${e.runtimeType})');
        return;
      }
      NameWait? w;
      for (final c in waits) {
        if (_requestLookups.take(c.id)) {
          w = c;
          break;
        }
      }
      if (w == null) {
        await _nameReadArm();
        return;
      }
      // a screen's ask is spent by its read, whatever it gives. it reads a
      // short random while on; a background read's own time has come
      final onScreen = _askedNow().remove(w.id) != null;
      try {
        await _registryPace.turn(
          onScreen
              ? requestReadWaitForTest?.call() ?? requestReadWait()
              : Duration.zero,
        );
        if (!same() || !hintRegistryReady) return;
        final r = await live.getContact(w.id);
        if (r == null || r['blocked'] == 1) continue;
        final x = (r['xpub'] as String?)?.toLowerCase();
        final bound = (await _io.sessionXPub(w.id))?.toLowerCase();
        if (x != w.xpub || bound != x) continue;
        final got = await _io.requestRegistry(w.handle);
        if (!same()) return;
        final inv = got.invite;
        if (got.read == HandleRead.busy || got.read == HandleRead.unreached) {
          // asked again on a later run
          continue;
        }
        if (got.read != HandleRead.invite ||
            inv == null ||
            !inviteBindsTo(
              w.id,
              x,
              inviteId: linkPartsOf(inv)?['id'],
              inviteX: inviteXOf(inv),
            )) {
          await live.nameRefused(w);
          continue;
        }
        if (await live.nameChecked(w)) {
          await runZoned(refreshContacts, zoneValues: {_homeBatchKey: null});
        }
      } catch (e) {
        dlog('names: not checked (${e.runtimeType})');
      }
    }
  }
}
