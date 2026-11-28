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
  // the handle was read at start: before it, none would read as a release
  bool loaded = false;
  // people on screen whose name may be read though they are no contact
  final onScreen = <String>{};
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
      sendMode != 'private' && kRegistryOnion.isNotEmpty
      ? servicesReady
      : registryReady;

  // ---- out ----

  /// what each person should hold of my name worked out again, and owed
  /// where it is not what they hold. a new owe goes at a random time up to
  /// hours out, so a change is no burst
  Future<void> nameSweep() {
    final p = _namePace;
    final run = p.sweeping.then((_) => _nameSweepNow());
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
        if (want == peer.want) continue;
        await live.oweName(
          peer.id,
          want,
          at: want == null ? 0 : nameFirstAt(now, p.rnd),
          via: facts.viaGroup ? peer.via : null,
        );
      }
    } catch (e) {
      dlog('names: not swept (${e.runtimeType})');
    }
    await _nameArm();
    // names that waited from an earlier run
    _nameReadSoon();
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
    for (final peer in due) {
      if (_nameHeld) return;
      final want = peer.want;
      if (want == null) continue;
      // owed under an older name: the sweep owes the new one
      if (want != mine.ver) {
        await live.oweName(peer.id, null, at: 0);
        continue;
      }
      bool ok;
      try {
        ok = await _sendNameTo(peer, NameFrame(mine.handle, mine.ver));
      } catch (e) {
        dlog('names: not sent (${e.runtimeType})');
        ok = false;
      }
      final now = DateTime.now().millisecondsSinceEpoch;
      ok
          ? await live.nameSent(peer.id, want)
          : await live.nameLater(
              peer.id,
              want,
              nameRetryAt(now, peer.tries, _namePace.rnd),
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
      final took = await db.takeName(
        sender,
        x,
        f,
        now: DateTime.now().millisecondsSinceEpoch,
      );
      if (!took) return;
      await refreshContacts();
      _nameReadSoon();
    } catch (e) {
      dlog('names: not taken (${e.runtimeType})');
    }
  }

  /// people on screen (a group's members): their names may be read now
  void askNamesOf(Iterable<String> ids) {
    _namePace.onScreen.addAll(ids);
    _nameReadSoon();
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
        waits = await live.namesToCheck(also: _namePace.onScreen);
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
      if (w == null) return;
      try {
        await _registryPace.turn(
          requestReadWaitForTest?.call() ?? requestReadWait(),
        );
        if (!same() || !hintRegistryReady) return;
        final r = await live.getContact(w.id);
        if (r == null || r['blocked'] == 1) continue;
        final x = (r['xpub'] as String?)?.toLowerCase();
        final bound = (await _io.sessionXPub(w.id))?.toLowerCase();
        if (x != w.xpub || bound != x) continue;
        final RegistryAnswer got;
        try {
          got = await _io.requestRegistry(w.handle);
        } finally {
          _registryPace.done();
        }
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
