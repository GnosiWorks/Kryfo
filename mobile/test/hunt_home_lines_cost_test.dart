// SPDX-License-Identifier: GPL-3.0-or-later
// home's last lines (lastMessages) with 1000 contacts and 100 messages each:
// the read every arriving message runs again (refreshContacts). measured
// against the same answer read per contact row. a measurement, run only
// when asked: HALO_HUNT_HOME=1
import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/main.dart' show HaloDb, writtenOrder, burnIndex;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqlite3/open.dart';

const _plain = '/usr/lib/x86_64-linux-gnu/libsqlite3.so.0';

class _Sql extends HaloDb {
  _Sql(this.db);
  final Database db;
  @override
  Future<Database> open() async => db;
}

void main() {
  final skip = Platform.environment['HALO_HUNT_HOME'] == null
      ? 'set HALO_HUNT_HOME=1 to measure'
      : (File(_plain).existsSync() ? false : 'no system sqlite here');

  test(
    'home last lines at 1000 contacts x 100',
    () async {
      open.overrideFor(
        OperatingSystem.linux,
        () => DynamicLibrary.open(_plain),
      );
      final dir = Directory.systemTemp.createTempSync('hunt_home');
      addTearDown(() => dir.deleteSync(recursive: true));
      final db = await databaseFactoryFfiNoIsolate.openDatabase(
        '${dir.path}/h.db',
        options: OpenDatabaseOptions(singleInstance: false),
      );
      addTearDown(db.close);
      await db.execute('''
      CREATE TABLE messages (
        id INTEGER PRIMARY KEY AUTOINCREMENT, peer_id TEXT NOT NULL,
        direction TEXT NOT NULL, plaintext TEXT NOT NULL,
        sent_at INTEGER NOT NULL, burn_at INTEGER, msg_uid TEXT,
        group_id TEXT, media_path TEXT, file_name TEXT, sticker TEXT,
        burn_secs INTEGER, burn_unseen INTEGER NOT NULL DEFAULT 0,
        written_at INTEGER, poll TEXT
      )
    ''');
      await db.execute(
        'CREATE INDEX idx_messages_msg_uid ON messages(msg_uid)',
      );
      await db.execute(
        'CREATE INDEX idx_messages_group_id ON messages(group_id)',
      );
      await burnIndex(db);
      await writtenOrder(db);
      await db.execute('CREATE TABLE contacts (halo_id TEXT PRIMARY KEY)');
      var t = 0;
      final b = db.batch();
      for (var c = 0; c < 1000; c++) {
        b.insert('contacts', {'halo_id': 'c$c'});
        for (var i = 0; i < 100; i++) {
          t++;
          b.insert('messages', {
            'peer_id': 'c$c',
            'direction': i.isEven ? 'in' : 'out',
            'plaintext': 'a line of words $t',
            'sent_at': t,
            'written_at': t,
            'msg_uid': 'u$t',
          });
        }
      }
      // one busy group of 10k beside them
      for (var i = 0; i < 10000; i++) {
        t++;
        b.insert('messages', {
          'peer_id': 'c${i % 500}',
          'direction': 'in',
          'plaintext': 'group words $t',
          'sent_at': t,
          'written_at': t,
          'msg_uid': 'u$t',
          'group_id': 'g1',
        });
      }
      await b.commit(noResult: true);
      final d = _Sql(db);

      Future<double> timed(Future<Object?> Function() f, {int n = 20}) async {
        await f();
        final sw = Stopwatch()..start();
        for (var i = 0; i < n; i++) {
          await f();
        }
        return sw.elapsedMicroseconds / n / 1000;
      }

      final lines = await d.lastMessages();
      expect(lines.length, 1000);
      final app = await timed(d.lastMessages);
      // the same rows, read from the contacts (accepted ones are what home
      // shows anyway)
      final perRow = await timed(
        () => db.rawQuery('''
        SELECT m.peer_id, m.direction, m.plaintext FROM contacts c
        JOIN messages m ON m.id = (
          SELECT y.id FROM messages y
          WHERE y.peer_id = c.halo_id AND y.group_id IS NULL
          ORDER BY y.written_at DESC, y.id DESC LIMIT 1)
      '''),
      );
      final plan = await db.rawQuery(
        'EXPLAIN QUERY PLAN SELECT DISTINCT peer_id FROM messages '
        'WHERE group_id IS NULL',
      );
      // ignore: avoid_print
      print(
        'lastMessages ${app.toStringAsFixed(1)} ms, per contact row '
        '${perRow.toStringAsFixed(1)} ms; distinct plan: '
        '${plan.map((r) => r['detail']).join(' / ')}; '
        'a catch-up of 200 messages runs it 200 times: '
        '${(app * 200 / 1000).toStringAsFixed(1)} s here',
      );
      // home's read should not walk every 1:1 row ever kept
      expect(app, lessThan(perRow * 2));
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
