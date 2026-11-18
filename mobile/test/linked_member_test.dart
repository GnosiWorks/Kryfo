// SPDX-License-Identifier: GPL-3.0-or-later
// linked audit S2-S4: a linked computer is its phone in a group. its vote,
// a poll it closes, a mention of me and the members it sends to all name
// the phone's id, never the computer's own container id
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/main.dart'
    show
        AppStateGroups,
        HaloDb,
        appState,
        kOwnPhoneIdMeta,
        linkedRoleForTest,
        meAsMemberForTest,
        ownPhoneIdForTest,
        useDatabasesForTest;
import 'package:kryfo/session.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'mem_db.dart';

class _Db extends HaloDb {
  _Db(this.mem);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
  @override
  Future<Map<String, Object?>?> getGroup(String id) async => null;
}

void main() {
  tearDown(() {
    linkedRoleForTest = false;
    ownPhoneIdForTest = null;
    appState.myId = '';
  });

  test('a linked computer votes and closes as its phone', () {
    appState.myId = 'desk-container-id';
    linkedRoleForTest = true;
    ownPhoneIdForTest = 'ana-quiet-river';
    expect(meAsMemberForTest(), 'ana-quiet-river');
  });

  test(
    'a phone, or a computer that has not heard its phone yet, is itself',
    () {
      appState.myId = 'ana-quiet-river';
      expect(meAsMemberForTest(), 'ana-quiet-river');
      linkedRoleForTest = true;
      appState.myId = 'desk-container-id';
      expect(meAsMemberForTest(), 'desk-container-id');
      ownPhoneIdForTest = '';
      expect(meAsMemberForTest(), 'desk-container-id');
    },
  );

  // review R6: the chats show from the first second, before the own sync
  // loaded the phone's id; a vote then still goes as the phone
  test('a vote before the own sync loaded reads the phone\'s id', () async {
    final mem = MemDb();
    await mem.insert('signal_meta', {
      'k': kOwnPhoneIdMeta,
      'v': 'ana-quiet-river',
    });
    final db = _Db(mem);
    useDatabasesForTest(db, Session(db));
    appState.myId = 'desk-container-id';
    linkedRoleForTest = true;
    expect(meAsMemberForTest(), 'desk-container-id');
    expect(await appState.meIn('g1'), 'ana-quiet-river');
    expect(meAsMemberForTest(), 'ana-quiet-river');
  });
}
