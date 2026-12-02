// SPDX-License-Identifier: GPL-3.0-or-later
// the files library's index on the app's own schema in the host's sqlite:
// it follows what is sent, what comes, a download removed, a delete, a
// burn and a cleared chat through the app's own writes; a hidden chat's
// and a decoy's entries live only in their own files, also when rows move
// into the vault attached; an older history is filled in batches and reads
// the same as before; 10k entries page, filter and search fast
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/files_index.dart';
import 'package:kryfo/main.dart' show HaloDb, searchTables;
import 'package:path/path.dart' as p;
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'sqlite_ffi.dart';

class _Rows extends HaloDb {
  _Rows(this.s, [HaloContainer c = HaloContainer.everyday]) : super(c);
  final SqliteMem s;
  @override
  Future<Database> open() async => s;
}

Future<SqliteMem> _made(String path) async {
  final s = SqliteMem.open(path: path)!;
  await appSchemaOn(s);
  await searchTables(s, fresh: true);
  await fileIndexTables(s);
  for (final who in ['bob', 'carol']) {
    await s.insert('contacts', {
      'halo_id': who,
      'onion': '',
      'xpub': 'x-$who',
      'first_seen': 1,
      'last_seen': 1,
      'accepted': 1,
    });
  }
  await s.insert('groups', {
    'group_id': 'g1',
    'name': 'Friends',
    'created_at': 1,
    'is_admin': 1,
    'admin_id': 'me',
  });
  return s;
}

void main() {
  final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;
  late Directory tmp;
  late SqliteMem s;
  late _Rows db;

  setUp(() async {
    if (skip != null) return;
    tmp = Directory.systemTemp.createTempSync('files_index');
    s = await _made(p.join(tmp.path, 'halo.db'));
    db = _Rows(s);
  });

  tearDown(() async {
    if (skip != null) return;
    await s.close();
    tmp.deleteSync(recursive: true);
  });

  Future<List<FileIndexEntry>> all([FileQuery q = const FileQuery()]) =>
      db.queryFiles(q);

  Future<int> count() async =>
      Sqflite.firstIntValue(
        await s.rawQuery('SELECT COUNT(*) FROM file_index'),
      ) ??
      0;

  String file(String name, [String body = 'hello']) {
    final f = File(p.join(tmp.path, name))..writeAsStringSync(body);
    return f.path;
  }

  test('what is sent and what comes is listed, newest first', () async {
    await db.saveMessage(
      'bob',
      'in',
      '',
      msgUid: 'u1',
      mediaPath: file('a.jpg'),
      sentAt: 1000,
    );
    await db.saveMessage(
      'bob',
      'in',
      'look https://kryfo.app',
      msgUid: 'u2',
      filePath: file('notes.pdf', '0123456789'),
      fileName: 'notes.pdf',
      sentAt: 2000,
    );
    await db.saveInChat(
      'bob',
      msgUid: 'u3',
      wasAccepted: true,
      writtenAt: 3000,
      filePath: file('clip.MP4'),
      fileName: 'clip.MP4',
    );
    await db.saveInGroup(
      'me',
      '',
      groupId: 'g1',
      msgUid: 'u4',
      filePath: file('voice.ogg'),
      fileName: 'voice.ogg',
      writtenAt: 4000,
    );
    await db.saveMessage('bob', 'in', 'just words', msgUid: 'u5');
    final got = await all();
    expect(
      [for (final e in got) (e.uid, e.kind)],
      [
        ('u4', FileIndexKind.voice),
        ('u3', FileIndexKind.video),
        ('u2', FileIndexKind.link),
        ('u2', FileIndexKind.file),
        ('u1', FileIndexKind.photo),
      ],
    );
    final pdf = got[3];
    expect(pdf.name, 'notes.pdf');
    expect(pdf.sender, 'bob');
    expect(pdf.mine, isFalse);
    expect(pdf.chatKind, FileChatKind.person);
    expect(pdf.size, 10);
    expect(got[2].words, contains('https://kryfo.app'));
    expect(got[1].mine, isTrue);
    expect(got[1].sender, isNull);
    expect(got[0].chatKind, FileChatKind.group);
    expect(got[0].chat, 'g1');
    // the size read is kept on the entry
    final kept = await s.rawQuery(
      "SELECT size FROM file_index WHERE uid = 'u2' AND slot = 0",
    );
    expect(kept.single['size'], 10);
  });

  test('a file not fetched is listed with no bytes; a removed download '
      'keeps its entry', () async {
    final at = p.join(tmp.path, 'later.zip');
    await db.saveMessage(
      'bob',
      'in',
      '',
      msgUid: 'w1',
      filePath: at,
      fileName: 'later.zip',
    );
    var e = (await all()).single;
    expect(e.path, at);
    expect(e.size, -1);
    expect(e.here, isFalse);
    expect(await all(const FileQuery(hereOnly: true)), isEmpty);
    // it lands: the next read sees it
    File(at).writeAsStringSync('zip!');
    e = (await all()).single;
    expect(e.size, 4);
    expect(e.here, isTrue);
    expect(await db.dropDownload('w1'), at);
    e = (await all()).single;
    expect(e.path, isNull);
    expect(e.size, isNull);
    expect(e.here, isFalse);
  });

  test('a delete, a burn and a cleared chat take their entries', () async {
    for (final (i, u) in ['d1', 'd2', 'd3'].indexed) {
      await db.saveMessage(
        'bob',
        'in',
        'https://a.b/$i',
        msgUid: u,
        filePath: file('$u.txt'),
        fileName: '$u.txt',
        sentAt: 1000 + i,
      );
    }
    await db.saveMessage(
      'carol',
      'out',
      '',
      msgUid: 'c1',
      filePath: file('c1.txt'),
      fileName: 'c1.txt',
      burnAt: DateTime.now().millisecondsSinceEpoch - 1000,
      burnSecs: 5,
    );
    expect(await count(), 7);
    await db.deleteMessage('d1');
    expect(await count(), 5);
    await db.purgeExpired();
    expect(await count(), 4);
    expect(
      await s.rawQuery("SELECT 1 FROM file_index WHERE uid = 'c1'"),
      isEmpty,
    );
    await db.clearConversation('bob');
    expect(await count(), 0);
  });

  test('a timed one not read yet stays out until it is read; one past its '
      'time is out before the sweep', () async {
    await db.saveMessage(
      'bob',
      'in',
      '',
      msgUid: 't1',
      filePath: file('t1.txt'),
      fileName: 't1.txt',
      burnSecs: 30,
    );
    expect(await all(), isEmpty);
    expect(await db.mediaFor('bob'), isEmpty);
    await s.rawUpdate("UPDATE messages SET burn_at = ? WHERE msg_uid = 't1'", [
      DateTime.now().millisecondsSinceEpoch + 60000,
    ]);
    expect(await all(), hasLength(1));
    await s.rawUpdate("UPDATE messages SET burn_at = 1 WHERE msg_uid = 't1'");
    expect(await all(), isEmpty);
  });

  test('a blocked person, a stranger not accepted and a group that is gone '
      'stay out of the library', () async {
    await s.insert('contacts', {
      'halo_id': 'stranger',
      'onion': '',
      'xpub': 'x',
      'first_seen': 1,
      'last_seen': 1,
      'accepted': 0,
    });
    for (final (u, peer, g) in [
      ('b1', 'bob', null),
      ('s1', 'stranger', null),
      ('g1', 'carol', 'g1'),
      ('g2', 'carol', 'gone-group'),
    ]) {
      await db.saveMessage(
        peer,
        'in',
        '',
        msgUid: u,
        groupId: g,
        filePath: file('$u.txt'),
        fileName: '$u.txt',
      );
    }
    expect({for (final e in await all()) e.uid}, {'b1', 'g1'});
    await s.rawUpdate("UPDATE contacts SET blocked = 1 WHERE halo_id = 'bob'");
    expect({for (final e in await all()) e.uid}, {'g1'});
    // in its own chat a stranger's file is listed, as the chat shows it
    expect(await all(const FileQuery(chat: 'stranger')), hasLength(1));
  });

  test('a hidden chat and the decoy keep their entries in their own files, '
      'also for rows moved into the vault attached', () async {
    final vault = await _made(p.join(tmp.path, 'vault.db'));
    final decoy = await _made(p.join(tmp.path, 'decoy.db'));
    final v = _Rows(vault, HaloContainer.vault);
    final d = _Rows(decoy, HaloContainer.decoy);
    try {
      await db.saveMessage(
        'bob',
        'in',
        '',
        msgUid: 'e1',
        filePath: file('everyday.txt'),
        fileName: 'everyday.txt',
      );
      await v.saveMessage(
        'carol',
        'in',
        '',
        msgUid: 'h1',
        filePath: file('hidden.txt'),
        fileName: 'hidden.txt',
      );
      await d.saveMessage(
        'bob',
        'in',
        '',
        msgUid: 'x1',
        filePath: file('decoy.txt'),
        fileName: 'decoy.txt',
      );
      expect([for (final e in await all()) e.uid], ['e1']);
      expect(
        [for (final e in await v.queryFiles(const FileQuery())) e.uid],
        ['h1'],
      );
      expect(
        [for (final e in await d.queryFiles(const FileQuery())) e.uid],
        ['x1'],
      );
      expect(await db.mediaFor('carol'), isEmpty);
      // bob's chat hidden: its rows move into the vault in one go, as
      // vault_life does it, and each file's triggers follow
      await vault.close();
      await s.execute('ATTACH DATABASE ? AS v', [p.join(tmp.path, 'vault.db')]);
      await s.transaction((t) async {
        await t.execute(
          'INSERT INTO v.messages (peer_id, direction, plaintext, sent_at, '
          'msg_uid, file_path, file_name) SELECT peer_id, direction, '
          "plaintext, sent_at, msg_uid, file_path, file_name FROM messages "
          "WHERE peer_id = 'bob' AND group_id IS NULL",
        );
        await t.execute(
          "DELETE FROM main.messages WHERE peer_id = 'bob' AND group_id IS NULL",
        );
      });
      await s.execute('DETACH DATABASE v');
      expect(await all(), isEmpty);
      expect(await count(), 0);
      final back = SqliteMem.open(path: p.join(tmp.path, 'vault.db'))!;
      try {
        final moved = await _Rows(
          back,
          HaloContainer.vault,
        ).queryFiles(const FileQuery());
        expect({for (final e in moved) e.uid}, {'h1', 'e1'});
      } finally {
        await back.close();
      }
    } finally {
      await decoy.close();
    }
  });

  test(
    'an older history is filled in batches and reads as it did before',
    () async {
      // a file from before this version: messages, no index
      await s.execute('DROP TABLE file_index');
      await s.execute('DROP TABLE file_index_meta');
      for (final t in ['file_index_in', 'file_index_up', 'file_index_out']) {
        await s.execute('DROP TRIGGER $t');
      }
      await s.transaction((t) async {
        for (var i = 0; i < 3000; i++) {
          await t.insert('messages', {
            'peer_id': i.isEven ? 'bob' : 'carol',
            'direction': i % 3 == 0 ? 'out' : 'in',
            'plaintext': i % 7 == 0 ? 'see https://x.y/$i' : 'words $i',
            'sent_at': i,
            'written_at': i,
            'msg_uid': 'm$i',
            if (i % 5 == 0) 'media_path': '/m/$i.jpg',
            if (i % 5 == 1) 'file_path': '/f/$i.pdf',
            if (i % 5 == 1) 'file_name': '$i.pdf',
            if (i % 11 == 0) 'burn_secs': 30,
          });
        }
      });
      final before = await db.mediaFor('bob');
      await fileIndexTables(s);
      expect(await fileIndexFill(s), (at: 0, to: 3000));
      // not filled yet: the shared page still reads the messages
      expect(await db.mediaFor('bob'), before);
      // what comes meanwhile is the triggers', and a row gone before the
      // fill reached it is not brought back
      await db.saveMessage(
        'bob',
        'in',
        '',
        msgUid: 'new',
        filePath: '/f/new.txt',
        fileName: 'new.txt',
        sentAt: 5000,
      );
      await s.rawDelete("DELETE FROM messages WHERE msg_uid = 'm5'");
      var batches = 0;
      while (true) {
        final f = await db.fillFileIndex(batch: 500);
        batches++;
        if (f.at >= f.to) break;
      }
      expect(batches, 6);
      final after = await db.mediaFor('bob');
      expect(after.first['msg_uid'], 'new');
      expect(
        [for (final r in after.skip(1)) r['msg_uid']],
        [
          for (final r in before)
            if (r['msg_uid'] != 'm5') r['msg_uid'],
        ],
      );
      expect(
        Sqflite.firstIntValue(
          await s.rawQuery(
            "SELECT COUNT(*) FROM file_index WHERE uid IN ('new', 'm5')",
          ),
        ),
        1,
      );
      // the sizer passes over every entry once, also those it cannot read
      int? next = 0;
      var rounds = 0;
      while (next != null) {
        next = await db.sizeFileIndex(after: next, limit: 300);
        rounds++;
      }
      expect(rounds, greaterThan(1));
      expect(
        await s.rawQuery(
          'SELECT 1 FROM file_index WHERE slot = 0 AND size IS NULL',
        ),
        isEmpty,
      );
    },
  );

  test(
    'a new shape makes the triggers again and fills from the start',
    () async {
      await db.saveMessage(
        'bob',
        'in',
        '',
        msgUid: 'z1',
        filePath: '/f/z.txt',
        fileName: 'z.txt',
      );
      await s.rawUpdate("UPDATE file_index_meta SET v = 0 WHERE k = 'shape'");
      await fileIndexTables(s);
      expect(await count(), 0);
      expect((await fileIndexFill(s))!.to, greaterThan(0));
      await db.fillFileIndex();
      expect(await count(), 1);
    },
  );

  test('a group shares what its thread holds, blocked members left out by '
      'the page', () async {
    await db.saveMessage(
      'bob',
      'in',
      '',
      msgUid: 'gp',
      groupId: 'g1',
      mediaPath: '/m/p.jpg',
      sentAt: 10,
    );
    await db.saveMessage(
      'carol',
      'in',
      '',
      msgUid: 'gf',
      groupId: 'g1',
      filePath: '/f/doc.txt',
      fileName: 'doc.txt',
      sentAt: 20,
    );
    final rows = await db.groupMediaFor('g1');
    expect([for (final r in rows) r['msg_uid']], ['gf', 'gp']);
    expect(rows.first['peer_id'], 'carol');
  });

  group('10k entries', () {
    Future<void> fill() async {
      await s.transaction((t) async {
        for (var i = 0; i < 10000; i++) {
          final group = i % 4 == 0;
          await t.insert('messages', {
            'peer_id': group ? 'carol' : (i.isEven ? 'bob' : 'carol'),
            'group_id': group ? 'g1' : null,
            'direction': i % 3 == 0 ? 'out' : 'in',
            'plaintext': i % 9 == 0 ? 'https://x.y/$i' : '',
            'sent_at': i * 1000,
            'written_at': i * 1000,
            'msg_uid': 'k$i',
            if (i % 5 == 0) 'media_path': '/m/$i.jpg',
            if (i % 5 != 0) 'file_path': '/f/$i',
            if (i % 5 == 1) 'file_name': 'report $i.pdf',
            if (i % 5 == 2) 'file_name': 'clip $i.mp4',
            if (i % 5 == 3) 'file_name': 'voice.ogg',
            if (i % 5 == 4) 'file_name': 'Ünïcode $i.txt',
          });
        }
      });
    }

    // the best of three runs: a busy machine only adds time, so the
    // fastest is the query's own cost
    Future<T> timed<T>(String what, Future<T> Function() run) async {
      late T r;
      var best = 1 << 30;
      for (var i = 0; i < 3; i++) {
        final w = Stopwatch()..start();
        r = await run();
        w.stop();
        if (w.elapsedMilliseconds < best) best = w.elapsedMilliseconds;
      }
      // ignore: avoid_print
      print('$what: $best ms');
      expect(best, lessThan(400), reason: what);
      return r;
    }

    test('page, filter and search fast', () async {
      await fill();
      expect(await count(), greaterThan(11000));
      final first = await timed('newest 60', () => all(const FileQuery()));
      expect(first, hasLength(60));
      expect(first.first.uid, 'k9999');
      final chat = await timed(
        'one chat, files only',
        () => all(
          const FileQuery(
            chatKind: FileChatKind.group,
            chat: 'g1',
            kinds: {FileIndexKind.file},
          ),
        ),
      );
      expect(
        chat.every((e) => e.chat == 'g1' && e.kind == FileIndexKind.file),
        isTrue,
      );
      final named = await timed(
        'name search',
        () => all(const FileQuery(name: 'unicode 99', limit: 100)),
      );
      expect(named.map((e) => e.name), everyElement(startsWith('Ünïcode 99')));
      expect(named, isNotEmpty);
      final none = await timed(
        'name search, no match',
        () => all(const FileQuery(name: 'nothing like it')),
      );
      expect(none, isEmpty);
      await timed('shared page rows of a chat', () => db.mediaFor('bob'));
      await timed('shared page rows of a group', () => db.groupMediaFor('g1'));
      // paging walks every voice note once, in order
      final seen = <String>[];
      FileIndexCursor? after;
      final w = Stopwatch()..start();
      while (true) {
        final page = await db.queryFiles(
          FileQuery(kinds: const {FileIndexKind.voice}, after: after),
        );
        if (page.isEmpty) break;
        seen.addAll([for (final e in page) e.uid!]);
        after = page.last.cursor;
      }
      // ignore: avoid_print
      print('all voice pages: ${w.elapsedMilliseconds} ms');
      expect(seen, hasLength(2000));
      expect(seen.toSet(), hasLength(2000));
    });
  }, skip: skip);
}
