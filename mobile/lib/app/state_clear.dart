// SPDX-License-Identifier: GPL-3.0-or-later
// AppState: clear a 1:1 chat for me, or for both of us (clear_chat.dart)

part of '../main.dart';

/// on a linked device, signal_meta: '1' while its phone sends a clear for
/// both handed from here
const kOwnClearOnMeta = 'own_clear_on';

bool _ownPhoneTakesClears = false;

@visibleForTesting
set clearsOnForTest(bool on) => _ownPhoneTakesClears = on;

Future<void> _ownClearOnLoad(Database d) async {
  final r = await d.query(
    'signal_meta',
    columns: ['v'],
    where: 'k = ?',
    whereArgs: [kOwnClearOnMeta],
    limit: 1,
  );
  _ownPhoneTakesClears = r.isNotEmpty && r.first['v'] == '1';
}

// the phone's word in its profile op: a phone before it never says it
Future<void> _ownClearOnPut(Database d, Object? on) async {
  _ownPhoneTakesClears = on == true;
  await d.insert('signal_meta', {
    'k': kOwnClearOnMeta,
    'v': _ownPhoneTakesClears ? '1' : '0',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

extension AppStateClear on AppState {
  /// what the clear sheet offers in [peer]'s chat: no box for the
  /// developer chat, a support chat, someone blocked, a request, or on a
  /// computer whose phone would not send it. a box that cannot be ticked
  /// while their app does not take a clear
  Future<ClearOffer> clearOfferOf(String peer) async {
    const none = (shown: false, peerCan: false);
    if (isDevId(peer) || isDevChat(peer) || ownWords(peer)) return none;
    try {
      final d = sessionDbOf(peer);
      final c = await d.getContact(peer);
      if (c == null || c['accepted'] != 1) return none;
      if (await blockedAnywhere(peer)) return none;
      if (_devIdentity &&
          (await live.support.has(peer) || await live.hasViaDev(peer))) {
        return none;
      }
      // a computer whose phone would not send it has no box at all: its
      // reason is no reason of theirs
      if (linkedDevicesOn &&
          linkedRole &&
          (!_ownPhoneTakesClears || await answersViaPhone(peer))) {
        return none;
      }
      final can = capsOfText(c['caps'] as String?).contains(kCapClear);
      return (shown: true, peerCan: can);
    } catch (e) {
      dlog('clear: offer not read (${e.runtimeType})');
      return none;
    }
  }

  /// clear [peer]'s 1:1 chat here, and with [both] theirs too: the frame
  /// is queued before anything goes here, so one made offline still
  /// reaches them. a quiet session keeps it queued, as it does an unsend.
  /// [here] false: a computer's clear the phone sends, which keeps its own
  /// copy (kOwnChatEndsBothWays)
  Future<void> clearChat(
    String peer, {
    required bool both,
    bool here = true,
  }) async {
    if (!both) {
      await session.clearConversation(peer);
      await refreshContacts();
      chatChanged(peer);
      return;
    }
    final d = sessionDbOf(peer);
    final db = await d.open();
    final now = DateTime.now().millisecondsSinceEpoch;
    // the newest row of theirs held here: theirs goes up to it on their
    // side, and what of theirs lands later at or before it stays out here
    final r = await db.query(
      'messages',
      columns: ['msg_uid', 'written_at', 'sent_at'],
      where:
          "peer_id = ? AND group_id IS NULL AND direction = 'in' AND "
          'msg_uid IS NOT NULL',
      whereArgs: [peer],
      orderBy: 'COALESCE(written_at, sent_at) DESC, id DESC',
      limit: 1,
    );
    final theirs = r.isEmpty ? null : r.first['msg_uid'] as String?;
    final floor = r.isEmpty ? now : min(rowWrittenAt(r.first), now);
    if (here) await clearMarkPut(db, clearOutKey(peer), floor, now);
    final id = newMsgUid();
    await session.queueClear(id, peer, theirs ?? '', now);
    if (here) {
      await session.clearConversation(peer);
      await refreshContacts();
      chatChanged(peer);
    }
    await _frameNow(peer, id, kFrameClear, theirs ?? '', writtenAt: now);
  }

  // a clear for both from [sender], on [db]: only their 1:1 chat, only
  // from someone accepted, never on a quiet container, the developer chat
  // or a support chat. true when it was taken
  Future<bool> _applyClear(
    String sender,
    UnwrappedMessage env,
    HaloDb db, {
    int? arrivedAt,
    required bool support,
  }) async {
    final c = env.clear;
    final written = env.writtenAt;
    if (c == null || written == null || env.groupId != null) return false;
    if (db.container.quiet || support) return false;
    if (isDevId(sender) || isDevChat(sender)) return false;
    if (!await db.isAccepted(sender)) {
      dlog('clear: not from a contact, left out');
      return false;
    }
    // a key that moved and is not looked at yet wipes nothing
    if (await db.keyChanged(sender) || await db.keyHeld(sender)) {
      dlog('clear: their key moved, left out');
      return false;
    }
    final d = await db.open();
    // one taken already, or older than one taken: nothing more goes
    final had = await clearMark(d, clearInKey(sender));
    if (had != null && written <= had.$1) {
      dlog('clear: an old one, left out');
      return false;
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    final point = clearPointOf(written: written, came: arrivedAt ?? now);
    // mine go up to the newest of mine they held, by this clock alone
    final o = c.theirs;
    var r = o == null
        ? const <Map<String, Object?>>[]
        : await d.query(
            'messages',
            columns: ['id', 'written_at', 'sent_at'],
            where:
                "msg_uid = ? AND peer_id = ? AND group_id IS NULL AND "
                "direction = 'out'",
            whereArgs: [o, sender],
            limit: 1,
          );
    // that row named none, or is gone here: the newest of mine they said
    // they got, never the point, so mine they never saw stay
    if (r.isEmpty) {
      r = await d.query(
        'messages',
        columns: ['id', 'written_at', 'sent_at'],
        where:
            "peer_id = ? AND group_id IS NULL AND direction = 'out' AND "
            'delivered = 1 AND COALESCE(written_at, sent_at) <= ?',
        whereArgs: [sender, point],
        orderBy: 'COALESCE(written_at, sent_at) DESC, id DESC',
        limit: 1,
      );
    }
    // none they got: none of mine goes
    final mineUpTo = r.isEmpty ? -1 : rowWrittenAt(r.first);
    final mineId = r.isEmpty ? null : r.first['id'] as int?;
    // taken with the delete or not at all: a crash between them would
    // make every later copy a no-op on a chat never cleared
    final gone = await db.clearChatUpTo(
      sender,
      theirsUpTo: point,
      mineUpTo: mineUpTo,
      mineUpToId: mineId,
      alsoIn: (t) => clearMarkPut(t, clearInKey(sender), written, point),
    );
    for (final u in gone) {
      unawaited(_io.unnotifyMessage(u));
    }
    // my devices clear their copies of it up to the point too
    if (identical(db, live)) session.tellClearUpTo(db, sender, point);
    _bumpChatRev(sender);
    await refreshContacts();
    notifyListeners();
    return true;
  }

  // a 1:1 frame from [sender] written before a clear between us, landing
  // late: kept out, and what came of its file before goes with it
  Future<bool> _clearKeepsOut(
    String sender,
    UnwrappedMessage env,
    HaloDb db, {
    required int mapped,
  }) async {
    if (env.groupId != null) return false;
    // a read that fails keeps nothing out
    try {
      final d = await db.open();
      if (!await clearKeepsOut(
        d,
        sender,
        written: env.writtenAt,
        mapped: mapped,
      )) {
        return false;
      }
    } catch (e) {
      dlog('clear: floor not read (${e.runtimeType})');
      return false;
    }
    final mid = env.mediaId;
    if (mid != null && await db.dropMediaChunks(mid, from: sender) > 0) {
      incomingMediaDone(db.container.chatKey(sender));
    }
    dlog('clear: one from before it, left out');
    return true;
  }
}
