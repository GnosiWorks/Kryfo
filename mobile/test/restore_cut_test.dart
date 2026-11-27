// SPDX-License-Identifier: GPL-3.0-or-later
// a restore cut short at any step: the next start either finishes it, and
// the phone ends exactly as after a restore that ran whole, or (cut before
// its database moved in) keeps the account that was here. the account a
// restore replaces never keeps its hidden chats or their PIN. the stores,
// prefs and files are snapshotted as a kill leaves them, at every step
// boundary of the v1, v2 and decoy restores and of the start's own finish
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/backup.dart';
import 'package:kryfo/backup_stream.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/heal.dart' show kRestoreCutPref;
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show HaloDb, HaloEngine, useDatabasesForTest, useEngineForTest;
import 'package:kryfo/restore_key.dart' show kRestoreHeldPref;
import 'package:kryfo/secure_store.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart' show kSessionsRestoredPref;
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

import 'pin_flow_fakes.dart';

class _Cipher implements ChunkCipher {
  @override
  Uint8List seal(int index, int type, Uint8List plain) =>
      Uint8List.fromList([index & 255, type, ...plain.map((b) => b ^ 7)]);
  @override
  Uint8List? open(int index, int type, Uint8List sealed) {
    if (sealed.length < 2 || sealed[0] != (index & 255) || sealed[1] != type) {
      return null;
    }
    return Uint8List.fromList(sealed.sublist(2).map((b) => b ^ 7).toList());
  }
}

class _Db implements HaloDb {
  _Db(this.container);
  @override
  final HaloContainer container;
  @override
  Future<void> close() async {}
  @override
  Future<void> retire() async {}
  @override
  Future<void> checkpoint() async {}
  @override
  Future<({Map<String, bool> people, Set<String> groups})> heldChats() async =>
      (people: const <String, bool>{}, groups: const <String>{});
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the stand-in was asked for ${i.memberName}');
}

class _Engine implements HaloEngine {
  // what cover heard of restores
  int coverRestores = 0;
  @override
  String restoreIdentity(String ed, String x) => 'ok';
  @override
  void coverRestored() => coverRestores++;
  @override
  Future<String> wipeHold() async => 'ok';
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw StateError('the engine was asked for ${i.memberName}');
}

class _Side extends BackupSide {
  const _Side();
  @override
  ({String ed, String x, String id}) identity() =>
      (ed: 'new-ed', x: 'new-x', id: 'new-me-here');
  @override
  Future<T> still<T>(
    Future<T> Function(HaloDb? vault) work, {
    required bool made,
  }) => work(null);
  @override
  Future<void> copyEveryday(String to) => File(to).writeAsString('new db');
  @override
  Future<Set<String>> scrub(String copy, String key) async => {};
  @override
  Future<void> scrubDev(String copy, String key) async {}
  @override
  Future<void> settleBurns(String copy, String key, int at) async {}
  @override
  Future<void> compact(String copy, String key) async {}
}

// the phone as a kill leaves it
typedef _Snap = ({
  String docs,
  Map<String, String> store,
  Map<String, Object> prefs,
  Map<String, String> lock,
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  late Directory root;
  late String backupFile;
  late Map<String, dynamic> v1Payload;

  void docsAt(String dir) =>
      m.setMockMethodCallHandler(paths, (_) async => dir);

  void put(String dir, String name, String body) => File(p.join(dir, name))
    ..createSync(recursive: true)
    ..writeAsStringSync(body);

  // the file being restored, made on another phone
  setUpAll(() async {
    root = Directory.systemTemp.createTempSync('restore_cut');
    final from = p.join(root.path, 'from');
    docsAt(from);
    put(from, 'media/a.jpg', 'photo a');
    put(from, 'media/docs/b.pdf', 'file b');
    put(from, 'wallpapers/w.png', 'wall');
    put(from, 'onion.key', 'new onion');
    SharedPreferences.setMockInitialValues({
      'onboarding.complete': true,
      'supporter_tier': 'gold',
      'kryfo.typing.on': false,
    });
    FlutterSecureStorage.setMockInitialValues({
      'halo.db.passphrase': 'new key',
      'my_handle': 'newname',
      'my_handle_name': 'New',
      'fc_counter': '3',
      'peer_fc': jsonEncode({'a': 2}),
      'theme_light': 'true',
      'onboarding_done': 'true',
    });
    final stage = p.join(root.path, 'stage');
    Directory(stage).createSync();
    final live = _Db(HaloContainer.everyday);
    useDatabasesForTest(live, Session(live));
    final d = await draftBackup(stage, side: const _Side());
    d.manifest['catchUp'] = {'nostr_last_aaaaaaaaaaaaaaaa': 1791400000};
    d.manifest['book'] = 'Ym9vaw';
    backupFile = p.join(root.path, 'x.kryfo');
    await writeBackup(
      outPath: backupFile,
      salt: Uint8List(16),
      cipher: _Cipher(),
      manifest: d.manifest,
      root: '',
      source: (n) => d.sources[n]!,
    );
    v1Payload = {
      'v': 1,
      'ts': 1790000000000,
      'db': base64Encode(utf8.encode('v1 db')),
      'dbPassphrase': 'v1 key',
      'onionKey': base64Encode(utf8.encode('v1 onion')),
      'edPriv': 'v1-ed',
      'xPriv': 'v1-x',
      'prefs': {'supporter_tier': 'silver', 'onboarding.complete': true},
      'secure': {'my_handle': 'oldv1', 'fc_counter': '5'},
      'onboardingDone': 'true',
    };
  });

  tearDownAll(() {
    m.setMockMethodCallHandler(paths, null);
    root.deleteSync(recursive: true);
  });

  late String docs;
  late MemStore lockStore;
  late _Engine eng;
  var run = 0;

  // this phone: an account of its own with hidden chats behind a PIN, and
  // a decoy with hidden chats of its own
  Future<LockState> phone({bool inDecoy = false}) async {
    docs = p.join(root.path, 'phone${run++}');
    docsAt(docs);
    put(docs, 'halo.db', 'old db');
    put(docs, 'onion.key', 'old onion');
    put(docs, 'media/old.jpg', 'old photo');
    put(docs, 'k3.db', 'old hidden chats');
    put(docs, 'media_k3/h.jpg', 'old hidden photo');
    put(docs, 'k2.db', 'old decoy');
    put(docs, 'media_k2/d.jpg', 'old decoy photo');
    put(docs, 'k4.db', 'old decoy hidden chats');
    put(docs, 'nostr_last_bbbbbbbbbbbbbbbb', '1700000000');
    SharedPreferences.setMockInitialValues({
      'onboarding.complete': true,
      'supporter_tier': 'bronze',
    });
    FlutterSecureStorage.setMockInitialValues({
      'halo.db.passphrase': 'old key',
      'halo.k2.key': 'old decoy key',
      'my_handle': 'oldname',
      'fc_counter': '9',
      'peer_fc': jsonEncode({'z': 7}),
      'pair_read': '["z"]',
    });
    forgetLeftoverSweep();
    forgetHeldRestoresForTest();
    forgetRestoredHidden();
    restoreRunningForTest = false;
    useEngineForTest(eng = _Engine());
    final live = _Db(HaloContainer.everyday);
    final decoy = _Db(HaloContainer.decoy);
    useDatabasesForTest(live, Session(inDecoy ? decoy : live));
    final lock = await makeLock({
      PinSlot.app: (appPin, PinKind.everyday),
      PinSlot.vault: (vaultPin, PinKind.vault),
      PinSlot.decoy: (decoyPin, PinKind.decoy),
      PinSlot.decoyVault: (decoyVaultPin, PinKind.vault),
    }, inDecoy: inDecoy);
    lockStore = lock.store;
    return lock.state;
  }

  String copyOf(String from) {
    final to = p.join(root.path, 'cut${run++}');
    Directory(to).createSync(recursive: true);
    for (final e in Directory(from).listSync(recursive: true)) {
      if (e is! File) continue;
      File(p.join(to, p.relative(e.path, from: from)))
        ..parent.createSync(recursive: true)
        ..writeAsBytesSync(e.readAsBytesSync());
    }
    return to;
  }

  Future<_Snap> snap() async {
    final to = copyOf(docs);
    final prefs = await SharedPreferences.getInstance();
    return (
      docs: to,
      store: {...await secureStore.readAll()},
      prefs: {for (final k in prefs.getKeys()) k: prefs.get(k)!},
      lock: {...lockStore.m},
    );
  }

  // the next start on what a kill left: the finish, then the sweep, with
  // the lock as it reads its table afterwards
  Future<LockState> start(_Snap s, {Future<void> Function(String)? cut}) async {
    docs = copyOf(s.docs);
    docsAt(docs);
    FlutterSecureStorage.setMockInitialValues({...s.store});
    SharedPreferences.setMockInitialValues({...s.prefs});
    lockStore = MemStore()..m.addAll(s.lock);
    forgetLeftoverSweep();
    forgetHeldRestoresForTest();
    forgetRestoredHidden();
    restoreRunningForTest = false;
    final lock = LockState(
      store: lockStore,
      engine: MemEngine(),
      clock: StillClock(),
      bio: NoBio(),
      revealAfter: Duration.zero,
    )..settleFirst = () => finishHeldRestores();
    restoreCutForTest = cut;
    try {
      await finishHeldRestores(lock: lock);
    } finally {
      restoreCutForTest = null;
    }
    await sweepBackupLeftovers();
    await lock.load();
    return lock;
  }

  // everything a start reads, the moment of the cut aside
  Future<Map<String, Object?>> state() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'store': {...await secureStore.readAll()},
      'prefs': {
        for (final k in prefs.getKeys())
          if (k != kRestoreCutPref) k: prefs.get(k),
      },
      'lock': lockStore.m['halo.lock.table'],
      'files': {
        for (final e in Directory(docs).listSync(recursive: true))
          if (e is File)
            p.split(p.relative(e.path, from: docs)).join('/'): e
                .readAsStringSync(),
      },
    };
  }

  // a run that is never cut: its steps and where it ends
  Future<(List<String>, Map<String, Object?>)> whole(
    Future<void> Function(LockState lock) restore, {
    bool inDecoy = false,
  }) async {
    final lock = await phone(inDecoy: inDecoy);
    final steps = <String>[];
    restoreCutForTest = (s) async => steps.add(s);
    try {
      await restore(lock);
    } finally {
      restoreCutForTest = null;
    }
    return (steps, await state());
  }

  // the same run, the phone snapshotted after [at]
  Future<_Snap> cutAt(
    String at,
    Future<void> Function(LockState lock) restore, {
    bool inDecoy = false,
  }) async {
    final lock = await phone(inDecoy: inDecoy);
    _Snap? s;
    restoreCutForTest = (step) async {
      if (step == at && s == null) s = await snap();
    };
    try {
      await restore(lock);
    } finally {
      restoreCutForTest = null;
    }
    return s!;
  }

  Future<void> v2(LockState lock) async {
    restoreCipherForTest = _Cipher.new;
    try {
      await restoreBackupFile(backupFile, 'pass', lock: lock);
    } finally {
      restoreCipherForTest = null;
    }
  }

  Future<void> v1(LockState lock) =>
      landV1Payload(v1Payload, own: _Db(HaloContainer.everyday), lock: lock);

  // the account that was here, untouched where it counts
  Future<void> expectKept(LockState lock, String why) async {
    final s = await secureStore.readAll();
    expect(s['halo.db.passphrase'], 'old key', reason: why);
    expect(s['my_handle'], 'oldname', reason: why);
    expect(s.keys.where((k) => k.endsWith('.next')), isEmpty, reason: why);
    expect(File(p.join(docs, 'halo.db')).readAsStringSync(), 'old db');
    expect(File(p.join(docs, 'k3.db')).existsSync(), isTrue, reason: why);
    expect(await lock.verifyPin(vaultPin), PinResult.vault, reason: why);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(kRestoreHeldPref), isNull, reason: why);
    expect(prefs.getBool(kSessionsRestoredPref), isNull, reason: why);
    expect(Directory(p.join(docs, 'restore_stage')).existsSync(), isFalse);
  }

  // nothing of the replaced account's hidden chats: no entry, no file
  Future<void> expectNoOldVault(LockState lock, String why) async {
    final table = jsonDecode(lockStore.m['halo.lock.table']!) as Map;
    expect((table['e'] as Map).keys, isNot(contains('${PinSlot.vault}')));
    expect(await lock.verifyPin(vaultPin), isNot(PinResult.vault), reason: why);
    expect(File(p.join(docs, 'k3.db')).existsSync(), isFalse, reason: why);
    expect(Directory(p.join(docs, 'media_k3')).existsSync(), isFalse);
  }

  for (final (name, restore, first) in [
    ('v2', v2, 'held'),
    ('v1', v1, 'held'),
  ]) {
    test('$name: a cut at every step ends as the whole restore, or before '
        'its database moved in, as the phone was', () async {
      final (steps, end) = await whole(restore);
      expect(steps.first, first);
      expect(steps, contains('moved halo.db'));
      // the whole restore itself took the old hidden chats away
      await expectNoOldVault(
        LockState(store: lockStore, engine: MemEngine(), bio: NoBio()),
        'whole',
      );
      final commit = steps.indexOf('moved halo.db');
      for (final (i, at) in steps.indexed) {
        final lock = await start(await cutAt(at, restore));
        if (i < commit) {
          await expectKept(lock, at);
        } else {
          expect(await state(), end, reason: 'cut after $at');
          await expectNoOldVault(lock, at);
        }
      }
    });

    test('$name: the engine hears of the restore, for cover', () async {
      await whole(restore);
      expect(eng.coverRestores, 1);
    });

    test('$name: a start cut while it finishes finishes on the next', () async {
      final (_, end) = await whole(restore);
      final after = await cutAt('moved halo.db', restore);
      // the finish's own steps, as a start that is not cut runs them
      final steps = <String>[];
      await start(after, cut: (s) async => steps.add(s));
      expect(steps, contains('onboarding'));
      for (final at in steps) {
        _Snap? again;
        await start(
          after,
          cut: (s) async {
            if (s == at && again == null) again = await snap();
          },
        );
        final lock = await start(again!);
        expect(await state(), end, reason: 'finish cut after $at');
        await expectNoOldVault(lock, 'finish $at');
      }
    });
  }

  test('v2: the restored values are the file\'s, and the sessions are '
      'marked as after any restore', () async {
    final s = await cutAt('key', v2);
    await start(s);
    final st = await secureStore.readAll();
    expect(st['halo.db.passphrase'], 'new key');
    expect(st['my_handle'], 'newname');
    expect(st['fc_counter'], '3');
    expect(jsonDecode(st['peer_fc']!), {'a': 2});
    expect(st.containsKey('pair_read'), isFalse);
    expect(st['theme_light'], 'true');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('supporter_tier'), 'gold');
    expect(prefs.getBool('kryfo.typing.on'), isFalse);
    expect(prefs.getBool(kSessionsRestoredPref), isTrue);
    expect(prefs.getInt(kRestoreCutPref), isNotNull);
    expect(File(p.join(docs, 'onion.key')).readAsStringSync(), 'new onion');
    expect(File(p.join(docs, 'media/a.jpg')).readAsStringSync(), 'photo a');
    expect(
      File(p.join(docs, 'nostr_last_aaaaaaaaaaaaaaaa')).readAsStringSync(),
      '1791400000',
    );
    expect(
      File(p.join(docs, 'nostr_last_bbbbbbbbbbbbbbbb')).existsSync(),
      isFalse,
    );
    // the decoy and its hidden chats are not the everyday restore's
    expect(st['halo.k2.key'], 'old decoy key');
    expect(File(p.join(docs, 'k4.db')).existsSync(), isTrue);
  });

  test('the same identity keeps its handle across a cut', () async {
    final s = await cutAt('key', (lock) async {
      restoreCipherForTest = _Cipher.new;
      try {
        await restoreBackupFile(
          backupFile,
          'pass',
          lock: lock,
          keep: const {'my_avatar': '4'},
        );
      } finally {
        restoreCipherForTest = null;
      }
    });
    await start(s);
    expect((await secureStore.readAll())['my_avatar'], '4');
  });

  test('decoy: a cut at every step ends as the whole restore, or as the '
      'decoy was, and never touches the everyday account', () async {
    final (steps, end) = await whole(v2, inDecoy: true);
    // the files are staged on the decoy's side first, then held
    expect(steps, contains('decoy held'));
    final commit = steps.indexOf('decoy moved halo.db');
    expect(commit, greaterThan(0));
    for (final (i, at) in steps.indexed) {
      final lock = await start(await cutAt(at, v2, inDecoy: true));
      final st = await secureStore.readAll();
      expect(st['halo.db.passphrase'], 'old key', reason: at);
      expect(st['my_handle'], 'oldname', reason: at);
      expect(File(p.join(docs, 'k3.db')).existsSync(), isTrue, reason: at);
      expect(await lock.verifyPin(vaultPin), PinResult.vault, reason: at);
      expect(st.keys.where((k) => k.endsWith('.next')), isEmpty, reason: at);
      // never a start with no decoy file under its old key
      expect(File(p.join(docs, 'k2.db')).existsSync(), isTrue, reason: at);
      if (i < commit) {
        expect(st['halo.k2.key'], 'old decoy key', reason: at);
        expect(File(p.join(docs, 'k2.db')).readAsStringSync(), 'old decoy');
      } else {
        expect(await state(), end, reason: 'decoy cut after $at');
        expect(st['halo.k2.key'], 'new key', reason: at);
        expect(File(p.join(docs, 'k4.db')).existsSync(), isFalse, reason: at);
      }
    }
  });

  test('decoy: a start cut while it finishes finishes on the next', () async {
    final (_, end) = await whole(v2, inDecoy: true);
    final after = await cutAt('decoy moved halo.db', v2, inDecoy: true);
    final steps = <String>[];
    await start(after, cut: (s) async => steps.add(s));
    expect(steps, contains('decoy finish files'));
    for (final at in steps) {
      _Snap? again;
      await start(
        after,
        cut: (s) async {
          if (s == at && again == null) again = await snap();
        },
      );
      await start(again!);
      expect(await state(), end, reason: 'decoy finish cut after $at');
      expect((await secureStore.readAll())['halo.k2.key'], 'new key');
    }
  });
}
