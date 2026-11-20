// SPDX-License-Identifier: GPL-3.0-or-later
// what the upgrade checks (upgrade_06x_test.dart) found, each kept as a
// test once its fix landed. needs the host engine
// (tool/host_engine.sh)
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/backup.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart';
import 'package:kryfo/secure_store.dart';
import 'package:kryfo/session.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'host_engine.dart';
import 'pin_flow_fakes.dart' show NoBio, StillClock;
import 'sqlite_channel.dart';

const _fixture = 'test/fixtures/upgrade_062';
const _pass = 'test backup 06x';
const _alice = 'amber-otter-lake';

class _Engine implements HaloEngine {
  @override
  String restoreIdentity(String ed, String x) => 'quiet-maple-harbor';
  @override
  Future<String> wipeHold() async => 'ok';
  @override
  dynamic noSuchMethod(Invocation i) => 'ok';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  final engineThere = loadHostEngine();
  SqliteChannel? sql;
  late Directory docs;

  setUp(() {
    sql = SqliteChannel.install();
    docs = Directory.systemTemp.createTempSync('upgrade_findings');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    useEngineForTest(_Engine());
    restoreRunningForTest = false;
  });

  tearDown(() {
    sql?.uninstall();
    restoreRunningForTest = false;
    if (docs.existsSync()) docs.deleteSync(recursive: true);
  });

  // a backup restored where the documents folder has another path than on
  // the phone that made it: a second android user or work profile, or a
  // computer. the files land here, the rows still name the old folder, so
  // every photo, voice note and file of the restore shows as missing
  test(
    'U1: a restored photo row names a file in this phone\'s folder',
    () async {
      if (sql == null || !engineThere) {
        markTestSkipped('needs sqlite and the host engine');
        return;
      }
      FlutterSecureStorage.setMockInitialValues({'onboarding_done': 'true'});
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
      final at = p.join(docs.path, 'incoming', 'everyday.backup');
      File(at).parent.createSync(recursive: true);
      File('$_fixture/everyday.backup').copySync(at);
      await restoreBackupFile(at, _pass, own: own, lock: lock);
      final restart = HaloDb();
      useDatabasesForTest(restart, Session(restart));
      final rows = {
        for (final r in await restart.messagesFor(_alice))
          r['msg_uid'] as String: r,
      };
      for (final uid in ['a-6', 'a-7', 'a-8']) {
        final path =
            (rows[uid]!['media_path'] ?? rows[uid]!['file_path']) as String;
        expect(p.isWithin(docs.path, path), isTrue, reason: '$uid: $path');
        expect(File(path).existsSync(), isTrue, reason: '$uid: $path');
      }
      await restart.close();
    },
  );

  // a phone on 0.6.1 or later put back to 0.6.0: 0.6.0 knows the decoy
  // only as halo_d.db under halo.d.key, finds neither, and makes both anew
  // at its start. back on this version the start moves halo_d.db over
  // k2.db, and the decoy's chats are gone without a word
  test(
    'U2: a halo_d.db left by an older version never replaces k2.db',
    () async {
      if (sql == null) {
        markTestSkipped('needs sqlite');
        return;
      }
      const dir = 'test/fixtures/upgrade_064/docs';
      File(
        p.join(docs.path, 'k2.db'),
      ).writeAsBytesSync(gzip.decode(File('$dir/k2.db.gz').readAsBytesSync()));
      // what 0.6.0's start leaves: an empty decoy file of its own, its
      // tables and no identity, and an empty journal beside it
      final stale = await openDatabase(p.join(docs.path, 'halo_d.db'));
      await stale.execute('CREATE TABLE identity (id TEXT PRIMARY KEY)');
      await stale.execute('CREATE TABLE messages (plaintext TEXT)');
      await stale.close();
      File(p.join(docs.path, 'halo_d.db-journal')).writeAsBytesSync([0]);
      FlutterSecureStorage.setMockInitialValues({
        'halo.k2.key': "x'${'0d' * 32}'",
        'halo.d.key': "x'${'0e' * 32}'",
      });
      // and every start after
      await moveToNumberedNames(docs.path);
      await moveToNumberedNames(docs.path);
      expect(
        await _words(p.join(docs.path, 'k2.db')),
        contains('decoy small talk'),
      );
      expect(File(p.join(docs.path, 'k2.db-journal')).existsSync(), isFalse);
      // and the key it opens with stays; the empty one went with its file
      expect(await secureStore.read(key: 'halo.k2.key'), "x'${'0d' * 32}'");
      expect(await secureStore.read(key: 'halo.d.key'), isNull);
      for (final n in ['halo_d.db', 'halo_d.db-journal']) {
        expect(File(p.join(docs.path, n)).existsSync(), isFalse, reason: n);
      }
    },
  );

  // the other way round: no decoy on this version (k2.db only holds its
  // place), one made on 0.6.0. back here that one is the decoy
  test(
    'U2: a decoy made on an older version takes the place holder\'s name',
    () async {
      if (sql == null) {
        markTestSkipped('needs sqlite');
        return;
      }
      File(p.join(docs.path, 'k2.db')).writeAsBytesSync(List.filled(8192, 7));
      final made = await openDatabase(p.join(docs.path, 'halo_d.db'));
      await made.execute('CREATE TABLE identity (id TEXT PRIMARY KEY)');
      await made.execute('CREATE TABLE messages (plaintext TEXT)');
      await made.insert('identity', {'id': 'quiet-one'});
      await made.insert('messages', {'plaintext': 'made on the old one'});
      await made.close();
      FlutterSecureStorage.setMockInitialValues({
        'halo.k2.key': "x'${'0d' * 32}'",
        'halo.d.key': "x'${'0e' * 32}'",
      });
      await moveToNumberedNames(docs.path);
      await moveToNumberedNames(docs.path);
      expect(await _words(p.join(docs.path, 'k2.db')), ['made on the old one']);
      expect(File(p.join(docs.path, 'halo_d.db')).existsSync(), isFalse);
      expect(await secureStore.read(key: 'halo.k2.key'), "x'${'0e' * 32}'");
      expect(await secureStore.read(key: 'halo.d.key'), isNull);
    },
  );

  // the decoy's key missing: nothing shows which file is the decoy, and
  // nothing goes
  test('U2: a decoy with no key of its own is left as it is', () async {
    if (sql == null) {
      markTestSkipped('needs sqlite');
      return;
    }
    const dir = 'test/fixtures/upgrade_064/docs';
    File(
      p.join(docs.path, 'k2.db'),
    ).writeAsBytesSync(gzip.decode(File('$dir/k2.db.gz').readAsBytesSync()));
    final stale = await openDatabase(p.join(docs.path, 'halo_d.db'));
    await stale.execute('CREATE TABLE identity (id TEXT PRIMARY KEY)');
    await stale.close();
    FlutterSecureStorage.setMockInitialValues({
      'halo.d.key': "x'${'0e' * 32}'",
    });
    await moveToNumberedNames(docs.path);
    await moveToNumberedNames(docs.path);
    expect(
      await _words(p.join(docs.path, 'k2.db')),
      contains('decoy small talk'),
    );
    expect(File(p.join(docs.path, 'halo_d.db')).existsSync(), isTrue);
    expect(await secureStore.read(key: 'halo.d.key'), "x'${'0e' * 32}'");
  });

  // 0.6.0 writes its key before its file: a stop between leaves a key under
  // the old name and no file. the numbered decoy's own key stays
  test('U2: a key left without its file never replaces the decoy\'s', () async {
    if (sql == null) {
      markTestSkipped('needs sqlite');
      return;
    }
    const dir = 'test/fixtures/upgrade_064/docs';
    File(
      p.join(docs.path, 'k2.db'),
    ).writeAsBytesSync(gzip.decode(File('$dir/k2.db.gz').readAsBytesSync()));
    FlutterSecureStorage.setMockInitialValues({
      'halo.k2.key': "x'${'0d' * 32}'",
      'halo.d.key': "x'${'0e' * 32}'",
    });
    await moveToNumberedNames(docs.path);
    await moveToNumberedNames(docs.path);
    expect(await secureStore.read(key: 'halo.k2.key'), "x'${'0d' * 32}'");
    expect(await secureStore.read(key: 'halo.d.key'), isNull);
  });

  // a decoy under both names, each with an identity: nothing is replaced,
  // and taking the decoy away takes both
  test('U2: two decoys both stay until the decoy goes', () async {
    if (sql == null) {
      markTestSkipped('needs sqlite');
      return;
    }
    for (final (n, w) in [('k2.db', 'new'), ('halo_d.db', 'old')]) {
      final d = await openDatabase(p.join(docs.path, n));
      await d.execute('CREATE TABLE identity (id TEXT PRIMARY KEY)');
      await d.execute('CREATE TABLE messages (plaintext TEXT)');
      await d.insert('identity', {'id': w});
      await d.insert('messages', {'plaintext': w});
      await d.close();
    }
    FlutterSecureStorage.setMockInitialValues({
      'halo.k2.key': "x'${'0d' * 32}'",
      'halo.d.key': "x'${'0e' * 32}'",
    });
    await moveToNumberedNames(docs.path);
    await moveToNumberedNames(docs.path);
    expect(await _words(p.join(docs.path, 'k2.db')), ['new']);
    expect(await _words(p.join(docs.path, 'halo_d.db')), ['old']);
    expect(await secureStore.read(key: 'halo.k2.key'), "x'${'0d' * 32}'");
    expect(await secureStore.read(key: 'halo.d.key'), "x'${'0e' * 32}'");
    await HaloContainer.decoy.wipeFiles();
    for (final n in ['k2.db', 'halo_d.db']) {
      expect(File(p.join(docs.path, n)).existsSync(), isFalse, reason: n);
    }
    expect(await secureStore.read(key: 'halo.d.key'), isNull);
  });

  // hidden chats made anew on 0.6.0 (its setup clears the entry the
  // numbered file opened with): they wait under the old name until their
  // pin, and then the file the key opens is the one kept
  test('U2: hidden chats under both names are settled by their key', () async {
    if (sql == null) {
      markTestSkipped('needs sqlite');
      return;
    }
    final k3 = p.join(docs.path, 'k3.db');
    File(k3).writeAsBytesSync(List.filled(8192, 7));
    final made = await openDatabase(p.join(docs.path, 'halo_v.db'));
    await made.execute('CREATE TABLE messages (plaintext TEXT)');
    await made.insert('messages', {'plaintext': 'hidden on the old one'});
    await made.close();
    FlutterSecureStorage.setMockInitialValues({});
    await moveToNumberedNames(docs.path);
    expect(File(k3).readAsBytesSync().first, 7);
    expect(File(p.join(docs.path, 'halo_v.db')).existsSync(), isTrue);
    await settleOldName(HaloContainer.vault, "x'${'0f' * 32}'");
    expect(await _words(k3), ['hidden on the old one']);
    expect(File(p.join(docs.path, 'halo_v.db')).existsSync(), isFalse);
    // a numbered file that opens stays, the other waits for the vault to go
    final again = await openDatabase(p.join(docs.path, 'halo_v.db'));
    await again.execute('CREATE TABLE messages (plaintext TEXT)');
    await again.close();
    await settleOldName(HaloContainer.vault, "x'${'0f' * 32}'");
    expect(await _words(k3), ['hidden on the old one']);
    await HaloContainer.vault.wipeFiles();
    expect(File(p.join(docs.path, 'halo_v.db')).existsSync(), isFalse);
  });
}

Future<List<Object?>> _words(String path) async {
  final db = await openDatabase(path, readOnly: true, singleInstance: false);
  try {
    return [for (final r in await db.query('messages')) r['plaintext']];
  } finally {
    await db.close();
  }
}
