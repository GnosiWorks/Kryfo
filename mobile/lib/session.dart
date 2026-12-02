// SPDX-License-Identifier: GPL-3.0-or-later
// the open session, as the screens and AppState reach it. they never name a
// database, so which container holds a chat is decided in this one place.
// with no vault every call is the primary's. with one, a chat's calls go to
// the container that holds it, the lists are read from both and merged, and
// a new chat always starts in the primary: hiding is always a move of its own

import 'dart:io';
import 'dart:typed_data';

import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'album.dart' show AlbumTag;
import 'container.dart';
import 'devchat/dev_chat.dart' show DevChat;
import 'devchat/dev_key.dart' show isDevChat;
import 'devchat/support.dart' show SupportChats;
import 'devices/own_sync.dart' show OwnChat, kOwnNotes, ownNoted;
import 'dlog.dart';
import 'drafts.dart' show KeptDraft;
import 'main.dart' show ChatHit, HaloDb, kFrameReaction, kFrameUnsend, wallKey;
import 'media_send.dart' show cancelMediaSend, mediaInflight;
import 'polls.dart' show PollSpec, PollVote;
import 'scam_prefs.dart' show loadScamShieldOn;
import 'search.dart' show SearchKind;
import 'shred.dart' show shredFile;
import 'translate/hub.dart' show TranslationHub;
import 'translate/settings.dart' show forgetChatTranslate;

class Session {
  Session(this.primary) : vault = null, _people = const {}, _groups = const {};

  Session._(this.primary, this.vault, this._people, this._groups);

  // which chats are the vault's is read once, here, from its own rows, so
  // nothing on the everyday side has to say
  static Future<Session> withVault(HaloDb primary, HaloDb vault) async {
    final held = await vault.heldChats();
    // someone the vault holds only as a key, a hidden group's member, keeps
    // their own chat where the primary holds them too
    final keysOnly = held.people.entries.any((e) => !e.value);
    final there = keysOnly
        ? (await primary.heldChats()).people.keys.toSet()
        : const <String>{};
    // the developer chat is never the vault's, whatever its rows say
    return Session._(primary, vault, {
      for (final e in held.people.entries)
        if (!isDevChat(e.key) && (e.value || !there.contains(e.key))) e.key,
    }, held.groups);
  }

  // the everyday or the decoy database, with the identity and settings
  final HaloDb primary;
  // the hidden chats of that identity, while their pin has them open
  final HaloDb? vault;
  // the people and groups whose chats the vault holds
  final Set<String> _people;
  final Set<String> _groups;

  /// the same databases open as in [at]: no lock, pin or vault change
  /// came between. [vault] false looks at the primary alone
  bool holdsSame(Session at, {bool vault = true}) =>
      identical(primary, at.primary) &&
      (!vault || identical(this.vault, at.vault));

  // settings are the primary's. a chat's folders are its owner's (folderOf)
  HaloContainer get container => primary.container;

  // the developer chat is the primary's alone: never hidden, and a vault's
  // own row is never read
  DevChat get devChat => primary.devChat;

  // the support inbox is the primary's: only the everyday container of the
  // developer's own phone ever files one
  SupportChats get support => primary.support;

  // a chat only this session shows
  bool isHidden(String chatId) => identical(_ofChat(chatId), vault);

  // what a chat's draft, read mark and progress are kept under: the
  // container that holds it and its id
  String chatKey(String chatId) => _ofChat(chatId).container.chatKey(chatId);

  // where a chat's draft is kept: the container that holds it, so a hidden
  // chat's is never written outside the vault
  HaloDb draftsOf(String chatId) => _ofChat(chatId);

  /// the drafts home shows, newest first: each container's own rows, so a
  /// chat both hold for a moment shows its owner's
  Future<List<KeptDraft>> drafts() async {
    final v = vault;
    HaloDb owner(KeptDraft d) => d.group ? _ofGroup(d.chat) : _ofPeer(d.chat);
    List<KeptDraft> own(HaloDb db, List<KeptDraft> all) => [
      for (final d in all)
        if (identical(owner(d), db)) d,
    ];
    final mine = own(primary, await primary.drafts());
    if (v == null || !v.isOpen) return mine;
    final hidden = own(v, await v.drafts());
    return [...mine, ...hidden]
      ..sort((a, b) => b.draft.at.compareTo(a.draft.at));
  }

  // the tags a chat's notifications went under, in each container open
  Future<Set<String>> notifTagsOf(String chat) async {
    final v = vault;
    return {
      ?await primary.notifTagOf(chat),
      if (v != null && v.isOpen) ?await v.notifTagOf(chat),
    };
  }

  // the message notification [id] rang for in [chat], in whichever open
  // container kept it
  Future<String?> ringOf(int id, String chat) async {
    final v = vault;
    if (v != null && v.isOpen) {
      final u = await v.ringOf(id, chat);
      if (u != null) return u;
    }
    return primary.ringOf(id, chat);
  }

  Future<void> forgetRings({String? chat, String? msgUid}) async {
    for (final d in [primary, ?vault]) {
      await d.forgetRings(chat: chat, msgUid: msgUid);
    }
  }

  // the chat a tapped notification's tag stands for, in the container that
  // made it. a shut vault's tags name nothing here
  Future<String?> chatOfNotifTag(String tag) async {
    final v = vault;
    if (v != null && v.isOpen) {
      final c = await v.notifChatOf(tag);
      if (c != null) return c;
    }
    return primary.notifChatOf(tag);
  }

  // the people whose chats the vault holds: receiving tries them too, and
  // never files them as everyday requests
  Set<String> get hiddenPeople => vault == null ? const {} : _people;

  // where a chat's photos, voice notes, files and wallpaper go: beside the
  // rows that point at them
  Future<Directory> folderOf(String chatId, String name) =>
      _ofChat(chatId).container.folder(name);
  Future<Directory> mediaDirOf(String chatId) => folderOf(chatId, 'media');

  // a feature's own small table (translate/settings.dart): its settings in
  // the primary, a chat's row beside the chat
  Future<Database> settingsDb() => primary.open();
  Future<Database> chatDb(String chatId) => _ofChat(chatId).open();
  // every container open now: the primary, and the vault while it is open
  Future<List<Database>> openDbs() async => [
    await primary.open(),
    if (vault case final v? when v.isOpen) await v.open(),
  ];

  HaloDb _ofPeer(String haloId) {
    final v = vault;
    return v != null && _people.contains(haloId) ? v : primary;
  }

  HaloDb _ofGroup(String groupId) {
    final v = vault;
    return v != null && _groups.contains(groupId) ? v : primary;
  }

  /// the container that holds [groupId] in this session
  HaloDb groupDb(String groupId) => _ofGroup(groupId);

  HaloDb _ofChat(String chatId) {
    final v = vault;
    if (v == null) return primary;
    return _people.contains(chatId) || _groups.contains(chatId) ? v : primary;
  }

  // a group's row carries its sender as the peer: the group decides
  HaloDb _ofEither(String? peerId, String? groupId) =>
      groupId != null && groupId.isNotEmpty
      ? _ofGroup(groupId)
      : _ofPeer(peerId ?? '');

  HaloDb _ofMessage(Map<String, Object?> r) =>
      _ofEither(r['peer_id'] as String?, r['group_id'] as String?);

  // the vault's when it holds the row, else the chat's when the call names
  // one, so a write for a hidden chat never lands in the primary
  Future<HaloDb> _ofUid(String uid, {String? peer, String? group}) async {
    final v = vault;
    if (v == null) return primary;
    if (await v.messageExists(uid)) return v;
    if (group != null && group.isNotEmpty) return _ofGroup(group);
    if (peer != null) return _ofPeer(peer);
    return primary;
  }

  // the rows of [d] that are its own: a chat both hold for a moment, a
  // hide cut short, shows once, from its owner
  static List<Map<String, Object?>> _own(
    HaloDb d,
    List<Map<String, Object?>> rows,
    HaloDb Function(Map<String, Object?>) owner,
  ) => [
    for (final r in rows)
      if (identical(owner(r), d)) r,
  ];

  HaloDb _personRow(Map<String, Object?> r) => _ofPeer(r['halo_id'] as String);
  HaloDb _groupRow(Map<String, Object?> r) => _ofGroup(r['group_id'] as String);

  // two lists, each already in [key] order, as one. each keeps its own
  // order, so a list sorted by arrival stays so. the limit comes after
  static List<Map<String, Object?>> _merge(
    List<Map<String, Object?>> a,
    List<Map<String, Object?>> b,
    String key, {
    bool newestFirst = true,
    int? limit,
  }) {
    // a message row without written_at says when it came
    int k(Map<String, Object?> r) =>
        ((r[key] ?? (key == 'written_at' ? r['sent_at'] : null)) as num?)
            ?.toInt() ??
        0;
    final out = <Map<String, Object?>>[];
    var i = 0;
    var j = 0;
    while (i < a.length || j < b.length) {
      if (limit != null && out.length >= limit) break;
      final fromA =
          j >= b.length ||
          (i < a.length &&
              (newestFirst ? k(a[i]) >= k(b[j]) : k(a[i]) <= k(b[j])));
      out.add(fromA ? a[i++] : b[j++]);
    }
    return out;
  }

  // what the person did on a chat of the everyday side, for my other
  // devices (own_sync.dart): never a hidden chat's, never the decoy's
  void _ownTell(HaloDb d, String kind, OwnChat chat, Map<String, Object?> a) {
    if (!_ownTells(d)) return;
    ownNoted?.call(kind, chat, a);
  }

  // whether a doing on [d] is told at all: own sync runs, and [d] is the
  // everyday container's primary. nothing more is read when it is not
  bool _ownTells(HaloDb d) =>
      ownNoted != null &&
      identical(d, primary) &&
      primary.container == HaloContainer.everyday;

  static int _now() => DateTime.now().millisecondsSinceEpoch;

  // ---- one contact's chat ----
  Future<void> acceptRequest(String haloId) =>
      _ofPeer(haloId).acceptRequest(haloId);
  // on their row, in the container that holds them
  Future<void> setAckOwed(String haloId, bool owed) =>
      _ofPeer(haloId).setAckOwed(haloId, owed);
  Future<bool> ackLost(String haloId) => _ofPeer(haloId).ackLost(haloId);
  Future<void> assignUidIfMissing(String peerId, int sentAtMs, String uid) =>
      _ofPeer(peerId).assignUidIfMissing(peerId, sentAtMs, uid);
  Future<void> clearConversation(String peerId) async {
    final d = _ofPeer(peerId);
    await d.clearConversation(peerId);
    _ownTell(d, 'clear', (id: peerId, group: false), {'t': _now()});
  }

  /// a clear for both of [peerId]'s chat taken on [d]: my devices clear
  /// theirs up to [t], not up to now
  void tellClearUpTo(HaloDb d, String peerId, int t) =>
      _ownTell(d, 'clear', (id: peerId, group: false), {'t': t});

  Future<void> clearKeyChanged(String haloId) =>
      _ofPeer(haloId).clearKeyChanged(haloId);
  Future<void> clearUnread(String peerId) async {
    final d = _ofPeer(peerId);
    await d.clearUnread(peerId);
    _ownTell(d, 'read', (id: peerId, group: false), {'t': _now()});
  }

  Future<int> countMessagesFrom(String peerId) =>
      _ofPeer(peerId).countMessagesFrom(peerId);
  Future<int> countMessagesTo(String peerId) =>
      _ofPeer(peerId).countMessagesTo(peerId);
  Future<void> declineRequest(String haloId) =>
      _ofPeer(haloId).declineRequest(haloId);
  Future<int> deleteAllOf(String chatId) => _ofPeer(chatId).deleteAllOf(chatId);

  /// every note to self, gone: my devices hear the clear (a linked
  /// device's stays on it, as a chat's does)
  Future<int> deleteAllNotes() async {
    final d = _ofPeer(kOwnNotes.id);
    final n = await d.deleteAllOf(kOwnNotes.id);
    _ownTell(d, 'clear', kOwnNotes, {'t': _now()});
    return n;
  }

  Future<void> deleteConversation(String haloId) async {
    final db = _ofPeer(haloId);
    await db.deleteConversation(haloId);
    // the contact row stays, so its trigger does not take the chat's
    // translate switch: it goes here, with what else was set for the chat
    await forgetChatTranslate(db.open, haloId);
    TranslationHub.instance?.forgetChat(haloId);
  }

  Future<void> dismissShield(String haloId) =>
      _ofPeer(haloId).dismissShield(haloId);
  Future<void> dropHeld(String peerId) => _ofPeer(peerId).dropHeld(peerId);
  Future<int?> firstMessageAt(String peerId) =>
      _ofPeer(peerId).firstMessageAt(peerId);
  Future<int?> lastHeardAt(String peerId) =>
      _ofPeer(peerId).lastHeardAt(peerId);
  Future<String?> getAtmosphere(String peerId) =>
      _ofPeer(peerId).getAtmosphere(peerId);
  // a chat's wallpaper, in the container that holds the chat
  Future<Uint8List?> chatPhotoOf(String chatId, {bool group = false}) async =>
      (await (group ? _ofGroup(chatId) : _ofPeer(chatId)).wallpaperRow(
        wallKey(chatId, group: group),
      ))?.photo;
  Future<bool> setChatPhoto(
    String chatId,
    Uint8List photo, {
    bool group = false,
  }) => (group ? _ofGroup(chatId) : _ofPeer(chatId)).setChatPhoto(
    chatId,
    photo,
    group: group,
  );
  Future<void> setChatAtmosphere(
    String chatId,
    String? atmo, {
    bool group = false,
  }) => (group ? _ofGroup(chatId) : _ofPeer(chatId)).setChatAtmosphere(
    chatId,
    atmo,
    group: group,
  );
  // the default is the identity's, hidden chats' too: the primary's
  Future<({String atmo, Uint8List? photo})?> defaultWallpaper() =>
      primary.wallpaperRow('');
  Future<void> setDefaultWallpaper(String atmo, [Uint8List? photo]) =>
      primary.setDefaultWallpaper(atmo, photo);
  Future<double?> wallDim() => primary.wallDim();
  Future<void> setWallDim(double? dim) => primary.setWallDim(dim);
  // a chat's own choice, in the container that holds the chat, so a hidden
  // chat's never lands on the everyday side
  Future<bool?> voiceDisguiseOf(String chatId, {bool group = false}) =>
      (group ? _ofGroup(chatId) : _ofPeer(chatId)).voiceDisguiseOf(
        chatId,
        group: group,
      );
  Future<int?> chatBurnOf(String chatId, {bool group = false}) =>
      (group ? _ofGroup(chatId) : _ofPeer(chatId)).chatBurnOf(
        chatId,
        group: group,
      );

  Future<void> setChatBurn(String chatId, int secs, {bool group = false}) =>
      (group ? _ofGroup(chatId) : _ofPeer(chatId)).setChatBurn(
        chatId,
        secs,
        group: group,
      );

  Future<void> setVoiceDisguise(String chatId, bool on, {bool group = false}) =>
      (group ? _ofGroup(chatId) : _ofPeer(chatId)).setVoiceDisguise(
        chatId,
        on,
        group: group,
      );
  // the database that holds a person's chat
  HaloDb peerDb(String haloId) => _ofPeer(haloId);
  Future<Map<String, Object?>?> getContact(String haloId) =>
      _ofPeer(haloId).getContact(haloId);
  Future<bool> askedBefore(String haloId) =>
      _ofPeer(haloId).askedBefore(haloId);
  Future<bool> isAccepted(String haloId) => _ofPeer(haloId).isAccepted(haloId);
  Future<bool> isBackPaired(String peerId) =>
      _ofPeer(peerId).isBackPaired(peerId);
  Future<bool> theyAsked(String peerId) => _ofPeer(peerId).theyAsked(peerId);
  Future<bool> isBlocked(String haloId) => _ofPeer(haloId).isBlocked(haloId);
  Future<bool> isMuted(String haloId) => _ofPeer(haloId).isMuted(haloId);
  Future<bool> isVerified(String haloId) => _ofPeer(haloId).isVerified(haloId);
  Future<void> setNameCheck(String haloId, int flags) =>
      _ofPeer(haloId).setNameCheck(haloId, flags);
  Future<bool> keyChanged(String haloId) => _ofPeer(haloId).keyChanged(haloId);
  Future<List<Map<String, Object?>>> mediaFor(String peerId) =>
      _ofPeer(peerId).mediaFor(peerId);
  Future<List<Map<String, Object?>>> groupMediaFor(String groupId) =>
      _ofGroup(groupId).groupMediaFor(groupId);
  Future<List<Map<String, Object?>>> messagesAfter(
    String peerId,
    int afterRowid,
  ) => _ofPeer(peerId).messagesAfter(peerId, afterRowid);
  Future<List<Map<String, Object?>>> messagesFor(String peerId) =>
      _ofPeer(peerId).messagesFor(peerId);
  Future<Map<String, Object?>?> messageIn(String peerId, String msgUid) =>
      _ofPeer(peerId).messageIn(peerId, msgUid);
  Future<Map<String, Object?>?> groupMessageIn(String groupId, String msgUid) =>
      _ofGroup(groupId).groupMessageIn(groupId, msgUid);
  Future<List<Map<String, Object?>>> messagesPage(
    String peerId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) => _ofPeer(peerId).messagesPage(
    peerId,
    beforeRowid: beforeRowid,
    beforeAt: beforeAt,
    limit: limit,
  );
  Future<List<Map<String, Object?>>> messagesFrom(
    String peerId, {
    required int rowid,
    int? at,
  }) => _ofPeer(peerId).messagesFrom(peerId, rowid: rowid, at: at);
  Future<void> setArchived(String haloId, bool archived) =>
      _ofPeer(haloId).setArchived(haloId, archived);
  // their timed messages in the other container's groups start counting
  // too, and nothing queued for them there goes. the block holds
  // whatever happens there: one shut meanwhile starts them a day after
  // they came, or at its next sweep
  Future<void> setBlocked(String haloId, bool blocked) async {
    final own = _ofPeer(haloId);
    await own.setBlocked(haloId, blocked);
    if (!blocked) return;
    for (final d in [primary, ?vault]) {
      if (identical(d, own)) continue;
      try {
        await d.lightBurnsFrom(haloId);
        await d.dropQueuedTo(haloId);
      } catch (e) {
        dlog('block: other container not lit (${e.runtimeType})');
      }
    }
  }

  Future<void> setContactPinned(String haloId, bool pinned) =>
      _ofPeer(haloId).setContactPinned(haloId, pinned);
  Future<void> setKeyChanged(String haloId, bool changed) =>
      _ofPeer(haloId).setKeyChanged(haloId, changed);
  Future<void> setMuted(String haloId, bool muted) =>
      _ofPeer(haloId).setMuted(haloId, muted);
  Future<void> setContactHandle(String haloId, String? handle) =>
      _ofPeer(haloId).setContactHandle(haloId, handle);

  Future<void> setNickname(String haloId, String? name) =>
      _ofPeer(haloId).setNickname(haloId, name);
  Future<void> setNote(String haloId, String note) =>
      _ofPeer(haloId).setNote(haloId, note);
  Future<void> setPeerBundle(String haloId, String bundleB64) =>
      _ofPeer(haloId).setPeerBundle(haloId, bundleB64);
  Future<bool> setVerified(String haloId, bool verified, {String? key}) =>
      _ofPeer(haloId).setVerified(haloId, verified, key: key);

  Future<String?> heldKey(String haloId) => _ofPeer(haloId).heldKey(haloId);

  Future<bool> keyHeld(String haloId) => _ofPeer(haloId).keyHeld(haloId);
  Future<int?> healHold(String haloId) => _ofPeer(haloId).healHold(haloId);
  Future<void> releaseHealHold(String haloId) =>
      _ofPeer(haloId).releaseHealHold(haloId);
  Future<List<({int at, int kind})>> healLines(String haloId) =>
      _ofPeer(haloId).healLines(haloId);

  // everyone held in either container, for a list
  Future<Set<String>> heldPeers() async => {
    for (final d in [primary, ?vault]) ...await d.heldPeers(),
  };

  Future<void> acceptNewKey(String haloId) =>
      _ofPeer(haloId).acceptNewKey(haloId);
  Future<Map<String, Object?>?> shieldFor(String haloId) =>
      _ofPeer(haloId).shieldFor(haloId);
  // what the shield made of someone, while it is on. off, no verdict shows,
  // safe or not, whatever it said while it ran
  Future<Map<String, Object?>?> shownShieldFor(String haloId) async =>
      await loadScamShieldOn(container) ? shieldFor(haloId) : null;
  Future<List<({int id, String cipher, int at})>> heldOf(String peerId) =>
      _ofPeer(peerId).heldOf(peerId);
  Future<void> forgetHeld(String peerId, int id) =>
      _ofPeer(peerId).forgetHeld(id);
  // someone new is an add, and an add is the primary's
  Future<void> upsertContact(
    String haloId,
    String onion,
    String xpub, {
    int accepted = 1,
    bool owe = false,
  }) => _ofPeer(
    haloId,
  ).upsertContact(haloId, onion, xpub, accepted: accepted, owe: owe);

  // ---- one group ----
  Future<void> addGroupMember(String groupId, String haloId) =>
      _ofGroup(groupId).addGroupMember(groupId, haloId);
  Future<void> clearGroupConversation(
    String groupId, {
    bool noteGone = true,
  }) async {
    final d = _ofGroup(groupId);
    await d.clearGroupConversation(groupId, noteGone: noteGone);
    _ownTell(d, 'clear', (id: groupId, group: true), {'t': _now()});
  }

  Future<void> clearGroupUnread(String groupId) async {
    final d = _ofGroup(groupId);
    await d.clearGroupUnread(groupId);
    _ownTell(d, 'read', (id: groupId, group: true), {'t': _now()});
  }

  Future<void> deleteGroup(String groupId) =>
      _ofGroup(groupId).deleteGroup(groupId);
  Future<Map<String, Object?>?> getGroup(String groupId) =>
      _ofGroup(groupId).getGroup(groupId);
  Future<String?> getGroupAtmosphere(String groupId) =>
      _ofGroup(groupId).getGroupAtmosphere(groupId);
  Future<List<String>> getGroupMembers(String groupId) =>
      _ofGroup(groupId).getGroupMembers(groupId);
  Future<Map<String, ({int have, int of, int gaveUp})>> groupFileReach(
    String groupId,
  ) => _ofGroup(groupId).groupFileReach(groupId);
  Future<String?> groupAdminId(String groupId) =>
      _ofGroup(groupId).groupAdminId(groupId);
  Future<bool> groupExists(String groupId) =>
      _ofGroup(groupId).groupExists(groupId);
  Future<List<Map<String, Object?>>> groupMessagesAfter(
    String groupId,
    int afterRowid,
  ) => _ofGroup(groupId).groupMessagesAfter(groupId, afterRowid);
  Future<List<Map<String, Object?>>> groupMessagesPage(
    String groupId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) => _ofGroup(groupId).groupMessagesPage(
    groupId,
    beforeRowid: beforeRowid,
    beforeAt: beforeAt,
    limit: limit,
  );
  Future<List<Map<String, Object?>>> loadGroupMessages(String groupId) =>
      _ofGroup(groupId).loadGroupMessages(groupId);
  // find in one chat (chat_find.dart): the chat's own database alone, so
  // a hidden chat is searched only in the vault and the decoy in itself
  Future<List<ChatHit>> chatHits(
    String match, {
    String? peerId,
    String? groupId,
    bool wordsOnly = false,
  }) => (groupId != null ? _ofGroup(groupId) : _ofPeer(peerId ?? '')).chatHits(
    match,
    peerId: peerId,
    groupId: groupId,
    wordsOnly: wordsOnly,
  );
  Future<ChatHit?> chatEndBelow(int id, {String? peerId, String? groupId}) =>
      (groupId != null ? _ofGroup(groupId) : _ofPeer(peerId ?? ''))
          .chatEndBelow(id, peerId: peerId, groupId: groupId);
  // a window's rows, and its next page down (chat_find.dart)
  Future<List<Map<String, Object?>>> messagesBetween(
    String peerId,
    ChatHit from,
    ChatHit to,
  ) => _ofPeer(peerId).messagesBetween(
    peerId,
    fromId: from.id,
    fromAt: from.at,
    toId: to.id,
    toAt: to.at,
  );
  Future<List<Map<String, Object?>>> messagesAfterAt(
    String peerId,
    ChatHit after, {
    int limit = 60,
  }) => _ofPeer(
    peerId,
  ).messagesAfterAt(peerId, id: after.id, at: after.at, limit: limit);
  Future<List<Map<String, Object?>>> groupMessagesFrom(
    String groupId,
    ChatHit from,
  ) => _ofGroup(
    groupId,
  ).groupMessagesFrom(groupId, fromId: from.id, fromAt: from.at);
  Future<List<Map<String, Object?>>> groupMessagesBetween(
    String groupId,
    ChatHit from,
    ChatHit to,
  ) => _ofGroup(groupId).groupMessagesBetween(
    groupId,
    fromId: from.id,
    fromAt: from.at,
    toId: to.id,
    toAt: to.at,
  );
  Future<List<Map<String, Object?>>> groupMessagesAfterAt(
    String groupId,
    ChatHit after, {
    int limit = 60,
  }) => _ofGroup(
    groupId,
  ).groupMessagesAfterAt(groupId, id: after.id, at: after.at, limit: limit);
  Future<ChatHit?> chatStartAbove(int id, {String? peerId, String? groupId}) =>
      (groupId != null ? _ofGroup(groupId) : _ofPeer(peerId ?? ''))
          .chatStartAbove(id, peerId: peerId, groupId: groupId);
  Future<void> markRoomSeen(String groupId) =>
      _ofGroup(groupId).markRoomSeen(groupId);
  Future<void> setRoomJoining(String groupId, int? at) =>
      _ofGroup(groupId).setRoomJoining(groupId, at);
  Future<bool> restartRoomJoining(String groupId, int at) =>
      _ofGroup(groupId).restartRoomJoining(groupId, at);
  Future<bool> resetRoomDoor(
    String groupId, {
    required String priv,
    required String pub,
    required String fcPk,
    String? was,
    bool roster = false,
    required int now,
  }) => _ofGroup(groupId).resetRoomDoor(
    groupId,
    priv: priv,
    pub: pub,
    fcPk: fcPk,
    was: was,
    roster: roster,
    now: now,
  );
  Future<void> setRoomFc(String groupId, String fcPk) =>
      _ofGroup(groupId).setRoomFc(groupId, fcPk);
  Future<void> removeGroupMember(String groupId, String haloId) =>
      _ofGroup(groupId).removeGroupMember(groupId, haloId);
  Future<void> renameGroup(String groupId, String name) =>
      _ofGroup(groupId).renameGroup(groupId, name);

  // ---- a chat of either kind ----
  Future<void> saveMessage(
    String peerId,
    String direction,
    String plaintext, {
    int? burnAt,
    int? burnSecs,
    String? msgUid,
    String? replyTo,
    String? groupId,
    String? mediaPath,
    String? filePath,
    String? fileName,
    bool voiceDisguised = false,
    bool saved = false,
    int sent = 1,
    String? preview,
    bool secure = false,
    String? poll,
    String? sticker,
    AlbumTag? album,
    bool spoiler = false,
    // when it was written, if not now: a bubble shown before it was saved
    int? writtenAt,
  }) => _ofEither(peerId, groupId).saveMessage(
    peerId,
    direction,
    plaintext,
    burnAt: burnAt,
    burnSecs: burnSecs,
    msgUid: msgUid,
    replyTo: replyTo,
    groupId: groupId,
    mediaPath: mediaPath,
    filePath: filePath,
    fileName: fileName,
    voiceDisguised: voiceDisguised,
    saved: saved,
    sent: sent,
    preview: preview,
    secure: secure,
    poll: poll,
    sticker: sticker,
    album: album,
    spoiler: spoiler,
    writtenAt: writtenAt,
  );
  // [home], when given, is the chatKey the group had when the send began:
  // one hidden or brought back since keeps nothing
  Future<bool> saveInGroup(
    String peerId,
    String plaintext, {
    required String groupId,
    required String msgUid,
    int? burnSecs,
    String? replyTo,
    String? mediaPath,
    String? filePath,
    String? fileName,
    bool voiceDisguised = false,
    int sent = 0,
    String? preview,
    String? poll,
    String? sticker,
    AlbumTag? album,
    bool spoiler = false,
    int? writtenAt,
    String? home,
  }) async {
    if (home != null && chatKey(groupId) != home) return false;
    return _ofGroup(groupId).saveInGroup(
      peerId,
      plaintext,
      groupId: groupId,
      msgUid: msgUid,
      burnSecs: burnSecs,
      replyTo: replyTo,
      mediaPath: mediaPath,
      filePath: filePath,
      fileName: fileName,
      voiceDisguised: voiceDisguised,
      sent: sent,
      preview: preview,
      poll: poll,
      sticker: sticker,
      album: album,
      spoiler: spoiler,
      writtenAt: writtenAt,
    );
  }

  // a file of ours in a 1:1 chat, kept only while the chat is still in the
  // container [home] (its chatKey when the send began) and still there
  Future<bool> saveInChat(
    String peerId, {
    required String home,
    required String msgUid,
    required bool wasAccepted,
    required int writtenAt,
    String? replyTo,
    String? filePath,
    String? fileName,
    bool voiceDisguised = false,
    int? burnAt,
    int? burnSecs,
    int sent = 0,
  }) async {
    if (chatKey(peerId) != home) return false;
    return _ofPeer(peerId).saveInChat(
      peerId,
      msgUid: msgUid,
      wasAccepted: wasAccepted,
      writtenAt: writtenAt,
      replyTo: replyTo,
      filePath: filePath,
      fileName: fileName,
      voiceDisguised: voiceDisguised,
      burnAt: burnAt,
      burnSecs: burnSecs,
      sent: sent,
    );
  }

  Future<List<Map<String, Object?>>> pinnedIn({
    String? peerId,
    String? groupId,
  }) => _ofEither(peerId, groupId).pinnedIn(peerId: peerId, groupId: groupId);

  // ---- new chats ----
  Future<void> createGroup(
    String groupId,
    String name,
    List<String> members, {
    required bool isAdmin,
    String? adminId,
  }) => primary.createGroup(
    groupId,
    name,
    members,
    isAdmin: isAdmin,
    adminId: adminId,
  );
  Future<void> createRoom({
    required String groupId,
    required String name,
    required String priv,
    required String pub,
    required int expiresAt,
    required String creatorPub,
    required String fcPk,
    int? cap,
    required List<String> members,
    int? joiningAt,
  }) => primary.createRoom(
    groupId: groupId,
    name: name,
    priv: priv,
    pub: pub,
    expiresAt: expiresAt,
    creatorPub: creatorPub,
    fcPk: fcPk,
    cap: cap,
    members: members,
    joiningAt: joiningAt,
  );

  // ---- one message, by its uid ----
  Future<void> addReaction(String msgUid, String reactor, String emoji) async =>
      (await _ofUid(msgUid)).addReaction(msgUid, reactor, emoji);
  Future<void> closePollRow(
    String uid,
    PollSpec spec,
    Map<String, List<int>> finals,
    String? groupId,
  ) async => (await _ofUid(
    uid,
    group: groupId,
  )).closePollRow(uid, spec, finals, groupId);

  /// a file that came in, its downloaded copy shredded to free the space:
  /// the message stays, with no file
  Future<void> removeDownload(String msgUid) async {
    final path = await (await _ofUid(msgUid)).dropDownload(msgUid);
    if (path != null) await shredFile(path);
  }

  // a send still reading its file stops before the file is scrubbed
  Future<void> deleteMessage(String msgUid) async {
    if (mediaInflight.contains(msgUid)) cancelMediaSend(msgUid);
    final d = await _ofUid(msgUid);
    final at = _ownTells(d) ? await d.chatOf(msgUid) : null;
    await d.deleteMessage(msgUid);
    if (at != null) {
      final g = at.$2;
      _ownTell(
        d,
        'del',
        g != null ? (id: g, group: true) : (id: at.$1, group: false),
        {
          'u': [msgUid],
        },
      );
    }
  }

  Future<void> editMessage(String msgUid, String newText) async =>
      (await _ofUid(msgUid)).editMessage(msgUid, newText);
  Future<bool> isSent(String msgUid) async =>
      (await _ofUid(msgUid)).isSent(msgUid);
  Future<void> markSent(String msgUid) async =>
      (await _ofUid(msgUid)).markSent(msgUid);
  Future<bool> heldBack(String msgUid) async =>
      (await _ofUid(msgUid)).heldBack(msgUid);
  Future<void> holdBack(String msgUid) async =>
      (await _ofUid(msgUid)).holdBack(msgUid);
  Future<void> sendAgain(String msgUid) async =>
      (await _ofUid(msgUid)).sendAgain(msgUid);
  Future<int?> lightBurn(String msgUid) async =>
      (await _ofUid(msgUid)).lightBurn(msgUid);
  Future<bool> messageExists(String msgUid) async {
    final v = vault;
    if (v != null && await v.messageExists(msgUid)) return true;
    return primary.messageExists(msgUid);
  }

  Future<({PollSpec spec, String? groupId, bool mine})?> pollRow(
    String uid,
  ) async => (await _ofUid(uid)).pollRow(uid);
  Future<int?> pollVoteSeq(String pollUid, String voter) async =>
      (await _ofUid(pollUid)).pollVoteSeq(pollUid, voter);
  Future<int?> powNonceOf(String msgUid) async =>
      (await _ofUid(msgUid)).powNonceOf(msgUid);
  Future<bool> putPollVote(
    String pollUid,
    String voter,
    String? groupId,
    List<int> choices,
    int seq,
  ) async => (await _ofUid(
    pollUid,
    group: groupId,
  )).putPollVote(pollUid, voter, groupId, choices, seq);
  Future<void> queueEdit(String msgUid, String peerId, String newText) async =>
      (await _ofUid(msgUid, peer: peerId)).queueEdit(msgUid, peerId, newText);
  // an unsend's message is gone already: its chat's container keeps it
  Future<void> queueUnsend(String msgUid, String peerId) =>
      _ofPeer(peerId).queueFrame(msgUid, kFrameUnsend, peerId, '');
  // a clear for both, made at [at]: every copy of it says that time
  Future<void> queueClear(String id, String peerId, String theirs, int at) =>
      _ofPeer(peerId).queueClear(id, peerId, theirs, at);
  Future<void> queueReaction(
    String msgUid,
    String peerId,
    String emoji,
  ) async => (await _ofUid(
    msgUid,
    peer: peerId,
  )).queueFrame(msgUid, kFrameReaction, peerId, emoji);
  Future<void> queuePin(String msgUid, String peerId, bool pinned) async =>
      (await _ofUid(msgUid, peer: peerId)).queuePin(msgUid, peerId, pinned);
  Future<void> removeReaction(String msgUid, String reactor) async =>
      (await _ofUid(msgUid)).removeReaction(msgUid, reactor);
  Future<({bool sent, bool delivered})> sendState(String msgUid) async =>
      (await _ofUid(msgUid)).sendState(msgUid);
  Future<int> setMsgBurnAt(String msgUid, int burnAt) async =>
      (await _ofUid(msgUid)).setMsgBurnAt(msgUid, burnAt);
  // the rows read in one chat are all its container's
  Future<Map<String, int>> lightReadBurns(
    String chatId,
    List<String> msgUids,
  ) async {
    final d = _ofChat(chatId);
    final lit = await d.lightReadBurns(msgUids);
    if (lit.isNotEmpty && _ownTells(d)) {
      final group = await d.groupExists(chatId);
      _ownTell(d, 'lit', (id: chatId, group: group), {'b': lit});
    }
    return lit;
  }

  Future<void> setPinned(String msgUid, bool pinned) async =>
      (await _ofUid(msgUid)).setPinned(msgUid, pinned);
  Future<void> markSilent(String msgUid) async =>
      (await _ofUid(msgUid)).markSilent(msgUid);
  Future<bool> sentSilent(String msgUid) async =>
      (await _ofUid(msgUid)).sentSilent(msgUid);
  Future<void> setPowNonce(String msgUid, int nonce) async =>
      (await _ofUid(msgUid)).setPowNonce(msgUid, nonce);
  Future<void> keepOpenerWire(String msgUid, String wire) async =>
      (await _ofUid(msgUid)).keepOpenerWire(msgUid, wire);
  Future<void> noteOpenerBoth(String msgUid) async =>
      (await _ofUid(msgUid)).noteOpenerBoth(msgUid);
  Future<void> setSaved(String msgUid, bool saved) async =>
      (await _ofUid(msgUid)).setSaved(msgUid, saved);
  Future<String?> stickerOf(String uid) async =>
      (await _ofUid(uid)).stickerOf(uid);

  // "this isn't them": in the container that holds them, and nowhere else
  Future<List<String>> removeAndBlockKey(String haloId, String keyHex) =>
      _ofPeer(haloId).removeAndBlockKey(haloId, keyHex);

  // ---- every chat ----
  // a key blocked in any container open is blocked
  Future<bool> keyBlocked(String keyHex) async {
    for (final d in [primary, ?vault]) {
      if (await d.keyBlocked(keyHex)) return true;
    }
    return false;
  }

  // once each, the newest block of a key both hold
  Future<List<({String x, int at})>> blockedKeys() async {
    final v = vault;
    final newest = <String, int>{};
    for (final k in [
      ...await primary.blockedKeys(),
      ...?await v?.blockedKeys(),
    ]) {
      if ((newest[k.x] ?? -1) < k.at) newest[k.x] = k.at;
    }
    return [for (final e in newest.entries) (x: e.key, at: e.value)]
      ..sort((a, b) => b.at.compareTo(a.at));
  }

  Future<void> unblockKey(String keyHex) async {
    for (final d in [primary, ?vault]) {
      await d.unblockKey(keyHex);
    }
  }

  // blocked anywhere is blocked
  Future<Set<String>> blockedIds() async {
    final v = vault;
    if (v == null) return primary.blockedIds();
    return {...await primary.blockedIds(), ...await v.blockedIds()};
  }

  Future<List<Map<String, Object?>>> contacts() async {
    final v = vault;
    if (v == null) return primary.contacts();
    return _merge(
      _own(primary, await primary.contacts(), _personRow),
      _own(v, await v.contacts(), _personRow),
      'last_seen',
    );
  }

  // the newest 1:1 row per person, from the container that holds the chat
  Future<Map<String, Map<String, Object?>>> lastMessages() async {
    final v = vault;
    if (v == null) return primary.lastMessages();
    return {
      for (final d in [primary, v])
        for (final e in (await d.lastMessages()).entries)
          if (identical(_ofPeer(e.key), d)) e.key: e.value,
    };
  }

  // the newest row per group, from the container that holds the group
  Future<Map<String, Map<String, Object?>>> lastGroupMessages() async {
    final v = vault;
    if (v == null) return primary.lastGroupMessages();
    return {
      for (final d in [primary, v])
        for (final e in (await d.lastGroupMessages()).entries)
          if (identical(_ofGroup(e.key), d)) e.key: e.value,
    };
  }

  Future<List<Map<String, Object?>>> loadGroups() async {
    final v = vault;
    if (v == null) return primary.loadGroups();
    return _merge(
      _own(primary, await primary.loadGroups(), _groupRow),
      _own(v, await v.loadGroups(), _groupRow),
      'created_at',
    );
  }

  // a uid lives in one container; the vault's word wins if both answer
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async {
    final v = vault;
    if (v == null) return primary.loadReactionsFor(msgUids);
    return {
      ...await primary.loadReactionsFor(msgUids),
      ...await v.loadReactionsFor(msgUids),
    };
  }

  // declined and deleted people, out of every list
  Future<List<Map<String, Object?>>> parkedRequests() async {
    final v = vault;
    if (v == null) return primary.parkedRequests();
    return [
      ..._own(primary, await primary.parkedRequests(), _personRow),
      ..._own(v, await v.parkedRequests(), _personRow),
    ];
  }

  Future<int> pendingRequestCount() async {
    if (vault == null) return primary.pendingRequestCount();
    return (await requestsInbox()).length;
  }

  // checked @names are only ever asked for the everyday database's
  // requests, never a vault's
  Future<Map<String, String>> requestHandles() => primary.requestHandles();

  // the requests as their screen lists them: no support chats
  Future<List<Map<String, Object?>>> requestsInbox() async {
    final v = vault;
    if (v == null) return primary.requestsInbox();
    return _merge(
      _own(primary, await primary.requestsInbox(), _personRow),
      _own(v, await v.requestsInbox(), _personRow),
      'last_seen',
    );
  }

  Future<List<Map<String, Object?>>> pendingRequests() async {
    final v = vault;
    if (v == null) return primary.pendingRequests();
    return _merge(
      _own(primary, await primary.pendingRequests(), _personRow),
      _own(v, await v.pendingRequests(), _personRow),
      'last_seen',
    );
  }

  Future<Map<String, Map<String, PollVote>>> pollVotesFor(
    List<String> uids,
  ) async {
    final v = vault;
    if (v == null) return primary.pollVotesFor(uids);
    return {...await primary.pollVotesFor(uids), ...await v.pollVotesFor(uids)};
  }

  // a block in either container starts the other's waiting clocks
  Future<void> purgeExpiredBurns() async {
    await primary.purgeExpiredBurns(blocked: blockedIds);
    await vault?.purgeExpiredBurns(blocked: blockedIds);
  }

  Future<List<Map<String, Object?>>> savedMessages() async {
    final v = vault;
    if (v == null) return primary.savedMessages();
    return _merge(
      _own(primary, await primary.savedMessages(), _ofMessage),
      _own(v, await v.savedMessages(), _ofMessage),
      'written_at',
      limit: 500,
    );
  }

  // each container searches its own index. newest first across both, and
  // the limit after the merge, so neither side crowds the other out
  Future<List<Map<String, Object?>>> searchMessages(
    String? match,
    SearchKind kind, {
    int limit = 300,
  }) async {
    final v = vault;
    if (v == null) return primary.searchMessages(match, kind, limit: limit);
    return _merge(
      _own(
        primary,
        await primary.searchMessages(match, kind, limit: limit),
        _ofMessage,
      ),
      _own(v, await v.searchMessages(match, kind, limit: limit), _ofMessage),
      'written_at',
      limit: limit,
    );
  }

  // who vouched for someone, from both sides: a hidden contact's vouch
  // counts while the vault is open. oldest first, one row a voucher
  Future<List<Map<String, Object?>>> vouchesFor(String haloId) async {
    final v = vault;
    if (v == null) return primary.vouchesFor(haloId);
    final seen = <String>{};
    return [
      for (final r in _merge(
        await primary.vouchesFor(haloId),
        await v.vouchesFor(haloId),
        'created_at',
        newestFirst: false,
      ))
        if (seen.add(r['voucher_id'] as String)) r,
    ];
  }
}
