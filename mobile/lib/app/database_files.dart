// SPDX-License-Identifier: GPL-3.0-or-later
// the files library's index (files_index.dart) on this database

part of '../main.dart';

mixin _FileRows {
  // what these rows take from the rest of HaloDb
  Future<Database> open();

  // the first fill is done: the shared page reads the index. until then,
  // and on a file with no index, it reads the messages as before
  bool _filesReady = false;

  Future<bool> _filesIndexed(Database db) async {
    if (_filesReady) return true;
    final p = await fileIndexFill(db);
    return _filesReady = p != null && p.at >= p.to;
  }

  /// one batch of the first fill, then sizes for what has none yet
  Future<({int at, int to})> fillFileIndex({int batch = 2000}) async {
    final db = await open();
    final p = await fillFileIndexIn(db, batch: batch);
    if (p.at >= p.to) _filesReady = true;
    return p;
  }

  /// sizes for up to [limit] entries past msg id [after] that have a path
  /// and no size read. where the next batch starts; null when none is left
  Future<int?> sizeFileIndex({int after = 0, int limit = 100}) async {
    final db = await open();
    final todo = await unsizedFiles(db, after: after, limit: limit);
    if (todo.isEmpty) return null;
    await putFileSizes(db, await _readSizes(todo));
    return todo.last.id;
  }

  Future<Map<int, ({String path, int size})>> _readSizes(
    Iterable<({int id, String path})> files,
  ) async {
    final got = <int, ({String path, int size})>{};
    for (final f in files) {
      int n;
      try {
        n = await File(f.path).length();
      } catch (_) {
        // not here (yet)
        n = -1;
      }
      got[f.id] = (path: f.path, size: n);
    }
    return got;
  }

  /// a page of the library, newest first (files_index.dart). a size not
  /// read yet, or a file that was not there when it was, is read now
  Future<List<FileIndexEntry>> queryFiles(FileQuery q) async {
    final db = await open();
    final page = await queryFileIndex(db, q);
    final todo = [
      for (final e in page)
        if (e.path != null && (e.size == null || e.size! < 0))
          (id: e.msgId, path: e.path!),
    ];
    if (todo.isEmpty) return page;
    final got = await _readSizes(todo);
    await putFileSizes(db, got);
    return [
      for (final e in page)
        got[e.msgId] == null || e.kind == FileIndexKind.link
            ? e
            : e.withSize(got[e.msgId]!.size),
    ];
  }

  /// what a 1:1 chat shared, newest first: its photos, files, voice notes
  /// and messages with a link, with only what the shared lists draw. a
  /// timed one not read yet is left out: it shows in the thread alone,
  /// where reading it starts its clock
  Future<List<Map<String, Object?>>> mediaFor(String peerId) async {
    final db = await open();
    if (await _filesIndexed(db)) {
      return sharedRowsIn(db, FileChatKind.person, peerId);
    }
    return _mediaUnindexed(db, peerId);
  }

  /// what a group shared, newest first as its thread: the rows the shared
  /// page sorts, which leaves out the timed ones not read yet and blocked
  /// members'
  Future<List<Map<String, Object?>>> groupMediaFor(String groupId) async {
    final db = await open();
    if (await _filesIndexed(db)) {
      return sharedRowsIn(db, FileChatKind.group, groupId);
    }
    final rows = await db.query(
      'messages',
      where: 'group_id = ?',
      whereArgs: [groupId],
      orderBy: 'written_at DESC, id DESC',
    );
    return rows;
  }

  // before the index: three narrow queries rather than one pass over every
  // message
  Future<List<Map<String, Object?>>> _mediaUnindexed(
    Database db,
    String peerId,
  ) async {
    const cols = [
      'id',
      'media_path',
      'file_path',
      'file_name',
      'secure',
      'direction',
      'sent_at',
      'msg_uid',
      'plaintext',
      'preview',
      'burn_secs',
      'burn_at',
      'burn_unseen',
      'spoiler',
    ];
    const chat = 'peer_id = ? AND group_id IS NULL';
    final parts = await Future.wait([
      db.query(
        'messages',
        columns: cols,
        where: '$chat AND media_path IS NOT NULL AND media_path != ?',
        whereArgs: [peerId, ''],
      ),
      db.query(
        'messages',
        columns: cols,
        where: '$chat AND file_name IS NOT NULL',
        whereArgs: [peerId],
      ),
      db.query(
        'messages',
        columns: cols,
        where: '$chat AND plaintext LIKE ?',
        whereArgs: [peerId, '%://%'],
      ),
    ]);
    final byId = <int, Map<String, Object?>>{
      for (final part in parts)
        for (final r in part) r['id'] as int: r,
    };
    final ids = byId.keys.toList()..sort((a, b) => b.compareTo(a));
    return [
      for (final id in ids)
        if (!burnWaitsRow(byId[id]!)) byId[id]!,
    ];
  }
}
