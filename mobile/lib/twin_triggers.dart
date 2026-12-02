// SPDX-License-Identifier: GPL-3.0-or-later
// what hangs off a message by its uid alone. a uid is its sender's to
// pick, so a 1:1 row can share one with a group's row (a twin): when one
// of them goes, the other chat keeps what is its own. made in this shape
// at the table's own place, and put in this shape on every open of a file
// that has an older one
import 'package:sqflite_sqlcipher/sqflite.dart';

// no row of the uid is left in any chat
const _noneLeft =
    'NOT EXISTS (SELECT 1 FROM messages WHERE msg_uid = old.msg_uid)';

// a chat's id as a side table names it: the group, else the person
const _chatOf = 'COALESCE(old.group_id, old.peer_id)';

/// each trigger by name, as it is made
const kTwinTriggers = {
  'poll_votes_follow':
      'CREATE TRIGGER IF NOT EXISTS poll_votes_follow AFTER DELETE ON '
      'messages WHEN old.msg_uid IS NOT NULL BEGIN DELETE FROM poll_votes '
      'WHERE poll_uid = old.msg_uid AND (group_id IS old.group_id OR '
      '$_noneLeft); END',
  'polls_gone_mark':
      'CREATE TRIGGER IF NOT EXISTS polls_gone_mark AFTER DELETE ON messages '
      'WHEN old.poll IS NOT NULL AND old.msg_uid IS NOT NULL AND NOT EXISTS '
      '(SELECT 1 FROM messages WHERE msg_uid = old.msg_uid AND poll IS NOT '
      'NULL) BEGIN INSERT OR REPLACE INTO polls_gone (uid, at) VALUES '
      "(old.msg_uid, CAST(strftime('%s','now') AS INTEGER) * 1000); END",
  'frame_order_follow':
      'CREATE TRIGGER IF NOT EXISTS frame_order_follow AFTER DELETE ON '
      'messages WHEN old.msg_uid IS NOT NULL AND $_noneLeft BEGIN '
      'DELETE FROM frame_order WHERE msg_uid = old.msg_uid; END',
  'group_media_owed_follow':
      'CREATE TRIGGER IF NOT EXISTS group_media_owed_follow AFTER DELETE ON '
      'messages WHEN old.msg_uid IS NOT NULL BEGIN DELETE FROM '
      'group_media_owed WHERE msg_uid = old.msg_uid AND (group_id IS '
      'old.group_id OR $_noneLeft); END',
  'notif_rings_follow':
      'CREATE TRIGGER IF NOT EXISTS notif_rings_follow AFTER DELETE ON '
      'messages BEGIN DELETE FROM notif_rings WHERE msg_uid = old.msg_uid '
      "AND (chat = CASE WHEN old.group_id IS NULL THEN old.peer_id ELSE "
      "'group:' || old.group_id END OR $_noneLeft); END",
  'opener_again_row_gone':
      'CREATE TRIGGER IF NOT EXISTS opener_again_row_gone AFTER DELETE ON '
      'messages WHEN old.group_id IS NULL OR $_noneLeft BEGIN DELETE FROM '
      'opener_again WHERE msg_uid = old.msg_uid; END',
  'voice_tx_gone':
      'CREATE TRIGGER IF NOT EXISTS voice_tx_gone AFTER DELETE ON messages '
      'BEGIN DELETE FROM voice_tx WHERE uid = old.msg_uid AND (chat = '
      '$_chatOf OR $_noneLeft); END',
  'translate_kept_gone':
      'CREATE TRIGGER IF NOT EXISTS translate_kept_gone AFTER DELETE ON '
      'messages BEGIN DELETE FROM translate_kept WHERE uid = old.msg_uid AND '
      '(chat = $_chatOf OR $_noneLeft); END',
  // owed effects go with their reactions: once no row of the uid is left
  'fx_owed_follow':
      'CREATE TRIGGER IF NOT EXISTS fx_owed_follow AFTER DELETE ON messages '
      'WHEN old.msg_uid IS NOT NULL AND $_noneLeft BEGIN DELETE FROM fx_owed '
      'WHERE msg_uid = old.msg_uid; END',
};

// what follows the name: the file keeps the statement from there as made
String _after(String sql, String name) {
  final i = sql.indexOf(name);
  return i < 0 ? sql : sql.substring(i + name.length).trim();
}

/// [names] that [db] holds in an older shape are made again in this one,
/// each dropped and made in one transaction. one not there yet is left to
/// its table's own setup
Future<void> twinTriggersAtOpen(Database db, [Iterable<String>? names]) async {
  final want = (names ?? kTwinTriggers.keys).toList();
  final rows = await db.rawQuery(
    "SELECT name, sql FROM sqlite_master WHERE type = 'trigger' AND name IN "
    '(${List.filled(want.length, '?').join(', ')})',
    want,
  );
  final stale = [
    for (final r in rows)
      if (_after((r['sql'] as String?) ?? '', r['name'] as String) !=
          _after(kTwinTriggers[r['name']]!, r['name'] as String))
        r['name'] as String,
  ];
  if (stale.isEmpty) return;
  await db.transaction((t) async {
    for (final name in stale) {
      await t.execute('DROP TRIGGER IF EXISTS $name');
      await t.execute(kTwinTriggers[name]!);
    }
  });
}
