// SPDX-License-Identifier: GPL-3.0-or-later
// what an older version does with the files of this one (open_newer.sh):
// a phone put back from 0.6.4 to that version, and a 0.6.4 backup taken to
// a phone still on it. it runs inside the older checkout with its own
// engine, opens the 0.6.4 folder, writes to it as a user would, and says
// what happened in result.json; the files it leaves go to back/ for the
// return to 0.6.4 (upgrade_06x_test.dart)
import 'dart:convert';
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

const _alice = 'amber-otter-lake';
const _hush = 'hush-pine-rill';
const _dbs = ['everyday', 'decoy', 'vault'];

class _Engine implements HaloEngine {
  @override
  String restoreIdentity(String ed, String x) => 'quiet-maple-harbor';
  @override
  Future<String> wipeHold() async => 'ok';
  @override
  dynamic noSuchMethod(Invocation i) => 'ok';
}

String _err(Object e) {
  final s = '$e';
  return '${e.runtimeType}: ${s.length > 200 ? s.substring(0, 200) : s}';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final from = Platform.environment['NEWER'] ?? '';
  final out = Platform.environment['UPGRADE_OUT'] ?? '';
  final engineAt = Platform.environment['KRYFO_HOST_ENGINE'] ?? '';
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  final result = <String, Object?>{};
  late Directory docs;
  late SqliteChannel sql;
  final expected =
      jsonDecode(File(p.join(from, 'expected.json')).readAsStringSync())
          as Map<String, dynamic>;
  final settings =
      (jsonDecode(File(p.join(from, 'settings.json')).readAsStringSync())
              as Map)
          .cast<String, String>();
  final vaultKey = (expected['keys'] as Map)['vault'] as String;
  final pins = (expected['pins'] as Map).cast<String, String>();
  final pass = expected['passphrase'] as String;

  setUpAll(() {
    expect(loadHostEngine(engineAt), isTrue, reason: engineAt);
  });

  setUp(() {
    docs = Directory.systemTemp.createTempSync('open_newer');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    sql = SqliteChannel.install()!;
    useEngineForTest(_Engine());
    restoreRunningForTest = false;
  });

  tearDown(() {
    sql.uninstall();
    docs.deleteSync(recursive: true);
  });

  tearDownAll(() {
    Directory(out).createSync(recursive: true);
    File(
      p.join(out, 'result.json'),
    ).writeAsStringSync(const JsonEncoder.withIndent('  ').convert(result));
  });

  test('a phone put back to this version', () async {
    final src = Directory(p.join(from, 'docs'));
    for (final e in src.listSync(recursive: true)) {
      if (e is! File) continue;
      final rel = p.relative(e.path, from: src.path);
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
    for (final e in docs.listSync()) {
      if (!e.path.endsWith('.db')) continue;
      final db = await openDatabase(e.path, singleInstance: false);
      for (final c in ['media_path', 'file_path']) {
        await db.rawUpdate('UPDATE messages SET $c = replace($c, ?, ?)', [
          expected['docs'],
          docs.path,
        ]);
      }
      await db.close();
    }
    result['files'] = [for (final e in docs.listSync()) p.basename(e.path)]
      ..sort();
    FlutterSecureStorage.setMockInitialValues({
      for (final e in settings.entries)
        if (!e.key.startsWith('prefs:')) e.key: e.value,
    });
    SharedPreferences.setMockInitialValues({
      for (final e in settings.entries)
        if (e.key.startsWith('prefs:'))
          e.key.substring(6): jsonDecode(e.value) as Object,
    });
    final down = <String, Object?>{};
    result['downgrade'] = down;

    // the pins, as this version reads the newer table
    final lock = LockState(
      engine: FfiPinEngine(),
      clock: StillClock(),
      bio: NoBio(),
      revealAfter: Duration.zero,
    );
    decoyReady = true;
    try {
      await lock.load();
      String? key;
      lock.onOutcome = (r, {vaultKey}) async => key = vaultKey;
      down['pin_app'] = '${await lock.verifyPin(pins['app']!)}';
      down['pin_decoy'] = '${await lock.verifyPin(pins['decoy']!)}';
      down['pin_vault'] = '${await lock.verifyPin(pins['vault']!)}';
      down['vault_key_back'] = key == vaultKey;
    } catch (e) {
      down['pin_error'] = _err(e);
    } finally {
      decoyReady = false;
    }

    for (final name in _dbs) {
      final r = <String, Object?>{};
      down[name] = r;
      final db = switch (name) {
        'everyday' => HaloDb(),
        'decoy' => HaloDb(HaloContainer.decoy),
        _ => HaloDb.withKey(HaloContainer.vault, vaultKey),
      };
      final path = await db.container.dbPath();
      r['file'] = p.basename(path);
      if (!File(path).existsSync()) {
        r['error'] = 'no file under the name this version looks for';
        continue;
      }
      final before = await openDatabase(
        path,
        readOnly: true,
        singleInstance: false,
      );
      r['version_before'] = await before.getVersion();
      await before.close();
      try {
        final raw = await db.open();
        r['version_after'] = await raw.getVersion();
        final peer = switch (name) {
          'everyday' => _alice,
          'decoy' => 'calm-reed-isle',
          _ => _hush,
        };
        r['messages_read'] = (await db.messagesFor(peer)).length;
        // a user on this version: a message out, one taken back, a group
        await db.saveMessage(
          peer,
          'out',
          'written after going back',
          msgUid: 'old-1',
        );
        final first = (await db.messagesFor(peer)).first['msg_uid'] as String;
        await db.deleteMessage(first);
        r['deleted'] = first;
        if (name == 'everyday') {
          // a photo, which 0.6.4's files library lists
          await db.deleteMessage('a-6');
          await db.createGroup(
            'g1111111111111111111111111111111a',
            'Back again',
            ['quiet-maple-harbor', _alice],
            isAdmin: true,
          );
          await db.saveMessage(
            'quiet-maple-harbor',
            'out',
            'group after going back',
            msgUid: 'old-g1',
            groupId: 'g1111111111111111111111111111111a',
          );
        }
        r['messages_after'] = (await db.messagesFor(peer)).length;
        r['ok'] = true;
      } catch (e) {
        r['error'] = _err(e);
      } finally {
        await db.close();
      }
      final to = File(p.join(out, 'back', '${p.basename(path)}.gz'));
      to.parent.createSync(recursive: true);
      to.writeAsBytesSync(
        GZipCodec(level: 9).encode(File(path).readAsBytesSync()),
      );
    }
  });

  for (final name in ['everyday.backup', 'hidden.backup']) {
    test('a 0.6.4 $name on a phone still on this version', () async {
      final r = <String, Object?>{};
      result[name] = r;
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
      await lock.setupPin('1357');
      final at = p.join(docs.path, 'incoming', name);
      File(at).parent.createSync(recursive: true);
      File(p.join(from, name)).copySync(at);
      try {
        final peek = await inspectBackupFile(at, pass);
        r['inspect'] = {
          'version': peek.version,
          'id': peek.haloId,
          'messages': peek.messages,
          'hidden': peek.hiddenChats,
        };
      } catch (e) {
        r['inspect_error'] = _err(e);
      }
      try {
        await restoreBackupFile(at, pass, own: own, lock: lock);
        r['restored'] = true;
      } catch (e) {
        r['restore_error'] = _err(e);
      }
      final again = HaloDb();
      try {
        final raw = await again.open();
        r['version_after'] = await raw.getVersion();
        r['id_after'] = (await again.loadIdentity())?['id'];
        r['messages_after'] = (await again.messagesFor(_alice)).length;
        r['restored_hidden'] = restoredHidden;
      } catch (e) {
        r['open_error'] = _err(e);
      } finally {
        await again.close();
      }
      r['store_keys'] = (await secureStore.readAll()).keys.toList()..sort();
    });
  }
}
