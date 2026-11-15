// SPDX-License-Identifier: GPL-3.0-or-later
// a message's formatting, kept beside its row by uid, chat and sender. the
// table is made on first use and goes with its message: a delete, a burn or
// an unsend takes it, and an edit, which only carries plain words, drops it
import 'dart:convert';
import 'dart:math' show min;

import 'package:sqflite_sqlcipher/sqflite.dart';

import '../dlog.dart';
import '../main.dart' show HaloDb, sessionDbOf, sessionDbs;
import 'format_spans.dart';

final _made = Expando<Future<void>>('format table');

Future<Database> _open(HaloDb d) async {
  final db = await d.open();
  await (_made[db] ??= _make(db));
  return db;
}

// the chat and sender of a messages row, in sql: what a key names
String _chatSql(String r) =>
    "CASE WHEN $r.group_id IS NULL THEN $r.peer_id ELSE 'group:' || $r.group_id END";
String _fromSql(String r) =>
    "CASE WHEN $r.direction = 'out' THEN '' ELSE $r.peer_id END";

/// the table and the trigger that takes a row's ranges with it, in [schema]
Future<void> makeFormatTable(
  DatabaseExecutor db, {
  String schema = 'main',
}) async {
  // the first shape kept ranges by uid alone (062-react before the review):
  // its trigger goes, and so does any row a second sender's uid makes unsure
  final cols = await db.rawQuery('PRAGMA $schema.table_info(msg_format)');
  final old = cols.isNotEmpty && !cols.any((c) => c['name'] == 'chat');
  await db.execute('DROP TRIGGER IF EXISTS $schema.msg_format_follow');
  if (old) {
    await db.execute('ALTER TABLE $schema.msg_format RENAME TO msg_format_v1');
  }
  await db.execute('''
    CREATE TABLE IF NOT EXISTS $schema.msg_format (
      msg_uid TEXT NOT NULL,
      chat TEXT NOT NULL,
      sender TEXT NOT NULL,
      f TEXT NOT NULL,
      PRIMARY KEY (msg_uid, chat, sender)
    )
  ''');
  if (old) {
    await db.execute(
      'INSERT OR IGNORE INTO $schema.msg_format (msg_uid, chat, sender, f) '
      'SELECT o.msg_uid, ${_chatSql('m')}, ${_fromSql('m')}, o.f '
      'FROM $schema.msg_format_v1 o JOIN $schema.messages m '
      'ON m.msg_uid = o.msg_uid WHERE (SELECT COUNT(*) FROM '
      '$schema.messages x WHERE x.msg_uid = o.msg_uid) = 1',
    );
    await db.execute('DROP TABLE $schema.msg_format_v1');
  }
  // a chat's formatted messages, read in one go when it opens
  await db.execute(
    'CREATE INDEX IF NOT EXISTS $schema.msg_format_chat ON msg_format (chat)',
  );
  await db.execute(
    'CREATE TRIGGER IF NOT EXISTS $schema.msg_format_gone AFTER DELETE ON '
    'messages WHEN old.msg_uid IS NOT NULL BEGIN '
    'DELETE FROM msg_format WHERE msg_uid = old.msg_uid '
    'AND chat = ${_chatSql('old')} AND sender = ${_fromSql('old')}; END',
  );
}

Future<void> _make(Database db) => db.transaction((t) => makeFormatTable(t));

// the container the uid's row lives in: the vault's when it holds it
Future<HaloDb> _ofUid(String uid) async {
  final all = sessionDbs();
  for (final d in all.skip(1)) {
    if (await d.messageExists(uid)) return d;
  }
  return all.first;
}

/// keeps [spans] for the message [k] in [d], or drops what was kept when none
Future<void> saveFormatOn(HaloDb d, FormatKey k, List<FormatSpan> spans) async {
  final db = await _open(d);
  if (spans.isEmpty) {
    await db.delete(
      'msg_format',
      where: 'msg_uid = ? AND chat = ? AND sender = ?',
      whereArgs: [k.uid, k.chat, k.from],
    );
    return;
  }
  await db.insert('msg_format', {
    'msg_uid': k.uid,
    'chat': k.chat,
    'sender': k.from,
    'f': jsonEncode(spansToWire(spans)),
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

Future<void> dropFormatOn(HaloDb d, FormatKey k) =>
    saveFormatOn(d, k, const []);

/// what is kept for the messages [keys], each with its words, read in parts.
/// a row whose words no longer fit its ranges is left out
Future<Map<FormatKey, List<FormatSpan>>> formatsOn(
  HaloDb d,
  Map<FormatKey, String> keys,
) async {
  final out = <FormatKey, List<FormatSpan>>{};
  if (keys.isEmpty) return out;
  final db = await _open(d);
  final uids = {for (final k in keys.keys) k.uid}.toList();
  for (var i = 0; i < uids.length; i += 400) {
    final part = uids.sublist(i, i + 400 > uids.length ? uids.length : i + 400);
    final rows = await db.query(
      'msg_format',
      where: 'msg_uid IN (${List.filled(part.length, '?').join(',')})',
      whereArgs: part,
    );
    for (final r in rows) {
      final k = (
        uid: r['msg_uid'] as String,
        chat: r['chat'] as String,
        from: r['sender'] as String,
      );
      final text = keys[k];
      if (text == null) continue;
      try {
        final spans = spansFromWire(jsonDecode(r['f'] as String), text);
        if (spans.isNotEmpty) out[k] = spans;
      } catch (e) {
        dlog('format: unreadable row (${e.runtimeType})');
      }
    }
  }
  return out;
}

/// the session's: kept for the message [k] in the container that holds
/// [chatId]
Future<void> saveFormat(
  String chatId,
  FormatKey k,
  List<FormatSpan> spans,
) async {
  await saveFormatOn(sessionDbOf(chatId), k, spans);
}

/// what the session keeps for a message of ours, [uid], over [text]: only
/// our own rows, never what someone else sent under the same uid
Future<List<FormatSpan>?> formatOf(String uid, String text) async {
  try {
    final db = await _open(await _ofUid(uid));
    final rows = await db.query(
      'msg_format',
      where: "msg_uid = ? AND sender = ''",
      whereArgs: [uid],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return spansFromWire(jsonDecode(rows.first['f'] as String), text);
  } catch (e) {
    dlog('format: not read (${e.runtimeType})');
    return null;
  }
}

/// the session's, for messages with their words
Future<Map<FormatKey, List<FormatSpan>>> formatsFor(
  Map<FormatKey, String> keys,
) async {
  final out = <FormatKey, List<FormatSpan>>{};
  try {
    for (final d in sessionDbs()) {
      out.addAll(await formatsOn(d, keys));
    }
  } catch (e) {
    dlog('format: chat not read (${e.runtimeType})');
  }
  return out;
}

/// [rows] of messages (msg_uid, peer_id, group_id, direction and [col]) with
/// their spoilers hidden in [col], as kept in [schema] of [db]. a row with
/// none comes back as it was; a store with no formatting yet has none
Future<List<Map<String, Object?>>> maskSpoilerRows(
  DatabaseExecutor db,
  List<Map<String, Object?>> rows, {
  String schema = 'main',
  String col = 'plaintext',
  // a copy that leaves the phone: an error stops it, to be tried again
  bool rethrowErrors = false,
}) async {
  try {
    return await _maskRows(db, rows, schema, col);
  } catch (e) {
    if (rethrowErrors) rethrow;
    // a store that cannot say: every row that could carry ranges shows
    // none of its words, the list still loads
    dlog('format: rows not masked (${e.runtimeType})');
    return [
      for (final r in rows)
        if (formatKeyOfRow(r) != null && r[col] is String)
          {...r, col: kSpoilerMask}
        else
          r,
    ];
  }
}

Future<List<Map<String, Object?>>> _maskRows(
  DatabaseExecutor db,
  List<Map<String, Object?>> rows,
  String schema,
  String col,
) async {
  final keys = <FormatKey>{for (final r in rows) ?formatKeyOfRow(r)};
  if (keys.isEmpty) return rows;
  final has = await db.rawQuery(
    "SELECT 1 FROM $schema.sqlite_master WHERE type = 'table' "
    "AND name = 'msg_format'",
  );
  if (has.isEmpty) return rows;
  final cols = await db.rawQuery('PRAGMA $schema.table_info(msg_format)');
  // the first shape is moved over on first use; until then nothing is sure
  if (!cols.any((c) => c['name'] == 'chat')) return rows;
  final kept = <FormatKey, Object?>{};
  final uids = {for (final k in keys) k.uid}.toList();
  for (var i = 0; i < uids.length; i += 400) {
    final part = uids.sublist(i, min(i + 400, uids.length));
    for (final r in await db.rawQuery(
      'SELECT msg_uid, chat, sender, f FROM $schema.msg_format '
      "WHERE f LIKE '%\"${Fmt.spoiler}\"%' AND msg_uid IN "
      '(${List.filled(part.length, '?').join(',')})',
      part,
    )) {
      kept[(
            uid: r['msg_uid'] as String,
            chat: r['chat'] as String,
            from: r['sender'] as String,
          )] =
          r['f'];
    }
  }
  if (kept.isEmpty) return rows;
  return [
    for (final r in rows)
      if (kept[formatKeyOfRow(r)] case final String f when r[col] is String)
        {...r, col: _masked(r[col] as String, f)}
      else
        r,
  ];
}

String _masked(String text, String f) {
  try {
    return maskSpoilers(text, spansFromWire(jsonDecode(f), text));
  } catch (_) {
    return text;
  }
}

/// every formatted message of [chat] in [d], with the words its ranges were
/// kept for: what a chat reads once as it opens
Future<Map<FormatKey, (String, List<FormatSpan>)>> chatFormatsOn(
  HaloDb d,
  String chat,
) async {
  final db = await _open(d);
  final out = <FormatKey, (String, List<FormatSpan>)>{};
  for (final r in await db.rawQuery(
    'SELECT f.msg_uid, f.sender, f.f, m.plaintext FROM msg_format f '
    'JOIN messages m ON m.msg_uid = f.msg_uid AND ${_chatSql('m')} = f.chat '
    'AND ${_fromSql('m')} = f.sender WHERE f.chat = ?',
    [chat],
  )) {
    final text = r['plaintext'] as String? ?? '';
    try {
      final spans = spansFromWire(jsonDecode(r['f'] as String), text);
      if (spans.isEmpty) continue;
      out[(
        uid: r['msg_uid'] as String,
        chat: chat,
        from: r['sender'] as String,
      )] = (
        text,
        spans,
      );
    } catch (e) {
      dlog('format: unreadable row (${e.runtimeType})');
    }
  }
  return out;
}

/// the session's, every container: a chat's formatted messages
Future<Map<FormatKey, (String, List<FormatSpan>)>?> chatFormatsFor(
  String chat,
) async {
  try {
    final out = <FormatKey, (String, List<FormatSpan>)>{};
    for (final d in sessionDbs()) {
      out.addAll(await chatFormatsOn(d, chat));
    }
    return out;
  } catch (e) {
    dlog('format: chat not read (${e.runtimeType})');
    return null;
  }
}
