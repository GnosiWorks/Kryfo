// SPDX-License-Identifier: GPL-3.0-or-later
// what is kept beside a row on a real sqlite: a message's formatting, gone
// with its message; an effect owed once, dropped by a plain swap, gone with
// its message
import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/format/format_rows.dart';
import 'package:kryfo/format/format_spans.dart';
import 'package:kryfo/main.dart' show HaloDb;
import 'package:kryfo/reactions/replay_rows.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqlite3/open.dart';

const _plain = '/usr/lib/x86_64-linux-gnu/libsqlite3.so.0';

class _Rows extends HaloDb {
  _Rows(this.db);
  final Database db;
  @override
  Future<Database> open() async => db;
}

void main() {
  final skip = File(_plain).existsSync() ? false : 'no system sqlite here';
  late Database db;
  late _Rows d;

  setUp(() async {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open(_plain));
    db = await databaseFactoryFfiNoIsolate.openDatabase(inMemoryDatabasePath);
    await db.execute('CREATE TABLE messages (msg_uid TEXT, plaintext TEXT)');
    await db.insert('messages', {'msg_uid': 'm1', 'plaintext': 'hello world'});
    d = _Rows(db);
  });

  tearDown(() => db.close());

  test('formatting kept, read against its words, gone with the row', () async {
    await saveFormatOn(d, 'm1', const [FormatSpan(Fmt.bold, 0, 5)]);
    expect(await formatsOn(d, {'m1': 'hello world'}), {
      'm1': const [FormatSpan(Fmt.bold, 0, 5)],
    });
    // words too short for the ranges: none drawn
    expect(await formatsOn(d, {'m1': 'hey'}), isEmpty);
    await db.delete('messages', where: 'msg_uid = ?', whereArgs: ['m1']);
    expect(await db.query('msg_format'), isEmpty);
  }, skip: skip);

  test('an effect is owed once; a plain swap drops it', () async {
    await noteReplay(d, 'm1', 'bob', '❤️', big: true);
    expect(await db.query('fx_owed'), hasLength(1));
    await noteReplay(d, 'm1', 'bob', '👍', big: false);
    expect(await db.query('fx_owed'), isEmpty);
    await noteReplay(d, 'm1', 'bob', kFokiaForTest, big: true);
    await db.delete('messages', where: 'msg_uid = ?', whereArgs: ['m1']);
    expect(await db.query('fx_owed'), isEmpty);
  }, skip: skip);

  test('at most the newest kReplayMost are kept', () async {
    for (var i = 0; i < kReplayMost + 5; i++) {
      await noteReplay(d, 'm$i', 'bob', '🔥', big: true);
    }
    expect(await db.query('fx_owed'), hasLength(kReplayMost));
  }, skip: skip);
}

const kFokiaForTest = '\u{1F9AD}';
