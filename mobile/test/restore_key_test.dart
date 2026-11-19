// SPDX-License-Identifier: GPL-3.0-or-later
// a restore's key is held with a mark of its file, and what the restore
// still has to do, until the restore's last step. a start gives it to the
// file it belongs to: the restored one when it moved in, nobody when the
// old one is still in place
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/restore_key.dart';
import 'package:kryfo/secure_store.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  const c = HaloContainer.everyday;
  final name = c.keyName!;
  late Directory docs;
  late String inPlace;
  late String staged;

  setUp(() async {
    docs = Directory.systemTemp.createTempSync('restore_key');
    m.setMockMethodCallHandler(paths, (_) async => docs.path);
    FlutterSecureStorage.setMockInitialValues({name: 'old key'});
    SharedPreferences.setMockInitialValues({});
    inPlace = await c.dbPath();
    staged = p.join(docs.path, 'restore_stage', 'halo.db');
    File(inPlace).writeAsBytesSync(List.filled(8192, 1));
    File(staged)
      ..createSync(recursive: true)
      ..writeAsBytesSync(List.filled(8192, 2));
  });

  tearDown(() {
    m.setMockMethodCallHandler(paths, null);
    docs.deleteSync(recursive: true);
  });

  Future<Map<String, String>> store() => secureStore.readAll();

  test('cut before the move: the old file keeps its key', () async {
    await holdRestoredKey(c, staged, 'new key', tail: {'ts': 7});
    expect((await store()).keys, contains('$name.next'));
    expect(await restoreHeld(), isTrue);
    expect(await settleRestoredKey(c), isNull);
    final s = await store();
    expect(s[name], 'old key');
    expect(s.keys, isNot(contains('$name.next')));
  });

  test('cut after the move: the restored file gets its key', () async {
    await holdRestoredKey(c, staged, 'new key', tail: {'ts': 7});
    File(staged).renameSync(inPlace);
    expect(await settleRestoredKey(c), {'ts': 7});
    final s = await store();
    expect(s[name], 'new key');
    // kept until the rest is done: a start cut again finds it again
    expect(s.keys, contains('$name.next'));
    expect(await settleRestoredKey(c), {'ts': 7});
    await letRestoredKeyGo(c);
    expect(await restoreHeld(), isFalse);
    expect(await settleRestoredKey(c), isNull);
    expect((await store())[name], 'new key');
  });

  test('no file at all: the held key goes, nothing else changes', () async {
    await holdRestoredKey(c, staged, 'new key');
    File(inPlace).deleteSync();
    expect(await settleRestoredKey(c), isNull);
    final s = await store();
    expect(s[name], 'old key');
    expect(s.keys, isNot(contains('$name.next')));
  });

  test('a restore with no database is refused before anything moves', () async {
    File(staged).deleteSync();
    await expectLater(
      holdRestoredKey(c, staged, 'new key'),
      throwsA(isA<StateError>()),
    );
    expect((await store()).keys, isNot(contains('$name.next')));
  });

  test('the decoy holds its own', () async {
    const d = HaloContainer.decoy;
    final at = await d.dbPath();
    await holdRestoredKey(d, staged, 'decoy key');
    File(staged).renameSync(at);
    expect(await settleRestoredKey(c), isNull);
    expect(await settleRestoredKey(d), isNotNull);
    expect((await store())[d.keyName!], 'decoy key');
    expect((await store())[name], 'old key');
  });
}
