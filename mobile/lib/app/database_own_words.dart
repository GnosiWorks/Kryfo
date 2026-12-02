// SPDX-License-Identifier: GPL-3.0-or-later
// once per database: a row filed under this phone's own words before they
// were kept for it alone (AppStateSession.ownWords), and what hangs on it

part of '../main.dart';

/// the mark that it ran, in this database's vault_meta. a copy restored
/// from before it has none, and runs it again
const kOwnWordsTidied = 'own_words_tidied';

// where such a row leaves things beside its one to one messages. only
// columns that never hold this phone's own words for its own doing: a
// group message of mine has my words as its peer_id, so messages go by
// _kOneToOne alone, and nothing of groups, rooms, notes or own devices is
// named (own devices' sessions are under kOwnDevices). media_chunks goes
// before media_wants, which it is found through
const _kOwnWordsRows = <(String, String)>[
  ('frames_out', 'peer_id = ?1'),
  ('edits_out', 'peer_id = ?1'),
  ('pins_out', 'peer_id = ?1'),
  ('taken_out', 'peer_id = ?1 AND group_id IS NULL'),
  ('held_onion', 'peer_id = ?1'),
  ('first_kept', 'peer = ?1 OR opened_id = ?1'),
  (
    'media_chunks',
    'media_id IN (SELECT media_id FROM media_wants WHERE peer_id = ?1)',
  ),
  ('media_wants', 'peer_id = ?1'),
  ('file_fetches', 'sender = ?1 AND group_id IS NULL'),
  ('block_spans', 'peer_id = ?1'),
  ('blocked_drops', 'peer_id = ?1'),
  ('shield', 'halo_id = ?1'),
  ('vouches', 'halo_id = ?1'),
  ('notif_tags', 'chat = ?1'),
  ('notif_rings', 'chat = ?1'),
  ('wallpapers', 'chat = ?1'),
  ('drafts', 'chat = ?1'),
  ('msg_format', 'chat = ?1'),
  ('contact_photos', 'halo_id = ?1'),
  ('photo_parts', 'halo_id = ?1'),
  ('photo_peers', 'halo_id = ?1'),
  ('heal_lines', 'peer = ?1'),
  ('heal_nonces', 'peer = ?1'),
  // every identity's
  ('sessions', 'address = ?1'),
  ('peer_identities', 'address = ?1'),
  ('contacts', 'halo_id = ?1'),
];

mixin _OwnWordsRows {
  Future<Database> open();
  Future<void> _scrubMedia(List<Map<String, Object?>> rows);
  Future<void> _dropPhotos(Iterable<Object?> atmospheres);

  /// whether what is under [me] is on this phone's own key [mine]: a chat
  /// with oneself, from before one's own card was turned away. it is the
  /// person's own and stays. every key held for it must be [mine]
  Future<bool> ownWordsOnOwnKey(String me, List<int> mine) async {
    final db = await open();
    final keys = [
      for (final r in await db.query(
        'peer_identities',
        columns: ['identity_key'],
        where: 'address = ?',
        whereArgs: [me],
      ))
        r['identity_key'] as List<int>,
    ];
    final rows = await db.query(
      'contacts',
      columns: ['xpub', 'peer_bundle'],
      where: 'halo_id = ?',
      whereArgs: [me],
      limit: 1,
    );
    final row = _rowIdentity(rows.isEmpty ? null : rows.first);
    if (row != null) keys.add(row);
    return keys.isNotEmpty && keys.every((k) => listEquals(k, mine));
  }

  /// what was filed here under this phone's own words [me], in one write
  /// with the mark that it ran: the row and its one to one messages, what
  /// of theirs was held or coming, what was queued to it, and its sessions
  /// and keys on every identity. null when the mark was there already,
  /// else the tags its notifications went under. a throw leaves all of it
  /// as it was, the mark too
  Future<Set<String>?> dropOwnWordsRow(String me) async {
    if (me.isEmpty) throw ArgumentError('no words to tidy');
    final db = await open();
    String? atmo;
    var gone = const <Map<String, Object?>>[];
    final tags = await db.transaction<Set<String>?>((t) async {
      if (await RouterRows.meta(t, kOwnWordsTidied) != null) return null;
      final tables = {
        for (final r in await t.rawQuery(
          "SELECT name FROM sqlite_master WHERE type = 'table'",
        ))
          r['name'] as String,
      };
      atmo = await _atmosphereOf(t, me);
      final tag = await notifTagOfIn(t, me);
      gone = await t.query(
        'messages',
        columns: ['msg_uid', ..._kFileCols],
        where: _kOneToOne,
        whereArgs: [me],
      );
      // a uid is its sender's to pick. one that a message elsewhere also
      // goes by is let go first: the triggers that follow a message out by
      // its uid alone then leave that message's rows
      await t.rawUpdate(
        'UPDATE messages SET msg_uid = NULL WHERE $_kOneToOne AND msg_uid IN '
        '(SELECT msg_uid FROM messages WHERE msg_uid IS NOT NULL AND '
        'NOT ($_kOneToOne))',
        [me, me],
      );
      await t.delete('messages', where: _kOneToOne, whereArgs: [me]);
      // and keeps its reactions and votes
      for (final u in {for (final r in gone) ?r['msg_uid'] as String?}) {
        final kept = await t.query(
          'messages',
          columns: ['id'],
          where: 'msg_uid = ?',
          whereArgs: [u],
          limit: 1,
        );
        if (kept.isNotEmpty) continue;
        await t.delete('reactions', where: 'msg_uid = ?', whereArgs: [u]);
        if (tables.contains('poll_votes')) {
          await t.delete('poll_votes', where: 'poll_uid = ?', whereArgs: [u]);
        }
      }
      for (final (table, where) in _kOwnWordsRows) {
        if (!tables.contains(table)) continue;
        await t.delete(table, where: where, whereArgs: [me]);
      }
      if (gone.isNotEmpty) await oweTidy(t);
      await RouterRows.putMeta(t, kOwnWordsTidied, '1');
      return {?tag};
    });
    if (tags == null) return null;
    await _scrubMedia(gone);
    await _dropPhotos([atmo]);
    return tags;
  }
}
