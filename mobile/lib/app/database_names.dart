// SPDX-License-Identifier: GPL-3.0-or-later
// my @name to the people who know me, and theirs to me (my_name.dart): the
// version of mine each holds and what is owed, and their names still to be
// checked. a checked one lands on contacts.handle, as an add by @name does

part of '../main.dart';

/// a person's side of my name: the version they hold, the one owed, when
/// it goes, and the group it goes through when they are no contact
typedef NamePeer = ({
  String id,
  String? via,
  String? wasVia,
  int held,
  int? want,
  int nextAt,
  int tries,
});

/// their name still to be checked, with the key it came on and its version
typedef NameWait = ({
  String id,
  String handle,
  String xpub,
  int ver,
  bool contact,
});

mixin _NameRows {
  Future<Database> open();
  HaloContainer get container;

  // ---- mine ----

  /// the @name this container last sent and its version, or none
  Future<({String handle, int ver})?> myNameSent() async {
    final db = await open();
    final r = await db.query('my_name', limit: 1);
    if (r.isEmpty) return null;
    return (
      handle: r.first['handle'] as String? ?? '',
      ver: r.first['ver'] as int? ?? 0,
    );
  }

  /// [handle] ('' for none) is mine from version [ver]
  Future<void> putMyName(String handle, int ver) async {
    final db = await open();
    await db.insert('my_name', {
      'id': 1,
      'handle': handle,
      'ver': ver,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// the people my name may go to: contacts and the members of running
  /// groups that are no room, with what they hold. [me] is left out
  Future<List<({NameTargetFacts facts, NamePeer peer})>> namePeople(
    String me,
  ) async {
    final db = await open();
    final (:ident, :support) = await _HaloNameCols.of(db);
    final rows = await db.rawQuery(
      '''
      SELECT c.halo_id AS id, c.accepted, c.back_paired, c.blocked, c.caps,
        $ident AS ident, $support AS support,
        (SELECT m.group_id FROM group_members m JOIN groups g
          ON g.group_id = m.group_id
          WHERE m.halo_id = c.halo_id AND g.room_pub IS NULL
            AND g.ended_at IS NULL
            AND EXISTS (SELECT 1 FROM group_members me
              WHERE me.group_id = g.group_id AND me.halo_id = ?)
          ORDER BY m.group_id LIMIT 1) AS via,
        p.held, p.want, p.next_at, p.tries, p.via AS was_via
      FROM contacts c LEFT JOIN name_peers p ON p.halo_id = c.halo_id
      WHERE c.halo_id != ?
    ''',
      [me, me],
    );
    return [
      for (final r in rows)
        (
          facts: NameTargetFacts(
            dev: isDevId(r['id'] as String),
            room: looksLikeRoomKey(r['id'] as String),
            blocked: (r['blocked'] as int? ?? 0) == 1,
            mainIdentity: r['ident'] == 0,
            support: r['support'] != 0,
            peerCan: takesNames(capsOfText(r['caps'] as String?)),
            accepted: (r['accepted'] as int? ?? 0) == 1,
            backPaired: (r['back_paired'] as int? ?? 0) == 1,
            viaGroup:
                !((r['accepted'] as int? ?? 0) == 1 &&
                    (r['back_paired'] as int? ?? 0) == 1) &&
                r['via'] != null,
          ),
          peer: _namePeerOf(r),
        ),
    ];
  }

  static NamePeer _namePeerOf(Map<String, Object?> r) => (
    id: r['id'] as String,
    via: r['via'] as String?,
    wasVia: r['was_via'] as String?,
    held: r['held'] as int? ?? 0,
    want: r['want'] as int?,
    nextAt: r['next_at'] as int? ?? 0,
    tries: r['tries'] as int? ?? 0,
  );

  /// [id] is owed version [want] from [at], through [via] when they are no
  /// contact; null owes nothing
  Future<void> oweName(
    String id,
    int? want, {
    required int at,
    String? via,
  }) async {
    final db = await open();
    await db.transaction((t) async {
      final r = await t.query(
        'name_peers',
        where: 'halo_id = ?',
        whereArgs: [id],
        limit: 1,
      );
      await t.insert('name_peers', {
        'halo_id': id,
        'held': r.isEmpty ? 0 : r.first['held'] as int? ?? 0,
        'want': want,
        'via': via,
        'next_at': at,
        'tries': 0,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    });
  }

  /// the people whose send is due at [now]
  Future<List<NamePeer>> dueNamePeers(int now) async {
    final db = await open();
    final rows = await db.rawQuery(
      '''
      SELECT halo_id AS id, via, via AS was_via, held, want, next_at, tries
      FROM name_peers
      WHERE want IS NOT NULL AND next_at <= ? ORDER BY next_at
    ''',
      [now],
    );
    return [for (final r in rows) _namePeerOf(r)];
  }

  /// the next time one is due, or null
  Future<int?> nextNameDue() async {
    final db = await open();
    final r = await db.rawQuery(
      'SELECT MIN(next_at) AS at FROM name_peers WHERE want IS NOT NULL',
    );
    return r.isEmpty ? null : r.first['at'] as int?;
  }

  /// [id] holds [want] now, if that is still what they were owed
  Future<void> nameSent(String id, int want) async {
    final db = await open();
    await db.update(
      'name_peers',
      {'held': want, 'want': null, 'tries': 0},
      where: 'halo_id = ? AND want = ?',
      whereArgs: [id, want],
    );
  }

  /// a send to [id] failed: it goes again at [at]
  Future<void> nameLater(String id, int want, int at) async {
    final db = await open();
    await db.rawUpdate(
      'UPDATE name_peers SET tries = tries + 1, next_at = ? '
      'WHERE halo_id = ? AND want = ?',
      [at, id, want],
    );
  }

  // ---- theirs ----

  /// [f] from [id], on the key [xpub] their session runs on: kept to be
  /// checked, and the name they had stops showing. a frame no newer than
  /// the last one taken changes nothing. true when it was taken
  Future<bool> takeName(
    String id,
    String xpub,
    NameFrame f, {
    required int now,
    required int readAt,
  }) async {
    final db = await open();
    return db.transaction((t) async {
      final had = await t.query(
        'name_wait',
        where: 'halo_id = ?',
        whereArgs: [id],
        limit: 1,
      );
      final was = had.isEmpty ? 0 : had.first['ver'] as int? ?? 0;
      if (!nameVerTakes(f.ver, was, now)) return false;
      final c = await t.query(
        'contacts',
        columns: ['handle'],
        where: 'halo_id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (c.isEmpty) return false;
      final shown = c.first['handle'] as String?;
      // the one shown needs no read only when it was checked on this key:
      // a key that moved, or a name kept from an add, is read again
      final same =
          !f.gone &&
          shown == f.handle &&
          had.isNotEmpty &&
          had.first['xpub'] == xpub.toLowerCase();
      await t.insert('name_wait', {
        'halo_id': id,
        'xpub': xpub.toLowerCase(),
        'ver': f.ver,
        // the one shown already needs no read
        'handle': f.gone || same ? null : f.handle,
        'took_at': now,
        'read_at': readAt,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      if (!same && shown != null) {
        await t.update(
          'contacts',
          {'handle': null},
          where: 'halo_id = ?',
          whereArgs: [id],
        );
      }
      return true;
    });
  }

  /// names waiting for a read: contacts first, then [also] (people on
  /// screen), never anyone blocked
  Future<List<NameWait>> namesToCheck({
    Set<String> also = const {},
    int? now,
  }) async {
    final db = await open();
    final rows = await db.rawQuery('''
      SELECT w.halo_id AS id, w.handle, w.xpub, w.ver, w.read_at, c.accepted
      FROM name_wait w JOIN contacts c ON c.halo_id = w.halo_id
      WHERE w.handle IS NOT NULL AND c.blocked = 0
      ORDER BY w.read_at
    ''');
    final at = now ?? DateTime.now().millisecondsSinceEpoch;
    return [
      for (final r in rows)
        // on a screen: now. in the background: only once its time came
        if (also.contains(r['id']) ||
            (r['accepted'] == 1 && (r['read_at'] as int? ?? 0) <= at))
          (
            id: r['id'] as String,
            handle: r['handle'] as String,
            xpub: r['xpub'] as String,
            ver: r['ver'] as int,
            contact: r['accepted'] == 1,
          ),
    ];
  }

  /// when the next background read is due among those [can] still read
  /// this run, or null
  Future<int?> nextNameRead({bool Function(String id)? can}) async {
    final db = await open();
    final rows = await db.rawQuery('''
      SELECT w.halo_id AS id, w.read_at
      FROM name_wait w JOIN contacts c ON c.halo_id = w.halo_id
      WHERE w.handle IS NOT NULL AND c.blocked = 0 AND c.accepted = 1
      ORDER BY w.read_at
    ''');
    for (final r in rows) {
      if (can == null || can(r['id'] as String)) return r['read_at'] as int?;
    }
    return null;
  }

  /// background reads whose time passed while the app was not running
  Future<List<String>> lateNameReads(int before) async {
    final db = await open();
    final r = await db.rawQuery(
      'SELECT halo_id FROM name_wait WHERE handle IS NOT NULL AND read_at < ?',
      [before],
    );
    return [for (final x in r) x['halo_id'] as String];
  }

  /// [id]'s background read goes at [at]
  Future<void> setNameReadAt(String id, int at) async {
    final db = await open();
    await db.update(
      'name_wait',
      {'read_at': at},
      where: 'halo_id = ?',
      whereArgs: [id],
    );
  }

  /// [w] checked out: its name shows, only onto the row as it was checked.
  /// true when it landed
  Future<bool> nameChecked(NameWait w) async {
    final db = await open();
    return db.transaction((t) async {
      final still = await t.query(
        'name_wait',
        where: 'halo_id = ? AND handle = ? AND ver = ? AND xpub = ?',
        whereArgs: [w.id, w.handle, w.ver, w.xpub],
        limit: 1,
      );
      if (still.isEmpty) return false;
      final n = await t.rawUpdate(
        'UPDATE contacts SET handle = ? WHERE halo_id = ? '
        'AND lower(xpub) = ? AND blocked = 0 '
        'AND (accepted = 1 OR IFNULL(archived, 0) = 0)',
        [w.handle, w.id, w.xpub],
      );
      await t.update(
        'name_wait',
        {'handle': null},
        where: 'halo_id = ?',
        whereArgs: [w.id],
      );
      return n == 1;
    });
  }

  /// checked @names of people who are no contact: members of my groups,
  /// by id. a request's are among them
  Future<Map<String, String>> memberHandles() async {
    final db = await open();
    final rows = await db.query(
      'contacts',
      columns: ['halo_id', 'handle'],
      where: 'accepted = 0 AND blocked = 0 AND handle IS NOT NULL',
    );
    return {
      for (final r in rows) r['halo_id'] as String: r['handle'] as String,
    };
  }

  /// [w] did not check out: it is not read again
  Future<void> nameRefused(NameWait w) async {
    final db = await open();
    await db.update(
      'name_wait',
      {'handle': null},
      where: 'halo_id = ? AND handle = ? AND ver = ?',
      whereArgs: [w.id, w.handle, w.ver],
    );
  }
}

// the identity and support columns as photoPeople reads them
class _HaloNameCols {
  static Future<({String ident, String support})> of(
    DatabaseExecutor db,
  ) async {
    final cols = await db.rawQuery('PRAGMA table_info(contacts)');
    final inbox = await db.rawQuery(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' "
      "AND name = 'support_chats'",
    );
    return (
      ident: cols.any((c) => c['name'] == 'ident') ? 'c.ident' : '0',
      support: inbox.isEmpty
          ? '0'
          : 'EXISTS (SELECT 1 FROM support_chats s '
                'WHERE s.halo_id = c.halo_id)',
    );
  }
}

/// a copy that leaves the phone: no one is taken to hold my name, so after
/// a restore the sweep owes it again
Future<void> namesUnsentInCopy(DatabaseExecutor db) async {
  final t = await db.rawQuery(
    "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'name_peers'",
  );
  if (t.isEmpty) return;
  await db.update('name_peers', {'held': 0, 'want': null, 'tries': 0});
}

// made at open, no version step: a table that will not make costs only
// the names
Future<void> nameTables(DatabaseExecutor db) async {
  try {
    // there already: nothing runs, so a second open changes nothing
    final had = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE name IN ('my_name', "
      "'name_peers', 'name_wait', 'name_peers_contacts_gone', "
      "'name_wait_contacts_gone')",
    );
    if (had.length == 5) return;
    await db.execute('''
      CREATE TABLE IF NOT EXISTS my_name (
        id INTEGER PRIMARY KEY CHECK (id = 1),
        handle TEXT NOT NULL DEFAULT '',
        ver INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS name_peers (
        halo_id TEXT PRIMARY KEY,
        via TEXT,
        held INTEGER NOT NULL DEFAULT 0,
        want INTEGER,
        next_at INTEGER NOT NULL DEFAULT 0,
        tries INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS name_wait (
        halo_id TEXT PRIMARY KEY,
        xpub TEXT NOT NULL,
        ver INTEGER NOT NULL,
        handle TEXT,
        took_at INTEGER NOT NULL DEFAULT 0,
        read_at INTEGER NOT NULL DEFAULT 0
      )
    ''');
    for (final t in const ['name_peers', 'name_wait']) {
      await db.execute(
        'CREATE TRIGGER IF NOT EXISTS ${t}_contacts_gone AFTER DELETE ON '
        'contacts BEGIN DELETE FROM $t WHERE halo_id = old.halo_id; END',
      );
    }
  } catch (e) {
    dlog('names: no tables (${e.runtimeType})');
  }
}
