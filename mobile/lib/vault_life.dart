// SPDX-License-Identifier: GPL-3.0-or-later
// the vault's life: made, filled with chats moved out of the everyday
// database, emptied back into it, gone. a move commits with its list entry,
// in the everyday transaction that moves the rows, so the everyday side
// always matches. the vault's side of a move cut short is put right when it
// next opens

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'container.dart';
import 'devices/device_state.dart' show linkedDevicesOn;
import 'devices/own_sync.dart' show frameOfGroup, ownFrameNames;
import 'format/format_rows.dart' show makeFormatTable;
import 'heal.dart' show vaultMadeAfterRestore;
import 'lock_state.dart' show LockState, lockState;
import 'main.dart' show HaloDb, deviceState, engine, shredFile;
import 'notifications.dart' show clearAllNotifications, clearNotificationsFor;
import 'reactions/replay_rows.dart' show makeReplayTable;
import 'chat_shots.dart' show ShotsWord;
import 'router.dart';
import 'search.dart' show searchBody;
import 'typing.dart' show capsOfText, kCapDevices;

// a chat as a move sees it: a person's, or a group's
class ChatRef {
  const ChatRef(this.id, {this.group = false});

  final String id;
  final bool group;

  @override
  bool operator ==(Object other) =>
      other is ChatRef && other.id == id && other.group == group;

  @override
  int get hashCode => Object.hash(id, group);

  @override
  String toString() => '${group ? 'g' : 'p'}:$id';
}

// moves under way, kept in the vault for its next open to finish or undo
class MoveMarks {
  const MoveMarks([this.inbound = const {}, this.outbound = const {}]);

  final Set<ChatRef> inbound;
  final Set<ChatRef> outbound;

  bool get isEmpty => inbound.isEmpty && outbound.isEmpty;

  MoveMarks hiding(ChatRef c) => MoveMarks({...inbound, c}, outbound);
  MoveMarks showing(ChatRef c) => MoveMarks(inbound, {...outbound, c});
  MoveMarks done(ChatRef c) =>
      MoveMarks({...inbound}..remove(c), {...outbound}..remove(c));

  String? encode() => isEmpty
      ? null
      : jsonEncode({
          'in': [for (final c in inbound) '$c'],
          'out': [for (final c in outbound) '$c'],
        });

  static MoveMarks decode(String? s) {
    if (s == null) return const MoveMarks();
    ChatRef? ref(Object? x) {
      if (x is! String || x.length < 3 || x[1] != ':') return null;
      return ChatRef(x.substring(2), group: x[0] == 'g');
    }

    try {
      final j = jsonDecode(s);
      if (j is! Map) return const MoveMarks();
      Set<ChatRef> refs(Object? l) => {
        if (l is List)
          for (final x in l) ?ref(x),
      };
      return MoveMarks(refs(j['in']), refs(j['out']));
    } catch (_) {
      return const MoveMarks();
    }
  }
}

// the rows of chats, between the database a vault extends (the everyday one
// or the decoy's) and the vault attached to it. each step that writes is one
// transaction
abstract class ChatMover {
  Future<void> attach();
  Future<void> detach();

  Future<MoveMarks> marks();
  Future<void> putMarks(MoveMarks m);

  // the side it extends holds it as a chat that may be hidden: an accepted
  // contact, or a group that is not a room. and the vault does not
  Future<bool> hideable(ChatRef c);
  // the vault holds it as a chat: a group, or a person it holds more than
  // the key of
  Future<bool> held(ChatRef c);
  // who a chat reaches: its person, or a group's members and senders
  Future<Set<String>> peopleIn(ChatRef c, {required bool inVault});

  // a hide before its commit: the chat's rows into the vault, with their
  // search words and paths in the vault's folders, and the marks
  Future<void> copyIn(ChatRef c, MoveMarks marks);
  // a hide's commit: its list entry, flagged with the files still to move,
  // and the chat out of the everyday database. the files
  Future<List<String>> commitIn(ChatRef c, int at);
  // the files the vault's rows of a chat point at
  Future<List<String>> vaultFiles(ChatRef c);
  // an unhide's commit: the chat's rows back in the side it extends with
  // their search words, and its list entry out where there is one
  Future<void> commitOut(ChatRef c);
  // the chat out of the vault, and the marks
  Future<void> dropVault(ChatRef c, MoveMarks marks);
  // the chat out of the side it extends. for the decoy's vault, which has
  // no list, this is a hide's commit
  Future<void> dropLive(ChatRef c);
  // every chat the vault holds, as its list kind and card
  Future<Map<String, (String, String)>> vaultCards();
}

// the pin entry, a new vault's file, the shade and the disk, behind a seam
// so the vault's life runs on stand-ins. vault is the everyday identity's
// or the decoy's
abstract class VaultHost {
  // a pin can open a vault only with the app lock on
  bool get lockOn;
  // the vault's pin entry, its key sealed inside. false when the pin is in
  // use
  Future<bool> putEntry(HaloContainer vault, String pin, String keyHex);
  Future<void> clearEntry(HaloContainer vault);
  // a new vault under the key: the whole schema, and for the everyday one
  // its sealing identity inside. the public half, '' when nothing is ever
  // sealed to it
  Future<String> makeVault(HaloContainer vault, String keyHex);
  // the vault under the key its pin handed back, open. throws when there is
  // none or the key does not open it
  Future<HaloDb> openVault(HaloContainer vault, String keyHex);
  ChatMover mover(HaloDb primary, HaloDb? vault);
  // the notifications of chats that just went out of sight
  Future<void> clearShade(Iterable<String> payloads);
  Future<void> moveFile(String from, String to);
  Future<void> shred(String path);
  // the vault's files: its database and folders
  Future<void> wipeVault(HaloContainer vault);
}

class LiveVaultHost implements VaultHost {
  const LiveVaultHost({LockState? lock}) : _lock = lock;

  final LockState? _lock;
  LockState get _l => _lock ?? lockState;

  @override
  bool get lockOn => _l.enabled;

  // the lock works on the entry of the session's own identity: another
  // identity's vault is never written from here
  void _own(HaloContainer vault) {
    final own = _l.inDecoy ? HaloContainer.decoyVault : HaloContainer.vault;
    if (vault != own) throw StateError('not this session\'s vault');
  }

  @override
  Future<bool> putEntry(HaloContainer vault, String pin, String keyHex) {
    _own(vault);
    return _l.setupVaultPin(pin, keyHex);
  }

  @override
  Future<void> clearEntry(HaloContainer vault) {
    _own(vault);
    return _l.clearVault();
  }

  @override
  Future<String> makeVault(HaloContainer vault, String keyHex) async {
    // nothing arrives for the decoy, so nothing is ever sealed to its vault
    final keys = vault == HaloContainer.vault ? engine.vaultKeys() : null;
    final d = HaloDb.withKey(vault, keyHex);
    try {
      final db = await d.open();
      // made after a restore: nothing in it for that restore's cut
      if (vault == HaloContainer.vault) await vaultMadeAfterRestore(db);
      if (keys != null) {
        await SqlRouterStore(d.open).putMeta('priv', keys.priv);
      }
    } finally {
      await d.close();
    }
    return keys?.pub ?? '';
  }

  @override
  Future<HaloDb> openVault(HaloContainer vault, String keyHex) async {
    // one an older version made under the name from before: settled now
    // that the key is here
    await settleOldName(vault, "x'$keyHex'");
    // opening a file that is not there would make one
    if (!await File(await vault.dbPath()).exists()) {
      throw StateError('no vault here');
    }
    final d = HaloDb.withKey(vault, keyHex);
    try {
      await d.open();
    } catch (_) {
      await d.close();
      rethrow;
    }
    return d;
  }

  @override
  ChatMover mover(HaloDb primary, HaloDb? vault) =>
      SqlChatMover(primary, vault);

  @override
  Future<void> clearShade(Iterable<String> payloads) async {
    for (final p in payloads) {
      await clearNotificationsFor(p);
    }
    // what the receiving job showed cannot be told apart by chat here
    await clearAllNotifications('hidden shade');
  }

  @override
  Future<void> moveFile(String from, String to) async {
    await Directory(p.dirname(to)).create(recursive: true);
    try {
      await File(from).rename(to);
    } on FileSystemException {
      // another file system: a copy, and the original shredded
      await File(from).copy(to);
      await shredFile(from);
    }
  }

  @override
  Future<void> shred(String path) => shredFile(path);

  @override
  Future<void> wipeVault(HaloContainer vault) => vault.wipeFiles();
}

// 32 bytes from the platform's csprng, as the 64 hex a wrapped key is
String newVaultKey() {
  final rnd = Random.secure();
  return [
    for (var i = 0; i < 32; i++)
      rnd.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
}

// a chat's file by folder and leaf, 'media/x.jpg', under a container's
// folders. null for a name that would lead out of them
Future<String?> chatFilePath(String name, HaloContainer c) async {
  final cut = name.indexOf('/');
  if (cut <= 0) return null;
  final folder = name.substring(0, cut);
  final rest = name.substring(cut + 1);
  if (folder != 'media' && folder != 'wallpapers') return null;
  if (rest.isEmpty || p.isAbsolute(rest) || p.split(rest).contains('..')) {
    return null;
  }
  final docs = (await getApplicationDocumentsDirectory()).path;
  return p.join(docs, '$folder${c.folderSuffix}', rest);
}

// where a chat's rows are beyond its person or group and its messages,
// table by table. {s} is the database read, {uids} its messages' uids.
// media_chunks goes before media_wants, which it is found through
const _peerRows = {
  'reactions': 'msg_uid IN {uids}',
  'poll_votes': 'poll_uid IN {uids}',
  'pins_out': 'msg_uid IN {uids}',
  'edits_out': 'msg_uid IN {uids}',
  // an unsend's message is gone, so these go by the person
  'frames_out': 'peer_id = ?1',
  // our unsends and edits kept for their restore (restore_undo.dart)
  'taken_out': 'peer_id = ?1',
  'media_chunks':
      'media_id IN (SELECT media_id FROM {s}.media_wants WHERE peer_id = ?1)',
  'media_wants': 'peer_id = ?1',
  'held_onion': 'peer_id = ?1',
  // a block's spans and what it dropped go where the person goes
  'block_spans': 'peer_id = ?1',
  'blocked_drops': 'peer_id = ?1',
  'shield': 'halo_id = ?1',
  'vouches': 'halo_id = ?1 OR voucher_id = ?1',
  'gone_in': 'peer_id = ?1',
  // an opener of theirs kept to be tried again, and ours gone out again
  'first_kept': 'peer = ?1',
  'opener_again': 'msg_uid IN {uids}',
  // the order of edits and reactions taken in
  'frame_order': 'msg_uid IN {uids}',
  'wallpapers': 'chat = ?1',
  'drafts': 'chat = ?1',
  // a message's formatting and the effects it still owes, made on first use
  'msg_format': 'chat = ?1',
  'fx_owed': 'msg_uid IN {uids}',
  // a photo set for them or theirs, and what they hold of ours
  'contact_photos': 'halo_id = ?1',
  'photo_parts': 'halo_id = ?1',
  'photo_peers': 'halo_id = ?1',
  // where heals rebuilt their session, and a hold on it, and the nonces of
  // their heals, so a relay's copy is not taken again on the other side
  'heal_lines': 'peer = ?1',
  'heal_nonces': 'peer = ?1',
};
// linked devices: a person's device state, by their identity key ({ik}),
// which goes with their own chat. their device sessions and pairs too; the
// phone pair's (1 to 1) is the chat's and stays with its store. with the
// switch off nothing of it moves
const _deviceRows = {
  'dev_lists': 'owner = {ik}',
  'dev_proven': 'peer = {ik}',
  'dev_pq': 'peer = {ik}',
  'dev_quiet': 'peer = {ik}',
  'dev_held_openers': 'peer = {ik}',
  'dev_pushes': 'peer = {ik}',
  'dev_out': 'peer = {ik}',
  'dev_openers': 'peer = {ik}',
  'dev_marks': 'peer = {ik}',
  'pairs': 'peer = {ik} AND (their_device != 1 OR my_device != 1)',
  'sessions': 'address = ?1 AND device_id >= 2',
};

Map<String, String> get _devicesOf => linkedDevicesOn
    ? {
        for (final e in _deviceRows.entries)
          e.key: e.value.replaceAll(
            '{ik}',
            '(SELECT ikey FROM {s}.contacts WHERE halo_id = ?1)',
          ),
      }
    : const {};

// own sync's rows keyed by the chat (own_sync.dart): the order of my
// devices' ops on it, what was told of it, a frame waiting to go on. they
// go from the side the chat leaves and are never copied: the vault takes
// no ops, and the hide tells my devices itself
const _ownRows = {
  'frame_order': "msg_uid = 'os:' || {c}",
  'own_told': 'chat = {c}',
  'own_held': 'chat = {c}',
  'own_answers_held': 'chat = {c}',
};

// what went of a chat, kept from my devices' late copies (own_gone.dart):
// it goes with the chat both ways, so none of a hidden one's stays behind
Map<String, String> _goneOf(ChatRef c) => {
  'own_gone': c.group ? "chat = 'g:' || ?1" : "chat = 'p:' || ?1",
};

// what a clear for both left of a person (clear_chat.dart), kept by name
// beside the signal store: it goes with their chat both ways
Map<String, String> _clearOf(ChatRef c) => c.group
    ? const {}
    : const {'signal_meta': "k = 'clear_in:' || ?1 OR k = 'clear_out:' || ?1"};

Map<String, String> _ownOf(ChatRef c) => {
  for (final e in _ownRows.entries)
    e.key: e.value.replaceAll('{c}', c.group ? "'g:' || ?1" : "'p:' || ?1"),
};

// a person's block rows, by peer_id, which go with a group's people
const _blockRows = ['block_spans', 'blocked_drops'];
// made after the chat tables, the drafts' in a try of its own: one side
// may lack them, and a move then goes on without their rows
const _mayLack = {
  'signal_meta',
  'msg_format',
  'fx_owed',
  'taken_out',
  'wallpapers',
  'drafts',
  'contact_photos',
  'photo_parts',
  'photo_peers',
  'group_photos',
  'group_photo_parts',
  'group_photo_line',
  'roster_invites',
  'heal_lines',
  'heal_nonces',
  'own_gone',
  'dev_lists',
  'dev_proven',
  'dev_pq',
  'dev_quiet',
  'dev_held_openers',
  'dev_pushes',
  'dev_out',
  'dev_openers',
  'dev_marks',
};
const _groupRows = {
  'group_members': 'group_id = ?1',
  'reactions': 'msg_uid IN {uids}',
  'poll_votes': 'poll_uid IN {uids}',
  'pins_out': 'msg_uid IN {uids}',
  'edits_out': 'msg_uid IN {uids}',
  'frame_order': 'msg_uid IN {uids}',
  // a file some members still lack keeps going to them from where it is
  'group_media_owed': 'group_id = ?1',
  // and so do the controls they are still to get, and its roster stamp
  'group_ctl_out': 'group_id = ?1',
  'group_roster': 'group_id = ?1',
  'taken_out': 'group_id = ?1',
  // the files still coming in it, those kept before slices named their
  // group by the message they belong to, and a room's keys
  'media_chunks':
      'group_id = ?1 OR (group_id IS NULL AND media_id IN '
      '(SELECT msg_uid FROM {s}.messages WHERE group_id = ?1))',
  'room_keys': 'group_id = ?1',
  // which of its texts went again to a member after their restore
  'group_resent': 'group_id = ?1',
  // its members' roster invites: none stay on the everyday side
  'roster_invites': 'group_id = ?1',
  // what came in from its members and went (goneKey)
  'gone_in': "substr(peer_id, 1, length(?1) + 7) = 'group:' || ?1 || ':'",
  'wallpapers': "chat = 'group:' || ?1",
  'drafts': "chat = 'group:' || ?1",
  'msg_format': "chat = 'group:' || ?1",
  'fx_owed': 'msg_uid IN {uids}',
  // its photo, the slices of one coming in, the line where it changed
  'group_photos': 'group_id = ?1',
  'group_photo_parts': 'group_id = ?1',
  'group_photo_line': 'group_id = ?1',
};

// every table a chat's rows sit in. msg_fts and polls_gone follow its
// messages. notif_tags and notif_rings are dropped, never copied. the
// rest are the phone's or the identity's, and stay
Set<String> get chatTables => {
  'contacts',
  'groups',
  'messages',
  'msg_fts',
  'polls_gone',
  'notif_tags',
  'notif_rings',
  ..._peerRows.keys,
  ..._groupRows.keys,
};

const _kMoves = 'moves';

// a container's folders as its rows name them
class _Folders {
  _Folders(String docs, String suffix)
    : media = '${p.join(docs, 'media$suffix')}/',
      wallpapers = 'image:${p.join(docs, 'wallpapers$suffix')}/';

  final String media;
  // as an atmosphere names its picture
  final String wallpapers;
}

class SqlChatMover implements ChatMover {
  SqlChatMover(this._live, this._vault);

  final HaloDb _live;
  final HaloDb? _vault;
  late Database _db;
  late _Folders _liveAt;
  late _Folders _vaultAt;
  Object? _secure;
  var _attached = false;
  final _colsOf = <String, List<String>>{};

  @override
  Future<void> attach() async {
    _db = await _live.open();
    final docs = (await getApplicationDocumentsDirectory()).path;
    _liveAt = _Folders(docs, _live.container.folderSuffix);
    final v = _vault;
    _vaultAt = _Folders(
      docs,
      (v?.container ?? HaloContainer.vault).folderSuffix,
    );
    // freed pages are zeroed: a moved chat does not linger in the file it
    // left
    final was = await _db.rawQuery('PRAGMA main.secure_delete');
    _secure = was.isEmpty ? null : was.first.values.first;
    await _db.rawQuery('PRAGMA main.secure_delete = 1');
    if (v == null) return;
    try {
      await v.attachTo(_db, 'v');
      _attached = true;
      await _db.rawQuery('PRAGMA v.secure_delete = 1');
    } catch (_) {
      await detach();
      rethrow;
    }
  }

  @override
  Future<void> detach() async {
    try {
      if (_attached) await _db.execute('DETACH DATABASE v');
      _attached = false;
    } finally {
      await _db.rawQuery('PRAGMA main.secure_delete = ${_secure == 1 ? 1 : 0}');
    }
  }

  static String _lit(String s) => "'${s.replaceAll("'", "''")}'";

  // a path under one folder, moved under the other
  static String _moved(String col, String from, String to) {
    final n = from.runes.length;
    return 'CASE WHEN substr($col, 1, $n) = ${_lit(from)} '
        'THEN ${_lit(to)} || substr($col, ${n + 1}) ELSE $col END';
  }

  static String _chatMsgs(ChatRef c) =>
      c.group ? 'group_id = ?1' : 'peer_id = ?1 AND group_id IS NULL';

  static String _fill(String where, ChatRef c, String s) => where
      .replaceAll(
        '{uids}',
        '(SELECT msg_uid FROM $s.messages WHERE ${_chatMsgs(c)} '
            'AND msg_uid IS NOT NULL)',
      )
      .replaceAll('{s}', s);

  static String _peopleOf(String s) =>
      'SELECT halo_id AS h FROM $s.group_members WHERE group_id = ?1 '
      'UNION SELECT peer_id FROM $s.messages WHERE group_id = ?1';

  Future<List<String>> _cols(
    DatabaseExecutor t,
    String schema,
    String table,
  ) async {
    final k = '$schema.$table';
    final have = _colsOf[k];
    if (have != null) return have;
    final r = await t.rawQuery('PRAGMA $schema.table_info($table)');
    return _colsOf[k] = [for (final c in r) c['name'] as String];
  }

  // the columns both have, in the target's order: an attached vault has
  // not been through a migration
  Future<List<String>> _shared(
    DatabaseExecutor t,
    String src,
    String dst,
    String table, {
    Set<String> skip = const {},
  }) async {
    final from = (await _cols(t, src, table)).toSet();
    return [
      for (final c in await _cols(t, dst, table))
        if (from.contains(c) && !skip.contains(c)) c,
    ];
  }

  Future<void> _put(
    DatabaseExecutor t,
    String table,
    String where,
    ChatRef c,
    String src,
    String dst,
    _Folders from,
    _Folders to,
  ) async {
    // its own counter: the rows get new ids
    final cols = await _shared(
      t,
      src,
      dst,
      table,
      skip:
          table == 'held_onion' ||
              table == 'group_ctl_out' ||
              table == 'dev_held_openers'
          ? const {'id'}
          : const {},
    );
    if (cols.isEmpty && _mayLack.contains(table)) return;
    final pick = [
      for (final col in cols)
        col == 'atmosphere' ? _moved(col, from.wallpapers, to.wallpapers) : col,
    ];
    await t.execute(
      'INSERT OR REPLACE INTO $dst.$table (${cols.join(', ')}) '
      'SELECT ${pick.join(', ')} FROM $src.$table '
      'WHERE ${_fill(where, c, src)}',
      [c.id],
    );
  }

  // formatting and owed effects are made on first use: where this side
  // has them, the other gets the tables before their rows come
  Future<void> _besideRows(DatabaseExecutor t, String src, String dst) async {
    if ((await _cols(t, src, 'msg_format')).isNotEmpty) {
      await makeFormatTable(t, schema: src);
      await makeFormatTable(t, schema: dst);
      _colsOf
        ..remove('$src.msg_format')
        ..remove('$dst.msg_format');
    }
    if ((await _cols(t, src, 'fx_owed')).isNotEmpty) {
      await makeReplayTable(t, schema: dst);
      _colsOf.remove('$dst.fx_owed');
    }
  }

  // a chat's rows from one database into the other, its messages as new
  // rows with their search words, paths moved to the other's folders
  Future<void> _copy(
    DatabaseExecutor t,
    ChatRef c,
    String src,
    String dst,
    _Folders from,
    _Folders to,
  ) async {
    if (c.group) {
      await _put(t, 'groups', 'group_id = ?1', c, src, dst, from, to);
      // members and senders, as keys only where the other side lacks them
      final fresh = [
        for (final r in await t.rawQuery(
          'SELECT halo_id FROM $src.contacts WHERE halo_id IN '
          '(${_peopleOf(src)}) AND halo_id NOT IN '
          '(SELECT halo_id FROM $dst.contacts)',
          [c.id],
        ))
          r['halo_id'] as String,
      ];
      await t.execute(
        'INSERT OR IGNORE INTO $dst.contacts (halo_id, onion, xpub, '
        'first_seen, last_seen, back_paired, blocked, accepted, ident) '
        'SELECT halo_id, onion, xpub, first_seen, first_seen, back_paired, '
        'blocked, 0, ident FROM $src.contacts '
        'WHERE halo_id IN (${_peopleOf(src)})',
        [c.id],
      );
      // their request counts go into the vault with them, and a turned away
      // request's park, so it stays turned away there. none comes out, where
      // the everyday side kept its own
      if (dst == 'v') {
        await t.execute(
          'UPDATE $dst.contacts SET req_recv = MAX(req_recv, IFNULL((SELECT '
          'x.req_recv FROM $src.contacts x WHERE x.halo_id = '
          'contacts.halo_id), 0)), req_sent = MAX(req_sent, IFNULL((SELECT '
          'x.req_sent FROM $src.contacts x WHERE x.halo_id = '
          'contacts.halo_id), 0)), archived = CASE WHEN accepted = 0 AND '
          'IFNULL((SELECT x.accepted FROM $src.contacts x WHERE x.halo_id = '
          'contacts.halo_id), 1) = 0 THEN MAX(IFNULL(archived, 0), IFNULL(('
          'SELECT x.archived FROM $src.contacts x WHERE x.halo_id = '
          'contacts.halo_id), 0)) ELSE archived END '
          'WHERE halo_id IN (${_peopleOf(src)})',
          [c.id],
        );
      }
      // and their blocks with them, or one blocked lands there blocked with
      // nothing of when, and what they sent in it comes in after an unblock
      for (final who in fresh) {
        await _carryBlocks(t, who, src, dst);
      }
    } else {
      // a full row takes the place of a key-only one, never of a full one
      await _put(
        t,
        'contacts',
        'halo_id = ?1 AND NOT EXISTS (SELECT 1 FROM $dst.contacts x '
            'WHERE x.halo_id = ?1 AND x.accepted = 1)',
        c,
        src,
        dst,
        from,
        to,
      );
    }
    await _besideRows(t, src, dst);
    final top =
        Sqflite.firstIntValue(
          await t.rawQuery('SELECT IFNULL(MAX(id), 0) FROM $dst.messages'),
        ) ??
        0;
    final cols = await _shared(t, src, dst, 'messages', skip: const {'id'});
    final pick = [
      for (final col in cols)
        col == 'media_path' || col == 'file_path'
            ? _moved('m.$col', from.media, to.media)
            : 'm.$col',
    ];
    // oldest first, so the new ids keep the order they came in
    await t.execute(
      'INSERT INTO $dst.messages (${cols.join(', ')}) '
      'SELECT ${pick.join(', ')} FROM $src.messages m '
      'WHERE ${_chatMsgs(c)} AND (m.msg_uid IS NULL OR NOT EXISTS '
      '(SELECT 1 FROM $dst.messages x WHERE x.msg_uid = m.msg_uid)) '
      'ORDER BY m.id',
      [c.id],
    );
    for (final e in {
      ...(c.group ? _groupRows : _peerRows),
      ..._goneOf(c),
      ..._clearOf(c),
    }.entries) {
      await _put(t, e.key, e.value, c, src, dst, from, to);
    }
    if (!c.group) {
      for (final e in _devicesOf.entries) {
        await _put(t, e.key, e.value, c, src, dst, from, to);
      }
    }
    await _index(t, dst, top);
  }

  // search words for the rows a copy just made
  Future<void> _index(DatabaseExecutor t, String s, int after) async {
    var at = after;
    while (true) {
      final rows = await t.rawQuery(
        'SELECT id, plaintext, poll, file_name, preview, sticker '
        'FROM $s.messages WHERE id > ? ORDER BY id LIMIT 300',
        [at],
      );
      if (rows.isEmpty) return;
      final b = t.batch();
      for (final r in rows) {
        final body = searchBody(r);
        if (body.trim().isEmpty) continue;
        b.rawInsert('INSERT INTO $s.msg_fts (rowid, body) VALUES (?, ?)', [
          r['id'],
          body,
        ]);
      }
      await b.commit(noResult: true);
      at = rows.last['id'] as int;
    }
  }

  // a chat's rows out of one database. someone a group there still names
  // keeps a key-only row, as any member you have not added. someone
  // nothing there names any more goes
  Future<void> _drop(DatabaseExecutor t, ChatRef c, String s) async {
    final people = c.group
        ? {
            for (final r in await t.rawQuery(_peopleOf(s), [c.id]))
              r['h'] as String,
          }
        : {c.id};
    final polls = [
      for (final r in await t.rawQuery(
        'SELECT msg_uid FROM $s.messages WHERE ${_chatMsgs(c)} '
        'AND poll IS NOT NULL AND msg_uid IS NOT NULL',
        [c.id],
      ))
        r['msg_uid'] as String,
    ];
    for (final e in {
      ...(c.group ? _groupRows : _peerRows),
      ..._goneOf(c),
      ..._clearOf(c),
      if (!c.group) ..._devicesOf,
    }.entries) {
      if (_mayLack.contains(e.key) && (await _cols(t, s, e.key)).isEmpty) {
        continue;
      }
      await t.execute('DELETE FROM $s.${e.key} WHERE ${_fill(e.value, c, s)}', [
        c.id,
      ]);
    }
    for (final e in _ownOf(c).entries) {
      if ((await _cols(t, s, e.key)).isEmpty) continue;
      await t.execute('DELETE FROM $s.${e.key} WHERE ${e.value}', [c.id]);
    }
    // my own frames of it still waiting unsealed for a device of mine: the
    // hide tells my devices it is gone, nothing of it stays here to go
    final out = await _cols(t, s, 'dev_out');
    if (out.contains('own') && out.contains('plain')) {
      final chat = (id: c.id, group: c.group);
      for (final r in await t.rawQuery(
        'SELECT rowid AS r, plain FROM $s.dev_out '
        'WHERE own = 1 AND plain IS NOT NULL',
      )) {
        if (!ownFrameNames(r['plain'] as String, chat)) continue;
        await t.execute('DELETE FROM $s.dev_out WHERE rowid = ?', [r['r']]);
      }
      // and a group's frames waiting unsealed for its members' devices:
      // their phones had them, nothing of the group stays readable here
      if (c.group) {
        for (final r in await t.rawQuery(
          'SELECT rowid AS r, plain FROM $s.dev_out '
          'WHERE own = 0 AND plain IS NOT NULL',
        )) {
          if (!frameOfGroup(r['plain'] as String, c.id)) continue;
          await t.execute('DELETE FROM $s.dev_out WHERE rowid = ?', [r['r']]);
        }
      }
    }
    await t.execute('DELETE FROM $s.messages WHERE ${_chatMsgs(c)}', [c.id]);
    // its notification tag stays behind with nothing: the other side makes
    // its own, so the shade's history never ties the two
    for (final table in const ['notif_tags', 'notif_rings']) {
      await t.execute('DELETE FROM $s.$table WHERE chat = ?1', [
        c.group ? 'group:${c.id}' : c.id,
      ]);
    }
    // the delete marked its polls as just gone: nothing of them stays
    for (var i = 0; i < polls.length; i += 400) {
      final part = polls.sublist(i, min(i + 400, polls.length));
      await t.execute(
        'DELETE FROM $s.polls_gone WHERE uid IN '
        '(${List.filled(part.length, '?').join(', ')})',
        part,
      );
    }
    if (c.group) {
      await t.execute('DELETE FROM $s.groups WHERE group_id = ?1', [c.id]);
      for (final who in people) {
        if (!await _unheld(t, s, who)) continue;
        // a span left open here would hold over them if they were added
        // again, and drop all they send
        for (final table in _blockRows) {
          await t.execute('DELETE FROM $s.$table WHERE peer_id = ?1', [who]);
        }
        await t.execute('DELETE FROM $s.contacts WHERE halo_id = ?1', [who]);
        await t.execute('DELETE FROM $s.shield WHERE halo_id = ?1', [who]);
        // a request of theirs rang under a tag here once
        await t.execute('DELETE FROM $s.notif_tags WHERE chat = ?1', [who]);
      }
      return;
    }
    final row = await t.rawQuery(
      'SELECT onion, xpub, first_seen, back_paired, blocked, ident, ikey '
      'FROM $s.contacts WHERE halo_id = ?1',
      [c.id],
    );
    await t.execute('DELETE FROM $s.contacts WHERE halo_id = ?1', [c.id]);
    if (row.isEmpty || !await _named(t, s, c.id)) return;
    final r = row.first;
    // the key left behind has no request counts, as a member's stub: the
    // vault's row brings them back with the chat
    await t.execute(
      'INSERT INTO $s.contacts (halo_id, onion, xpub, first_seen, '
      'last_seen, back_paired, blocked, accepted, ident, ikey) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, 0, ?, ?)',
      [
        c.id,
        r['onion'],
        r['xpub'],
        r['first_seen'],
        r['first_seen'],
        r['back_paired'],
        r['blocked'],
        r['ident'],
        r['ikey'],
      ],
    );
  }

  // someone's block spans and what they dropped, from one database into
  // the other
  Future<void> _carryBlocks(
    DatabaseExecutor t,
    String who,
    String src,
    String dst,
  ) async {
    for (final table in _blockRows) {
      final cols = (await _shared(t, src, dst, table)).join(', ');
      await t.execute(
        'INSERT OR REPLACE INTO $dst.$table ($cols) '
        'SELECT $cols FROM $src.$table WHERE peer_id = ?1',
        [who],
      );
    }
  }

  // the rows of a move, copy then drop, on [t] with folders made up: what
  // the tables do, without the files or the list
  @visibleForTesting
  Future<void> moveRowsOn(
    DatabaseExecutor t,
    ChatRef c, {
    required bool intoVault,
  }) async {
    _liveAt = _Folders('/docs', '');
    _vaultAt = _Folders('/docs', '_v');
    final (src, dst) = intoVault ? ('main', 'v') : ('v', 'main');
    await _copy(
      t,
      c,
      src,
      dst,
      intoVault ? _liveAt : _vaultAt,
      intoVault ? _vaultAt : _liveAt,
    );
    await _drop(t, c, src);
  }

  // a group there names them, as a member or a sender
  Future<bool> _named(DatabaseExecutor t, String s, String who) async {
    final r = await t.rawQuery(
      'SELECT 1 FROM $s.group_members WHERE halo_id = ?1 UNION ALL '
      'SELECT 1 FROM $s.messages WHERE peer_id = ?1 AND group_id IS NOT NULL '
      'LIMIT 1',
      [who],
    );
    return r.isNotEmpty;
  }

  // a key-only row nothing there needs any more. one that counts a
  // request stands on its own, as a turned away request's does
  Future<bool> _unheld(DatabaseExecutor t, String s, String who) async {
    final r = await t.rawQuery(
      'SELECT 1 FROM $s.contacts WHERE halo_id = ?1 AND accepted = 0 '
      'AND IFNULL(req_recv, 0) = 0 AND IFNULL(req_sent, 0) = 0 '
      'AND NOT EXISTS (SELECT 1 FROM $s.group_members WHERE halo_id = ?1) '
      'AND NOT EXISTS (SELECT 1 FROM $s.messages WHERE peer_id = ?1) '
      'AND NOT EXISTS (SELECT 1 FROM $s.held_onion WHERE peer_id = ?1) '
      'AND NOT EXISTS (SELECT 1 FROM $s.media_wants WHERE peer_id = ?1) '
      'AND NOT EXISTS (SELECT 1 FROM $s.vouches '
      'WHERE halo_id = ?1 OR voucher_id = ?1)',
      [who],
    );
    return r.isNotEmpty;
  }

  // the files a chat's rows point at, by folder and leaf
  Future<List<String>> _files(
    DatabaseExecutor t,
    ChatRef c,
    String s,
    _Folders at,
  ) async {
    final out = <String>[];
    void take(Object? path, String prefix, String folder) {
      if (path is! String || !path.startsWith(prefix)) return;
      final rest = path.substring(prefix.length);
      if (rest.isNotEmpty) out.add('$folder/$rest');
    }

    for (final r in await t.rawQuery(
      'SELECT media_path, file_path FROM $s.messages WHERE ${_chatMsgs(c)}',
      [c.id],
    )) {
      take(r['media_path'], at.media, 'media');
      take(r['file_path'], at.media, 'media');
    }
    for (final r in await t.rawQuery(
      c.group
          ? 'SELECT atmosphere FROM $s.groups WHERE group_id = ?1'
          : 'SELECT atmosphere FROM $s.contacts WHERE halo_id = ?1',
      [c.id],
    )) {
      take(r['atmosphere'], at.wallpapers, 'wallpapers');
    }
    return out;
  }

  Future<String?> _card(DatabaseExecutor t, ChatRef c) => hiddenCard(t, c);

  @override
  Future<MoveMarks> marks() async =>
      MoveMarks.decode(await RouterRows.meta(_db, _kMoves, schema: 'v'));

  @override
  Future<void> putMarks(MoveMarks m) =>
      RouterRows.putMeta(_db, _kMoves, m.encode(), schema: 'v');

  @override
  Future<bool> hideable(ChatRef c) async {
    final r = await _db.rawQuery(
      c.group
          ? 'SELECT 1 FROM main.groups WHERE group_id = ?1 '
                'AND room_pub IS NULL'
          : 'SELECT 1 FROM main.contacts WHERE halo_id = ?1 AND accepted = 1',
      [c.id],
    );
    return r.isNotEmpty && !await held(c);
  }

  @override
  Future<bool> held(ChatRef c) async {
    final r = await _db.rawQuery(
      c.group
          ? 'SELECT 1 FROM v.groups WHERE group_id = ?1'
          : 'SELECT 1 FROM v.contacts WHERE halo_id = ?1 AND accepted = 1 '
                'UNION ALL SELECT 1 FROM v.messages WHERE peer_id = ?1 '
                'AND group_id IS NULL LIMIT 1',
      [c.id],
    );
    return r.isNotEmpty;
  }

  @override
  Future<Set<String>> peopleIn(ChatRef c, {required bool inVault}) async {
    if (!c.group) return {c.id};
    return {
      for (final r in await _db.rawQuery(_peopleOf(inVault ? 'v' : 'main'), [
        c.id,
      ]))
        r['h'] as String,
    };
  }

  @override
  Future<void> copyIn(ChatRef c, MoveMarks marks) => _db.transaction((t) async {
    await _copy(t, c, 'main', 'v', _liveAt, _vaultAt);
    await RouterRows.putMeta(t, _kMoves, marks.encode(), schema: 'v');
  });

  @override
  Future<List<String>> commitIn(ChatRef c, int at) =>
      _db.transaction((t) async {
        final files = await _files(t, c, 'main', _liveAt);
        await _drop(t, c, 'main');
        final card = await _card(t, c);
        if (card == null) throw StateError('hide: the vault has no row');
        await RouterRows.put(
          t,
          c.id,
          c.group ? kHiddenGroup : kHiddenPeer,
          hidingCard(card, files),
          at,
        );
        return files;
      });

  @override
  Future<List<String>> vaultFiles(ChatRef c) => _files(_db, c, 'v', _vaultAt);

  @override
  Future<void> commitOut(ChatRef c) => _db.transaction((t) async {
    await _copy(t, c, 'v', 'main', _vaultAt, _liveAt);
    await RouterRows.delete(t, c.id);
  });

  @override
  Future<void> dropVault(ChatRef c, MoveMarks marks) =>
      _db.transaction((t) async {
        await _drop(t, c, 'v');
        await RouterRows.putMeta(t, _kMoves, marks.encode(), schema: 'v');
      });

  @override
  Future<void> dropLive(ChatRef c) =>
      _db.transaction((t) => _drop(t, c, 'main'));

  @override
  Future<Map<String, (String, String)>> vaultCards() async {
    final chats = [
      for (final r in await _db.rawQuery(
        'SELECT c.halo_id FROM v.contacts c WHERE c.accepted = 1 OR EXISTS '
        '(SELECT 1 FROM v.messages m WHERE m.peer_id = c.halo_id '
        'AND m.group_id IS NULL)',
      ))
        ChatRef(r['halo_id'] as String),
      for (final r in await _db.rawQuery('SELECT group_id FROM v.groups'))
        ChatRef(r['group_id'] as String, group: true),
    ];
    return {
      for (final c in chats)
        if (await _card(_db, c) case final card?)
          c.id: (c.group ? kHiddenGroup : kHiddenPeer, card),
    };
  }
}

// what receiving needs of a hidden chat, from the vault's rows attached as
// v: its person, or a group's members no everyday row holds
Future<String?> hiddenCard(DatabaseExecutor t, ChatRef c) async {
  RouterCard card(Map<String, Object?> r) => RouterCard(
    r['halo_id'] as String,
    r['onion'] as String? ?? '',
    r['xpub'] as String? ?? '',
    backPaired: r['back_paired'] == 1,
    blocked: r['blocked'] == 1,
    blockedFrom: r['block_from'] as int?,
    verifiedKey: r['verified_key'] as String?,
    shots: r['shots_at'] is int
        ? ShotsWord(on: r['shots_on'] == 1, at: r['shots_at'] as int)
        : null,
  );
  // when the open span began, or a seeded one is listened on from
  const from =
      '(SELECT COALESCE(s.listen_from, s.from_at) FROM v.block_spans s '
      'WHERE s.peer_id = c.halo_id AND s.to_at IS NULL '
      'ORDER BY s.from_at DESC LIMIT 1) AS block_from';
  if (!c.group) {
    // a vault from before the block has no columns for it yet
    final cols = {
      for (final x in await t.rawQuery('PRAGMA v.table_info(contacts)'))
        x['name'] as String,
    };
    final shots = cols.contains('shots_at') ? 'c.shots_on, c.shots_at, ' : '';
    final r = await t.rawQuery(
      'SELECT c.halo_id, c.onion, c.xpub, c.back_paired, c.blocked, '
      '${shots}c.verified_key, $from FROM v.contacts c WHERE c.halo_id = ?1',
      [c.id],
    );
    if (r.isEmpty) return null;
    final base = card(r.first);
    final devices = base.blocked ? null : await _hiddenDevices(t, c.id);
    return peerCard(
      devices == null
          ? base
          : RouterCard(
              base.id,
              base.onion,
              base.xpub,
              backPaired: base.backPaired,
              blocked: base.blocked,
              blockedFrom: base.blockedFrom,
              verifiedKey: base.verifiedKey,
              shots: base.shots,
              devices: devices,
            ),
    );
  }
  final r = await t.rawQuery(
    'SELECT c.halo_id, c.onion, c.xpub, c.back_paired, c.blocked, '
    'c.verified_key, $from '
    'FROM v.group_members gm JOIN v.contacts c ON c.halo_id = gm.halo_id '
    'WHERE gm.group_id = ?1 AND NOT EXISTS '
    '(SELECT 1 FROM main.contacts x WHERE x.halo_id = gm.halo_id) '
    // an ended group's members are kept for its end alone
    'AND NOT EXISTS (SELECT 1 FROM v.groups g WHERE g.group_id = ?1 '
    'AND g.ended_at IS NOT NULL) '
    'ORDER BY c.halo_id',
    [c.id],
  );
  return groupCard([for (final x in r) card(x)]);
}

// linked devices: the device pairs of a hidden person to listen on while
// the vault is shut, from the vault's rows attached as v. this phone is
// device 1 of its identity: the vault is on phones alone. each device on
// the list held that has no session yet on its opener address, each pair
// with a seed on its seeded one. a device the engine holds their list
// without (disputed) is left out; one the engine does not hold yet (a hide
// from the setup) keeps the list as stored, until the next card. null with
// none, and with the switch off
Future<HiddenDevices?> _hiddenDevices(DatabaseExecutor t, String id) async {
  if (!linkedDevicesOn) return null;
  try {
    final who = await t.rawQuery(
      'SELECT ikey, ident, caps FROM v.contacts WHERE halo_id = ?1 '
      'AND accepted = 1',
      [id],
    );
    final ikey = who.isEmpty ? null : who.first['ikey'] as String?;
    if (ikey == null) return null;
    final ident = who.first['ident'] as int? ?? 0;
    final lists = capsOfText(
      who.first['caps'] as String?,
    ).contains(kCapDevices);
    final l = await t.rawQuery(
      'SELECT wire FROM v.dev_lists WHERE ident = ?1 AND owner = ?2',
      [ident, ikey],
    );
    final wire = l.isEmpty ? null : l.first['wire'];
    if (wire is! List<int>) {
      return lists ? HiddenDevices(ikey, ident, const [], lists: true) : null;
    }
    final seeds = {
      for (final r in await t.rawQuery(
        'SELECT their_device, seed FROM v.pairs WHERE ident = ?1 AND '
        'peer = ?2 AND my_device = 1 AND their_device != 1 AND conv = 4',
        [ident, ikey],
      ))
        if (r['seed'] case final List<int> b when b.length == 32)
          r['their_device'] as int: b,
    };
    final held = {
      for (final r in await t.rawQuery(
        'SELECT device_id FROM v.sessions WHERE ident = ?1 AND address = ?2 '
        'AND device_id >= 2',
        [ident, id],
      ))
        r['device_id'] as int,
    };
    String hex(List<int> b) =>
        b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
    final pinned = _pinnedBy(ikey);
    final pairs = <HiddenPair>[
      for (final (dev, key) in listEntries(wire))
        if (dev != 1 &&
            pinned(dev, hex(key)) &&
            (seeds.containsKey(dev) || !held.contains(dev)))
          (
            their: dev,
            my: 1,
            key: hex(key),
            seed: seeds[dev] == null ? null : hex(seeds[dev]!),
            opener: !held.contains(dev),
          ),
    ];
    return pairs.isEmpty && !lists
        ? null
        : HiddenDevices(ikey, ident, pairs, lists: lists);
  } catch (_) {
    // a vault from before the tables: nothing to listen on yet
    return null;
  }
}

// whether the engine routes to [identity]'s device on that key: always,
// when it holds no list of theirs
bool Function(int dev, String key) _pinnedBy(String identity) {
  final ds = deviceState;
  Map<String, dynamic>? ask(String op, Map<String, Object?> args) {
    try {
      return jsonDecode(ds!.engine.call(op, args)) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  final cur = ds == null ? null : ask('current', {'identity': identity});
  if (cur == null || cur['err'] != null) return (_, _) => true;
  return (dev, key) {
    final p = ask('pin', {'identity': identity, 'device': dev});
    return p != null && p['err'] == null && p['key'] == key;
  };
}

/// the devices a KDL2 list names, by id and key, as it was stored once
/// taken (its signature was checked then): empty for one that does not read
@visibleForTesting
List<(int, List<int>)> listEntries(List<int> w) {
  const head = 4 + 33 + 8 + 1;
  const entry = 1 + 33 + 4 + 1;
  if (w.length < head ||
      ascii.decode(w.sublist(0, 4), allowInvalid: true) != 'KDL2') {
    return const [];
  }
  final n = w[head - 1];
  if (n < 1 || w.length != head + n * entry + 64) return const [];
  return [
    for (var i = 0; i < n; i++)
      (
        w[head + i * entry],
        w.sublist(head + i * entry + 1, head + i * entry + 34),
      ),
  ];
}
