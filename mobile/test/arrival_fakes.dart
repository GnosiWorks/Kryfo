// SPDX-License-Identifier: GPL-3.0-or-later
// stand-ins for what the receive side reaches: the router's store and seal,
// signal and the engine as the app calls them, and a database kept in maps
// that notes every call. anything else they are asked fails the test
import 'dart:async';
import 'dart:math' show max;
import 'dart:convert';
import 'dart:typed_data';

import 'package:kryfo/album.dart' show AlbumTag;
import 'package:kryfo/chat_shots.dart' show ChatShots;
import 'package:kryfo/widgets/in_app_banner.dart' show BannerNote;
import 'package:kryfo/container.dart';
import 'package:kryfo/group_media_send.dart' show groupOwedGap;
import 'package:kryfo/group_shots.dart';
import 'package:kryfo/handle_lookup.dart' show HandleRead, readHandle;
import 'package:kryfo/first_contact.dart' show firstKeepFits, firstRetryGap;
import 'package:kryfo/main.dart'
    show
        AppIo,
        FirstKept,
        HaloDb,
        groupEndOut,
        groupRemoveOut,
        groupUnsendOf,
        groupUnsendRow,
        kAdminGone,
        PhotoPeer,
        photoTables,
        NamePeer,
        NameWait,
        nameTables,
        session;
import 'package:kryfo/media_resend.dart';
import 'package:kryfo/profile_photo.dart' show PhotoFrame, PhotoSendFacts;
import 'package:kryfo/my_name.dart' show NameFrame, NameTargetFacts;
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'sqlite_ffi.dart';
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/polls.dart';
import 'package:kryfo/relay_poll.dart' show Reached;
import 'package:kryfo/rooms.dart' show kRoomJoinWait, kRoomRecent, roomUidPart;
import 'package:kryfo/scam_shield.dart' show shieldRowOpen;
import 'package:kryfo/router.dart';
import 'package:kryfo/signal_session.dart'
    show KeyHeld, NotSettled, StartingAfresh, signalSession;
import 'package:kryfo/typing.dart' show capsAfter, capsOfText;
import 'package:kryfo/stranger_gate.dart'
    show ShelfFull, Shelved, kShelfPlaces, shelfVerdict;

class ArrivalStore implements RouterStore {
  final rows = <String, Map<String, Object?>>{};
  final metas = <String, String>{};
  final inbox = <Map<String, Object?>>[];
  var _next = 1;

  @override
  Future<List<Map<String, Object?>>> hidden() async => rows.values.toList();
  @override
  Future<void> putHidden(
    String chatId,
    String kind,
    String card,
    int at,
  ) async {
    rows[chatId] = {'chat_id': chatId, 'kind': kind, 'card': card, 'at': at};
  }

  @override
  Future<void> deleteHidden(String chatId) async {
    rows.remove(chatId);
  }

  @override
  Future<String?> meta(String k) async => metas[k];
  @override
  Future<void> putMeta(String k, String? v) async {
    if (v == null) {
      metas.remove(k);
    } else {
      metas[k] = v;
    }
  }

  @override
  Future<void> inboxAdd(
    String? uid,
    int? part,
    Uint8List sealed,
    int at,
  ) async {
    inbox.add({
      'id': _next++,
      'uid': uid,
      'part': part,
      'sealed': sealed,
      'at': at,
    });
  }

  @override
  Future<bool> inboxHas(String uid, int? part) async =>
      inbox.any((r) => r['uid'] == uid && r['part'] == part);
  @override
  Future<int> inboxParts(String uid) async => {
    for (final r in inbox)
      if (r['uid'] == uid && r['part'] is int && (r['part'] as int) >= 0)
        r['part'],
  }.length;
  @override
  Future<int> inboxCount() async => inbox.length;
  @override
  Future<List<(int, int, int?)>> inboxSizes() async => [
    for (final r in inbox)
      (r['id'] as int, (r['sealed'] as List<int>).length, r['part'] as int?),
  ];
  @override
  Future<List<Map<String, Object?>>> inboxOldest(
    int limit, {
    int after = 0,
  }) async =>
      inbox.where((r) => (r['id'] as num).toInt() > after).take(limit).toList();
  @override
  Future<void> inboxDelete(int id) async {
    inbox.removeWhere((r) => r['id'] == id);
  }

  @override
  Future<void> inboxClear() async => inbox.clear();
}

// a stand-in for age: the bytes turned over under the pair's name, so
// nothing sealed reads as it came, and only the pair's other half opens it
class ArrivalSeal implements VaultSeal {
  // the engine failing as a whole, a stale library say
  bool broken = false;

  static List<int> _turn(List<int> b) => [for (final x in b) x ^ 0x5a];

  @override
  String? seal(String pub, String b64) {
    if (!pub.startsWith('pub-')) return null;
    return base64Encode([
      ...utf8.encode(pub.substring(4)),
      0,
      ..._turn(base64Decode(b64)),
    ]);
  }

  @override
  List<String?> openMany(String priv, List<String> b64s) {
    if (broken) throw StateError('no engine');
    return [for (final s in b64s) _open(priv, s)];
  }

  String? _open(String priv, String s) {
    final b = base64Decode(s);
    final cut = b.indexOf(0);
    if (cut < 0 || 'priv-${utf8.decode(b.sublist(0, cut))}' != priv) {
      return null;
    }
    return base64Encode(_turn(b.sublist(cut + 1)));
  }
}

class ArrivalIo implements AppIo {
  // what the registry answers a stranger's @name hint with, by hint (a
  // registry json, as the registry would send it), and each one asked
  final handleAnswers = <String, String>{};
  final handleAsks = <String>[];
  // a read held open
  Completer<void>? handleHold;
  @override
  Future<({HandleRead read, String? invite})> requestRegistry(
    String hint,
  ) async {
    handleAsks.add(hint);
    await handleHold?.future;
    final body = handleAnswers[hint];
    return readHandle(hint, (_) async => body ?? 'error: status 404');
  }

  // each request named in the shade after it rang
  final retitled = <(String, String, String)>[];
  @override
  Future<void> retitleRequest(
    String payload,
    String title,
    String body,
  ) async => retitled.add((payload, title, body));
  @override
  Future<String> pinFirst(List<(int, String)> peers) async => 'ok';
  // the top chats told at a start, each time
  final firsts = <List<String>>[];
  @override
  Future<String> firstChats(List<(int, String)> peers) async {
    firsts.add([for (final (_, x) in peers) x]);
    return 'ok';
  }

  // what a cipher opens to, and under whom
  final opens = <String, (String, String)>{};
  final tries = <String>[];
  List<String> sessions = [];
  ({String haloId, String plain, UnwrappedMessage env})? firstContact;
  final listened = <String>[];
  final sent = <(String, String)>[];
  final rang = <String>[];
  // whether each ring was a message request
  final requests = <bool>[];

  List<String> ticksFor(String uid) => [
    for (final (to, c) in sent)
      if (c.contains('"dr":"$uid"')) to,
  ];

  int triesOf(String peer) => tries.where((t) => t.startsWith('$peer ')).length;

  @override
  Future<String?> decrypt(
    String peer,
    String cipher, {
    bool flagKeyChange = false,
  }) async {
    tries.add('$peer $cipher');
    final o = opens[cipher];
    return o != null && o.$1 == peer ? o.$2 : null;
  }

  // as signal: one turned down spends nothing and opens again later
  @override
  Future<String?> decryptIf(
    String peer,
    String cipher,
    bool Function(String plain) keep, {
    bool flagKeyChange = false,
  }) async {
    final o = opens[cipher];
    if (o != null && o.$1 == peer && !keep(o.$2)) {
      tries.add('$peer $cipher');
      onShelfFull?.call();
      throw ShelfFull(peer: peer);
    }
    return decrypt(peer, cipher, flagKeyChange: flagKeyChange);
  }

  // called as a full shelf turns one down
  void Function()? onShelfFull;

  // what a full shelf left on the relay, let go: a key and how
  final letGo = <(String, String)>[];
  // called as each is asked
  void Function(String xPub, String how)? onLetHeld;
  @override
  Future<String> letHeld(int ident, String xPub, String how) async {
    letGo.add((xPub, how));
    onLetHeld?.call(xPub, how);
    return 'ok';
  }

  // each call marking what is held for these keys, on a start or unlock
  final marked = <List<String>>[];
  @override
  Future<String> markHeld(List<(int, String)> peers) async {
    marked.add([for (final (_, x) in peers) x]);
    return 'ok';
  }

  @override
  Future<List<String>> sessionAddresses() async => sessions;
  // the key each session runs on, 'x-<peer>' unless set
  final sessionKeys = <String, String>{};
  @override
  Future<String?> sessionXPub(String peer) async =>
      sessionKeys[peer] ?? 'x-$peer';
  // sessions let go of
  final dropped = <String>[];
  @override
  Future<void> dropSession(String peer) async {
    dropped.add(peer);
    sessions.remove(peer);
  }

  @override
  Future<({String haloId, String plain, UnwrappedMessage env})?>
  openFirstContact(String cipher) async => firstContact;
  @override
  Future<bool> hasSession(String peer) async => true;
  @override
  Future<({int ident, String cipher})> seal(String peer, String plain) async =>
      (ident: 0, cipher: await encrypt(peer, plain));

  @override
  Future<String> encrypt(String peer, String plain) async => 'to $peer $plain';
  @override
  void listen(int ident, String xPub, {bool fresh = false}) =>
      listened.add(xPub);

  @override
  void listenHidden(int ident, String xPub, {bool fresh = false}) =>
      listen(ident, xPub, fresh: fresh);
  final unheard = <String>[];
  @override
  void unlisten(int ident, String xPub) => unheard.add(xPub);
  @override
  String edPub() => 'ed-me';
  @override
  String xPub() => 'x-me';
  // no route reaches anyone: every send says so
  var down = false;
  // called as each relay send goes
  void Function()? onRelay;

  @override
  Future<String> relaySend(int ident, String xPub, String cipher) async {
    if (down) return 'error: down';
    sent.add(('relay $xPub', cipher));
    onRelay?.call();
    return 'ok';
  }

  @override
  Future<String> onionSend(
    String onion,
    String cipher, {
    bool rest = false,
  }) async {
    if (down) return 'error: down';
    sent.add(('onion $onion', cipher));
    return 'ok';
  }

  @override
  Future<String> firstContactSend(
    int ident,
    String xPub,
    String fc,
    String cipher,
  ) async {
    sent.add(('fc $xPub', cipher));
    return 'ok';
  }

  // typing frames: what was sealed for whom, how a seal is turned down
  // ('held', 'afresh' or 'opener'), and what the door answers
  final typingSeals = <String>[];
  String? typingRefuse;
  String typingAnswer = 'ok';
  void Function()? onTypingSeal;
  @override
  Future<String> typingSeal(String peer, String plain) async {
    onTypingSeal?.call();
    switch (typingRefuse) {
      case 'held':
        throw KeyHeld(peer);
      case 'afresh':
        throw StartingAfresh(peer);
      case 'opener':
        throw NotSettled(peer);
    }
    typingSeals.add('$peer $plain');
    return 'typing to $peer';
  }

  @override
  Future<String> typingSend(String onion, String cipher) async {
    sent.add(('typing $onion', cipher));
    return typingAnswer;
  }

  @override
  Future<void> notify({
    required String title,
    required String body,
    String? payload,
    Object? on,
    String? msgUid,
    int? burnAt,
    bool silent = false,
    bool request = false,
  }) async {
    requests.add(request);
    rang.add(payload ?? title);
    shown.add((title, body));
    burns.add(burnAt);
    silents.add(silent);
  }

  // each ring, whether it went without sound
  final silents = <bool>[];
  // the banners asked for, and whether one shows (the app in front)
  final banners = <BannerNote>[];
  bool bannerShows = false;
  @override
  Future<bool> banner(
    BannerNote note, {
    required bool hidden,
    bool request = false,
  }) async {
    if (!bannerShows) return false;
    banners.add(note);
    return true;
  }

  // when each notification is to burn, null for one that does not
  final burns = <int?>[];

  // what each notification said
  final shown = <(String, String)>[];

  // messages whose notification was taken down
  final unrangMessages = <String>[];
  @override
  Future<void> unnotifyMessage(String msgUid) async =>
      unrangMessages.add(msgUid);

  // what was taken out of the shade, by payload, and the tags it went by
  final unrang = <String>[];
  final unrangTags = <String>{};
  @override
  Future<void> unnotifyGone(String payload, Set<String> tags) async {
    unrang.add(payload);
    unrangTags.addAll(tags);
  }

  // as the shade does: by the tags the open containers keep for it now
  @override
  Future<void> unnotify(String payload) async {
    unrang.add(payload);
    try {
      unrangTags.addAll(await session.notifTagsOf(payload));
    } catch (_) {}
  }
}

// a database in memory: the rows the receive side reads and writes, and a
// note of every call. anything else it is asked fails the test
class ArrivalRows implements HaloDb {
  // the tag each chat's notifications go under
  final notifTags = <String, String>{};
  // which message each notification rang for, by its id: (chat, uid)
  final rings = <int, (String, String)>{};
  @override
  Future<void> noteRing(int id, String chat, String msgUid) async =>
      rings[id] = (chat, msgUid);
  @override
  Future<String?> ringOf(int id, String chat) async {
    final r = rings[id];
    return r != null && r.$1 == chat && msg(r.$2) != null ? r.$2 : null;
  }

  @override
  Future<void> forgetRings({String? chat, String? msgUid}) async =>
      rings.removeWhere((_, r) => r.$1 == chat || r.$2 == msgUid);
  static var _tagNo = 0;
  @override
  Future<String> notifTag(String chat) async =>
      notifTags[chat] ??= '${_container.dbFile}-tag-${++_tagNo}';
  @override
  Future<String?> notifTagOf(String chat) async => notifTags[chat];
  @override
  Future<String?> notifChatOf(String tag) async {
    for (final e in notifTags.entries) {
      if (e.value == tag) return e.key;
    }
    return null;
  }

  // nobody verified under another key: nothing is held
  @override
  Future<bool> keyHeld(String haloId) async => false;
  @override
  Future<Set<String>> heldPeers() async => const {};

  ArrivalRows(this._container);

  final HaloContainer _container;
  final calls = <String>[];
  final people = <String, Map<String, Object?>>{};
  final msgs = <Map<String, Object?>>[];
  final reactions = <String, Map<String, String>>{};
  final groupRows = <String, Map<String, Object?>>{};
  final members = <String, List<String>>{};
  final votes = <String, Map<String, (List<int>, int)>>{};
  final chunks = <String, Map<int, String>>{};
  final chunkBurn = <String, int>{};
  // who sent each file's slices, and when its last one came
  final chunkFrom = <String, String>{};
  final chunkAt = <String, int>{};
  // the group each file's slices came in, null for none
  final chunkGroup = <String, String?>{};
  var _clock = 0;
  final seen = <String>{};
  final held = <String>[];
  // what was held, row by row, as heldOf hands it back
  final heldRows = <String, List<({int id, String cipher, int at})>>{};
  var _heldId = 0;
  Map<String, List<String>> get heldCiphers => {
    for (final e in heldRows.entries)
      if (e.value.isNotEmpty) e.key: [for (final r in e.value) r.cipher],
  };
  final vouches = <String, Set<String>>{};
  // when each vouch and reaction was stamped
  final vouchedAt = <String, int?>{};
  final reactedAt = <String, int?>{};
  final delivered = <String>{};
  final shields = <String, Map<String, Object?>>{};
  // called after each message is kept
  void Function()? onSave;
  // called as a message is about to be kept
  void Function()? beforeSave;
  // a message waits here, about to be kept, until it completes
  Completer<void>? saveGate;

  // calls that leave a row behind. the seen marks are the receive side's
  // own bookkeeping and say nothing of anyone
  static const _rowCalls = {
    'upsertContact',
    'upsertContactStub',
    'saveMessage',
    'addVouch',
    'holdCipher',
    'putMediaChunk',
    'noteMediaWant',
    'bumpUnread',
    'bumpGroupUnread',
    'setGroupMentioned',
    'markBackPaired',
    'markDelivered',
    'setContactBadge',
    'setContactAvatar',
    'addReaction',
    'editMessage',
    'setPinned',
    'putPollVote',
    'closePollRow',
    'createGroup',
    'renameGroup',
    'addGroupMember',
    'syncGroupMembers',
    'setShield',
    'setPeerBundle',
    'setContactXPub',
  };

  List<String> get rowWrites => [
    for (final c in calls)
      if (_rowCalls.contains(c.split(':').first)) c,
  ];

  T _hit<T>(String name, Object? arg, T answer) {
    calls.add(arg == null ? name : '$name:$arg');
    return answer;
  }

  void person(
    String id, {
    int accepted = 1,
    String onion = '',
    String xpub = '',
    int backPaired = 1,
    int archived = 0,
  }) => people[id] = {
    'halo_id': id,
    'onion': onion,
    'xpub': xpub,
    'accepted': accepted,
    'blocked': 0,
    'archived': archived,
    'back_paired': backPaired,
    'unread': 0,
    'muted': 0,
    'verified': 0,
    'pinned': 0,
    'last_seen': 1,
  };

  void group(String id, List<String> who, {String? admin}) {
    groupRows[id] = {
      'group_id': id,
      'name': id,
      'created_at': 1,
      'is_admin': 0,
      'admin_id': admin,
      'unread': 0,
      'mentioned': 0,
    };
    members[id] = [...who];
  }

  Map<String, Object?>? msg(String uid) {
    for (final m in msgs) {
      if (m['msg_uid'] == uid) return m;
    }
    return null;
  }

  @override
  HaloContainer get container => _container;

  // ---- people ----
  @override
  Future<Map<String, Object?>?> getContact(String haloId) async =>
      _hit('getContact', haloId, people[haloId]);
  @override
  Future<void> upsertContact(
    String haloId,
    String onion,
    String xpub, {
    int accepted = 1,
    bool owe = false,
  }) async {
    _hit('upsertContact', haloId, null);
    final p = people[haloId];
    if (p == null) {
      person(
        haloId,
        accepted: accepted,
        onion: onion,
        xpub: xpub,
        backPaired: 0,
      );
      // someone who wrote first gave their name themselves
      if (accepted == 0) people[haloId]!['name_check'] = 3;
      return;
    }
    // a parked row comes back on any touch, as the real one does
    if (p['archived'] == 1 && p['accepted'] == 0) p['archived'] = 0;
    p['onion'] = onion;
    if (xpub.isNotEmpty) p['xpub'] = xpub;
    if (accepted == 1) p['accepted'] = 1;
  }

  @override
  Future<void> upsertContactStub(
    String haloId,
    String onion,
    String xpub,
  ) async {
    _hit('upsertContactStub', haloId, null);
    if (people.containsKey(haloId)) return;
    person(haloId, accepted: 0, onion: onion, xpub: xpub, backPaired: 0);
    people[haloId]!['name_check'] = 3;
  }

  @override
  Future<bool> setRequestHandle(
    String haloId,
    String handle,
    String xpub,
  ) async {
    _hit('setRequestHandle', haloId, null);
    final p = people[haloId];
    if (p == null ||
        p['xpub'] != xpub ||
        p['handle'] != null ||
        p['accepted'] != 0) {
      return false;
    }
    p['handle'] = handle;
    return true;
  }

  @override
  Future<void> setHintOff(String haloId) async =>
      people[haloId]?['hint_off'] = 1;

  @override
  Future<void> setContactHandle(String haloId, String? handle) async {
    _hit('setContactHandle', haloId, null);
    people[haloId]?['handle'] = handle;
  }

  @override
  Future<Map<String, String>> requestHandles() async => {
    for (final e in people.entries)
      if (e.value['accepted'] == 0 && e.value['handle'] is String)
        e.key: e.value['handle'] as String,
  };

  @override
  Future<void> setNameCheck(String haloId, int flags) async {
    _hit('setNameCheck', haloId, null);
    people[haloId]?['name_check'] = flags;
  }

  // as the real ones leave the row: parked, and for a name let go, its key
  // and what was said about it gone
  void _park(String haloId) {
    msgs.removeWhere((m) => m['peer_id'] == haloId && m['group_id'] == null);
    heldRows.remove(haloId);
    final p = people[haloId];
    if (p == null) return;
    p['accepted'] = 0;
    p['archived'] = 1;
    p['unread'] = 0;
  }

  @override
  Future<void> declineRequest(String haloId) async {
    _hit('declineRequest', haloId, null);
    _park(haloId);
  }

  @override
  Future<void> deleteConversation(String haloId) async {
    _hit('deleteConversation', haloId, null);
    _park(haloId);
    people[haloId]?.remove('nickname');
  }

  @override
  Future<bool> inAnyGroup(String haloId) async =>
      _hit('inAnyGroup', haloId, members.values.any((m) => m.contains(haloId)));

  @override
  Future<void> forgetName(String haloId) async {
    _hit('forgetName', haloId, null);
    final p = people[haloId];
    if (p == null) return;
    p['xpub'] = '';
    p['verified'] = 0;
    p['back_paired'] = 0;
    p['name_check'] = 3;
    p.remove('peer_bundle');
    p.remove('avatar');
    p.remove('nickname');
    vouches.remove(haloId);
    for (final v in vouches.values) {
      v.remove(haloId);
    }
    shields.remove(haloId);
  }

  // keys "this isn't them" blocked here, with when
  final blockedKeyAt = <String, int>{};

  // words "this isn't them" let go here
  final tombedNames = <String>{};

  @override
  Future<List<String>> removeAndBlockKey(String haloId, String keyHex) async {
    _hit('removeAndBlockKey', haloId, null);
    final uids = [
      for (final m in msgs)
        if (m['peer_id'] == haloId)
          if (m['msg_uid'] case final String u) u,
    ];
    people.remove(haloId);
    msgs.removeWhere((m) => m['peer_id'] == haloId);
    for (final g in groupRows.values) {
      if (g['admin_id'] == haloId) g['admin_id'] = kAdminGone;
    }
    tombedNames.add(haloId);
    heldRows.remove(haloId);
    for (final m in members.values) {
      m.remove(haloId);
    }
    vouches.remove(haloId);
    for (final v in vouches.values) {
      v.remove(haloId);
    }
    shields.remove(haloId);
    blockedKeyAt[keyHex.trim().toLowerCase()] =
        DateTime.now().millisecondsSinceEpoch;
    return uids;
  }

  @override
  Future<bool> tombed(String name) async => tombedNames.contains(name);

  @override
  Future<List<({String name, int at})>> tombs() async => [
    for (final n in tombedNames) (name: n, at: 1),
  ];

  @override
  Future<void> takeBlocks(
    List<({String x, int at})> keys,
    List<({String name, int at})> tombs,
  ) async {
    for (final k in keys) {
      blockedKeyAt.putIfAbsent(k.x, () => k.at);
    }
    tombedNames.addAll([for (final n in tombs) n.name]);
  }

  @override
  Future<void> clearTomb(String name) async => tombedNames.remove(name);

  @override
  Future<void> dropSeats(String haloId, String keyHex) async {
    _hit('dropSeats', haloId, null);
    final x = ((people[haloId]?['xpub'] as String?) ?? '').toLowerCase();
    if (x.isNotEmpty && x != keyHex.toLowerCase()) return;
    for (final m in members.values) {
      m.remove(haloId);
    }
    for (final g in groupRows.values) {
      if (g['admin_id'] == haloId) g['admin_id'] = kAdminGone;
    }
    final p = people[haloId];
    if (p != null &&
        p['accepted'] != 1 &&
        !msgs.any((m) => m['peer_id'] == haloId && m['group_id'] == null)) {
      people.remove(haloId);
    }
  }

  @override
  Future<bool> keyBlocked(String keyHex) async =>
      blockedKeyAt.containsKey(keyHex.trim().toLowerCase());

  @override
  Future<List<({String x, int at})>> blockedKeys() async => [
    for (final e in blockedKeyAt.entries) (x: e.key, at: e.value),
  ];

  @override
  Future<void> unblockKey(String keyHex) async =>
      blockedKeyAt.remove(keyHex.trim().toLowerCase());

  // the key the number is made from: signal's, else the row's. a decoy
  // keeps no signal store
  @override
  Future<String?> heldKey(String haloId) async {
    final s = signalSession.ready && !_container.quiet
        ? await signalSession.peerXPubHex(haloId)
        : null;
    if (s != null && s.isNotEmpty) return s.toLowerCase();
    final x = (people[haloId]?['xpub'] as String?)?.trim().toLowerCase();
    return x == null || x.isEmpty ? null : x;
  }

  @override
  Future<List<Map<String, Object?>>> contacts() async =>
      _hit('contacts', null, [
        for (final p in people.values)
          if (p['accepted'] == 1) p,
      ]);
  @override
  Future<List<Map<String, Object?>>> pendingRequests() async =>
      _hit('pendingRequests', null, [
        for (final p in people.values)
          if (p['accepted'] == 0 && p['archived'] == 0 && p['blocked'] == 0) p,
      ]);
  @override
  Future<List<Map<String, Object?>>> parkedRequests() async =>
      _hit('parkedRequests', null, [
        for (final p in people.values)
          if (p['accepted'] == 0 && p['archived'] == 1) p,
      ]);
  @override
  Future<List<Map<String, Object?>>> blockedRows({required int now}) async =>
      _hit('blockedRows', null, [
        for (final p in people.values)
          if (p['blocked'] == 1)
            {
              ...p,
              'listen':
                  [
                    ...?blockSpans[p['halo_id']],
                  ].any((s) => s.$2 == null && s.$1 > now - kBlockListenFor)
                  ? 1
                  : 0,
            },
      ]);
  @override
  Future<List<Map<String, Object?>>> vouchedPending() async =>
      _hit('vouchedPending', null, [
        for (final p in people.values)
          if (p['accepted'] == 0 && vouches.containsKey(p['halo_id'])) p,
      ]);
  @override
  Future<int> pendingRequestCount() async => (await pendingRequests()).length;
  @override
  Future<List<Map<String, Object?>>> requestsInbox() => pendingRequests();
  // the rule kAskedRows writes in sql
  @override
  Future<bool> askedBefore(String haloId) async {
    final p = people[haloId];
    final asked =
        p != null &&
        p['accepted'] == 0 &&
        p['blocked'] != 1 &&
        (p['archived'] == 1 ||
            held.contains(haloId) ||
            vouches.containsKey(haloId) ||
            msgs.any((m) => m['peer_id'] == haloId && m['group_id'] == null));
    return _hit('askedBefore', haloId, asked);
  }

  @override
  Future<bool> isAccepted(String haloId) async =>
      _hit('isAccepted', haloId, people[haloId]?['accepted'] == 1);
  @override
  Future<bool> isVouched(String haloId) async =>
      _hit('isVouched', haloId, vouches.containsKey(haloId));
  @override
  Future<bool> isBlocked(String haloId) async =>
      _hit('isBlocked', haloId, people[haloId]?['blocked'] == 1);
  @override
  Future<Set<String>> blockedIds() async => {
    for (final p in people.values)
      if (p['blocked'] == 1) p['halo_id'] as String,
  };
  // each block's span, and the uids of what came while one held, as the
  // real tables keep them
  final blockSpans = <String, List<(int, int?)>>{};
  final blockedDrops = <String, Set<String>>{};
  @override
  Future<void> setBlocked(String haloId, bool blocked) async {
    _hit('setBlocked', haloId, null);
    people[haloId]?['blocked'] = blocked ? 1 : 0;
    final now = DateTime.now().millisecondsSinceEpoch;
    final spans = blockSpans[haloId] ??= [];
    final open = spans.indexWhere((s) => s.$2 == null);
    if (blocked && open < 0) spans.add((now, null));
    if (!blocked && open >= 0) spans[open] = (spans[open].$1, now);
  }

  @override
  Future<List<(int, int?)>> blockSpansOf(String haloId) async => [
    ...?blockSpans[haloId],
  ];

  @override
  Future<int?> blockedSince(String haloId) async {
    for (final s in [...?blockSpans[haloId]]) {
      if (s.$2 == null) return s.$1;
    }
    return null;
  }

  @override
  Future<void> noteBlockedDrop(String haloId, String uid) async =>
      (blockedDrops[haloId] ??= {}).add(uid);
  @override
  Future<bool> droppedWhileBlocked(String haloId, String uid) async =>
      blockedDrops[haloId]?.contains(uid) ?? false;
  @override
  Future<bool> isMuted(String haloId) async =>
      _hit('isMuted', haloId, people[haloId]?['muted'] == 1);
  @override
  Future<bool> theyAsked(String peerId) async =>
      people[peerId]?['they_asked'] == 1;

  @override
  Future<bool> isBackPaired(String peerId) async =>
      _hit('isBackPaired', peerId, people[peerId]?['back_paired'] == 1);
  @override
  Future<void> markBackPaired(String peerId) async {
    _hit('markBackPaired', peerId, null);
    people[peerId]?['back_paired'] = 1;
  }

  // an accept's word still owed, on the row as the app keeps it
  @override
  Future<void> setAckOwed(String haloId, bool owed) async =>
      people[haloId]?['ack_owed'] = owed ? 1 : 0;
  @override
  Future<bool> isAckOwed(String haloId) async =>
      people[haloId]?['ack_owed'] == 1 &&
      people[haloId]?['accepted'] == 1 &&
      people[haloId]?['blocked'] != 1;
  @override
  Future<List<String>> ackOwed() async => [
    for (final e in people.entries)
      if (e.value['ack_owed'] == 1 &&
          e.value['accepted'] == 1 &&
          e.value['blocked'] != 1)
        e.key,
  ];

  @override
  Future<void> setContactBadge(String haloId, String? tier) async =>
      _hit('setContactBadge', haloId, null);
  @override
  Future<void> setContactAvatar(String haloId, int? av) async =>
      _hit('setContactAvatar', haloId, null);
  @override
  Future<void> forgetRequest(String haloId) async {
    _hit('forgetRequest', haloId, null);
    if (people[haloId]?['accepted'] == 0) people.remove(haloId);
    shields.remove(haloId);
  }

  @override
  Future<void> unparkIfArchived(String haloId) async {
    _hit('unparkIfArchived', haloId, null);
    final p = people[haloId];
    if (p != null && p['archived'] == 1 && p['accepted'] == 0) {
      p['archived'] = 0;
    }
  }

  @override
  Future<void> bumpUnread(String peerId) async {
    _hit('bumpUnread', peerId, null);
    final p = people[peerId];
    if (p != null) p['unread'] = (p['unread'] as int) + 1;
  }

  @override
  Future<void> clearUnread(String peerId) async =>
      _hit('clearUnread', peerId, null);
  @override
  Future<void> addVouch(
    String haloId,
    String voucherId,
    String? note, {
    int? at,
  }) async {
    _hit('addVouch', haloId, null);
    vouches.putIfAbsent(haloId, () => {}).add(voucherId);
    vouchedAt['$haloId $voucherId'] = at;
  }

  @override
  Future<String?> contactXPub(String haloId) async =>
      _hit('contactXPub', haloId, people[haloId]?['xpub'] as String?);
  @override
  Future<void> setContactXPub(String haloId, String xpub) async =>
      _hit('setContactXPub', haloId, null);
  @override
  Future<({Map<String, bool> people, Set<String> groups})> heldChats() async =>
      _hit('heldChats', null, (
        people: {
          for (final p in people.values)
            p['halo_id'] as String: p['accepted'] == 1,
        },
        groups: groupRows.keys.toSet(),
      ));
  @override
  Future<Map<String, Map<String, Object?>>> lastMessages() async =>
      _hit('lastMessages', null, {
        for (final m in msgs)
          if (m['group_id'] == null) m['peer_id'] as String: m,
      });
  @override
  Future<int> countMessagesFrom(String peerId, {bool inGroups = false}) async =>
      _hit(
        'countMessagesFrom',
        peerId,
        msgs
            .where(
              (m) =>
                  m['peer_id'] == peerId &&
                  m['direction'] == 'in' &&
                  (inGroups || m['group_id'] == null),
            )
            .length,
      );
  // the request counts, as the real rows keep them: on the row, never
  // taken back by a delete
  int _ins(String peerId) => msgs
      .where(
        (m) =>
            m['peer_id'] == peerId &&
            m['direction'] == 'in' &&
            m['group_id'] == null,
      )
      .length;
  @override
  Future<int> requestsFrom(String peerId) async => _hit(
    'requestsFrom',
    peerId,
    max((people[peerId]?['req_recv'] as int?) ?? 0, _ins(peerId)),
  );
  @override
  Future<bool> takeRequestSlot(String peerId, {int? cap}) async {
    _hit('takeRequestSlot', peerId, null);
    final p = people[peerId];
    if (p == null) return false;
    if (p['accepted'] == 1) return true;
    final had = max((p['req_recv'] as int?) ?? 0, _ins(peerId));
    if (cap != null && had >= cap) return false;
    p['req_recv'] = had + 1;
    return true;
  }

  @override
  Future<bool> countedRequest(String peerId) async {
    final p = people[peerId];
    if (p == null || p['accepted'] == 1) return false;
    return max((p['req_recv'] as int?) ?? 0, _ins(peerId)) > 0;
  }

  @override
  Future<bool> turnedAway(String peerId) async {
    _hit('turnedAway', peerId, null);
    final p = people[peerId];
    if (p == null || p['accepted'] == 1) return false;
    if (p['archived'] != 1) return false;
    return max((p['req_recv'] as int?) ?? 0, _ins(peerId)) >= 2;
  }

  @override
  Future<void> giveRequestSlot(String peerId, {String? uid}) async {
    _hit('giveRequestSlot', peerId, null);
    final p = people[peerId];
    if (p == null || p['accepted'] == 1) return;
    if (uid != null && msg(uid) != null) return;
    final had = (p['req_recv'] as int?) ?? 0;
    if (had > _ins(peerId)) p['req_recv'] = had - 1;
  }

  @override
  Future<Map<String, Object?>?> shieldFor(String haloId) async =>
      _hit('shieldFor', haloId, shields[haloId]);
  // the first flag kept, as the table keeps it: only an old clean row
  // gives way
  @override
  Future<void> setShield(
    String haloId,
    String headline,
    List<Map<String, String>> lines,
  ) async {
    _hit('setShield', haloId, null);
    final had = shields[haloId];
    if (had != null && !shieldRowOpen(had)) return;
    shields[haloId] = {
      'halo_id': haloId,
      'headline': headline,
      'lines': jsonEncode(lines),
      'dismissed': 0,
    };
  }

  // the file each held row is a slice of, and its place in it
  final heldMedia = <int, String>{};
  final heldChunk = <int, int?>{};
  // called as each held row goes, by its id
  void Function(int id)? onForget;

  @override
  Future<Shelved> holdCipher(
    String peerId,
    String cipher, {
    String? mediaId,
    int? chunk,
    int? total,
    bool overflow = false,
  }) async {
    _hit('holdCipher', peerId, null);
    final rows = heldRows[peerId] ??= [];
    // a copy of one held already is held once, as the table keeps it
    final slice = !overflow && mediaId != null && chunk != null;
    if (rows.any(
      (r) => slice
          ? heldMedia[r.id] == mediaId && heldChunk[r.id] == chunk
          : r.cipher == cipher,
    )) {
      return Shelved.kept;
    }
    final shelf = await shelfOf(peerId);
    final v = shelfVerdict(
      places: shelf.places,
      files: shelf.files,
      bytes: shelf.bytes,
      size: cipher.length,
      mediaId: mediaId,
      chunk: chunk,
      total: total,
      overflow: overflow,
    );
    if (v != Shelved.kept) return v;
    held.add(peerId);
    rows.add((
      id: ++_heldId,
      cipher: cipher,
      at: DateTime.now().millisecondsSinceEpoch,
    ));
    if (mediaId != null && !overflow) {
      heldMedia[_heldId] = mediaId;
      heldChunk[_heldId] = chunk;
    }
    return Shelved.kept;
  }

  @override
  Future<({int places, Map<String, Set<int?>> files, int bytes})> shelfOf(
    String peerId,
  ) async {
    final rows = heldRows[peerId] ?? const [];
    final files = <String, Set<int?>>{};
    var texts = 0;
    var bytes = 0;
    for (final r in rows) {
      bytes += r.cipher.length;
      final m = heldMedia[r.id];
      if (m != null) {
        (files[m] ??= {}).add(heldChunk[r.id]);
      } else if (r.cipher.startsWith('wire:')) {
        texts++;
      }
    }
    return (places: texts + files.length, files: files, bytes: bytes);
  }

  @override
  Future<Map<String, Set<String>>> fullShelves({String? only}) async {
    final out = <String, Set<String>>{};
    for (final id in only != null ? [only] : heldRows.keys.toList()) {
      final shelf = await shelfOf(id);
      if (shelf.places < kShelfPlaces) continue;
      if (await isAccepted(id) || await isBlocked(id) || await isVouched(id)) {
        continue;
      }
      out[id] = shelf.files.keys.toSet();
    }
    return out;
  }

  @override
  Future<void> dropHeld(String peerId) async {
    _hit('dropHeld', peerId, null);
    heldRows.remove(peerId);
    held.removeWhere((p) => p == peerId);
  }

  @override
  Future<List<({int id, String cipher, int at})>> heldOf(String peerId) async =>
      _hit('heldOf', peerId, [...?heldRows[peerId]]);

  @override
  Future<List<String>> heldOfAccepted() async => _hit('heldOfAccepted', null, [
    for (final e in heldRows.entries)
      if (e.value.isNotEmpty &&
          people[e.key]?['accepted'] == 1 &&
          people[e.key]?['blocked'] != 1)
        e.key,
  ]);

  @override
  Future<void> forgetHeld(int id) async {
    _hit('forgetHeld', id, null);
    onForget?.call(id);
    for (final e in heldRows.entries) {
      if (e.value.any((r) => r.id == id)) {
        e.value.removeWhere((r) => r.id == id);
        held.remove(e.key);
      }
    }
  }

  @override
  Future<void> setPeerBundle(String haloId, String bundleB64) async =>
      _hit('setPeerBundle', haloId, null);

  // ---- the receive side's own marks ----
  @override
  Future<bool> alreadySeen(String hash) async =>
      _hit('alreadySeen', null, seen.contains(hash));
  @override
  Future<void> markSeen(String hash) async {
    _hit('markSeen', null, null);
    seen.add(hash);
  }

  @override
  Future<void> markSeenLong(String hash) async {
    _hit('markSeenLong', null, null);
    seen.add(hash);
  }

  // openers kept to be tried again, by hash, as keepFirst keeps them
  final kept = <String, FirstKept>{};
  // and the uid each carries
  final keptUid = <String, String?>{};
  @override
  Future<bool> keepFirst(
    String hash,
    String cipher, {
    String peer = '',
    String? uid,
    required int now,
    Reached? reached,
    ({String id, String plain})? opened,
  }) async {
    _hit('keepFirst', null, null);
    if (kept.containsKey(hash)) return true;
    var bytes = 0;
    var mine = 0;
    for (final r in kept.values) {
      bytes += r.cipher.length;
      if (r.peer == peer) mine++;
    }
    if (!firstKeepFits(
      rows: kept.length,
      mine: mine,
      bytes: bytes,
      size: cipher.length,
      named: peer.isNotEmpty,
    )) {
      return false;
    }
    keptUid[hash] = uid;
    kept[hash] = (
      hash: hash,
      cipher: cipher,
      peer: peer,
      at: now,
      tries: 0,
      nextAt: now + firstRetryGap(0).inMilliseconds,
      reached: reached,
      opened: opened,
    );
    return true;
  }

  @override
  Future<List<FirstKept>> firstKept() async =>
      kept.values.toList()..sort((a, b) => a.at.compareTo(b.at));
  @override
  Future<void> retryFirstAt(String hash, int tries, int nextAt) async {
    final r = kept[hash];
    if (r == null) return;
    kept[hash] = (
      hash: r.hash,
      cipher: r.cipher,
      peer: r.peer,
      at: r.at,
      tries: tries,
      nextAt: nextAt,
      reached: r.reached,
      opened: r.opened,
    );
  }

  @override
  Future<void> forgetFirst(String hash) async => kept.remove(hash);
  @override
  Future<void> forgetFirstOf(String peer, {String? uid}) async =>
      kept.removeWhere(
        (h, r) => r.peer == peer && (uid == null || keptUid[h] == uid),
      );
  @override
  Future<void> forgetAllFirst() async => kept.clear();
  @override
  Future<void> forgetFirstBefore(int cut) async =>
      kept.removeWhere((_, r) => r.at < cut);
  @override
  Future<bool> firstKeptHas(String peer, String uid) async => kept.entries.any(
    (e) =>
        keptUid[e.key] == uid && (e.value.peer == peer || e.value.peer == ''),
  );
  @override
  Future<void> noteTakenBack(String peer, String uid) async {
    _hit('noteTakenBack', uid, null);
    gone.add((peer, uid));
  }

  @override
  Future<void> markSent(String msgUid) async => _hit('markSent', msgUid, null);

  // as the real one: an own timed row starts burning once, others are left
  @override
  Future<int?> lightBurn(String msgUid) async {
    _hit('lightBurn', msgUid, null);
    for (final m in msgs) {
      if (m['msg_uid'] != msgUid || m['direction'] != 'out') continue;
      final lit = (m['burn_at'] as num?)?.toInt();
      final secs = (m['burn_secs'] as num?)?.toInt();
      if (lit != null || secs == null) return lit;
      final at = DateTime.now().millisecondsSinceEpoch + secs * 1000;
      m['burn_at'] = at;
      return at;
    }
    return null;
  }

  @override
  Future<void> markDelivered(
    String msgUid, {
    required String from,
    int? before,
    bool oneToOne = false,
  }) async {
    _hit('markDelivered', msgUid, null);
    delivered.add('$msgUid from $from');
    if (before != null) deliveredBefore[msgUid] = before;
  }

  // a receipt that ticks only what was written before then
  final deliveredBefore = <String, int>{};

  @override
  Future<List<Map<String, Object?>>> unsentOutbox({
    Set<String> skip = const {},
  }) async => _hit('unsentOutbox', null, const []);

  // ---- messages ----
  @override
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
    int? sentAt,
    int? writtenAt,
    bool viaDev = false,
    AlbumTag? album,
    bool spoiler = false,
  }) async {
    beforeSave?.call();
    final gate = saveGate;
    if (gate != null) await gate.future;
    _hit('saveMessage', msgUid ?? peerId, null);
    msgs.add({
      'peer_id': peerId,
      'direction': direction,
      'plaintext': plaintext,
      'sent_at': sentAt ?? DateTime.now().millisecondsSinceEpoch,
      'written_at': writtenAt,
      'burn_at': burnAt,
      'burn_secs': burnSecs,
      'msg_uid': msgUid,
      'group_id': groupId,
      'media_path': mediaPath,
      'file_path': filePath,
      'poll': poll,
      'sticker': sticker,
      'pinned': 0,
      'pinned_at': null,
      'edited': 0,
      ...?album?.toRow(),
    });
    onSave?.call();
  }

  @override
  Future<({int n, Set<int> taken, int first, int came})?> albumHeld(
    String albumId,
    String sender,
    String? groupId,
  ) async {
    final rows = [
      for (final m in msgs)
        if (m['album_id'] == albumId &&
            m['peer_id'] == sender &&
            m['group_id'] == groupId &&
            m['direction'] == 'in')
          m,
    ];
    if (rows.isEmpty) return null;
    int at(Map<String, Object?> r) =>
        ((r['written_at'] ?? r['sent_at']) as num).toInt();
    return (
      n: rows.first['album_n'] as int,
      taken: {for (final r in rows) r['album_i'] as int},
      first: rows.map(at).reduce((a, b) => a < b ? a : b),
      came: rows
          .map((r) => (r['sent_at'] as num).toInt())
          .reduce((a, b) => a < b ? a : b),
    );
  }

  @override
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
  }) async {
    if (!groupRows.containsKey(groupId)) return false;
    await saveMessage(
      peerId,
      'out',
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
      writtenAt: writtenAt,
    );
    return true;
  }

  @override
  Future<bool> messageExists(String msgUid) async =>
      _hit('messageExists', msgUid, msg(msgUid) != null);

  @override
  Future<bool> messageFrom(String msgUid, String sender, String? group) async =>
      _hit(
        'messageFrom',
        msgUid,
        msgs.any(
          (m) =>
              m['msg_uid'] == msgUid &&
              (m['direction'] == 'out' ||
                  (m['peer_id'] == sender &&
                      (m['group_id'] ?? '') == (group ?? ''))),
        ),
      );
  // what came in and went, by sender
  final gone = <(String, String)>{};
  @override
  Future<bool> goneFrom(String peer, String msgUid) async =>
      gone.contains((peer, msgUid));
  @override
  Future<(String, String?)?> chatOf(String msgUid) async {
    final m = msg(msgUid);
    return _hit(
      'chatOf',
      msgUid,
      m == null ? null : (m['peer_id'] as String, m['group_id'] as String?),
    );
  }

  @override
  Future<bool> isTheirs(String msgUid, String sender) async {
    final m = msg(msgUid);
    return _hit(
      'isTheirs',
      msgUid,
      m != null && m['direction'] == 'in' && m['peer_id'] == sender,
    );
  }

  @override
  Future<void> editMessage(
    String msgUid,
    String newText, {
    String? from,
  }) async {
    _hit('editMessage', msgUid, null);
    final m = from == null
        ? msg(msgUid)
        : msgs
              .where(
                (m) =>
                    m['msg_uid'] == msgUid &&
                    m['direction'] == 'in' &&
                    m['peer_id'] == from,
              )
              .firstOrNull;
    if (m == null) return;
    m['plaintext'] = newText;
    m['edited'] = 1;
  }

  @override
  Future<void> deleteMessage(String msgUid, {String? from}) async {
    _hit('deleteMessage', msgUid, null);
    msgs.removeWhere(
      (m) =>
          m['msg_uid'] == msgUid &&
          (from == null || (m['direction'] == 'in' && m['peer_id'] == from)),
    );
    if (msg(msgUid) == null) reactions.remove(msgUid);
  }

  @override
  Future<void> addReaction(
    String msgUid,
    String reactor,
    String emoji, {
    int? at,
  }) async {
    _hit('addReaction', msgUid, null);
    reactions.putIfAbsent(msgUid, () => {})[reactor] = emoji;
    reactedAt['$msgUid $reactor'] = at;
  }

  // the sender's time on the last edit and reaction taken, as frame_order
  final order = <String, int>{};
  @override
  Future<bool> takeFrameOrder(
    String msgUid,
    String sender,
    String kind,
    int w,
  ) async {
    final k = '$msgUid $sender $kind';
    if ((order[k] ?? w) > w) return false;
    order[k] = w;
    return true;
  }

  @override
  Future<void> removeReaction(String msgUid, String reactor) async {
    _hit('removeReaction', msgUid, null);
    reactions[msgUid]?.remove(reactor);
  }

  @override
  Future<void> setPinned(String msgUid, bool pinned, {int? at}) async {
    _hit('setPinned', msgUid, null);
    final m = msg(msgUid);
    if (m == null) return;
    m['pinned'] = pinned ? 1 : 0;
    m['pinned_at'] = pinned
        ? at ?? DateTime.now().millisecondsSinceEpoch
        : null;
  }

  @override
  Future<List<Map<String, Object?>>> pinnedIn({
    String? peerId,
    String? groupId,
  }) async => _hit('pinnedIn', groupId ?? peerId, [
    for (final m in msgs)
      if (m['pinned'] == 1 &&
          (groupId != null
              ? m['group_id'] == groupId
              : m['peer_id'] == peerId && m['group_id'] == null))
        m,
  ]);

  @override
  Future<({PollSpec spec, String? groupId, bool mine})?> pollRow(
    String uid,
  ) async {
    final m = msg(uid);
    final spec = m == null ? null : PollSpec.parse(m['poll']);
    return _hit(
      'pollRow',
      uid,
      spec == null
          ? null
          : (
              spec: spec,
              groupId: m!['group_id'] as String?,
              mine: m['direction'] == 'out',
            ),
    );
  }

  @override
  Future<bool> pollGone(String uid) async => _hit('pollGone', uid, false);
  @override
  Future<bool> putPollVote(
    String pollUid,
    String voter,
    String? groupId,
    List<int> choices,
    int seq,
  ) async {
    _hit('putPollVote', pollUid, null);
    final held = votes[pollUid]?[voter];
    if (!voteIsNewer(held?.$2, seq)) return false;
    votes.putIfAbsent(pollUid, () => {})[voter] = (choices, seq);
    return true;
  }

  @override
  Future<void> closePollRow(
    String uid,
    PollSpec spec,
    Map<String, List<int>> finals,
    String? groupId,
  ) async {
    _hit('closePollRow', uid, null);
    msg(uid)?['poll'] = spec.closedNow().toRow();
    votes[uid] = {
      for (final e in finals.entries) e.key: (e.value, kPollFinalSeq),
    };
  }

  @override
  Future<Map<String, Object?>?> sentMediaRow(String msgUid) async =>
      _hit('sentMediaRow', msgUid, null);

  @override
  Future<String?> incomingFilePath(String msgUid) async {
    final m = msg(msgUid);
    if (m == null || m['direction'] != 'in') return null;
    return (m['file_path'] ?? m['media_path']) as String?;
  }

  @override
  Future<bool> fileNeverCame(String msgUid, String line) async {
    final m = msg(msgUid);
    if (m == null || m['direction'] != 'in') return false;
    m['plaintext'] = [
      m['plaintext'] as String? ?? '',
      line,
    ].where((s) => s.trim().isNotEmpty).join('\n');
    m['media_path'] = null;
    m['file_path'] = null;
    return true;
  }

  // ---- groups ----
  @override
  Future<bool> groupExists(String groupId) async =>
      _hit('groupExists', groupId, groupRows.containsKey(groupId));
  @override
  Future<Map<String, Object?>?> getGroup(String groupId) async =>
      _hit('getGroup', groupId, groupRows[groupId]);
  // when this phone joined each group, where a test says
  final joinedAt = <String, int>{};
  @override
  Future<int?> groupJoinedAt(String groupId) async =>
      _hit('groupJoinedAt', groupId, joinedAt[groupId]);
  @override
  Future<String?> groupAdminId(String groupId) async =>
      _hit('groupAdminId', groupId, groupRows[groupId]?['admin_id'] as String?);
  @override
  Future<List<String>> getGroupMembers(String groupId) async =>
      _hit('getGroupMembers', groupId, [...?members[groupId]]);
  @override
  Future<void> syncGroupMembers(String groupId, List<String> who) async {
    _hit('syncGroupMembers', groupId, null);
    members[groupId] = [...who];
  }

  @override
  Future<void> createGroup(
    String groupId,
    String name,
    List<String> who, {
    required bool isAdmin,
    String? adminId,
  }) async {
    _hit('createGroup', groupId, null);
    group(groupId, who, admin: adminId);
    groupRows[groupId]!['name'] = name;
  }

  @override
  Future<void> renameGroup(String groupId, String name) async {
    _hit('renameGroup', groupId, null);
    groupRows[groupId]?['name'] = name;
  }

  @override
  Future<void> addGroupMember(String groupId, String haloId) async {
    _hit('addGroupMember', groupId, null);
    members.putIfAbsent(groupId, () => []).add(haloId);
  }

  @override
  Future<void> removeGroupMember(String groupId, String haloId) async {
    _hit('removeGroupMember', groupId, null);
    members[groupId]?.remove(haloId);
  }

  // an end: the row stays with its members, what it held goes, and of
  // its lanes the take-backs and the end itself
  @override
  Future<bool> endGroup(
    String groupId, {
    required String by,
    required int at,
  }) async {
    _hit('endGroup', groupId, null);
    final g = groupRows[groupId];
    if (g == null || g['ended_at'] != null || g['room_pub'] != null) {
      return false;
    }
    g.addAll({'ended_at': at, 'ended_by': by, 'unread': 0, 'mentioned': 0});
    await wipeEnded(groupId);
    return true;
  }

  @override
  Future<void> wipeEnded(String groupId) async {
    _hit('wipeEnded', groupId, null);
    _dropGroupRows(groupId);
    notifTags.remove('group:$groupId');
    ctlOut.removeWhere(
      (r) =>
          r['group_id'] == groupId &&
          groupUnsendOf(r['ctl']) == null &&
          !groupEndOut(r['ctl']) &&
          !groupRemoveOut(r['ctl']),
    );
  }

  @override
  Future<int> finishEndedWipes({
    Future<void> Function(String chat, Set<String> tags)? unshade,
  }) async {
    final ended = await endedGroupIds();
    for (final g in ended) {
      final tags = {?notifTags['group:$g']};
      await wipeEnded(g);
      await unshade?.call('group:$g', tags);
    }
    return ended.length;
  }

  @override
  Future<List<String>> endedGroupIds() async => [
    for (final e in groupRows.entries)
      if (e.value['ended_at'] != null) e.key,
  ];

  @override
  Future<void> deleteGroup(String groupId) async {
    _hit('deleteGroup', groupId, null);
    // a room's take-backs go with it, any other group's stay
    final room = groupRows.remove(groupId)?['room_pub'] != null;
    members.remove(groupId);
    ctlOut.removeWhere(
      (r) =>
          r['group_id'] == groupId && (room || groupUnsendOf(r['ctl']) == null),
    );
    rosterStamps.remove(groupId);
    rosterGoneKeys.remove(groupId);
    roomKeys.remove(groupId);
    roomSeqs.remove(groupId);
  }

  // ---- group controls on their way to each member ----
  final ctlOut = <Map<String, Object?>>[];
  var _ctlId = 0;

  // what [member] is still to get, as the controls' types
  List<String> ctlTo(String member, {String? groupId}) => [
    for (final r in ctlOut)
      if (r['member'] == member &&
          (groupId == null || r['group_id'] == groupId))
        groupUnsendOf(r['ctl']) != null
            ? 'unsend'
            : GroupControl.fromWire(jsonDecode(r['ctl'] as String))!.type,
  ];

  @override
  Future<void> queueGroupCtl(
    String groupId,
    Iterable<String> who,
    GroupControl ctl, {
    required int now,
  }) async {
    _hit('queueGroupCtl', groupId, null);
    for (final m in who) {
      ctlOut.add({
        'id': ++_ctlId,
        'group_id': groupId,
        'member': m,
        'ctl': jsonEncode(ctl.toWire()),
        'since': now,
        'tries': 0,
        'next_at': now,
      });
    }
  }

  @override
  Future<void> queueGroupUnsend(
    String groupId,
    Iterable<String> who,
    String uid, {
    required int now,
    bool note = true,
  }) async {
    _hit('queueGroupUnsend', groupId, null);
    final body = jsonEncode(groupUnsendRow(uid));
    for (final m in who) {
      if (ctlOut.any(
        (r) => r['group_id'] == groupId && r['member'] == m && r['ctl'] == body,
      )) {
        continue;
      }
      ctlOut.add({
        'id': ++_ctlId,
        'group_id': groupId,
        'member': m,
        'ctl': body,
        'since': now,
        'tries': 0,
        'next_at': now,
      });
    }
  }

  @override
  Future<List<Map<String, Object?>>> groupCtlOut() async => [
    for (final r in ctlOut) {...r},
  ];
  @override
  Future<List<Map<String, Object?>>> groupCtlFor(
    String groupId,
    String member,
  ) async => [
    for (final r in ctlOut)
      if (r['group_id'] == groupId && r['member'] == member) {...r},
  ];
  @override
  Future<void> triedGroupCtl(int id, int now) async {
    for (final r in ctlOut.where((r) => r['id'] == id)) {
      final tries = (r['tries'] as int) + 1;
      r['tries'] = tries;
      r['next_at'] = now + groupOwedGap(tries);
    }
  }

  @override
  Future<void> dropGroupCtl(int id) async =>
      ctlOut.removeWhere((r) => r['id'] == id);
  @override
  Future<Set<String>> groupCtlWaiting(String groupId) async => {
    for (final r in ctlOut)
      if (r['group_id'] == groupId) r['member'] as String,
  };
  @override
  Future<int> groupCtlDueNow(String member) async {
    var n = 0;
    for (final r in ctlOut.where((r) => r['member'] == member)) {
      r['next_at'] = 0;
      n++;
    }
    return n;
  }

  @override
  Future<int> groupOwedDueNow(String member) async => 0;

  // ---- the newest roster each group took ----
  final rosterStamps = <String, int>{};
  final rosterGoneKeys = <String, Set<String>>{};
  final roomSeqs = <String, int>{};

  @override
  Future<int> nextRoomSeq(String groupId) async {
    // as on disk: none for a room no longer here
    if (!groupRows.containsKey(groupId)) throw StateError('no room $groupId');
    return roomSeqs[groupId] = (roomSeqs[groupId] ?? 0) + 1;
  }

  @override
  Future<int> nextRosterStamp(String groupId, int now) async {
    final held = rosterStamps[groupId] ?? 0;
    return rosterStamps[groupId] = held + 1 > now ? held + 1 : now;
  }

  @override
  Future<bool> takeRosterStamp(String groupId, int stamp) async {
    if (stamp <= (rosterStamps[groupId] ?? 0)) return false;
    rosterStamps[groupId] = stamp;
    return true;
  }

  @override
  Future<Set<String>> rosterGone(String groupId) async => {
    ...?rosterGoneKeys[groupId],
  };
  @override
  Future<void> noteRosterGone(String groupId, Iterable<String> keys) async =>
      rosterGoneKeys.putIfAbsent(groupId, () => {}).addAll(keys);

  // ---- each room key: listened to, its last messages, what it owes ----
  final roomKeys =
      <
        String,
        Map<String, ({List<String> recent, Set<String> owed, int out})>
      >{};

  ({List<String> recent, Set<String> owed, int out}) _key(String g, String k) =>
      roomKeys[g]?[k] ?? (recent: const [], owed: const {}, out: 0);
  void _putKey(
    String g,
    String k,
    ({List<String> recent, Set<String> owed, int out}) v,
  ) => roomKeys.putIfAbsent(g, () => {})[k] = v;

  @override
  Future<Set<String>> roomKeysOf(String groupId) async => {
    ...?roomKeys[groupId]?.keys,
  };
  @override
  Future<bool> noteRoomKeys(String groupId, Iterable<String> keys) async {
    if (!groupRows.containsKey(groupId)) return false;
    for (final k in keys) {
      _putKey(groupId, k, _key(groupId, k));
    }
    return true;
  }

  @override
  Future<void> noteRoomEntry(String groupId, String key, String h) async {
    if (!groupRows.containsKey(groupId)) return;
    final had = _key(groupId, key);
    final recent = [...had.recent.where((x) => x != h), h];
    _putKey(groupId, key, (
      recent: recent.length > kRoomRecent
          ? recent.sublist(recent.length - kRoomRecent)
          : recent,
      owed: had.owed,
      out: had.out,
    ));
  }

  @override
  Future<List<String>> roomRecent(String groupId, String key) async => [
    ..._key(groupId, key).recent,
  ];
  @override
  Future<Set<String>> noteRoomKeyOut(
    String groupId,
    String key, {
    Iterable<String> listed = const [],
  }) async {
    if (!groupRows.containsKey(groupId)) return const {};
    final had = _key(groupId, key);
    final owed = {
      for (final h in listed)
        if (!had.recent.contains(h) && (had.out == 0 || had.owed.contains(h)))
          h,
    };
    _putKey(groupId, key, (
      recent: had.recent,
      owed: owed,
      out: had.out == 2 ? 2 : 1,
    ));
    return owed;
  }

  @override
  Future<bool> roomOwes(String groupId, String key, String entry) async =>
      _key(groupId, key).owed.contains(entry);
  @override
  Future<bool> roomOwesUid(String groupId, String key, String uid) async {
    final part = roomUidPart(groupId, uid);
    return _key(groupId, key).owed.any((h) => h.startsWith(part));
  }

  @override
  Future<int> roomOwedIn(String groupId, String key, String uid) async {
    final had = _key(groupId, key);
    final part = roomUidPart(groupId, uid);
    final owed = {...had.owed}..removeWhere((h) => h.startsWith(part));
    _putKey(groupId, key, (recent: had.recent, owed: owed, out: had.out));
    return owed.length;
  }

  @override
  Future<Set<String>> roomKeysGoing(String groupId) async => {
    for (final e in (roomKeys[groupId] ?? const {}).entries)
      if (e.value.out == 1) e.key,
  };
  @override
  Future<void> roomKeyStopped(String groupId, String key) async {
    if (!groupRows.containsKey(groupId)) return;
    _putKey(groupId, key, (
      recent: _key(groupId, key).recent,
      owed: const {},
      out: 2,
    ));
  }

  @override
  Future<List<Map<String, Object?>>> rooms() async => _hit('rooms', null, [
    for (final g in groupRows.values)
      if (g['room_pub'] != null) g,
  ]);
  // a file open, as a decoy is but while its files are swapped or wiped
  bool shut = false;
  @override
  bool get isOpen => !shut;
  @override
  Future<List<Map<String, Object?>>> expiredRooms(int now) async =>
      _hit('expiredRooms', null, [
        for (final g in groupRows.values)
          if (g['room_pub'] != null && (g['expires_at'] as int) <= now) g,
      ]);
  // the files a group's rows name
  final groupFiles = <String, List<String>>{};
  @override
  Future<List<String>> groupFilePaths(String groupId) async =>
      _hit('groupFilePaths', groupId, [...?groupFiles[groupId]]);
  @override
  Future<void> deleteGroupMessages(String groupId) async {
    _hit('deleteGroupMessages', groupId, null);
    _dropGroupRows(groupId);
  }

  @override
  Future<void> clearGroupConversation(
    String groupId, {
    bool noteGone = true,
  }) async {
    _hit('clearGroupConversation', groupId, null);
    _dropGroupRows(groupId);
  }

  void _dropGroupRows(String groupId) {
    for (final m in msgs.where((m) => m['group_id'] == groupId)) {
      reactions.remove(m['msg_uid']);
    }
    msgs.removeWhere((m) => m['group_id'] == groupId);
    groupFiles.remove(groupId);
  }

  @override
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
  }) async {
    _hit('createRoom', groupId, null);
    group(groupId, members, admin: creatorPub);
    groupRows[groupId]!.addAll({
      'name': name,
      'is_admin': creatorPub == pub ? 1 : 0,
      'room_priv': priv,
      'room_pub': pub,
      'expires_at': expiresAt,
      'creator_pub': creatorPub,
      'fc_pk': fcPk,
      'member_cap': cap,
      'joining_at': joiningAt,
    });
  }

  @override
  Future<void> setRoomJoining(String groupId, int? at) async {
    _hit('setRoomJoining', groupId, null);
    groupRows[groupId]?['joining_at'] = at;
  }

  @override
  Future<bool> restartRoomJoining(String groupId, int at) async {
    _hit('restartRoomJoining', groupId, null);
    final g = groupRows[groupId];
    if (g == null || g['joining_at'] == null) return false;
    g['joining_at'] = at;
    return true;
  }

  @override
  Future<bool> failRoomJoining(String groupId, int at) async {
    _hit('failRoomJoining', groupId, null);
    final g = groupRows[groupId];
    if (g == null || g['joining_at'] != at) return false;
    g['joining_at'] = at - kRoomJoinWait.inMilliseconds;
    return true;
  }

  @override
  Future<Map<String, Object?>?> roomByPub(String pub) async {
    for (final g in groupRows.values) {
      if (g['room_pub'] == pub) return g;
    }
    return null;
  }

  @override
  Future<Map<String, Object?>?> roomByDoor(String pub) async {
    for (final g in groupRows.values) {
      if (g['door_pub'] == pub) return g;
    }
    for (final g in groupRows.values) {
      if (g['room_pub'] == pub && g['door_pub'] == null) return g;
    }
    return null;
  }

  @override
  Future<bool> resetRoomDoor(
    String groupId, {
    required String priv,
    required String pub,
    required String fcPk,
    String? was,
    bool roster = false,
    required int now,
  }) async {
    _hit('resetRoomDoor', groupId, null);
    final g = groupRows[groupId];
    if (g == null || g['is_admin'] != 1 || g['room_pub'] == null) return false;
    g.addAll({
      'door_priv': priv,
      'door_pub': pub,
      'fc_pk': fcPk,
      'door_was': was,
    });
    if (!roster) return true;
    final all = [...?members[groupId]];
    final held = rosterStamps[groupId] ?? 0;
    final stamp = rosterStamps[groupId] = held + 1 > now ? held + 1 : now;
    final ctl = GroupControl(
      type: 'create',
      name: g['name'] as String,
      members: all,
      stamp: stamp,
      fc: fcPk,
    );
    for (final m in all) {
      if (m == g['room_pub']) continue;
      ctlOut.add({
        'id': ++_ctlId,
        'group_id': groupId,
        'member': m,
        'ctl': jsonEncode(ctl.toWire()),
        'since': now,
        'tries': 0,
        'next_at': now,
      });
    }
    return true;
  }

  @override
  Future<void> clearRoomDoorWas(String groupId, String priv) async {
    _hit('clearRoomDoorWas', groupId, null);
    final g = groupRows[groupId];
    if (g != null && g['door_was'] == priv) g['door_was'] = null;
  }

  @override
  Future<void> setRoomFc(String groupId, String fcPk) async {
    _hit('setRoomFc', groupId, null);
    final g = groupRows[groupId];
    if (g == null || g['room_pub'] == null) return;
    g['fc_pk'] = fcPk;
  }

  @override
  Future<void> bumpGroupUnread(String groupId) async {
    _hit('bumpGroupUnread', groupId, null);
    final g = groupRows[groupId];
    if (g != null) g['unread'] = (g['unread'] as int) + 1;
  }

  @override
  Future<void> setGroupMentioned(String groupId) async =>
      _hit('setGroupMentioned', groupId, null);
  @override
  Future<void> clearGroupUnread(String groupId) async =>
      _hit('clearGroupUnread', groupId, null);
  @override
  Future<List<Map<String, Object?>>> loadGroups() async =>
      _hit('loadGroups', null, groupRows.values.toList());

  // ---- a file in slices ----
  @override
  Future<int> putMediaChunk(
    String mediaId,
    int idx,
    String slice,
    int total,
    int? burn, {
    required String from,
    String? group,
  }) async {
    _hit('putMediaChunk', mediaId, null);
    chunkFrom[mediaId] = from;
    chunkGroup[mediaId] = group;
    chunkAt[mediaId] = ++_clock;
    (chunks[mediaId] ??= {})[idx] = slice;
    if (burn != null) chunkBurn[mediaId] = burn;
    return chunks[mediaId]!.length;
  }

  @override
  Future<int?> mediaChunkBurn(String mediaId) async =>
      _hit('mediaChunkBurn', mediaId, chunkBurn[mediaId]);
  @override
  Future<String?> mediaChunkSlice(String mediaId, int idx) async =>
      _hit('mediaChunkSlice', mediaId, chunks[mediaId]?[idx]);
  @override
  Future<int> dropMediaChunks(String mediaId, {String? from}) async {
    if (from != null && chunkFrom[mediaId] != from) {
      return _hit('dropMediaChunks', mediaId, 0);
    }
    chunkBurn.remove(mediaId);
    chunkFrom.remove(mediaId);
    chunkAt.remove(mediaId);
    return _hit(
      'dropMediaChunks',
      mediaId,
      chunks.remove(mediaId)?.length ?? 0,
    );
  }

  @override
  Future<String?> mediaChunkSender(String mediaId) async =>
      _hit('mediaChunkSender', mediaId, chunkFrom[mediaId]);

  // the app's cap, unless a test sets a smaller one
  int unfinishedBytes = kUnfinishedBytes;
  int unfinishedFiles = kUnfinishedFiles;

  @override
  Future<Set<String>> trimUnfinishedMedia({
    Set<String> keep = const {},
    int bytes = kUnfinishedBytes,
    int files = kUnfinishedFiles,
  }) async {
    final drop = unfinishedPastCap(
      {
        for (final MapEntry(key: id, value: slices) in chunks.entries)
          id: (
            bytes: slices.values.fold(0, (n, s) => n + sliceWeight(s.length)),
            at: chunkAt[id] ?? 0,
          ),
      },
      bytes: unfinishedBytes,
      files: unfinishedFiles,
      keep: keep,
    );
    for (final id in drop) {
      chunks.remove(id);
      chunkBurn.remove(id);
      chunkFrom.remove(id);
      chunkAt.remove(id);
    }
    return _hit('trimUnfinishedMedia', drop.isEmpty ? null : drop.join(','), {
      ...drop,
    });
  }

  @override
  Future<int> filesInFlightFrom(String from, {String? except}) async => _hit(
    'filesInFlightFrom',
    from,
    chunkFrom.entries
        .where(
          (e) => e.value == from && e.key != except && wants[e.key] == from,
        )
        .length,
  );

  // a file's want row, by media id: who it is asked of
  final wants = <String, String>{};
  @override
  Future<void> noteMediaWant(
    String mediaId,
    String peerId,
    int total,
    bool canResend,
  ) async {
    _hit('noteMediaWant', mediaId, null);
    wants[mediaId] = peerId;
  }

  @override
  Future<void> dropMediaWant(String mediaId) async {
    _hit('dropMediaWant', mediaId, null);
    wants.remove(mediaId);
  }

  // what a contact's phone understands, as typing.dart keeps it
  var capsWrites = 0;
  void Function()? onTakeCaps;
  @override
  Future<bool> takeCaps(
    String peer, {
    required List<String>? caps,
    required bool counts,
    int? written,
  }) async {
    _hit('takeCaps', peer, null);
    onTakeCaps?.call();
    final r = people[peer];
    if (r == null || r['accepted'] != 1) return false;
    final next = capsAfter(
      (r['caps'] as String?) ?? '',
      (r['caps_at'] as int?) ?? 0,
      carried: caps,
      counts: counts,
      written: written,
    );
    if (next == null) return false;
    r['caps'] = next.caps;
    r['caps_at'] = next.at;
    capsWrites++;
    return true;
  }

  // a chat's screenshot block, as its row says
  @override
  Future<ChatShots> shotsOf(String peer) async =>
      ChatShots.ofRow(people[peer], quiet: container.quiet);

  // a group's screenshot block and each person's bits, as their rows say,
  // by the same rules as the real tables
  @override
  Future<GroupShots> groupShotsOf(String groupId) async =>
      GroupShots.ofRow(groupRows[groupId], quiet: container.quiet);

  @override
  Future<GroupShotsWord?> turnGroupShots(
    String groupId, {
    required bool on,
    required bool all,
  }) async {
    final r = groupRows[groupId];
    final was = GroupShots.ofRow(r);
    if (r == null || was.room || was.ended || was.on == on) return null;
    final put = groupShotsTurned(
      was,
      on: on,
      all: all,
      now: DateTime.now().millisecondsSinceEpoch,
    );
    _hit('turnGroupShots', groupId, null);
    r.addAll(put);
    return GroupShotsWord(on: on, all: on && all, at: put['shots_at'] as int);
  }

  @override
  Future<GroupShotsWord?> moveGroupShotsAll(
    String groupId, {
    required bool all,
  }) async {
    final r = groupRows[groupId];
    final was = GroupShots.ofRow(r);
    if (r == null || was.room || was.ended) return null;
    final put = groupShotsAllMoved(
      was,
      all: all,
      now: DateTime.now().millisecondsSinceEpoch,
    );
    if (put == null) return null;
    _hit('moveGroupShotsAll', groupId, null);
    r.addAll(put);
    return GroupShotsWord(on: true, all: all, at: put['shots_at'] as int);
  }

  @override
  Future<bool> takeGroupShots(String groupId, GroupShotsWord word) async {
    final r = groupRows[groupId];
    final was = GroupShots.ofRow(r);
    if (r == null || was.room || was.ended) return false;
    final put = groupShotsTaken(
      was,
      word,
      now: DateTime.now().millisecondsSinceEpoch,
    );
    if (put == null) return false;
    _hit('takeGroupShots', groupId, null);
    r.addAll(put);
    return true;
  }

  @override
  Future<void> shotsTold(String groupId, int at) async {
    final r = groupRows[groupId];
    if (r != null && ((r['shots_told'] as int?) ?? 0) < at) {
      r['shots_told'] = at;
    }
  }

  @override
  Future<List<({String groupId, String admin, int at})>> capsUntold() async => [
    for (final r in groupRows.values)
      if (r['is_admin'] != 1 &&
          r['room_pub'] == null &&
          r['ended_at'] == null &&
          r['admin_id'] != null)
        if (GroupShots.ofRow(r) case final g
            when g.told == 0 || groupShotsOwesCaps(g))
          (
            groupId: r['group_id'] as String,
            admin: r['admin_id'] as String,
            at: g.told == 0 ? (g.on ? max(1, g.at) : 1) : g.at,
          ),
  ];

  @override
  Future<bool> capsToldVia(String admin) async => [
    for (final r in groupRows.values)
      if (r['admin_id'] == admin &&
          ((r['shots_told'] as int?) ?? 0) > 0 &&
          r['room_pub'] == null)
        r,
  ].isNotEmpty;

  // the members each group's old-version words went to
  final nudged = <String, Set<String>>{};
  @override
  Future<Set<String>> shotsNudged(String groupId) async => {
    ...?nudged[groupId],
  };
  @override
  Future<void> noteShotsNudged(String groupId, List<String> members) async =>
      (nudged[groupId] ??= {}).addAll(members);

  @override
  Future<List<String>> shotsRunHere(String me, {String? member}) async => [
    for (final r in groupRows.values)
      if (r['shots_on'] == 1 &&
          r['is_admin'] == 1 &&
          r['admin_id'] == me &&
          r['room_pub'] == null &&
          r['ended_at'] == null &&
          (member == null ||
              (members[r['group_id']] ?? const []).contains(member)))
        r['group_id'] as String,
  ];

  @override
  Future<Map<String, Set<String>>> capsOfPeople(Iterable<String> ids) async => {
    for (final id in ids)
      if (people[id] != null) id: capsOfText(people[id]!['caps'] as String?),
  };

  @override
  Future<bool> takeMemberCaps(
    String peer, {
    required List<String>? caps,
    required bool counts,
    int? written,
  }) async {
    final r = people[peer];
    if (r == null) return false;
    final next = capsAfter(
      (r['caps'] as String?) ?? '',
      (r['caps_at'] as int?) ?? 0,
      carried: caps,
      counts: counts,
      written: written,
    );
    if (next == null) return false;
    r['caps'] = next.caps;
    r['caps_at'] = next.at;
    return true;
  }

  // hellos owed: (owner key, invite answered, first-contact key)
  final hellosOwed = <(String, String, String)>[];
  @override
  Future<void> oweHello(String ownerHex, String answersHex, String fc) async =>
      hellosOwed.add((ownerHex, answersHex, fc));
  // ---- profile photos: the app's own rows on the host's sqlite, with the
  // people above copied in as each is asked ----
  _PhotoHost? _photoHost;
  SqliteMem? get photoMem => _photoHost?.mem;
  Future<HaloDb> _photos() async {
    var h = _photoHost;
    if (h == null) {
      final mem = SqliteMem.open()!;
      await mem.execute('''
        CREATE TABLE contacts (halo_id TEXT PRIMARY KEY,
          accepted INTEGER NOT NULL DEFAULT 1,
          back_paired INTEGER NOT NULL DEFAULT 0,
          blocked INTEGER NOT NULL DEFAULT 0,
          caps TEXT NOT NULL DEFAULT '',
          shots_on INTEGER NOT NULL DEFAULT 0,
          shots_can INTEGER NOT NULL DEFAULT 0)
      ''');
      await photoTables(mem);
      h = _photoHost = _PhotoHost(mem, _container);
    }
    for (final r in people.values) {
      await h.mem.execute(
        'INSERT INTO contacts (halo_id, accepted, back_paired, blocked, caps, '
        'shots_on, shots_can) VALUES (?, ?, ?, ?, ?, ?, ?) '
        'ON CONFLICT(halo_id) DO UPDATE SET '
        'accepted = excluded.accepted, back_paired = excluded.back_paired, '
        'blocked = excluded.blocked, caps = excluded.caps, '
        'shots_on = excluded.shots_on, shots_can = excluded.shots_can',
        [
          r['halo_id'],
          r['accepted'] ?? 1,
          r['back_paired'] ?? 0,
          r['blocked'] ?? 0,
          r['caps'] ?? '',
          r['shots_on'] ?? 0,
          r['shots_can'] ?? 0,
        ],
      );
    }
    return h;
  }

  @override
  Future<({int ver, Uint8List? photo})?> myPhoto() async =>
      (await _photos()).myPhoto();
  @override
  Future<void> putMyPhoto(int ver, Uint8List? photo) async =>
      (await _photos()).putMyPhoto(ver, photo);
  @override
  Future<Map<String, Uint8List>> contactPhotos() async =>
      (await _photos()).contactPhotos();
  @override
  Future<({Uint8List? mine, Uint8List? theirs, int theirVer})> photosOf(
    String id,
  ) async => (await _photos()).photosOf(id);
  @override
  Future<bool> setMinePhoto(String id, Uint8List? photo) async =>
      (await _photos()).setMinePhoto(id, photo);
  @override
  Future<bool> takePhotoSlice(String from, PhotoFrame f, {int? now}) async {
    _hit('takePhotoSlice', from, null);
    return (await _photos()).takePhotoSlice(from, f, now: now);
  }

  @override
  Future<bool> takePhotoDrop(String from, int ver, {int? now}) async {
    _hit('takePhotoDrop', from, null);
    return (await _photos()).takePhotoDrop(from, ver, now: now);
  }

  @override
  Future<void> dropStalePhotoParts({int? now}) async =>
      (await _photos()).dropStalePhotoParts(now: now);
  @override
  Future<bool> takeWaitingPhotos({int? now}) async =>
      (await _photos()).takeWaitingPhotos(now: now);
  @override
  Future<List<({PhotoSendFacts facts, PhotoPeer peer})>> photoPeople() async =>
      (await _photos()).photoPeople();
  @override
  Future<void> owePhoto(String id, int? want, {required int at}) async =>
      (await _photos()).owePhoto(id, want, at: at);
  @override
  Future<List<PhotoPeer>> duePhotoPeers(int now) async =>
      (await _photos()).duePhotoPeers(now);
  @override
  Future<int?> nextPhotoDue() async => (await _photos()).nextPhotoDue();
  @override
  Future<void> photoSent(String id, int want, int stamp) async =>
      (await _photos()).photoSent(id, want, stamp);
  @override
  Future<void> photoLater(String id, int stamp, int at) async =>
      (await _photos()).photoLater(id, stamp, at);
  @override
  Future<void> dropPhotosOf(String id) async =>
      (await _photos()).dropPhotosOf(id);

  // ---- @names (database_names.dart), on the host's sqlite ----

  _PhotoHost? _nameHost;
  SqliteMem? get nameMem => _nameHost?.mem;

  // one name call at a time on the host's sqlite, as the app's one
  // connection would queue them
  Future<void> _nameTurn = Future.value();
  Future<T> _named<T>(Future<T> Function(HaloDb h) f) {
    final run = _nameTurn.then((_) async => f(await _names()));
    _nameTurn = run.then((_) {}, onError: (Object _) {});
    return run;
  }

  // the rows the name sql reads, as the maps hold them now
  Future<HaloDb> _names() async {
    var h = _nameHost;
    if (h == null) {
      final mem = SqliteMem.open()!;
      await mem.execute('''
        CREATE TABLE contacts (halo_id TEXT PRIMARY KEY,
          accepted INTEGER NOT NULL DEFAULT 1,
          back_paired INTEGER NOT NULL DEFAULT 0,
          blocked INTEGER NOT NULL DEFAULT 0,
          archived INTEGER NOT NULL DEFAULT 0,
          caps TEXT NOT NULL DEFAULT '',
          xpub TEXT,
          handle TEXT,
          ident INTEGER NOT NULL DEFAULT 0)
      ''');
      await mem.execute('''
        CREATE TABLE groups (group_id TEXT PRIMARY KEY, room_pub TEXT,
          ended_at INTEGER)
      ''');
      await mem.execute('''
        CREATE TABLE group_members (group_id TEXT NOT NULL,
          halo_id TEXT NOT NULL, PRIMARY KEY (group_id, halo_id))
      ''');
      await nameTables(mem);
      h = _nameHost = _PhotoHost(mem, _container);
    }
    final mem = h.mem;
    final ids = people.keys.toList();
    await mem.execute(
      'DELETE FROM contacts WHERE halo_id NOT IN '
      '(${List.filled(ids.length, '?').join(', ')}${ids.isEmpty ? "''" : ''})',
      ids,
    );
    for (final r in people.values) {
      await mem.execute(
        'INSERT INTO contacts (halo_id, accepted, back_paired, blocked, '
        'archived, caps, xpub, handle, ident) '
        'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?) '
        'ON CONFLICT(halo_id) DO UPDATE SET '
        'accepted = excluded.accepted, back_paired = excluded.back_paired, '
        'blocked = excluded.blocked, archived = excluded.archived, '
        'caps = excluded.caps, xpub = excluded.xpub, '
        'handle = excluded.handle, ident = excluded.ident',
        [
          r['halo_id'],
          r['accepted'] ?? 1,
          r['back_paired'] ?? 0,
          r['blocked'] ?? 0,
          r['archived'] ?? 0,
          r['caps'] ?? '',
          r['xpub'],
          r['handle'],
          r['ident'] ?? 0,
        ],
      );
    }
    await mem.execute('DELETE FROM groups');
    await mem.execute('DELETE FROM group_members');
    for (final g in groupRows.values) {
      await mem.execute(
        'INSERT INTO groups (group_id, room_pub, ended_at) VALUES (?, ?, ?)',
        [g['group_id'], g['room_pub'], g['ended_at']],
      );
    }
    for (final MapEntry(key: g, value: who) in members.entries) {
      for (final m in who) {
        await mem.execute(
          'INSERT OR IGNORE INTO group_members (group_id, halo_id) '
          'VALUES (?, ?)',
          [g, m],
        );
      }
    }
    return h;
  }

  // what the sql wrote to contacts.handle, back on the maps
  Future<void> _namesBack() async {
    final mem = _nameHost?.mem;
    if (mem == null) return;
    for (final r in await mem.rawQuery(
      'SELECT halo_id, handle FROM contacts',
    )) {
      people[r['halo_id']]?['handle'] = r['handle'];
    }
  }

  @override
  Future<({String handle, int ver})?> myNameSent() async =>
      _named((h) => h.myNameSent());
  @override
  Future<void> putMyName(String handle, int ver) async =>
      _named((h) => h.putMyName(handle, ver));
  @override
  Future<List<({NameTargetFacts facts, NamePeer peer})>> namePeople(
    String me,
  ) async => _named((h) => h.namePeople(me));
  @override
  Future<void> oweName(
    String id,
    int? want, {
    required int at,
    String? via,
  }) async => _named((h) => h.oweName(id, want, at: at, via: via));
  @override
  Future<List<NamePeer>> dueNamePeers(int now) async =>
      _named((h) => h.dueNamePeers(now));
  @override
  Future<int?> nextNameDue() async => _named((h) => h.nextNameDue());
  @override
  Future<void> nameSent(String id, int want) async =>
      _named((h) => h.nameSent(id, want));
  @override
  Future<void> nameLater(String id, int want, int at) async =>
      _named((h) => h.nameLater(id, want, at));
  @override
  Future<bool> takeName(
    String id,
    String xpub,
    NameFrame f, {
    required int now,
    required int readAt,
  }) async {
    _hit('takeName', id, null);
    final r = await _named(
      (h) => h.takeName(id, xpub, f, now: now, readAt: readAt),
    );
    await _namesBack();
    return r;
  }

  @override
  Future<List<NameWait>> namesToCheck({
    Set<String> also = const {},
    int? now,
  }) async {
    _hit('namesToCheck', null, null);
    return _named((h) => h.namesToCheck(also: also, now: now));
  }

  @override
  Future<int?> nextNameRead({bool Function(String id)? can}) async =>
      _named((h) => h.nextNameRead(can: can));
  @override
  Future<List<String>> lateNameReads(int before) async =>
      _named((h) => h.lateNameReads(before));
  @override
  Future<void> setNameReadAt(String id, int at) async =>
      _named((h) => h.setNameReadAt(id, at));
  @override
  Future<bool> nameChecked(NameWait w) async {
    final r = await _named((h) => h.nameChecked(w));
    await _namesBack();
    return r;
  }

  @override
  Future<void> nameRefused(NameWait w) async => _named((h) => h.nameRefused(w));
  @override
  Future<Map<String, String>> memberHandles() async => {
    // as the sql reads them, off the maps: no sqlite in a widget's fake time
    for (final e in people.entries)
      if (e.value['accepted'] == 0 &&
          e.value['blocked'] != 1 &&
          e.value['handle'] is String)
        e.key: e.value['handle'] as String,
  };

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the stand-in was asked for ${i.memberName}');
}

class _PhotoHost extends HaloDb {
  _PhotoHost(this.mem, super.container);
  final SqliteMem mem;
  @override
  Future<Database> open() async => mem;
}

SenderInfo asSender(String id) =>
    SenderInfo(haloId: id, edPub: 'ed-$id', onion: 'o-$id', xPub: 'x-$id');
