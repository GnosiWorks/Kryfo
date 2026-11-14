// SPDX-License-Identifier: GPL-3.0-or-later
// a message's formatting, kept beside its row by uid. the table is made on
// first use and goes with its message: a delete, a burn or an unsend takes
// it, and an edit, which only carries plain words, drops it
import 'dart:convert';

import 'package:sqflite_sqlcipher/sqflite.dart';

import '../dlog.dart';
import '../main.dart' show HaloDb, session;
import 'format_spans.dart';

final _made = Expando<Future<void>>('format table');

Future<Database> _open(HaloDb d) async {
  final db = await d.open();
  await (_made[db] ??= _make(db));
  return db;
}

Future<void> _make(Database db) async {
  await db.execute('''
    CREATE TABLE IF NOT EXISTS msg_format (
      msg_uid TEXT PRIMARY KEY,
      f TEXT NOT NULL
    )
  ''');
  await db.execute(
    'CREATE TRIGGER IF NOT EXISTS msg_format_follow AFTER DELETE ON '
    'messages WHEN old.msg_uid IS NOT NULL BEGIN '
    'DELETE FROM msg_format WHERE msg_uid = old.msg_uid; END',
  );
}

// the container the uid's row lives in: the vault's when it holds it
Future<HaloDb> _ofUid(String uid) async {
  final v = session.vault;
  if (v != null && await v.messageExists(uid)) return v;
  return session.primary;
}

/// keeps [spans] for [uid] in [d], or drops what was kept when none
Future<void> saveFormatOn(HaloDb d, String uid, List<FormatSpan> spans) async {
  final db = await _open(d);
  if (spans.isEmpty) {
    await db.delete('msg_format', where: 'msg_uid = ?', whereArgs: [uid]);
    return;
  }
  await db.insert('msg_format', {
    'msg_uid': uid,
    'f': jsonEncode(spansToWire(spans)),
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

Future<void> dropFormatOn(HaloDb d, String uid) =>
    saveFormatOn(d, uid, const []);

/// what is kept for [uids], read in parts; a row whose text no longer fits
/// its ranges is left out
Future<Map<String, List<FormatSpan>>> formatsOn(
  HaloDb d,
  Map<String, String> uids,
) async {
  final out = <String, List<FormatSpan>>{};
  if (uids.isEmpty) return out;
  final db = await _open(d);
  final all = uids.keys.toList();
  for (var i = 0; i < all.length; i += 400) {
    final part = all.sublist(i, i + 400 > all.length ? all.length : i + 400);
    final rows = await db.query(
      'msg_format',
      where: 'msg_uid IN (${List.filled(part.length, '?').join(',')})',
      whereArgs: part,
    );
    for (final r in rows) {
      final uid = r['msg_uid'] as String;
      try {
        final spans = spansFromWire(jsonDecode(r['f'] as String), uids[uid]!);
        if (spans.isNotEmpty) out[uid] = spans;
      } catch (e) {
        dlog('format: unreadable row (${e.runtimeType})');
      }
    }
  }
  return out;
}

/// the session's: kept for [uid] in the container that holds [chatId]
Future<void> saveFormat(
  String chatId,
  String uid,
  List<FormatSpan> spans,
) async {
  final v = session.vault;
  final d = v != null && session.isHidden(chatId) ? v : session.primary;
  await saveFormatOn(d, uid, spans);
}

/// what the session keeps for [uid], unchecked against any text
Future<List<FormatSpan>?> formatOf(String uid) async {
  try {
    final db = await _open(await _ofUid(uid));
    final rows = await db.query(
      'msg_format',
      where: 'msg_uid = ?',
      whereArgs: [uid],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    final raw = jsonDecode(rows.first['f'] as String);
    if (raw is! List) return null;
    // the text is ours and was checked when it was kept
    return spansFromWireLen(raw, 1 << 30);
  } catch (e) {
    dlog('format: not read (${e.runtimeType})');
    return null;
  }
}

/// the session's, for the uids of one chat with their words
Future<Map<String, List<FormatSpan>>> formatsFor(
  Map<String, String> uids,
) async {
  final out = <String, List<FormatSpan>>{};
  try {
    out.addAll(await formatsOn(session.primary, uids));
    final v = session.vault;
    if (v != null) out.addAll(await formatsOn(v, uids));
  } catch (e) {
    dlog('format: chat not read (${e.runtimeType})');
  }
  return out;
}
