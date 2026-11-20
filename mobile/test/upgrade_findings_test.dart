// SPDX-License-Identifier: GPL-3.0-or-later
// what the upgrade checks (upgrade_06x_test.dart) found and left open: each
// test here fails until its fix lands. needs the host engine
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
      // what 0.6.0's start leaves: an empty decoy file of its own
      final stale = await openDatabase(p.join(docs.path, 'halo_d.db'));
      await stale.execute('CREATE TABLE messages (plaintext TEXT)');
      await stale.close();
      FlutterSecureStorage.setMockInitialValues({
        'halo.k2.key': "x'${'0d' * 32}'",
        'halo.d.key': "x'${'0e' * 32}'",
      });
      await moveToNumberedNames(docs.path);
      final db = await openDatabase(
        p.join(docs.path, 'k2.db'),
        readOnly: true,
        singleInstance: false,
      );
      final words = [
        for (final r in await db.query('messages')) r['plaintext'],
      ];
      await db.close();
      expect(words, contains('decoy small talk'));
      // and the key it opens with stays
      expect(await secureStore.read(key: 'halo.k2.key'), "x'${'0d' * 32}'");
    },
  );
}
