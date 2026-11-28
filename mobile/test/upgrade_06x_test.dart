// SPDX-License-Identifier: GPL-3.0-or-later
// a phone on 0.6.0, 0.6.1, 0.6.2 or 0.6.3 takes this version. each folder
// under fixtures/upgrade_06* was made by that version's own code and engine
// (upgrade_06x/make_06x.sh): its databases, media, catch-up files, key store,
// pin table and backups. here they open as this version opens them: the
// schema ends as a new install's, no row is lost, a second open changes
// nothing, the pins open what they opened, the hidden chats stay behind
// theirs, the decoy shows only its own, no words leave the databases, the
// settings read as they were set and both backups come back. the pin and
// backup checks need the host engine (tool/host_engine.sh), the session
// check the signal library (native/kryfo_signal/build-host.sh)
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/backup.dart';
import 'package:kryfo/carried_settings.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart';
import 'package:kryfo/secure_store.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/translate/settings.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'host_engine.dart';
import 'pin_flow_fakes.dart' show NoBio, StillClock;
import 'pin_key_fakes.dart' show FakeKeys;
import 'signal_ls/shim_lib.dart' show shim;
import 'sqlite_channel.dart';

const _versions = {
  '0.5.3': 'test/fixtures/upgrade_053x',
  '0.6.0': 'test/fixtures/upgrade_060',
  '0.6.1': 'test/fixtures/upgrade_061',
  '0.6.2': 'test/fixtures/upgrade_062',
  '0.6.3': 'test/fixtures/upgrade_063',
};
const _me = 'quiet-maple-harbor';
const _alice = 'amber-otter-lake';
const _bob = 'brisk-cedar-moon';
const _hush = 'hush-pine-rill';
const _calm = 'calm-reed-isle';
const _laptop = 'c0ffee00c0ffee00c0ffee00c0ffee00';
const _oldPc = 'deadbeefdeadbeefdeadbeefdeadbeef';
const _dbs = ['everyday', 'decoy', 'vault'];
// what the folder holds besides the databases: the fixture's own copies of
// what the app keeps, never sidecars of the host's sqlite
const _paths = [('messages', 'media_path'), ('messages', 'file_path')];

class _Engine implements HaloEngine {
  final restored = <(String, String)>[];
  @override
  String restoreIdentity(String ed, String x) {
    restored.add((ed, x));
    return _me;
  }

  @override
  Future<String> wipeHold() async => 'ok';
  @override
  String bridgeLineChecks() => '[]';
  @override
  List<String> builtinBridges(String transport) => const [];
  @override
  dynamic noSuchMethod(Invocation i) => 'ok';
}

class _Fixture {
  _Fixture(this.version, this.dir)
    : expected =
          jsonDecode(File('$dir/expected.json').readAsStringSync())
              as Map<String, dynamic>,
      settings =
          (jsonDecode(File('$dir/settings.json').readAsStringSync()) as Map)
              .cast<String, String>();
  final String version;
  final String dir;
  final Map<String, dynamic> expected;
  final Map<String, String> settings;
  String get vaultKey => (expected['keys'] as Map)['vault'] as String;
  Map<String, String> get pins =>
      (expected['pins'] as Map).cast<String, String>();
  String get oldDocs => expected['docs'] as String;
  List<String> get tree => (expected['tree'] as List).cast<String>();
  // each database under the name the old version gave its file
  String file(String name) => switch (name) {
    'everyday' => 'halo.db',
    'decoy' => tree.contains('k2.db') ? 'k2.db' : 'halo_d.db',
    _ => tree.contains('k3.db') ? 'k3.db' : 'halo_v.db',
  };
  List<String> get markers => (expected['markers'] as List).cast<String>();
}

// the key store and prefs as the old version left them
void _keep(Map<String, String> kept) {
  FlutterSecureStorage.setMockInitialValues({
    for (final e in kept.entries)
      if (!e.key.startsWith('prefs:')) e.key: e.value,
  });
  SharedPreferences.setMockInitialValues({
    for (final e in kept.entries)
      if (e.key.startsWith('prefs:'))
        e.key.substring(6): jsonDecode(e.value) as Object,
  });
}

// what the file holds, as sqlite describes it
Future<Map<String, Object?>> _schema(DatabaseExecutor db) async {
  final out = <String, Object?>{};
  final all = await db.rawQuery(
    "SELECT type, name, tbl_name, sql FROM sqlite_master "
    "WHERE name NOT LIKE 'sqlite_%' ORDER BY name",
  );
  String flat(Object? s) => '${s ?? ''}'.replaceAll(RegExp(r'\s+'), ' ').trim();
  for (final r in all) {
    final name = r['name'] as String;
    switch (r['type']) {
      case 'table':
        final cols = await db.rawQuery("PRAGMA table_info('$name')");
        out['table $name'] = {
          for (final c in cols)
            c['name']:
                '${c['type']} notnull=${c['notnull']} '
                'default=${c['dflt_value']} pk=${c['pk']}',
        };
        final idx = await db.rawQuery("PRAGMA index_list('$name')");
        final keys = <String>[];
        for (final i in idx) {
          final on = await db.rawQuery("PRAGMA index_info('${i['name']}')");
          final cols = [for (final c in on) c['name']].join(',');
          final named = '${i['origin']}' == 'c' ? '${i['name']} ' : '';
          keys.add(
            '$named(${i['origin']}) unique=${i['unique']} '
            'partial=${i['partial']} $cols',
          );
        }
        out['keys $name'] = keys..sort();
      case 'index':
        out['index $name'] = '${r['tbl_name']}: ${flat(r['sql'])}';
      case 'trigger':
        out['trigger $name'] = '${r['tbl_name']}: ${flat(r['sql'])}';
      case 'view':
        out['view $name'] = flat(r['sql']);
    }
  }
  return out;
}

// every row of every table, by the columns given
Future<Map<String, List<String>>> _rows(
  DatabaseExecutor db, {
  Map<String, Set<String>>? only,
}) async {
  final out = <String, List<String>>{};
  final tables = await db.rawQuery(
    "SELECT name FROM sqlite_master WHERE type = 'table' "
    "AND name NOT LIKE 'sqlite_%' ORDER BY name",
  );
  for (final t in tables) {
    final name = t['name'] as String;
    if (only != null && !only.containsKey(name)) continue;
    final cols = only?[name];
    out[name] = [
      for (final r in await db.rawQuery('SELECT * FROM "$name"'))
        jsonEncode({
          for (final e in r.entries)
            if (cols == null || cols.contains(e.key))
              e.key: e.value is Uint8List
                  ? base64Encode(e.value as Uint8List)
                  : e.value,
        }),
    ]..sort();
  }
  return out;
}

Future<Map<String, Set<String>>> _cols(DatabaseExecutor db) async => {
  for (final t in await db.rawQuery(
    "SELECT name FROM sqlite_master WHERE type = 'table' "
    "AND name NOT LIKE 'sqlite_%'",
  ))
    t['name'] as String: {
      for (final c in await db.rawQuery("PRAGMA table_info('${t['name']}')"))
        c['name'] as String,
    },
};

Uint8List _bytes(String hex) => Uint8List.fromList([
  for (var i = 0; i < hex.length; i += 2)
    int.parse(hex.substring(i, i + 2), radix: 16),
]);

// every text a file holds, for the scan: the bytes as utf8, loosely
String _textOf(File f) =>
    utf8.decode(f.readAsBytesSync(), allowMalformed: true);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  final engineThere = loadHostEngine();
  SqliteChannel? sql;
  late Directory docs;
  late _Engine eng;

  // a database file of the fixture as it lay, read and never written, with
  // its paths moved to where this test keeps the folder
  Future<Database> rawOf(String path) =>
      openDatabase(path, readOnly: true, singleInstance: false);

  // the fixture's folder, as the phone left it, under this test's documents.
  // a phone's documents never move: its paths are moved here once, before
  // the app opens anything, and nowhere else
  Future<void> lay(_Fixture f) async {
    final from = Directory('${f.dir}/docs');
    for (final e in from.listSync(recursive: true)) {
      if (e is! File) continue;
      final rel = p.relative(e.path, from: from.path);
      // the databases are kept packed: mostly empty pages
      final gz = rel.endsWith('.db.gz');
      final to = File(
        p.join(docs.path, gz ? rel.substring(0, rel.length - 3) : rel),
      );
      to.parent.createSync(recursive: true);
      if (gz) {
        to.writeAsBytesSync(gzip.decode(e.readAsBytesSync()));
      } else {
        e.copySync(to.path);
      }
    }
    for (final name in _dbs) {
      final path = p.join(docs.path, f.file(name));
      expect(File(path).existsSync(), isTrue, reason: name);
      final db = await openDatabase(path, singleInstance: false);
      for (final (t, c) in _paths) {
        await db.rawUpdate('UPDATE $t SET $c = replace($c, ?, ?)', [
          f.oldDocs,
          docs.path,
        ]);
      }
      await db.close();
    }
  }

  HaloDb dbOf(_Fixture f, String name) => switch (name) {
    'everyday' => HaloDb(),
    'decoy' => HaloDb(HaloContainer.decoy),
    _ => HaloDb.withKey(HaloContainer.vault, f.vaultKey),
  };

  // the app's start: the names from before move first
  Future<HaloDb> start(_Fixture f, String name) async {
    await moveToNumberedNames((await getApplicationDocumentsDirectory()).path);
    return dbOf(f, name);
  }

  setUp(() {
    sql = SqliteChannel.install();
    docs = Directory.systemTemp.createTempSync('upgrade_06x');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    eng = _Engine();
    useEngineForTest(eng);
    restoreRunningForTest = false;
    forgetRestoredHidden();
  });

  tearDown(() {
    sql?.uninstall();
    restoreRunningForTest = false;
    forgetRestoredHidden();
    if (docs.existsSync()) docs.deleteSync(recursive: true);
  });

  bool skip({bool engine = false, bool signal = false}) {
    if (sql == null) {
      markTestSkipped('no sqlite on this host');
      return true;
    }
    if (engine && !engineThere) {
      markTestSkipped('no engine for this host: run tool/host_engine.sh');
      return true;
    }
    if (signal && shim == null) {
      markTestSkipped('no signal library: run build-host.sh');
      return true;
    }
    return false;
  }

  // a new install's schema of each file, made by this onCreate
  final fresh = <String, Map<String, Object?>>{};
  setUpAll(() async {
    final s = SqliteChannel.install();
    if (s == null) return;
    for (final name in _dbs) {
      final d = Directory.systemTemp.createTempSync('upgrade_fresh');
      m.setMockMethodCallHandler(paths, (_) async => d.path);
      FlutterSecureStorage.setMockInitialValues({});
      final db = name == 'vault'
          ? HaloDb.withKey(HaloContainer.vault, '1f' * 32)
          : name == 'decoy'
          ? HaloDb(HaloContainer.decoy)
          : HaloDb();
      if (name == 'decoy') {
        await secureStore.write(key: kDecoyKeyName, value: "x'${'0d' * 32}'");
      }
      fresh[name] = await _schema(await db.open());
      await db.close();
      d.deleteSync(recursive: true);
    }
    s.uninstall();
  });

  // 0.6.4's own folder, put back to an older version which wrote to it
  // (open_newer.sh), and then this version again
  for (final back in ['0.6.0', '0.6.2']) {
    const dir = 'test/fixtures/upgrade_064';
    final on = '$dir/on_${back.replaceAll('.', '')}';
    if (!File('$on/result.json').existsSync()) {
      test(
        '0.6.4 on $back has its fixture',
        () => fail('$on: run open_newer.sh'),
      );
      continue;
    }
    final f = _Fixture('0.6.4', dir);
    group('0.6.4, then $back, then 0.6.4', () {
      setUp(() async {
        if (sql == null) return;
        await lay(f);
        // the databases as the older version left them
        for (final e in Directory('$on/back').listSync()) {
          final name = p.basename(e.path).replaceAll('.gz', '');
          File(
            p.join(docs.path, name),
          ).writeAsBytesSync(gzip.decode((e as File).readAsBytesSync()));
        }
        _keep(f.settings);
      });

      final kept = {
        for (final e in Directory('$on/back').listSync())
          p.basename(e.path).replaceAll('.gz', ''),
      };
      for (final name in _dbs) {
        test('$name opens at 100 as a new install, with what $back wrote, '
            'and a second open changes nothing', () async {
          if (skip()) return;
          if (!kept.contains(f.file(name))) {
            // 0.6.0 looks for the old names and never finds this one
            markTestSkipped('$back never opened the $name file');
            return;
          }
          final db = await start(f, name);
          final raw = await db.open();
          expect(await raw.getVersion(), 100);
          final got = await _schema(raw);
          for (final k in fresh[name]!.keys) {
            expect(got[k], fresh[name]![k], reason: k);
          }
          final words = [
            for (final r in await raw.query('messages')) r['plaintext'],
          ];
          expect(words, contains('written after going back'));
          final rows = await _rows(raw);
          await db.close();
          final from = sql!.said.length;
          final again = await start(f, name);
          final raw2 = await again.open();
          expect(
            sql!.said
                .sublist(from)
                .where(
                  (s) => RegExp(
                    r'^\s*(ALTER|CREATE|UPDATE|INSERT|DELETE|DROP)',
                  ).hasMatch(s),
                ),
            isEmpty,
          );
          expect(await _rows(raw2), rows);
          await again.close();
        });
      }

      test('what $back took away is gone from the files library too', () async {
        if (skip()) return;
        final db = await start(f, 'everyday');
        final raw = await db.open();
        final gone = await raw.query('messages', where: "msg_uid = 'a-6'");
        expect(gone, isEmpty);
        // every entry of the index names a message still there
        final orphans = await raw.rawQuery(
          'SELECT i.uid FROM file_index i LEFT JOIN messages m '
          'ON m.id = i.msg_id WHERE m.id IS NULL',
        );
        expect(orphans, isEmpty);
        final group = [
          for (final r in await raw.query(
            'messages',
            where: 'group_id IS NOT NULL',
          ))
            r['plaintext'],
        ];
        expect(group, contains('group after going back'));
        await db.close();
      });
    });
  }

  for (final MapEntry(key: version, value: dir) in _versions.entries) {
    if (!File('$dir/expected.json').existsSync()) {
      test('$version has its fixture', () => fail('$dir: run make_06x.sh'));
      continue;
    }
    final f = _Fixture(version, dir);

    group(version, () {
      setUp(() async {
        if (sql == null) return;
        await lay(f);
        _keep(f.settings);
      });

      test('the folder holds what $version wrote', () async {
        if (skip()) return;
        expect(f.expected['version'], version);
        expect(f.expected['schema'], {'0.5.3': 85, '0.6.0': 96}[version] ?? 98);
        final old = await rawOf(p.join(docs.path, 'halo.db'));
        expect(await old.getVersion(), f.expected['schema']);
        final n = await old.rawQuery('SELECT COUNT(*) AS n FROM messages');
        expect(n.first['n'], greaterThanOrEqualTo(16));
        await old.close();
        // each file holds its own words, so no check below passes empty
        const own = {
          'everyday': ['first words', 'a reply, edited', 'met at the station'],
          'decoy': ['decoy small talk'],
          'vault': ['only here'],
        };
        for (final name in _dbs) {
          final db = await rawOf(p.join(docs.path, f.file(name)));
          final rows = jsonEncode(await _rows(db));
          await db.close();
          for (final w in own[name]!) {
            expect(rows, contains(w), reason: '$name $w');
          }
        }
      });

      for (final name in _dbs) {
        test('$name opens at 100 with every table, column, index and trigger '
            'of a new install', () async {
          if (skip()) return;
          final db = await start(f, name);
          final raw = await db.open();
          expect(await raw.getVersion(), 100);
          final got = await _schema(raw);
          for (final k in fresh[name]!.keys) {
            expect(got[k], fresh[name]![k], reason: k);
          }
          await db.close();
        });

        test('$name loses no row and no value', () async {
          if (skip()) return;
          final old = await rawOf(p.join(docs.path, f.file(name)));
          final cols = await _cols(old);
          final before = await _rows(old);
          await old.close();
          final db = await start(f, name);
          final after = await _rows(await db.open(), only: cols);
          // the one change an open makes: folders named by number, rows
          // and files moved together (media_names.dart)
          String moved(String row) => row
              .replaceAll('/media_v/', '/media_k3/')
              .replaceAll('/media_d/', '/media_k2/');
          for (final t in before.keys) {
            expect(
              after[t],
              [for (final r in before[t]!) moved(r)]..sort(),
              reason: t,
            );
          }
          await db.close();
        });

        test('$name: the request counts start from the rows it holds, a '
            'stranger\'s only while not taken in, ours only while not '
            'answered', () async {
          if (skip()) return;
          // a request each way, as $version left them: three from a
          // stranger, two of ours to someone who never answered. and a
          // chat they answered, five of ours in it
          final old = await openDatabase(
            p.join(docs.path, f.file(name)),
            singleInstance: false,
          );
          for (final (id, acc, back) in [
            ('stranger-wrote-three', 0, 0),
            ('we-wrote-two', 1, 0),
            ('they-answered', 1, 1),
          ]) {
            await old.insert('contacts', {
              'halo_id': id,
              'onion': '',
              'xpub': '',
              'first_seen': 1,
              'last_seen': 1,
              'accepted': acc,
              'back_paired': back,
            });
          }
          await old.insert('messages', {
            'peer_id': 'they-answered',
            'direction': 'in',
            'plaintext': 'hey',
            'sent_at': 1,
          });
          for (var i = 0; i < 5; i++) {
            await old.insert('messages', {
              'peer_id': 'they-answered',
              'direction': 'out',
              'plaintext': 'hey $i',
              'sent_at': 2 + i,
            });
          }
          for (var i = 0; i < 3; i++) {
            await old.insert('messages', {
              'peer_id': 'stranger-wrote-three',
              'direction': 'in',
              'plaintext': 'hi $i',
              'sent_at': i,
            });
          }
          for (var i = 0; i < 2; i++) {
            await old.insert('messages', {
              'peer_id': 'we-wrote-two',
              'direction': 'out',
              'plaintext': 'hello $i',
              'sent_at': i,
            });
          }
          await old.close();
          final db = await start(f, name);
          final raw = await db.open();
          Future<int> n(String id, String dir) async => Sqflite.firstIntValue(
            await raw.rawQuery(
              'SELECT COUNT(*) FROM messages WHERE peer_id = ? AND '
              'group_id IS NULL AND direction = ?',
              [id, dir],
            ),
          )!;
          final rows = await raw.query('contacts');
          expect(rows.length, greaterThanOrEqualTo(3));
          for (final r in rows) {
            final id = r['halo_id'] as String;
            final pending = r['back_paired'] != 1 && await n(id, 'in') == 0;
            expect(
              r['req_sent'],
              pending ? (await n(id, 'out')).clamp(0, 5) : 0,
              reason: id,
            );
            expect(
              r['req_recv'],
              r['accepted'] == 0 ? await n(id, 'in') : 0,
              reason: id,
            );
          }
          expect(await db.requestsFrom('stranger-wrote-three'), 3);
          expect(await db.countMessagesTo('we-wrote-two'), 2);
          expect(
            (await raw.query(
              'contacts',
              where: "halo_id = 'they-answered'",
            )).single['req_sent'],
            0,
          );
          // and a delete after the upgrade gives none back
          await raw.delete(
            'messages',
            where: 'peer_id IN (?, ?)',
            whereArgs: ['stranger-wrote-three', 'we-wrote-two'],
          );
          expect(await db.requestsFrom('stranger-wrote-three'), 3);
          expect(await db.countMessagesTo('we-wrote-two'), 2);
          await db.close();
        });

        test('$name: a second open changes nothing', () async {
          if (skip()) return;
          final db = await start(f, name);
          final first = await db.open();
          final schema = await _schema(first);
          final rows = await _rows(first);
          await db.close();
          final from = sql!.said.length;
          final again = await start(f, name);
          final raw = await again.open();
          final said = sql!.said.sublist(from);
          expect(await raw.getVersion(), 100);
          expect(
            said.where(
              (s) => RegExp(
                r'^\s*(ALTER|CREATE|UPDATE|INSERT|DELETE|DROP|REPLACE)',
              ).hasMatch(s),
            ),
            isEmpty,
          );
          expect(await _schema(raw), schema);
          expect(await _rows(raw), rows);
          await again.close();
        });
      }

      test('every chat reads back as $version showed it', () async {
        if (skip()) return;
        final db = await start(f, 'everyday');
        await db.open();
        final id = (await db.loadIdentity())!;
        expect(id['id'], _me);
        expect(id['x_priv'], (f.expected['me'] as Map)['x_priv']);
        expect((await db.getContact(_alice))!['nickname'], 'Alice');
        expect((await db.getContact(_bob))!['nickname'], 'Bobby 🧗 Ünal');
        final alice = {
          for (final r in await db.messagesFor(_alice))
            r['msg_uid'] as String: r,
        };
        expect(alice.keys, containsAll(['a-1', 'a-3', 'a-6', 'a-7', 'a-8']));
        expect(alice.keys, isNot(contains('a-11')));
        expect(alice.keys, isNot(contains('a-12')));
        expect(alice['a-3']!['plaintext'], 'a reply, edited');
        expect(alice['a-1']!['pinned'], 1);
        // each file a message names is there, with the bytes it had
        for (final uid in ['a-6', 'a-7', 'a-8']) {
          final r = alice[uid]!;
          final path = (r['media_path'] ?? r['file_path']) as String;
          expect(File(path).existsSync(), isTrue, reason: '$uid $path');
          expect(p.isWithin(docs.path, path), isTrue, reason: path);
        }
        expect(
          File(alice['a-6']!['media_path'] as String).readAsBytesSync(),
          File('test/fixtures/photo_512.jpg').readAsBytesSync(),
        );
        final raw = await db.open();
        final reacts = await raw.query('reactions', orderBy: 'msg_uid');
        expect([for (final r in reacts) r['emoji']], containsAll(['👍', '❤']));
        final groups = await db.loadGroups();
        expect([for (final g in groups) g['name']], contains('Climbing'));
        expect((await db.rooms()).single['name'], 'Night shift');
        // 0.5.3 had no linked computers and no translation
        if (version == '0.5.3') return db.close();
        // the computers: one linked, one taken off, as they were
        final devs = {
          for (final r in await raw.query('own_devices')) r['uid'] as String: r,
        };
        expect(devs[_laptop]!['name'], 'Work laptop');
        expect(devs[_laptop]!['removed_at'], isNull);
        expect(devs[_oldPc]!['removed_at'], 1762500000000);
        // translation as it was set
        final tr = DbTranslateStore(db.open);
        final t = await tr.load();
        expect(t.mine, ['de']);
        expect(t.target, 'en');
        expect(t.wifiOnly, isFalse);
        expect(t.never, ['fr']);
        expect(await tr.chatAuto(_alice), isTrue);
        expect(await tr.barHidden(_bob), isTrue);
        expect((await tr.kept(_alice))['a-2']?.text, 'hallo zurück');
        await db.close();
      });

      test('the settings read as $version set them', () async {
        if (skip()) return;
        final c = await readCarriedSettings(HaloContainer.everyday);
        expect(c[Carried.route], 'balanced');
        expect(c[Carried.delivery], 'checkins');
        expect(c[Carried.language], 'de');
        expect(c[Carried.accent], 'purple');
        expect(c[Carried.light], isTrue);
        expect(c[Carried.voice], isTrue);
        expect(c[Carried.typing], isFalse);
        expect(c[Carried.shield], isFalse);
        // setting a pin hides previews on its own: what the old version
        // left is what reads here
        expect(
          c[Carried.previewsHidden],
          f.settings['prefs:notif_hide_content'] != 'false',
        );
        expect(c[Carried.intros], isFalse);
        final s = await secureStore.readAll();
        expect(s['fc_counter'], '9');
        expect(jsonDecode(s['peer_fc']!), {_alice: 4, _bob: 2, _hush: 1});
        expect(s['my_handle'], 'quietmaple');
        expect(s['d.my_handle'], 'stillfern');
        expect(
          await catchUpAnchors(docs.path),
          (f.expected['anchors'] as Map).map(
            (k, v) => MapEntry(k as String, int.parse(v as String)),
          ),
        );
      });

      test(
        'the start reads the route as $version left it, twice the same',
        () async {
          if (skip()) return;
          final a = AppState();
          await a.loadSendMode();
          expect(a.sendMode, 'balanced');
          final kept = await secureStore.readAll();
          expect(kept['send_mode'], 'balanced');
          // relay before 0.6 hears of the merge once; a 0.6 phone saw it
          expect(
            kept['route_merge_note'],
            version == '0.5.3' ? 'due' : f.settings['route_merge_note'],
          );
          final b = AppState();
          await b.loadSendMode();
          expect(b.sendMode, 'balanced');
          expect(await secureStore.readAll(), kept);
          // no words of any chat in the key store or the prefs
          final prefs = await SharedPreferences.getInstance();
          final all = jsonEncode({
            ...kept,
            for (final k in prefs.getKeys()) k: '${prefs.get(k)}',
          });
          for (final w in f.markers) {
            expect(all, isNot(contains(w)), reason: w);
          }
        },
      );

      test(
        'the pins open what they opened on $version, and only that',
        () async {
          if (skip(engine: true)) return;
          LockState lock() => LockState(
            engine: FfiPinEngine(),
            clock: StillClock(),
            bio: NoBio(),
            revealAfter: Duration.zero,
          );
          // the app's start moves the names from before first
          await moveToNumberedNames(docs.path);
          // the app has the decoy's session up by the time a pin is typed
          decoyReady = true;
          addTearDown(() => decoyReady = false);
          final s = lock();
          await s.load();
          expect(s.enabled, isTrue);
          expect(s.decoySet, isTrue);
          final got = <(PinResult, String?)>[];
          s.onOutcome = (r, {vaultKey}) async => got.add((r, vaultKey));
          expect(await s.verifyPin('9999'), PinResult.invalid);
          expect(await s.verifyPin(f.pins['app']!), PinResult.normal);
          expect(await s.verifyPin(f.pins['decoy']!), PinResult.decoy);
          expect(await s.verifyPin(f.pins['vault']!), PinResult.vault);
          expect(got.map((g) => g.$1), [
            PinResult.normal,
            PinResult.decoy,
            PinResult.vault,
          ]);
          // only the hidden chats' pin hands out their key
          expect(got[0].$2, isNull);
          expect(got[1].$2, isNull);
          expect(got[2].$2, f.vaultKey);
          // and nothing in storage says it
          final st = await secureStore.readAll();
          for (final e in st.entries) {
            expect(
              e.value.toLowerCase(),
              isNot(contains(f.vaultKey)),
              reason: e.key,
            );
          }
          // the vault opens on that key, and holds its chat
          final vault = HaloDb.withKey(HaloContainer.vault, got[2].$2!);
          await vault.open();
          expect([
            for (final r in await vault.messagesFor(_hush)) r['plaintext'],
          ], containsAll(['only here', 'and back']));
          await vault.close();
        },
      );

      test(
        'on a phone with a pin key the $version table moves under it, '
        'and every pin still opens what it opened, after a start too',
        () async {
          if (skip(engine: true)) return;
          await moveToNumberedNames(docs.path);
          decoyReady = true;
          addTearDown(() => decoyReady = false);
          final keys = FakeKeys();
          Future<List<(PinResult, String?)>> round() async {
            final s = LockState(
              engine: FfiPinEngine(),
              clock: StillClock(),
              bio: NoBio(),
              keys: keys,
              revealAfter: Duration.zero,
            );
            await s.load();
            final got = <(PinResult, String?)>[];
            s.onOutcome = (r, {vaultKey}) async => got.add((r, vaultKey));
            expect(await s.verifyPin('9999'), PinResult.invalid);
            for (final pin in ['app', 'decoy', 'vault']) {
              await s.verifyPin(f.pins[pin]!);
            }
            // a move under the key runs after the screen opens
            await Future<void>.delayed(const Duration(milliseconds: 300));
            return got;
          }

          final want = [
            (PinResult.normal, null),
            (PinResult.decoy, null),
            (PinResult.vault, f.vaultKey),
          ];
          expect(await round(), want);
          final table =
              jsonDecode((await secureStore.read(key: 'halo.lock.table'))!)
                  as Map;
          // the entries went under the pin key as they opened
          expect(table['v'], 3);
          expect(await round(), want);
          // what moved stays moved, and the next start reads it the same
          final again =
              jsonDecode((await secureStore.read(key: 'halo.lock.table'))!)
                  as Map;
          expect(again['v'], table['v']);
        },
      );

      test('nothing of the hidden chats or the everyday side shows where it '
          'should not', () async {
        if (skip()) return;
        Future<String> dump(String name) async {
          final db = await start(f, name);
          final rows = await _rows(await db.open());
          await db.close();
          return jsonEncode(rows);
        }

        final everyday = await dump('everyday');
        final decoy = await dump('decoy');
        // the everyday file names the hidden chat only in its routing card
        expect(everyday, isNot(contains('only here')));
        expect(everyday, isNot(contains('and back')));
        // the decoy holds none of the everyday side
        for (final w in [
          'first words',
          'Alice',
          'Climbing',
          _alice,
          _me,
          'Work laptop',
        ]) {
          expect(decoy, isNot(contains(w)), reason: w);
        }
        expect(decoy, contains('decoy small talk'));
        expect(decoy, contains(_calm));
        // the decoy's own key store slice holds no everyday handle
        final st = await secureStore.readAll();
        expect(st['d.my_handle'], isNot(st['my_handle']));
      });

      test('no words leave the databases on $version or after', () async {
        if (skip()) return;
        // what the old version left outside its databases: no message words
        Map<String, String> outside() => {
          for (final e in docs.listSync(recursive: true))
            if (e is File &&
                !RegExp(r'\.db(-wal|-shm|-journal)?$').hasMatch(e.path))
              p.relative(e.path, from: docs.path): _textOf(e),
        };
        final before = outside();
        for (final name in _dbs) {
          final db = await start(f, name);
          await db.open();
          await db.close();
        }
        final after = outside();
        for (final MapEntry(:key, :value) in after.entries) {
          for (final w in f.markers) {
            expect(value, isNot(contains(w)), reason: '$key holds "$w"');
          }
        }
        // every file the open added, by name: a database's own, or one the
        // app is known to make
        String moved(String k) => k
            .replaceFirst(RegExp(r'^media_v/'), 'media_k3/')
            .replaceFirst(RegExp(r'^media_d/'), 'media_k2/');
        final added = after.keys.toSet().difference({
          for (final k in before.keys) moved(k),
        });
        expect(added, isEmpty, reason: '$added');
      });

      test('a message sent before the update still opens', () async {
        // 0.5.3's sessions: upgrade_053_test.dart
        if (version == '0.5.3') return;
        if (skip(signal: true)) return;
        final db = await start(f, 'everyday');
        final raw = await db.open();
        final me = f.expected['me'] as Map;
        final s = SignalSession(shim);
        await s.bootstrap(
          database: raw,
          xPubBytes: _bytes(me['x_pub'] as String),
          xPrivBytes: _bytes(me['x_priv'] as String),
        );
        final w = base64Decode(f.expected['in_flight'] as String);
        final plain = await s.open(
          _alice,
          w[0],
          Uint8List.fromList(w.sublist(1)),
        );
        expect(utf8.decode(plain), contains('sent before the update'));
        // and the chat goes on from here
        expect(await s.encryptTo(_alice, 'after the update'), isNotEmpty);
        await db.close();
      });

      for (final hidden in [false, true]) {
        final name = hidden ? 'hidden.backup' : 'everyday.backup';
        test('$name made by $version comes back whole', () async {
          if (skip(engine: true)) return;
          if (!File('$dir/$name').existsSync()) {
            // 0.6.1 and 0.6.3 write backups as 0.6.2 does: theirs are
            // checked when make_06x.sh runs, not kept here
            markTestSkipped('no $name kept for $version');
            return;
          }
          // a phone of this version with an identity of its own and a pin
          for (final e in docs.listSync()) {
            e.deleteSync(recursive: true);
          }
          FlutterSecureStorage.setMockInitialValues({
            'onboarding_done': 'true',
            'my_handle': 'otherphone',
          });
          SharedPreferences.setMockInitialValues({});
          final own = HaloDb();
          await own.saveIdentity('other-phone-one', 'aa' * 32, 'bb' * 32);
          useDatabasesForTest(own, Session(own));
          final lock = LockState(
            engine: FfiPinEngine(),
            clock: StillClock(),
            bio: NoBio(),
            revealAfter: Duration.zero,
          );
          await lock.load();
          expect(await lock.setupPin('1357'), isTrue);
          final at = p.join(docs.path, 'incoming', name);
          File(at).parent.createSync(recursive: true);
          File('$dir/$name').copySync(at);
          final peek = await inspectBackupFile(
            at,
            f.expected['passphrase'] as String,
          );
          expect(peek.haloId, _me);
          expect(peek.hiddenChats, hidden ? 1 : isNull);
          await restoreBackupFile(
            at,
            f.expected['passphrase'] as String,
            own: own,
            lock: lock,
          );
          final restart = HaloDb();
          useDatabasesForTest(restart, Session(restart));
          final raw = await restart.open();
          expect(await raw.getVersion(), 100);
          expect((await restart.loadIdentity())!['id'], _me);
          expect(eng.restored, hasLength(1));
          expect((await restart.getContact(_alice))!['nickname'], 'Alice');
          final msgs = {
            for (final r in await restart.messagesFor(_alice))
              r['msg_uid'] as String: r,
          };
          expect(msgs['a-3']!['plaintext'], 'a reply, edited');
          // the photo lands in this phone's folder, and its row names it
          // there: the backup came from another documents folder
          final photo = msgs['a-6']!['media_path'] as String;
          expect(p.dirname(photo), p.join(docs.path, 'media'));
          expect(
            File(photo).readAsBytesSync(),
            File('test/fixtures/photo_512.jpg').readAsBytesSync(),
          );
          final s = await secureStore.readAll();
          expect(s['my_handle'], 'quietmaple');
          expect(s['fc_counter'], '9');
          final c = await readCarriedSettings(HaloContainer.everyday);
          expect(c[Carried.route], 'balanced');
          // only a file with the hidden chats carries how far each address
          // read: without them every relay is read whole (backup.dart)
          expect(
            await catchUpAnchors(docs.path),
            hidden
                ? (f.expected['anchors'] as Map).map(
                    (k, v) => MapEntry(k as String, int.parse(v as String)),
                  )
                : isEmpty,
          );
          // nothing of the restore is left in the clear beside the databases:
          // the picked copy and the stage are no place for words
          for (final e in docs.listSync(recursive: true)) {
            if (e is! File || e.path == at) continue;
            final db = RegExp(r'\.db(-wal|-shm|-journal)?$');
            if (db.hasMatch(e.path)) continue;
            final text = _textOf(e);
            for (final w in f.markers) {
              expect(text, isNot(contains(w)), reason: '${e.path} holds "$w"');
            }
          }
          // the hidden chats wait for a pin of their own, then open with it
          expect(restoredHidden, hidden);
          if (hidden) {
            expect(await sealRestoredHidden(lock, '864200'), isTrue);
            String? key;
            lock.onOutcome = (r, {vaultKey}) async => key = vaultKey;
            expect(await lock.verifyPin('1357'), PinResult.normal);
            expect(key, isNull);
            expect(await lock.verifyPin('864200'), PinResult.vault);
            final vault = HaloDb.withKey(HaloContainer.vault, key!);
            await vault.open();
            expect([
              for (final r in await vault.messagesFor(_hush)) r['plaintext'],
            ], containsAll(['only here', 'and back']));
            // and the hidden chat's photo row names this phone's folder
            final held = [
              for (final r in await vault.messagesFor(_hush))
                if ((r['media_path'] ?? r['file_path']) case final String f) f,
            ];
            expect(held, isNotEmpty);
            for (final f in held) {
              expect(p.isWithin(docs.path, f), isTrue, reason: f);
              expect(File(f).existsSync(), isTrue, reason: f);
            }
            await vault.close();
          } else {
            expect(
              File(await HaloContainer.vault.dbPath()).existsSync(),
              isFalse,
            );
          }
          await restart.close();
        });
      }
    });
  }
}
