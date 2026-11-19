// SPDX-License-Identifier: GPL-3.0-or-later
// answers from a computer the phone sends. the computer hands its words to
// the phone ('oa', own_answer.dart) and the phone sends them as its own, on
// its key and the chat's own session: that key never leaves the phone, and
// the person sees nothing new. two kinds of chat: the developer's inbox,
// answered only so, and a chat with someone the computer cannot reach
// itself yet (an older Kryfo, or their app has not taken my list), passed
// on. the phone takes one only from a device still on its list, never in a
// hidden chat, the developer chat, a group, a chat with screenshots blocked
// or with someone blocked, and so many an hour; while the decoy is open it
// waits

part of '../main.dart';

/// the most answers kept on the phone while the decoy is open
const kOwnAnswersHeldMost = 512;

/// the most pictures or files a computer has half sent to the phone at once
const kOwnMediaUnfinishedMost = 4;

/// of those, the room a picture or file held whole leaves for words
const kOwnAnswersHeldWords = 64;

/// signal_meta, on his phone: the chat of a computer's picture or file
/// half gathered, by uid, so one lost to a trim or a sweep is told
const kOwnMediaOpenMeta = 'own_media_open:';

/// how long after a refusal, or the last slice of the refused try, a slice
/// is still taken for that try's rest
const kOwnRefusedTry = Duration(minutes: 2);

/// how long the phone keeps what it took of a computer's answers
const kOwnAnswersKeptFor = Duration(days: 30);

/// a computer's timed answer on the phone, its clock not started: it starts
/// once the chat is opened there (answersSeen)
const kAnswerUnseenBurn = 8640000000000000;

/// on a linked device, signal_meta: '1' while its phone sends its answers
const kOwnDevAnswersMeta = 'own_dev_answers';

/// why the phone sent no answer of a device's
const kAnswerNotInbox = 'inbox';
const kAnswerTooMany = 'many';

/// on a linked device, signal_meta: '1' while its phone passes on what
/// this device cannot send itself
const kOwnPassOnMeta = 'own_pass_on';

/// on a linked device, signal_meta: '1' while its phone takes pictures,
/// stickers and files from it too (ownMediaOf)
const kOwnMediaOnMeta = 'own_media_on';

/// on a linked device, signal_meta 'own_handed:' and a uid: a row handed
/// to the phone, its send the phone's. the outbox never sends it from here
const kOwnHandedMeta = 'own_handed:';

/// how long a handed row stays the phone's when no word of it comes
const kOwnHandedKeptFor = Duration(days: 30);

bool _ownDevAnswers = false;
bool _ownPhonePassesOn = false;
bool _ownPhoneTakesMedia = false;

@visibleForTesting
set devAnswersForTest(bool on) => _ownDevAnswers = on;

@visibleForTesting
set passOnForTest(bool on) => _ownPhonePassesOn = on;

@visibleForTesting
set mediaOnForTest(bool on) => _ownPhoneTakesMedia = on;

/// a linked device's seal went to its phone, which sends it as its own
class DeviceHanded extends DeviceSent {
  const DeviceHanded();
}

Future<void> _ownDevAnswersLoad(Database d) async {
  final r = await d.query(
    'signal_meta',
    columns: ['v'],
    where: 'k = ?',
    whereArgs: [kOwnDevAnswersMeta],
    limit: 1,
  );
  _ownDevAnswers = r.isNotEmpty && r.first['v'] == '1';
}

// the phone's word in its profile op
Future<void> _ownDevAnswersPut(Database d, Object? on) async {
  _ownDevAnswers = on == true;
  await d.insert('signal_meta', {
    'k': kOwnDevAnswersMeta,
    'v': _ownDevAnswers ? '1' : '0',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

Future<void> _ownPassOnLoad(Database d) async {
  final r = await d.query(
    'signal_meta',
    columns: ['v'],
    where: 'k = ?',
    whereArgs: [kOwnPassOnMeta],
    limit: 1,
  );
  _ownPhonePassesOn = r.isNotEmpty && r.first['v'] == '1';
}

// the phone's word in its profile op: a 0.6.1 phone never says it
Future<void> _ownPassOnPut(Database d, Object? on) async {
  _ownPhonePassesOn = on == true;
  await d.insert('signal_meta', {
    'k': kOwnPassOnMeta,
    'v': _ownPhonePassesOn ? '1' : '0',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

Future<void> _ownMediaOnLoad(Database d) async {
  final r = await d.query(
    'signal_meta',
    columns: ['v'],
    where: 'k = ?',
    whereArgs: [kOwnMediaOnMeta],
    limit: 1,
  );
  _ownPhoneTakesMedia = r.isNotEmpty && r.first['v'] == '1';
}

// the phone's word in its profile op: a phone before it never says it
Future<void> _ownMediaOnPut(Database d, Object? on) async {
  _ownPhoneTakesMedia = on == true;
  await d.insert('signal_meta', {
    'k': kOwnMediaOnMeta,
    'v': _ownPhoneTakesMedia ? '1' : '0',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

/// on a linked device: the uids of rows handed to the phone, still its
Future<Set<String>> ownHandedUids(Database d) async {
  final rows = await d.query(
    'signal_meta',
    columns: ['k', 'v'],
    where: 'k LIKE ?',
    whereArgs: ['$kOwnHandedMeta%'],
  );
  final old = answerClock() - kOwnHandedKeptFor.inMilliseconds;
  final out = <String>{};
  for (final r in rows) {
    final k = r['k'] as String;
    if ((int.tryParse(r['v'] as String? ?? '') ?? 0) < old) {
      await d.delete('signal_meta', where: 'k = ?', whereArgs: [k]);
      continue;
    }
    out.add(k.substring(kOwnHandedMeta.length));
  }
  return out;
}

Future<void> _ownHandedNote(Database d, String uid) => d.insert('signal_meta', {
  'k': '$kOwnHandedMeta$uid',
  'v': '${answerClock()}',
}, conflictAlgorithm: ConflictAlgorithm.replace);

Future<void> _ownHandedDrop(Database d, String uid) =>
    d.delete('signal_meta', where: 'k = ?', whereArgs: ['$kOwnHandedMeta$uid']);

/// the clock the answer count reads. a test hands in its own
@visibleForTesting
int Function() answerClock = () => DateTime.now().millisecondsSinceEpoch;

extension AppStateAnswers on AppState {
  /// on a computer linked to his phone: [peer]'s chat is answered by the
  /// phone, from here
  Future<bool> answersViaPhone(String peer) async =>
      _ownDevAnswers && await inboxChatHere(peer);

  /// on a computer whose phone passes on: [peer]'s chat may be answered
  /// through the phone when this device cannot reach them itself. never
  /// the inbox (answersViaPhone), a group, the developer chat, a chat with
  /// screenshots blocked, someone blocked, or one who never wrote back
  Future<bool> passesOnHere(String peer) async {
    if (!linkedDevicesOn || !linkedRole || !_ownPhonePassesOn) return false;
    if (isDevId(peer) || isDevChat(peer)) return false;
    if (await inboxChatHere(peer)) return false;
    final c = await live.getContact(peer);
    return c != null && passableContact(c);
  }

  // ---- on the computer ----

  // signalSeal for a chat of his inbox: handed to the phone, or not sent
  // from here at all. never on this device's own sessions: his people's
  // apps know one key of his
  Future<Never> _ownAnswerSeal(
    String peer,
    String frame, {
    required bool onlySettled,
  }) async {
    final own = _ownSync;
    if (onlySettled ||
        !_ownDevAnswers ||
        own == null ||
        !_handable(frame) ||
        !await own.answer(kMainIdent, (id: peer, group: false), frame)) {
      throw DeviceCannotReach(peer);
    }
    throw const DeviceHanded();
  }

  // words the phone sends as an answer, or a picture, sticker or file to
  // a phone that takes them
  bool _handable(String frame) =>
      ownAnswerOf(frame) != null ||
      (_ownPhoneTakesMedia && ownMediaOf(frame) != null);

  /// on a computer whose phone takes pictures, stickers and files from it
  /// in the chats it sends for this one
  bool get phoneTakesMedia =>
      linkedDevicesOn && linkedRole && _ownPhoneTakesMedia;

  /// on a computer: whether what goes to [peer] goes through the phone
  /// now (his inbox, or passed on to someone this device does not reach).
  /// no file goes through the files service from here then: the phone
  /// gets the whole file, looks at it and sends it its own way
  Future<bool> handsToPhone(String peer) async {
    if (!linkedDevicesOn || !linkedRole) return false;
    if (await answersViaPhone(peer)) return true;
    return await passesOnHere(peer) && !await deviceReaches(peer);
  }

  // signalSeal on a linked device whose own copies reached nobody: the
  // words go through the phone when it passes on and they read as an
  // answer, else this returns and the seal says it cannot reach. [frame]
  // is the plaintext as it came in, before any word of this device's
  Future<void> _ownPassOnSeal(
    String peer,
    String frame, {
    required bool onlySettled,
  }) async {
    final own = _ownSync;
    if (onlySettled || own == null || !await passesOnHere(peer)) return;
    final a = ownAnswerOf(frame);
    final media = a == null && _ownPhoneTakesMedia ? ownMediaOf(frame) : null;
    if (a == null && media == null) return;
    // a message's own uid: a text's or a picture's, sticker's or file's
    final row = a == null
        ? media!.uid
        : (a.kind == AnswerKind.text ? a.uid : null);
    final d = await live.open();
    // kept before it goes: the outbox must never send it from here too,
    // even once this device reaches them
    if (row != null) await _ownHandedNote(d, row);
    if (!await own.answer(kMainIdent, (id: peer, group: false), frame)) {
      // a slice of a picture already handed keeps the mark
      if (row != null && (media == null || media.index == 0)) {
        await _ownHandedDrop(d, row);
      }
      return;
    }
    throw const DeviceHanded();
  }

  // the phone's copy of an answer handed from here: it went
  Future<bool> _ownAnswerWent(OwnChat chat, String uid) async {
    if (!linkedRole) return false;
    if (chat.group) return _ownGroupWent(chat.id, uid);
    await _ownHandedDrop(await live.open(), uid);
    final n = await (await live.open()).update(
      'messages',
      {'sent': 1},
      where: "msg_uid = ? AND direction = 'out' AND peer_id = ? AND sent != 1",
      whereArgs: [uid, chat.id],
    );
    return n > 0;
  }

  // the phone's copy of a group message handed from here, or of one whose
  // copies still wait for a relay: it reached a member
  Future<bool> _ownGroupWent(String groupId, String uid) async {
    final d = await live.open();
    await _ownHandedDrop(d, uid);
    final n = await d.update(
      'messages',
      {'sent': 1},
      where: "msg_uid = ? AND direction = 'out' AND group_id = ? AND sent = 0",
      whereArgs: [uid, groupId],
    );
    if (n == 0) return false;
    await live.lightBurn(uid);
    return true;
  }

  // the phone sent no answer: its row says not sent, and a tap tries again
  Future<bool> _ownAnswerRefused(OwnChat chat, Map<String, dynamic> a) async {
    if (!linkedRole || chat.group) return false;
    final u = a['u'];
    if (u is! String) return false;
    // a tap sends it again, from here or through the phone as it stands
    await _ownHandedDrop(await live.open(), u);
    // every slice of it again: the phone kept none of the refused try
    chunkDone.remove(u);
    chunkDoneAt.remove(u);
    final n = await (await live.open()).update(
      'messages',
      {'sent': kNotSent},
      where: "msg_uid = ? AND direction = 'out' AND peer_id = ? AND sent = 0",
      whereArgs: [u, chat.id],
    );
    if (n == 0) return false;
    _bumpChatRev(chat.id);
    notifyListeners();
    return true;
  }

  // ---- on the phone ----

  // a device's answer, as own sync hands it
  Future<bool> _ownAnswerIn(
    int ident,
    OwnPeer from,
    OwnChat chat,
    String frame,
  ) async {
    if (!linkedDevicesOn || linkedRole) return false;
    if (ident != kMainIdent || chat.group) return false;
    final own = _ownSync;
    if (own == null) return false;
    // a device removed since is no device of mine: a stolen one stops here
    final listed = (await own.others(
      ident,
    )).any((p) => p.id == from.id && p.key == from.key);
    if (!listed) return false;
    final a = ownAnswerOf(frame);
    if (a == null) return _ownMediaAnswerIn(from, chat, frame);
    final d = await live.open();
    // one taken already goes no more: the same frame sent again, or words
    // sent once, here or from another device, taken back or burnt since
    final fk = _answerKey('f', chat, frame);
    final tk = a.kind == AnswerKind.text ? _answerKey('t', chat, a.uid) : null;
    if (await _answerSeen(d, fk) != null) return true;
    if (tk != null &&
        (await _answerSeen(d, tk) != null || await live.messageExists(a.uid))) {
      return true;
    }
    if (!await _ownAnswerCounted(d, from)) {
      await _ownManyAnswers(d, from);
      await _ownAnswerNo(chat, a, kAnswerTooMany);
      return false;
    }
    // kept only once taken: a throw or a refusal leaves no key, so the
    // computer's try again goes through and hears the refusal again
    Future<void> taken() async {
      await _answerNote(d, fk);
      if (tk != null) await _answerNote(d, tk);
    }

    // nothing of the everyday account leaves while the decoy is open: it
    // waits in the everyday database with its device, and goes once the
    // pin opens it
    if (everydayHeld) {
      final n =
          Sqflite.firstIntValue(
            await d.rawQuery('SELECT COUNT(*) FROM own_answers_held'),
          ) ??
          0;
      if (n >= kOwnAnswersHeldMost) return false;
      await d.insert('own_answers_held', {
        'uid': fk,
        'chat': ownChatName(chat),
        'frame': frame,
        'dev': from.id,
        'dkey': from.key,
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
      await taken();
      return true;
    }
    if (!await _ownAnswerGo(chat, a)) return false;
    await taken();
    return true;
  }

  // a key of own_answers_seen: what kind, in which chat, of what
  String _answerKey(String kind, OwnChat chat, String of) =>
      ownHash('$kind\n${ownChatName(chat)}\n$of');

  Future<void> _answerForget(Database d, String k) =>
      d.delete('own_answers_seen', where: 'k = ?', whereArgs: [k]);

  // a kept key: null when not kept, else its words ('' for none)
  Future<String?> _answerSeen(Database d, String k) async {
    final r = await d.query(
      'own_answers_seen',
      columns: ['text'],
      where: 'k = ?',
      whereArgs: [k],
      limit: 1,
    );
    return r.isEmpty ? null : (r.first['text'] as String? ?? '');
  }

  Future<void> _answerNote(Database d, String k, [String? text]) async {
    final now = answerClock();
    await d.delete(
      'own_answers_seen',
      where: 'at < ?',
      whereArgs: [now - kOwnAnswersKeptFor.inMilliseconds],
    );
    await d.insert('own_answers_seen', {
      'k': k,
      'at': now,
      'text': text,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // what waited while the decoy was open goes now, by the rules as they
  // stand now
  Future<void> _ownAnswersHeldGo() async {
    final own = _ownSync;
    if (own == null || linkedRole || !_ownSends) return;
    if (everydayHeld) return;
    final d = await live.open();
    final listed = await own.others(kMainIdent);
    for (final r in await d.query(
      'own_answers_held',
      orderBy: 'rowid',
      limit: 64,
    )) {
      Future<void> done() =>
          d.delete('own_answers_held', where: 'uid = ?', whereArgs: [r['uid']]);
      final chat = ownChatOf(r['chat']);
      final frame = r['frame'] as String;
      final a = ownAnswerOf(frame);
      final m = a == null ? ownMediaOf(frame) : null;
      // a device removed meanwhile hands nothing, held or not
      final still = listed.any((p) => p.id == r['dev'] && p.key == r['dkey']);
      if (chat == null || (a == null && m == null) || !still) {
        await done();
        continue;
      }
      try {
        if (a != null) {
          await _ownAnswerGo(chat, a);
        } else {
          await _ownMediaGo(chat, _answerLabel(r['dev'], r['dkey']), m!);
        }
        await done();
      } catch (e) {
        // kept for the next pass
        dlog('answers: one held not sent (${e.runtimeType})');
      }
    }
  }

  // whether a device's answer may go to [chat]: null not, true as a chat
  // of the developer's inbox, false passed on in a chat of mine
  Future<bool?> _answerableHere(OwnChat chat) async {
    final id = chat.id;
    if (chat.group || isDevId(id) || isDevChat(id) || isOwnNotes(chat)) {
      return null;
    }
    // a hidden chat is no chat a computer answers, whatever its rows say
    if (session.isHidden(id) || _routeOf(id, null) != RouteTo.everyday) {
      return null;
    }
    final c = await live.getContact(id);
    if (c == null) return null;
    if (await blockedAnywhere(id)) return null;
    if (_devIdentity &&
        (await live.support.has(id) || await live.hasViaDev(id))) {
      return true;
    }
    return passableContact(c) ? false : null;
  }

  Future<bool> _ownAnswerGo(OwnChat chat, OwnAnswer a) async {
    final id = chat.id;
    final inbox = await _answerableHere(chat);
    if (inbox == null) {
      await _ownAnswerNo(chat, a, kAnswerNotInbox);
      return false;
    }
    final d = await live.open();
    // a row of mine in this chat
    Future<bool> mine(String uid, {bool edit = false}) async => (await d.query(
      'messages',
      columns: ['id'],
      where:
          "msg_uid = ? AND direction = 'out' AND peer_id = ? AND "
          "(group_id IS NULL OR group_id = '')"
          "${edit ? ' AND sticker IS NULL' : ''}",
      whereArgs: [uid, id],
      limit: 1,
    )).isNotEmpty;
    switch (a.kind) {
      case AnswerKind.text:
        if (await live.messageExists(a.uid)) return true;
        // taken back on the computer before its words came: they never go
        if (await _answerSeen(d, _answerKey('un', chat, a.uid)) != null) {
          return true;
        }
        // edited there first: the words as they stand now go
        final edited = await _answerSeen(d, _answerKey('ed', chat, a.uid));
        final q = a.reply;
        final quoted = q != null && (await live.chatOf(q))?.$1 == id;
        // the first answer takes a waiting chat on, as his own does
        if (inbox) await answerSupport(id);
        await live.saveMessage(
          id,
          'out',
          edited != null && edited.isNotEmpty ? edited : a.text,
          msgUid: a.uid,
          replyTo: quoted ? q : null,
          burnSecs: a.burn,
          preview: a.preview == null ? null : jsonEncode(a.preview),
          sent: 0,
        );
        // its clock here starts once the chat is opened on this phone: a
        // timed answer from a computer never burns unseen
        if (a.burn != null) {
          await d.update(
            'messages',
            {'burn_at': kAnswerUnseenBurn},
            where: "msg_uid = ? AND direction = 'out' AND burn_at IS NULL",
            whereArgs: [a.uid],
          );
        }
        unawaited(_ownAnswerSend(id, a.uid));
      case AnswerKind.reaction:
        final at = await live.chatOf(a.uid);
        if (at == null || at.$1 != id || at.$2 != null) return false;
        if (a.text.isEmpty) {
          await live.removeReaction(a.uid, '');
        } else {
          await live.addReaction(a.uid, '', a.text);
        }
        await reactInChat(id, a.uid, a.text);
      case AnswerKind.edit:
        // its words not here yet: the edit waits for them
        if (!await live.messageExists(a.uid)) {
          await _answerNote(d, _answerKey('ed', chat, a.uid), a.text);
          return true;
        }
        if (!await mine(a.uid, edit: true)) return false;
        await live.editMessage(a.uid, a.text);
        await editInChat(id, a.uid, a.text);
      case AnswerKind.takeBack:
        // its words not here yet: they never go when they come
        if (!await live.messageExists(a.uid)) {
          await _answerNote(d, _answerKey('un', chat, a.uid));
          return true;
        }
        if (!await mine(a.uid)) return false;
        await takeDropBackOf(a.uid);
        await live.deleteMessage(a.uid);
        unawaited(_io.unnotifyMessage(a.uid));
        await unsendInChat(id, a.uid);
      case AnswerKind.clear:
        // never in his inbox, and only to someone whose app takes it. the
        // phone sends it as its own and keeps its own copy: a computer's
        // clear stays on it (kOwnChatEndsBothWays)
        if (inbox) return false;
        final offer = await clearOfferOf(id);
        if (!offer.shown || !offer.peerCan) return false;
        await clearChat(id, both: true, here: kOwnChatEndsBothWays);
    }
    chatChanged(id);
    await refreshContacts();
    return true;
  }

  // the media chunks' sender for a device's slices: no other device's or
  // contact's slices join them
  String _answerLabel(Object? dev, Object? key) => 'oa:$dev:$key';

  // a device's picture, sticker or file, or a slice of one: taken by the
  // rules of an answer, gathered here, and sent once whole and looked at
  Future<bool> _ownMediaAnswerIn(
    OwnPeer from,
    OwnChat chat,
    String frame,
  ) async {
    final m = ownMediaOf(frame);
    if (m == null) return false;
    final d = await live.open();
    final sliced = m.total > 1;
    // a whole one taken goes no more. slices of one unfinished are not
    // noted: a try again after a drop gathers them again
    final fk = _answerKey('f', chat, frame);
    if (!sliced && await _answerSeen(d, fk) != null) return true;
    // sent whole already, here or from another device
    if (await live.messageExists(m.uid)) return true;
    final label = _answerLabel(from.id, from.key);
    // refused: the rest of that try is refused with no more words; its
    // first slice, or any slice after a gap, is a try again, and hears
    // again if refused again
    if (await _ownRefusedTry(d, chat, m)) return false;
    // the first slice of it counts as one answer, and names its device
    final mk = _answerKey('m', chat, m.uid);
    final owner = await _answerSeen(d, mk);
    if (owner != null && owner != label) return false;
    // while the decoy is open a picture or file is held whole or not at
    // all: refused at its first slice when all of it does not fit, before
    // it counts, and words keep their room
    if (everydayHeld) {
      final n =
          Sqflite.firstIntValue(
            await d.rawQuery('SELECT COUNT(*) FROM own_answers_held'),
          ) ??
          0;
      final most = kOwnAnswersHeldMost - kOwnAnswersHeldWords;
      if (owner == null ? n + m.total > most : n >= most) {
        await _ownMediaNo(chat, m.uid, kAnswerNotInbox, label: label);
        return false;
      }
    }
    // so many half sent per device, refused before they count: a new one,
    // or one whose slices went
    final fresh =
        owner == null ||
        (!everydayHeld && await live.mediaChunkSender(m.uid) == null);
    if (sliced && fresh && await _ownMediaUnfinished(d, label, m.uid)) {
      await _ownMediaNo(chat, m.uid, kAnswerTooMany, label: label);
      return false;
    }
    if (owner == null) {
      if (!await _ownAnswerCounted(d, from)) {
        await _ownManyAnswers(d, from);
        await _ownMediaNo(chat, m.uid, kAnswerTooMany, label: label);
        return false;
      }
      await _answerNote(d, mk, label);
    }
    if (everydayHeld) {
      await d.insert('own_answers_held', {
        'uid': fk,
        'chat': ownChatName(chat),
        'frame': frame,
        'dev': from.id,
        'dkey': from.key,
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
      if (!sliced) await _answerNote(d, fk);
      return true;
    }
    if (!await _ownMediaGo(chat, label, m)) return false;
    if (!sliced) await _answerNote(d, fk);
    return true;
  }

  Future<bool> _ownMediaGo(OwnChat chat, String label, OwnMedia m) async {
    final id = chat.id;
    final inbox = await _answerableHere(chat);
    if (inbox == null) {
      await _ownMediaNo(chat, m.uid, kAnswerNotInbox, label: label);
      return false;
    }
    if (await live.messageExists(m.uid)) return true;
    final d = await live.open();
    // the rest of a try refused meanwhile, held behind the decoy: none of it
    if (await _ownRefusedTry(d, chat, m)) return false;
    // taken back on the computer before it came: it never goes
    if (await _answerSeen(d, _answerKey('un', chat, m.uid)) != null) {
      await live.dropMediaChunks(m.uid, from: label);
      return true;
    }
    var text = m.caption;
    String? sticker, mediaPath, filePath;
    if (m.kind == MediaKind.sticker) {
      final w = StickerWire.parse(m.sticker);
      final lib = await _stickers();
      // a sticker of a pack this phone has, or none
      if (w == null || lib?.sticker(w.ref) == null) {
        await _ownMediaNo(chat, m.uid, kAnswerNotInbox);
        return false;
      }
      text = stickerText(w, m.caption, lib);
      sticker = w.value;
    } else {
      // released from the decoy's hold: the same cap as a slice that came
      if (m.total > 1 &&
          await live.mediaChunkSender(m.uid) == null &&
          await _ownMediaUnfinished(d, label, m.uid)) {
        await _ownMediaNo(chat, m.uid, kAnswerTooMany, label: label);
        return false;
      }
      final path = await _ownMediaWhole(chat, label, m);
      if (path == null) return true;
      if (path.isEmpty) {
        await _ownMediaNo(chat, m.uid, kAnswerNotInbox, label: label);
        return false;
      }
      if (m.kind == MediaKind.picture) {
        mediaPath = path;
      } else {
        filePath = path;
      }
    }
    final q = m.reply;
    final quoted = q != null && (await live.chatOf(q))?.$1 == id;
    // the first answer takes a waiting chat on, as his own does
    if (inbox) await answerSupport(id);
    await live.saveMessage(
      id,
      'out',
      text,
      msgUid: m.uid,
      replyTo: quoted ? q : null,
      burnSecs: m.burn,
      mediaPath: mediaPath,
      filePath: filePath,
      fileName: m.kind == MediaKind.file ? m.fileName : null,
      secure: m.secure,
      album: m.album,
      spoiler: m.spoiler,
      sticker: sticker,
      sent: 0,
    );
    // its clock here starts once the chat is opened on this phone
    if (m.burn != null) {
      await d.update(
        'messages',
        {'burn_at': kAnswerUnseenBurn},
        where: "msg_uid = ? AND direction = 'out' AND burn_at IS NULL",
        whereArgs: [m.uid],
      );
    }
    unawaited(_ownAnswerSend(id, m.uid));
    chatChanged(id);
    await refreshContacts();
    return true;
  }

  // a device's picture or file whole on disk under a received name: its
  // path, null while slices are still to come, '' for one refused (not a
  // jpeg, png or gif, too big, slices that do not join)
  Future<String?> _ownMediaWhole(OwnChat chat, String label, OwnMedia m) async {
    final picture = m.kind == MediaKind.picture;
    final c = live.container;
    final out = picture
        ? await receivedImageFor(c)
        : await receivedFileFor(m.fileName!, c);
    try {
      if (m.total == 1) {
        await out.writeAsBytes(base64Decode(m.slice!), flush: true);
      } else {
        final owner = await live.mediaChunkSender(m.uid);
        if (owner != null && owner != label) return '';
        final have = await live.putMediaChunk(
          m.uid,
          m.index,
          m.slice!,
          m.total,
          m.burn,
          from: label,
        );
        final open = '$kOwnMediaOpenMeta${m.uid}';
        if (have < m.total) {
          // its chat noted, so a trim or a sweep that takes it is told
          await (await live.open()).insert('signal_meta', {
            'k': open,
            'v': ownChatName(chat),
          }, conflictAlgorithm: ConflictAlgorithm.replace);
          // what waits unfinished has the contacts' ceiling: this one stays
          final gone = await live.trimUnfinishedMedia(
            keep: {..._inflightUids, m.uid},
          );
          if (gone.isNotEmpty) await _ownMediaLost();
          return null;
        }
        await saveSlices(out, m.total, (i) => live.mediaChunkSlice(m.uid, i));
        // joined: no longer lost when its slices go
        await (await live.open()).delete(
          'signal_meta',
          where: 'k = ?',
          whereArgs: [open],
        );
        await live.dropMediaChunks(m.uid, from: label);
      }
    } catch (e) {
      dlog('answers: a file not joined (${e.runtimeType})');
      await live.dropMediaChunks(m.uid, from: label);
      await shredFile(out.path);
      return '';
    }
    final size = await out.length();
    final most = picture ? kAnswerPictureBytes : kAnswerFileBytes;
    var fits = size > 0 && size <= most;
    // a picture is a jpeg, a png or a gif by its first bytes, nothing else
    var ext = 'jpg';
    if (fits && picture) {
      final head = await pictureHeadOf(out.path);
      fits = kindMayDecode(pictureKind(head));
      ext = pictureExt(head);
    }
    if (!fits) {
      await shredFile(out.path);
      return '';
    }
    // named by its bytes, as a contact's is: a gif goes as one ('gf')
    if (picture && ext != 'jpg' && out.path.endsWith('.jpg')) {
      final at = out.path.substring(0, out.path.length - 4);
      try {
        return (await out.rename('$at.$ext')).path;
      } catch (e) {
        dlog('answers: a picture not named (${e.runtimeType})');
        await shredFile(out.path);
        return '';
      }
    }
    return out.path;
  }

  // whether [m] is the rest of a refused try: a later slice within the gap,
  // which keeps the gap open. else the refusal is forgotten
  Future<bool> _ownRefusedTry(Database d, OwnChat chat, OwnMedia m) async {
    final xk = _answerKey('mx', chat, m.uid);
    final x = await _answerSeen(d, xk);
    if (x == null) return false;
    final now = answerClock();
    final at = int.tryParse(x) ?? 0;
    if (m.index > 0 && now - at < kOwnRefusedTry.inMilliseconds) {
      await _answerNote(d, xk, '$now');
      return true;
    }
    await _answerForget(d, xk);
    return false;
  }

  // what was held or gathered of a refused picture or file goes, so none of
  // it waits unfinished
  Future<void> _ownMediaDrop(
    Database d,
    OwnChat chat,
    String label,
    String uid,
  ) async {
    for (final r in await d.query(
      'own_answers_held',
      columns: ['uid', 'frame', 'dev', 'dkey'],
      where: 'chat = ?',
      whereArgs: [ownChatName(chat)],
    )) {
      // only the refused computer's own
      if (_answerLabel(r['dev'], r['dkey']) != label) continue;
      if (ownMediaOf(r['frame'] as String)?.uid != uid) continue;
      await d.delete(
        'own_answers_held',
        where: 'uid = ?',
        whereArgs: [r['uid']],
      );
    }
    await live.dropMediaChunks(uid, from: label);
  }

  // a refused or lost one is owned by none and waits no more
  Future<void> _ownMediaForget(Database d, OwnChat chat, String uid) async {
    await _answerForget(d, _answerKey('m', chat, uid));
    await d.delete(
      'signal_meta',
      where: 'k = ?',
      whereArgs: ['$kOwnMediaOpenMeta$uid'],
    );
  }

  // whether [label] has its most pictures and files half sent, [uid] aside:
  // slices gathered, and slices held behind the decoy
  Future<bool> _ownMediaUnfinished(Database d, String label, String uid) async {
    final ids = {
      for (final r in await d.query(
        'media_chunks',
        distinct: true,
        columns: ['media_id'],
        where: 'sender = ? AND media_id != ?',
        whereArgs: [label, uid],
      ))
        r['media_id'] as String,
    };
    if (ids.length >= kOwnMediaUnfinishedMost) return true;
    for (final r in await d.query(
      'own_answers_held',
      columns: ['frame', 'dev', 'dkey'],
    )) {
      if (_answerLabel(r['dev'], r['dkey']) != label) continue;
      final m = ownMediaOf(r['frame'] as String);
      if (m != null && m.total > 1 && m.uid != uid) ids.add(m.uid);
      if (ids.length >= kOwnMediaUnfinishedMost) return true;
    }
    return false;
  }

  // on his phone: a computer's half gathered picture or file whose slices a
  // trim or a sweep took is told once, and owned by none, so a try again
  // starts afresh
  Future<void> _ownMediaLost() async {
    if (linkedRole) return;
    try {
      final d = await live.open();
      for (final r in await d.query(
        'signal_meta',
        columns: ['k', 'v'],
        where: 'k LIKE ?',
        whereArgs: ['$kOwnMediaOpenMeta%'],
      )) {
        final k = r['k'] as String;
        final uid = k.substring(kOwnMediaOpenMeta.length);
        if (await live.mediaChunkSender(uid) != null) continue;
        await d.delete('signal_meta', where: 'k = ?', whereArgs: [k]);
        final chat = ownChatOf(r['v']);
        if (chat == null || await live.messageExists(uid)) continue;
        await _ownMediaNo(chat, uid, kAnswerNotInbox);
      }
    } catch (e) {
      dlog('answers: lost ones not told (${e.runtimeType})');
    }
  }

  // the device hears its picture, sticker or file did not go, once
  Future<void> _ownMediaNo(
    OwnChat chat,
    String uid,
    String why, {
    String? label,
  }) async {
    try {
      final d = await live.open();
      if (label != null) await _ownMediaDrop(d, chat, label, uid);
      await _ownMediaForget(d, chat, uid);
      final k = _answerKey('mx', chat, uid);
      if (await _answerSeen(d, k) != null) return;
      // when, so a slice past the gap starts a try again
      await _answerNote(d, k, '${answerClock()}');
      await _ownSync?.op(kMainIdent, 'answer', chat, {'u': uid, 'x': why});
    } catch (e) {
      dlog('answers: refusal not told (${e.runtimeType})');
    }
  }

  // the answer's row goes now, as the outbox sends one: sealed on his key,
  // copied to my devices, tried again by the outbox if it does not go
  Future<void> _ownAnswerSend(String id, String uid) async {
    final r = await (await live.open()).query(
      'messages',
      where: "msg_uid = ? AND direction = 'out' AND peer_id = ? AND sent = 0",
      whereArgs: [uid, id],
      limit: 1,
    );
    if (r.isEmpty || !claimSend(uid)) return;
    try {
      await _drainOne(r.first, live);
    } catch (e) {
      dlog('answers: not sent now (${e.runtimeType})');
    } finally {
      releaseSend(uid);
    }
  }

  // the device hears a text of its did not go, so its row says not sent
  Future<void> _ownAnswerNo(OwnChat chat, OwnAnswer a, String why) async {
    if (a.kind != AnswerKind.text) return;
    try {
      await _ownSync?.op(kMainIdent, 'answer', chat, {'u': a.uid, 'x': why});
    } catch (e) {
      dlog('answers: refusal not told (${e.runtimeType})');
    }
  }

  // one more answer of [from]'s this hour, or none past the cap. read and
  // written in one go, so two at once cannot both take the last place
  Future<bool> _ownAnswerCounted(Database d, OwnPeer from) async {
    final k = 'own_answers:${from.id}:${from.key}';
    final now = answerClock();
    return d.transaction((t) async {
      final r = await t.query(
        'signal_meta',
        columns: ['v'],
        where: 'k = ?',
        whereArgs: [k],
        limit: 1,
      );
      var at = <int>[];
      if (r.isNotEmpty) {
        try {
          at = [
            for (final x in jsonDecode(r.first['v'] as String) as List)
              if (x is int && x <= now && now - x < 3600000) x,
          ];
        } catch (_) {
          // a count that does not read starts again
        }
      }
      if (at.length >= kOwnAnswersAnHour) return false;
      at.add(now);
      await t.insert('signal_meta', {
        'k': k,
        'v': jsonEncode(at),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return true;
    });
  }

  /// on his phone: a computer's timed answers in [peer]'s chat start their
  /// clocks, now that the chat is open here
  Future<void> answersSeen(String peer) async {
    if (!linkedDevicesOn || linkedRole || sessionQuiet) return;
    final own = _ownSync;
    if (own == null) return;
    final Database d;
    final List<Map<String, Object?>> rows;
    try {
      // no device listed, no computer's answer waits: the last removal
      // started their clocks (answersUnseenGo)
      if ((await own.others(kMainIdent)).isEmpty) return;
      d = await live.open();
      rows = await d.query(
        'messages',
        columns: ['id', 'burn_secs'],
        // one still on its way starts its clock once it went, not before
        where: "peer_id = ? AND direction = 'out' AND burn_at = ? AND sent = 1",
        whereArgs: [peer, kAnswerUnseenBurn],
      );
    } catch (e) {
      // every phone's chat open asks: a read that fails starts no clock
      dlog('answers: unseen not read (${e.runtimeType})');
      return;
    }
    if (rows.isEmpty) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final r in rows) {
      final secs = (r['burn_secs'] as num?)?.toInt() ?? 0;
      await d.update(
        'messages',
        {'burn_at': now + secs * 1000},
        where: 'id = ? AND burn_at = ?',
        whereArgs: [r['id'], kAnswerUnseenBurn],
      );
    }
    chatChanged(peer);
  }

  /// on his phone, the last device of mine removed: every computer's answer
  /// still waiting for its chat to be opened starts its clock now, since
  /// answersSeen asks no more. one still on its way starts it too: it burns
  /// an hour from now at the earliest (kAnswerBurns)
  Future<void> answersUnseenGo() async {
    final own = _ownSync;
    if (!linkedDevicesOn || own == null || linkedRole || sessionQuiet) return;
    try {
      if ((await own.others(kMainIdent)).isNotEmpty) return;
      final d = await live.open();
      final rows = await d.query(
        'messages',
        columns: ['id', 'peer_id', 'burn_secs'],
        where: "direction = 'out' AND burn_at = ?",
        whereArgs: [kAnswerUnseenBurn],
      );
      final now = DateTime.now().millisecondsSinceEpoch;
      final peers = <String>{};
      for (final r in rows) {
        final secs = (r['burn_secs'] as num?)?.toInt() ?? 0;
        await d.update(
          'messages',
          {'burn_at': now + secs * 1000},
          where: 'id = ? AND burn_at = ?',
          whereArgs: [r['id'], kAnswerUnseenBurn],
        );
        peers.add(r['peer_id'] as String);
      }
      peers.forEach(chatChanged);
    } catch (e) {
      dlog('answers: unseen not started (${e.runtimeType})');
    }
  }

  // a computer past its answers: the devices notice on the home, once
  Future<void> _ownManyAnswers(Database d, OwnPeer from) async {
    final uids = await ownDevicesWithKeys(d, kMainIdent, [
      (id: from.id, key: from.key),
    ]);
    if (uids.isEmpty) return;
    await d.insert('dev_marks', {
      'ident': kMainIdent,
      'peer': '',
      'kind': kManyAnswersNoticeMark,
      'key': uids.first,
      'at': answerClock(),
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
    await readLinkNotices(d);
  }
}

/// a contact a computer's words may pass on to through the phone: accepted,
/// written back (so nothing of a first contact's proof is owed), not
/// blocked, and screenshots not blocked in the chat (those stay the
/// phone's alone)
bool passableContact(Map<String, Object?> c) =>
    c['accepted'] == 1 &&
    c['back_paired'] == 1 &&
    (c['blocked'] as int? ?? 0) == 0 &&
    (c['shots_on'] as int? ?? 0) != 1;
