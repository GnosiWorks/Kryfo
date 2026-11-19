// SPDX-License-Identifier: GPL-3.0-or-later
// big reaction effects someone held for us, owed one play each. a row goes
// when it played, when its reaction is swapped or taken back, and with its
// message. the table is made on first use
import 'package:sqflite_sqlcipher/sqflite.dart';

import '../main.dart' show HaloDb, sessionDbs;
import '../twin_triggers.dart' show kTwinTriggers, twinTriggersAtOpen;

final _made = Expando<Future<void>>('replay table');

/// the most effects kept owed: the oldest go past it
const kReplayMost = 200;

Future<Database> _open(HaloDb d) async {
  final db = await d.open();
  await (_made[db] ??= _make(db));
  return db;
}

Future<void> _make(Database db) async {
  await makeReplayTable(db);
  // a file made before: its trigger leaves a twin's owed effects
  try {
    await twinTriggersAtOpen(db, const ['fx_owed_follow']);
  } catch (_) {}
}

/// the table and the trigger that takes a message's owed effects with it,
/// in [schema]
Future<void> makeReplayTable(
  DatabaseExecutor db, {
  String schema = 'main',
}) async {
  await db.execute('''
    CREATE TABLE IF NOT EXISTS $schema.fx_owed (
      msg_uid TEXT NOT NULL,
      reactor TEXT NOT NULL,
      emoji TEXT NOT NULL,
      at INTEGER NOT NULL,
      PRIMARY KEY (msg_uid, reactor)
    )
  ''');
  await db.execute(
    kTwinTriggers['fx_owed_follow']!.replaceFirst(
      'fx_owed_follow',
      '$schema.fx_owed_follow',
    ),
  );
}

/// [reactor]'s reaction on [uid] was held: owed one play. [big] false (a
/// tap, a swap to a plain one, a take-back) drops what was owed
Future<void> noteReplay(
  HaloDb d,
  String uid,
  String reactor,
  String emoji, {
  required bool big,
}) async {
  final db = await _open(d);
  if (!big || emoji.isEmpty) {
    await db.delete(
      'fx_owed',
      where: 'msg_uid = ? AND reactor = ?',
      whereArgs: [uid, reactor],
    );
    return;
  }
  final now = DateTime.now().millisecondsSinceEpoch;
  await db.insert('fx_owed', {
    'msg_uid': uid,
    'reactor': reactor,
    'emoji': emoji,
    'at': now,
  }, conflictAlgorithm: ConflictAlgorithm.replace);
  await db.execute(
    'DELETE FROM fx_owed WHERE rowid NOT IN '
    '(SELECT rowid FROM fx_owed ORDER BY at DESC LIMIT $kReplayMost)',
  );
}

/// every effect owed in the session: (uid, emoji)
Future<List<(String, String)>> owedReplays() async {
  final out = <(String, String)>[];
  for (final d in sessionDbs()) {
    final db = await _open(d);
    for (final r in await db.query('fx_owed', orderBy: 'at ASC')) {
      out.add((r['msg_uid'] as String, r['emoji'] as String));
    }
  }
  return out;
}

/// the effect of [emoji] on [uid] played: it is owed no more
Future<void> playedReplay(String uid, String emoji) async {
  for (final d in sessionDbs()) {
    final db = await _open(d);
    await db.delete(
      'fx_owed',
      where: 'msg_uid = ? AND emoji = ?',
      whereArgs: [uid, emoji],
    );
  }
}
