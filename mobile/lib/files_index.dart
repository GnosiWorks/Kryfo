// SPDX-License-Identifier: GPL-3.0-or-later
// the files library's index: one row per photo, video, file, voice note and
// link a chat holds, in the encrypted database of the container that holds
// the chat and nowhere else. triggers on messages keep it in step however a
// row comes or goes (send, arrival, burn, unsend, cleared chat, a move into
// or out of the vault), so no write path has to remember it. an entry may
// have no bytes here (a file not fetched yet, or a download removed): path
// is null then. what an older history held is filled in the background, a
// batch of ids at a time, from file_index_meta's fill_at up to fill_to
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'open_file.dart' show kVideoNameExts;
import 'read_burn.dart' show burnWaitsSql;
import 'text_fold.dart' show fold;
import 'voice_format.dart' show kVoiceOgg, kVoiceWav;

/// what an entry is
enum FileIndexKind { photo, video, file, voice, link }

/// whose chat an entry is in. stored as its index
enum FileChatKind { person, group, community }

/// bump when the statements below change: the triggers are made again and
/// the index refilled from the start
const kFileIndexShape = 1;

// slot 0 is the message's photo or file, slot 1 its first link
const _cols =
    'msg_id, slot, chat_kind, chat, kind, name, path, mine, sender, at, uid';

String _has(String r) =>
    "(($r.media_path IS NOT NULL AND $r.media_path != '') OR "
    "($r.file_name IS NOT NULL AND $r.file_name != ''))";

String _link(String r) => "$r.plaintext LIKE '%://%'";

String _kind(String r) {
  final video = [
    for (final e in kVideoNameExts) "lower($r.file_name) LIKE '%.$e'",
  ].join(' OR ');
  return "CASE WHEN $r.media_path IS NOT NULL AND $r.media_path != '' "
      "THEN 'photo' WHEN $r.file_name IN ('$kVoiceWav', '$kVoiceOgg') "
      "THEN 'voice' WHEN $video THEN 'video' ELSE 'file' END";
}

String _path(String r) => "COALESCE(NULLIF($r.media_path, ''), $r.file_path)";

String _chatKind(String r) => 'CASE WHEN $r.group_id IS NULL THEN 0 ELSE 1 END';

String _common(String r) =>
    "${_chatKind(r)}, COALESCE($r.group_id, $r.peer_id)";

String _who(String r) =>
    "CASE WHEN $r.direction = 'out' THEN 1 ELSE 0 END, "
    "CASE WHEN $r.direction = 'out' THEN NULL ELSE $r.peer_id END, "
    'COALESCE($r.written_at, $r.sent_at), $r.msg_uid';

String _fileValues(String r) =>
    '$r.id, 0, ${_common(r)}, ${_kind(r)}, $r.file_name, ${_path(r)}, '
    '${_who(r)}';

String _linkValues(String r) =>
    "$r.id, 1, ${_common(r)}, 'link', NULL, NULL, ${_who(r)}";

const _watched =
    'media_path, file_path, file_name, plaintext, group_id, peer_id, '
    'direction, written_at, sent_at, msg_uid';

const _triggers = ['file_index_in', 'file_index_up', 'file_index_out'];

// everything fileIndexTables makes
const _parts = [
  'file_index',
  'file_index_meta',
  'file_index_chat',
  'file_index_chat_kind',
  'file_index_kind',
  'file_index_at',
  ..._triggers,
];

Future<void> _makeTriggers(DatabaseExecutor db) async {
  await db.execute(
    'CREATE TRIGGER IF NOT EXISTS file_index_in AFTER INSERT ON messages '
    'BEGIN '
    'INSERT OR IGNORE INTO file_index ($_cols) SELECT ${_fileValues('new')} '
    'WHERE ${_has('new')}; '
    'INSERT OR IGNORE INTO file_index ($_cols) SELECT ${_linkValues('new')} '
    'WHERE ${_link('new')}; '
    'END',
  );
  // an update rewrites the entry, and keeps its size while the bytes stay
  // where they were
  await db.execute(
    'CREATE TRIGGER IF NOT EXISTS file_index_up AFTER UPDATE OF $_watched '
    'ON messages BEGIN '
    'DELETE FROM file_index WHERE msg_id = new.id AND '
    '((slot = 0 AND NOT ${_has('new')}) OR (slot = 1 AND NOT ${_link('new')})); '
    'UPDATE file_index SET chat_kind = ${_chatKind('new')}, '
    'chat = COALESCE(new.group_id, new.peer_id), '
    "kind = CASE WHEN slot = 0 THEN ${_kind('new')} ELSE 'link' END, "
    'name = CASE WHEN slot = 0 THEN new.file_name END, '
    'path = CASE WHEN slot = 0 THEN ${_path('new')} END, '
    'size = CASE WHEN slot = 0 AND path IS ${_path('new')} THEN size END, '
    "mine = CASE WHEN new.direction = 'out' THEN 1 ELSE 0 END, "
    "sender = CASE WHEN new.direction = 'out' THEN NULL ELSE new.peer_id END, "
    'at = COALESCE(new.written_at, new.sent_at), uid = new.msg_uid '
    'WHERE msg_id = new.id; '
    'INSERT OR IGNORE INTO file_index ($_cols) SELECT ${_fileValues('new')} '
    'WHERE ${_has('new')}; '
    'INSERT OR IGNORE INTO file_index ($_cols) SELECT ${_linkValues('new')} '
    'WHERE ${_link('new')}; '
    'END',
  );
  await db.execute(
    'CREATE TRIGGER IF NOT EXISTS file_index_out AFTER DELETE ON messages '
    'BEGIN DELETE FROM file_index WHERE msg_id = old.id; END',
  );
}

/// the index's tables and triggers on [db], made in one go so nothing
/// saved meanwhile is missed: what is there now is left to the fill, what
/// comes after to the triggers. safe on every open. a file that had an
/// older shape gets the new triggers and is filled again from the start
Future<void> fileIndexTables(Database db) async {
  // all there in this shape: a second open writes nothing
  final made = await db.rawQuery(
    'SELECT COUNT(*) AS n FROM sqlite_master WHERE name IN '
    '(${List.filled(_parts.length, '?').join(', ')})',
    _parts,
  );
  if ((made.first['n'] as num).toInt() == _parts.length &&
      await _meta(db, 'shape') == kFileIndexShape) {
    return;
  }
  await db.transaction((t) async {
    await t.execute('''
      CREATE TABLE IF NOT EXISTS file_index_meta (
        k TEXT PRIMARY KEY,
        v INTEGER NOT NULL
      )
    ''');
    final shape = await _meta(t, 'shape');
    final there = (await t.rawQuery(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'file_index'",
    )).isNotEmpty;
    final again = there && shape != kFileIndexShape;
    if (again) {
      for (final name in _triggers) {
        await t.execute('DROP TRIGGER IF EXISTS $name');
      }
      await t.execute('DELETE FROM file_index');
    }
    await t.execute('''
      CREATE TABLE IF NOT EXISTS file_index (
        msg_id INTEGER NOT NULL,
        slot INTEGER NOT NULL,
        chat_kind INTEGER NOT NULL,
        chat TEXT NOT NULL,
        kind TEXT NOT NULL,
        name TEXT,
        path TEXT,
        size INTEGER,
        mine INTEGER NOT NULL,
        sender TEXT,
        at INTEGER NOT NULL,
        uid TEXT,
        PRIMARY KEY (msg_id, slot)
      )
    ''');
    await t.execute(
      'CREATE INDEX IF NOT EXISTS file_index_chat '
      'ON file_index(chat_kind, chat, at, msg_id, slot)',
    );
    await t.execute(
      'CREATE INDEX IF NOT EXISTS file_index_chat_kind '
      'ON file_index(chat_kind, chat, kind, at, msg_id, slot)',
    );
    await t.execute(
      'CREATE INDEX IF NOT EXISTS file_index_kind ON file_index(kind, at, msg_id, slot)',
    );
    await t.execute(
      'CREATE INDEX IF NOT EXISTS file_index_at ON file_index(at, msg_id, slot)',
    );
    await _makeTriggers(t);
    if (!there || again) {
      final top =
          Sqflite.firstIntValue(
            await t.rawQuery('SELECT IFNULL(MAX(id), 0) FROM messages'),
          ) ??
          0;
      for (final e in {
        'fill_to': top,
        'fill_at': 0,
        'shape': kFileIndexShape,
      }.entries) {
        await t.rawInsert(
          'INSERT OR REPLACE INTO file_index_meta (k, v) VALUES (?, ?)',
          [e.key, e.value],
        );
      }
    }
  });
}

Future<int?> _meta(DatabaseExecutor db, String k) async {
  final r = await db.rawQuery(
    'SELECT v FROM file_index_meta WHERE k = ? LIMIT 1',
    [k],
  );
  return r.isEmpty ? null : (r.first['v'] as num).toInt();
}

/// how far the first fill got, of how far it goes. null where the file has
/// no index (a stand-in, or a file not opened since this version)
Future<({int at, int to})?> fileIndexFill(DatabaseExecutor db) async {
  try {
    final to = await _meta(db, 'fill_to');
    if (to == null) return null;
    return (at: await _meta(db, 'fill_at') ?? 0, to: to);
  } catch (_) {
    // no such table here
    return null;
  }
}

/// one batch of the first fill: the messages with ids in the next [batch]
/// past fill_at, oldest first, all in sql. done when at reaches to
Future<({int at, int to})> fillFileIndexIn(
  Database db, {
  int batch = 2000,
}) async {
  return db.transaction((t) async {
    final to = await _meta(t, 'fill_to') ?? 0;
    final at = await _meta(t, 'fill_at') ?? 0;
    if (at >= to) return (at: at, to: to);
    final end = at + batch < to ? at + batch : to;
    await t.execute(
      'INSERT OR IGNORE INTO file_index ($_cols) SELECT ${_fileValues('m')} '
      'FROM messages m WHERE m.id > ? AND m.id <= ? AND ${_has('m')}',
      [at, end],
    );
    await t.execute(
      'INSERT OR IGNORE INTO file_index ($_cols) SELECT ${_linkValues('m')} '
      'FROM messages m WHERE m.id > ? AND m.id <= ? AND ${_link('m')}',
      [at, end],
    );
    await t.rawUpdate("UPDATE file_index_meta SET v = ? WHERE k = 'fill_at'", [
      end,
    ]);
    return (at: end, to: to);
  });
}

/// entries past [after] (a msg id) with a path and no size read, or one
/// that could not be read (a file still coming has nothing at its path
/// yet), for the sizer, oldest first
Future<List<({int id, String path})>> unsizedFiles(
  DatabaseExecutor db, {
  int after = 0,
  int limit = 100,
}) async => [
  for (final r in await db.rawQuery(
    'SELECT msg_id, path FROM file_index WHERE slot = 0 AND msg_id > ? AND '
    '(size IS NULL OR size < 0) AND path IS NOT NULL ORDER BY msg_id LIMIT ?',
    [after, limit],
  ))
    (id: (r['msg_id'] as num).toInt(), path: r['path'] as String),
];

/// the sizes read for [sizes] (msg id: bytes, -1 for one not readable),
/// each only while its path is still the one read
Future<void> putFileSizes(
  Database db,
  Map<int, ({String path, int size})> sizes,
) async {
  if (sizes.isEmpty) return;
  final b = db.batch();
  for (final e in sizes.entries) {
    b.update(
      'file_index',
      {'size': e.value.size},
      where: 'msg_id = ? AND slot = 0 AND path = ?',
      whereArgs: [e.key, e.value.path],
    );
  }
  await b.commit(noResult: true);
}

/// one entry of the library
class FileIndexEntry {
  final int msgId;
  final FileIndexKind kind;
  final FileChatKind chatKind;
  // the person's id or the group's
  final String chat;
  // the file's name; null for a photo sent as one, and for a link
  final String? name;
  // where the bytes are; null while they are not on this device
  final String? path;
  // bytes, null until read, -1 where they could not be read
  final int? size;
  final bool mine;
  // who sent it; null for ours
  final String? sender;
  final DateTime at;
  final String? uid;
  // the message's words, for a link
  final String? words;
  const FileIndexEntry({
    required this.msgId,
    required this.kind,
    required this.chatKind,
    required this.chat,
    required this.at,
    this.name,
    this.path,
    this.size,
    this.mine = false,
    this.sender,
    this.uid,
    this.words,
  });

  /// the bytes are on this device as far as the index knows. a file
  /// still coming has its path already; its size reads -1 until it lands,
  /// and the transfers (fileWaits) say so sooner
  bool get here => path != null && (size == null || size! >= 0);

  FileIndexEntry withSize(int bytes) => FileIndexEntry(
    msgId: msgId,
    kind: kind,
    chatKind: chatKind,
    chat: chat,
    at: at,
    name: name,
    path: path,
    size: bytes,
    mine: mine,
    sender: sender,
    uid: uid,
    words: words,
  );

  /// where a page after this one starts
  FileIndexCursor get cursor => (
    at: at.millisecondsSinceEpoch,
    msgId: msgId,
    slot: kind == FileIndexKind.link ? 1 : 0,
  );
}

/// the last entry of a page: the next one starts below it
typedef FileIndexCursor = ({int at, int msgId, int slot});

/// what to list, newest first
class FileQuery {
  // one chat, or every chat this database holds
  final FileChatKind? chatKind;
  final String? chat;
  // empty for every kind
  final Set<FileIndexKind> kinds;
  // a part of the name, folded as search folds (cafe finds café)
  final String? name;
  // only what is on this device
  final bool hereOnly;
  final FileIndexCursor? after;
  final int limit;
  const FileQuery({
    this.chatKind,
    this.chat,
    this.kinds = const {},
    this.name,
    this.hereOnly = false,
    this.after,
    this.limit = 60,
  });
}

/// a page of [q] from [db], newest first, as the chats show them: never a
/// timed one not read yet or past its time, never a blocked person's, and
/// across chats never a stranger's not accepted or a group that is gone.
/// [now] is the clock timed ones are held to
Future<List<FileIndexEntry>> queryFileIndex(
  DatabaseExecutor db,
  FileQuery q, {
  int? now,
}) async {
  final where = <String>[
    'NOT ${burnWaitsSql('m')}',
    '(m.burn_at IS NULL OR m.burn_at > ?)',
    'NOT EXISTS (SELECT 1 FROM contacts c WHERE c.halo_id = m.peer_id '
        "AND c.blocked = 1 AND m.direction = 'in')",
  ];
  final args = <Object?>[now ?? DateTime.now().millisecondsSinceEpoch];
  if (q.chat != null) {
    where.insert(0, 'f.chat_kind = ? AND f.chat = ?');
    args.insert(0, q.chat);
    args.insert(0, (q.chatKind ?? FileChatKind.person).index);
  } else {
    where.add(
      '(f.chat_kind = 1 AND f.chat IN (SELECT group_id FROM groups) OR '
      "(f.chat_kind = 0 AND (m.direction = 'out' OR m.peer_id IN "
      '(SELECT halo_id FROM contacts WHERE accepted = 1))))',
    );
  }
  if (q.kinds.isNotEmpty) {
    where.add('f.kind IN (${List.filled(q.kinds.length, '?').join(', ')})');
    args.addAll([for (final k in q.kinds) k.name]);
  }
  if (q.hereOnly) {
    where.add('f.path IS NOT NULL AND (f.size IS NULL OR f.size >= 0)');
  }
  final needle = q.name == null ? '' : fold(q.name!).trim();
  if (needle.isNotEmpty) where.add('f.name IS NOT NULL');
  final out = <FileIndexEntry>[];
  var after = q.after;
  // a name is matched here, folded, so the sql pages through candidates
  final page = needle.isEmpty ? q.limit : 2000;
  while (out.length < q.limit) {
    final w = [...where];
    final a = [...args];
    if (after != null) {
      w.add(
        '(f.at < ? OR (f.at = ? AND (f.msg_id < ? OR '
        '(f.msg_id = ? AND f.slot < ?))))',
      );
      a.addAll([after.at, after.at, after.msgId, after.msgId, after.slot]);
    }
    a.add(page);
    final rows = await db.rawQuery(
      'SELECT f.msg_id, f.slot, f.chat_kind, f.chat, f.kind, f.name, f.path, '
      'f.size, f.mine, f.sender, f.at, f.uid, '
      "CASE WHEN f.slot = 1 THEN m.plaintext END AS words "
      'FROM file_index f JOIN messages m ON m.id = f.msg_id '
      'WHERE ${w.join(' AND ')} '
      'ORDER BY f.at DESC, f.msg_id DESC, f.slot DESC LIMIT ?',
      a,
    );
    for (final r in rows) {
      final e = _entry(r);
      after = e.cursor;
      if (needle.isNotEmpty && !fold(e.name!).contains(needle)) continue;
      out.add(e);
      if (out.length == q.limit) break;
    }
    if (rows.length < page) break;
  }
  return out;
}

FileIndexEntry _entry(Map<String, Object?> r) => FileIndexEntry(
  msgId: (r['msg_id'] as num).toInt(),
  kind: FileIndexKind.values.byName(r['kind'] as String),
  chatKind: FileChatKind.values[(r['chat_kind'] as num).toInt()],
  chat: r['chat'] as String,
  name: r['name'] as String?,
  path: r['path'] as String?,
  size: (r['size'] as num?)?.toInt(),
  mine: r['mine'] == 1,
  sender: r['sender'] as String?,
  at: DateTime.fromMillisecondsSinceEpoch((r['at'] as num).toInt()),
  uid: r['uid'] as String?,
  words: r['words'] as String?,
);

/// how many entries of each kind one chat has, for its rows' counts
Future<Map<FileIndexKind, int>> fileIndexCounts(
  DatabaseExecutor db,
  FileChatKind chatKind,
  String chat,
) async {
  final rows = await db.rawQuery(
    'SELECT kind, COUNT(*) AS n FROM file_index WHERE chat_kind = ? AND '
    'chat = ? GROUP BY kind',
    [chatKind.index, chat],
  );
  return {
    for (final r in rows)
      FileIndexKind.values.byName(r['kind'] as String): (r['n'] as num).toInt(),
  };
}

/// the message rows one chat shared, for the shared page (shared_media.dart):
/// the columns and the order the reads before the index gave. a 1:1 chat
/// newest row first; a group as its thread, newest first
Future<List<Map<String, Object?>>> sharedRowsIn(
  DatabaseExecutor db,
  FileChatKind chatKind,
  String chat,
) async {
  final group = chatKind == FileChatKind.group;
  return db.rawQuery(
    'SELECT m.id, m.media_path, m.file_path, m.file_name, m.secure, '
    'm.direction, m.sent_at, m.msg_uid, m.plaintext, m.preview, m.burn_secs, '
    'm.burn_at, m.burn_unseen, m.spoiler'
    '${group ? ', m.peer_id' : ''} FROM messages m WHERE m.id IN '
    '(SELECT msg_id FROM file_index WHERE chat_kind = ? AND chat = ?) '
    '${group ? '' : 'AND NOT ${burnWaitsSql('m')} '}'
    'ORDER BY ${group ? 'm.written_at DESC, m.id DESC' : 'm.id DESC'}',
    [chatKind.index, chat],
  );
}
