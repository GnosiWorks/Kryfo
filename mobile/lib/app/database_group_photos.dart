// SPDX-License-Identifier: GPL-3.0-or-later
// a group's photo (group_photo.dart): the one its row shows, the slices of
// one on its way in, and the version a member last asked for. a table of
// its own, so a group's row reads as light as before

part of '../main.dart';

typedef GroupPhotoHeld = ({int ver, Uint8List? photo, String? hash});

/// where a group's photo last changed, for the quiet line in its chat: when
/// this phone took it, whether its own admin made it, and a take-back
typedef GroupPhotoLine = ({int at, bool mine, bool removed});

/// a member's phone makes no line for a photo older than its own place in
/// the group: a new member's first photo is the group's, not a change.
/// [slack] covers the minute the version is cut to and a clock a bit off
const kGroupPhotoLineSlack = Duration(minutes: 2);
bool groupPhotoLineFor(int ver, int joinedAt) =>
    ver + kGroupPhotoLineSlack.inMilliseconds >= joinedAt;

mixin _GroupPhotoRows {
  // what these rows take from the rest of HaloDb
  Future<Database> open();
  HaloContainer get container;

  /// what [groupId] shows: its version (0 for none ever), its bytes and
  /// hash. a take-back keeps its version with no bytes
  Future<GroupPhotoHeld> groupPhotoOf(String groupId) async {
    final db = await open();
    final r = await db.query(
      'group_photos',
      columns: ['ver', 'photo', 'hash'],
      where: 'group_id = ?',
      whereArgs: [groupId],
      limit: 1,
    );
    if (r.isEmpty) return (ver: 0, photo: null, hash: null);
    return (
      ver: r.first['ver'] as int? ?? 0,
      photo: _blob(r.first['photo']),
      hash: r.first['hash'] as String?,
    );
  }

  /// the admin's own: [photo] from [ver], or none from then. only for a
  /// group this container holds
  Future<bool> putGroupPhoto(String groupId, int ver, Uint8List? photo) async {
    final db = await open();
    return db.transaction((t) async {
      if (!await _groupHere(t, groupId)) return false;
      await _putGroupPhoto(t, groupId, ver, photo);
      await t.delete(
        'group_photo_parts',
        where: 'group_id = ?',
        whereArgs: [groupId],
      );
      return true;
    });
  }

  static Future<bool> _groupHere(DatabaseExecutor t, String groupId) async {
    final g = await t.query(
      'groups',
      columns: ['group_id'],
      where: 'group_id = ?',
      whereArgs: [groupId],
      limit: 1,
    );
    return g.isNotEmpty;
  }

  static Future<void> _putGroupPhoto(
    DatabaseExecutor t,
    String groupId,
    int ver,
    Uint8List? photo,
  ) async {
    final hash = photo == null ? null : groupPhotoHash(photo);
    final n = await t.update(
      'group_photos',
      {'ver': ver, 'photo': photo, 'hash': hash},
      where: 'group_id = ?',
      whereArgs: [groupId],
    );
    if (n == 0) {
      await t.insert('group_photos', {
        'group_id': groupId,
        'ver': ver,
        'photo': photo,
        'hash': hash,
      });
    }
  }

  /// a slice from the group's admin. the photo joined when it is whole and
  /// still newer than the one shown, else null. the hash is checked by
  /// the caller, after the join
  Future<Uint8List?> takeGroupPhotoSlice(
    String groupId,
    GroupPhotoFrame f, {
    int? now,
  }) async {
    final bytes = f.bytes;
    if (f.drop || bytes == null) return null;
    final at = now ?? DateTime.now().millisecondsSinceEpoch;
    final db = await open();
    return db.transaction((t) async {
      if (!await _groupHere(t, groupId)) return null;
      final held = (await _heldVer(t, groupId));
      if (!groupPhotoVersionTakes(f.version, held, now: at)) return null;
      // a newer one already on its way in wins
      final ahead = await t.query(
        'group_photo_parts',
        columns: ['ver'],
        where: 'group_id = ? AND ver > ?',
        whereArgs: [groupId, f.version],
        limit: 1,
      );
      if (ahead.isNotEmpty) return null;
      // an older one, or another photo under the same version, goes
      await t.delete(
        'group_photo_parts',
        where: 'group_id = ? AND (ver < ? OR total <> ? OR hash <> ?)',
        whereArgs: [groupId, f.version, f.total, f.hash],
      );
      await t.insert('group_photo_parts', {
        'group_id': groupId,
        'idx': f.index,
        'ver': f.version,
        'total': f.total,
        'hash': f.hash,
        'part': bytes,
        'at': at,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      final rows = await t.query(
        'group_photo_parts',
        columns: ['idx', 'part'],
        where: 'group_id = ? AND ver = ?',
        whereArgs: [groupId, f.version],
      );
      return joinPhotoSlices({
        for (final r in rows) r['idx'] as int: _blob(r['part'])!,
      }, f.total);
    });
  }

  /// [fit], read clean, as the group's photo under [ver], if that is still
  /// the one coming in. null [fit]: the slices did not read and go
  Future<bool> takeGroupPhotoWhole(
    String groupId,
    int ver,
    Uint8List? fit, {
    int? now,
  }) async {
    final at = now ?? DateTime.now().millisecondsSinceEpoch;
    final db = await open();
    return db.transaction((t) async {
      final still = await t.query(
        'group_photo_parts',
        columns: ['ver'],
        where: 'group_id = ? AND ver = ?',
        whereArgs: [groupId, ver],
        limit: 1,
      );
      if (still.isEmpty) return false;
      await t.delete(
        'group_photo_parts',
        where: 'group_id = ? AND ver <= ?',
        whereArgs: [groupId, ver],
      );
      if (fit == null) return false;
      if (!groupPhotoVersionTakes(ver, await _heldVer(t, groupId), now: at)) {
        return false;
      }
      await _putGroupPhoto(t, groupId, ver, fit);
      return true;
    });
  }

  /// the admin took the photo back under [ver]. true when one was shown
  Future<bool> takeGroupPhotoDrop(String groupId, int ver, {int? now}) async {
    final at = now ?? DateTime.now().millisecondsSinceEpoch;
    final db = await open();
    return db.transaction((t) async {
      if (!await _groupHere(t, groupId)) return false;
      final was = await t.query(
        'group_photos',
        columns: ['ver', 'photo'],
        where: 'group_id = ?',
        whereArgs: [groupId],
        limit: 1,
      );
      final held = was.isEmpty ? 0 : was.first['ver'] as int? ?? 0;
      if (!groupPhotoVersionTakes(ver, held, now: at)) return false;
      // a newer photo already coming in stays: the take-back came late
      await t.delete(
        'group_photo_parts',
        where: 'group_id = ? AND ver < ?',
        whereArgs: [groupId, ver],
      );
      await _putGroupPhoto(t, groupId, ver, null);
      return was.isNotEmpty && was.first['photo'] != null;
    });
  }

  /// the line [groupId]'s chat shows, or null for none
  Future<GroupPhotoLine?> groupPhotoLineOf(String groupId) async {
    try {
      final db = await open();
      final r = await db.query(
        'group_photo_line',
        columns: ['at', 'mine', 'removed'],
        where: 'group_id = ?',
        whereArgs: [groupId],
        limit: 1,
      );
      if (r.isEmpty) return null;
      return (
        at: r.first['at'] as int? ?? 0,
        mine: r.first['mine'] == 1,
        removed: r.first['removed'] == 1,
      );
    } catch (e) {
      dlog('group photo: line not read (${e.runtimeType})');
      return null;
    }
  }

  /// the photo of [groupId] changed here at [at]: the one line replaces
  /// the last, as a chat's screenshot line does
  Future<void> putGroupPhotoLine(
    String groupId, {
    required int at,
    required bool mine,
    required bool removed,
  }) async {
    try {
      final db = await open();
      await db.transaction((t) async {
        if (!await _groupHere(t, groupId)) return;
        await t.insert('group_photo_line', {
          'group_id': groupId,
          'at': at,
          'mine': mine ? 1 : 0,
          'removed': removed ? 1 : 0,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      });
    } catch (e) {
      dlog('group photo: line not kept (${e.runtimeType})');
    }
  }

  static Future<int> _heldVer(DatabaseExecutor t, String groupId) async {
    final r = await t.query(
      'group_photos',
      columns: ['ver'],
      where: 'group_id = ?',
      whereArgs: [groupId],
      limit: 1,
    );
    return r.isEmpty ? 0 : r.first['ver'] as int? ?? 0;
  }

  /// whether a member asks for [heard] now, and if so it is noted as asked
  Future<bool> groupPhotoAskNow(String groupId, int heard, {int? now}) async {
    final at = now ?? DateTime.now().millisecondsSinceEpoch;
    final db = await open();
    return db.transaction((t) async {
      if (!await _groupHere(t, groupId)) return false;
      final r = await t.query(
        'group_photos',
        columns: ['ver', 'asked', 'asked_at'],
        where: 'group_id = ?',
        whereArgs: [groupId],
        limit: 1,
      );
      final row = r.firstOrNull;
      // one coming in already: it may finish yet
      final coming = await t.query(
        'group_photo_parts',
        columns: ['ver'],
        where: 'group_id = ? AND ver >= ? AND at > ?',
        whereArgs: [groupId, heard, at - kGroupPhotoAskGap.inMilliseconds],
        limit: 1,
      );
      if (coming.isNotEmpty) return false;
      if (!groupPhotoAsks(
        heard: heard,
        held: row?['ver'] as int? ?? 0,
        asked: row?['asked'] as int? ?? 0,
        askedAt: row?['asked_at'] as int? ?? 0,
        now: at,
      )) {
        return false;
      }
      if (row == null) {
        await t.insert('group_photos', {
          'group_id': groupId,
          'ver': 0,
          'asked': heard,
          'asked_at': at,
        });
      } else {
        await t.update(
          'group_photos',
          {'asked': heard, 'asked_at': at},
          where: 'group_id = ?',
          whereArgs: [groupId],
        );
      }
      return true;
    });
  }

  /// every group photo this container shows, by its book key: none of a
  /// room, an ended group, or one that blocks screenshots (its photo stays
  /// off every screen, as a chat's that blocks does)
  Future<Map<String, Uint8List>> groupPhotos() async {
    try {
      final db = await open();
      final rows = await db.rawQuery('''
        SELECT p.group_id, p.photo, ${[for (final c in GroupShots.columns) 'g.$c'].join(', ')},
          g.room_pub, g.ended_at, g.ended_by
        FROM group_photos p JOIN groups g ON g.group_id = p.group_id
        WHERE p.photo IS NOT NULL
      ''');
      return {
        for (final r in rows)
          if (!GroupShots.ofRow(r, quiet: container.quiet).blocking &&
              r['room_pub'] == null &&
              groupEndOf(r) == null)
            groupPhotoKey(r['group_id'] as String): ?_blob(r['photo']),
      };
    } catch (e) {
      dlog('group photo: not read (${e.runtimeType})');
      return const {};
    }
  }

  /// slices of a photo that never finished, let go
  Future<void> dropStaleGroupPhotoParts({int? now}) async {
    final at = now ?? DateTime.now().millisecondsSinceEpoch;
    try {
      final db = await open();
      await db.delete(
        'group_photo_parts',
        where: 'at < ?',
        whereArgs: [at - kGroupPhotoPartsKeep.inMilliseconds],
      );
    } catch (e) {
      dlog('group photo: stale slices not dropped (${e.runtimeType})');
    }
  }

  /// the photo's slices still waiting in [members]' lanes of [groupId]
  /// go: a newer photo or its take-back replaces them
  Future<void> dropQueuedGroupPhoto(
    String groupId, {
    Iterable<String>? members,
  }) async {
    final db = await open();
    final rows = await db.query(
      'group_ctl_out',
      columns: ['id', 'member', 'ctl'],
      where: 'group_id = ?',
      whereArgs: [groupId],
    );
    final only = members?.toSet();
    for (final r in rows) {
      if (only != null && !only.contains(r['member'])) continue;
      if (!_isPhotoCtl(r['ctl'])) continue;
      await db.delete('group_ctl_out', where: 'id = ?', whereArgs: [r['id']]);
    }
  }

  /// whether [member]'s lane of [groupId] still holds the photo
  Future<bool> groupPhotoQueuedFor(String groupId, String member) async {
    final db = await open();
    final rows = await db.query(
      'group_ctl_out',
      columns: ['ctl'],
      where: 'group_id = ? AND member = ?',
      whereArgs: [groupId, member],
    );
    return rows.any((r) => _isPhotoCtl(r['ctl']));
  }

  static bool _isPhotoCtl(Object? ctl) {
    if (ctl is! String) return false;
    try {
      final j = jsonDecode(ctl);
      return j is Map && j['t'] == kGroupPhotoCtl;
    } catch (_) {
      return false;
    }
  }
}

// a group's photo, the slices of one coming in and the line where it last
// changed, made at every open: no
// version step, so a file that took a later number without them gets them
// too. one that will not make costs only the photos
Future<void> groupPhotoTablesAtOpen(DatabaseExecutor db) async {
  try {
    // made already: a second open writes nothing
    final have = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE name IN ("
      "'group_photos', 'group_photo_parts', "
      "'group_photos_group_gone', 'group_photo_parts_group_gone', "
      "'group_photos_group_ended', 'group_photo_parts_group_ended', "
      "'group_photo_line', 'group_photo_line_group_gone', "
      "'group_photo_line_group_ended')",
    );
    if (have.length == 9) return;
    await db.execute('''
      CREATE TABLE IF NOT EXISTS group_photos (
        group_id TEXT PRIMARY KEY,
        ver INTEGER NOT NULL DEFAULT 0,
        photo BLOB,
        hash TEXT,
        asked INTEGER NOT NULL DEFAULT 0,
        asked_at INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS group_photo_parts (
        group_id TEXT NOT NULL,
        idx INTEGER NOT NULL,
        ver INTEGER NOT NULL,
        total INTEGER NOT NULL,
        hash TEXT NOT NULL,
        part BLOB NOT NULL,
        at INTEGER NOT NULL,
        PRIMARY KEY (group_id, idx)
      )
    ''');
    // where it last changed, for the chat's line
    await db.execute('''
      CREATE TABLE IF NOT EXISTS group_photo_line (
        group_id TEXT PRIMARY KEY,
        at INTEGER NOT NULL,
        mine INTEGER NOT NULL DEFAULT 0,
        removed INTEGER NOT NULL DEFAULT 0
      )
    ''');
    // a group gone or ended takes its photo with it
    for (final t in const [
      'group_photos',
      'group_photo_parts',
      'group_photo_line',
    ]) {
      await db.execute(
        'CREATE TRIGGER IF NOT EXISTS ${t}_group_gone AFTER DELETE ON '
        'groups BEGIN DELETE FROM $t WHERE group_id = old.group_id; END',
      );
      await db.execute(
        'CREATE TRIGGER IF NOT EXISTS ${t}_group_ended AFTER UPDATE OF '
        'ended_at ON groups WHEN new.ended_at IS NOT NULL BEGIN '
        'DELETE FROM $t WHERE group_id = old.group_id; END',
      );
    }
  } catch (e) {
    dlog('group photo: no tables (${e.runtimeType})');
  }
}
