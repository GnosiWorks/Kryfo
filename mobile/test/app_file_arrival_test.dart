// SPDX-License-Identifier: GPL-3.0-or-later
// kryfo's own app file through the real arrival and fetch: a frame of parts
// is filed and waits for a tap whatever the rules say, comes part by part,
// and is filed only once this phone checked its signature itself. one that
// fails is gone with a line saying why; a check that could not run keeps
// what came. the sender's side checks before anything goes up. the
// databases, signal, the engine and the signature check are stand-ins
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/file_drop.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateFiles,
        AppStateReceive,
        HaloEngine,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/share_offline/app_file.dart';
import 'package:kryfo/share_offline/share_api.dart' show kReleaseCert;
import 'package:kryfo/transfers.dart';
import 'package:kryfo/typing.dart' show takesAppFiles;
import 'package:kryfo/wipe.dart' show haloWiping;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'mem_db.dart';

const _x = 'calm-orbit-wren';

class _Rows extends ArrivalRows {
  _Rows() : super(HaloContainer.everyday);
  final mem = MemDb();
  @override
  Future<Database> open() async => mem;
}

class _VaultRows extends ArrivalRows {
  _VaultRows() : super(HaloContainer.vault);
  final mem = MemDb();
  @override
  Future<Database> open() async => mem;
}

// each part's bytes by its id on the service
final _parts = {
  'aa' * 16: [1, 2, 3],
  'bb' * 16: [4, 5, 6],
};
final _sum = sha256.convert([1, 2, 3, 4, 5, 6]).toString();

class _Engine implements HaloEngine {
  final fetched = <String>[];
  final gots = <String>[];
  final sends = <String>[];
  final takeBacks = <String>[];

  final cancels = <String>[];
  // runs while a part comes: a tap on pause, say
  Future<void> Function(String id)? during;

  @override
  Future<String> fileFetch(String job) async {
    final m = jsonDecode(job) as Map<String, Object?>;
    final id = m['id'] as String;
    fetched.add(id);
    await during?.call(id);
    if (cancels.contains('f:$id')) return 'error: cancelled';
    await File(m['path'] as String).writeAsBytes(_parts[id]!);
    return 'ok';
  }

  @override
  Future<String> fileGot(String host, String id, String token) async {
    gots.add(id);
    return 'ok';
  }

  // a part up on the service: its values from its own bytes
  @override
  Future<String> fileSend(String job) async {
    final m = jsonDecode(job) as Map<String, Object?>;
    sends.add(m['uid'] as String);
    final b = File(m['path'] as String).readAsBytesSync();
    final n = sends.length;
    return jsonEncode({
      'id': '$n' * 32,
      'key': 'cd' * 32,
      'size': b.length,
      'chunks': dropPadChunks((b.length + kDropChunk - 1) ~/ kDropChunk),
      'sum': sha256.convert(b).toString(),
      'tokens': {_x: 'ef' * 32},
    });
  }

  @override
  Future<String> fileTakeBack(String job) async {
    takeBacks.add(job);
    return 'ok';
  }

  @override
  Future<String> fileValues(String job) async =>
      jsonEncode({'id': 'aa' * 16, 'own': 'bb' * 32});

  @override
  (int, int)? fileProgress(String key) => null;

  @override
  ({int done, int total, bool preparing})? fileProgressOf(String key) => null;

  @override
  void fileCancel(String key) => cancels.add(key);

  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('the engine was asked for ${i.memberName}');
}

// passes only the paths it was told; throws for [fails]
class _Checker implements AppFileChecker {
  final ok = <String>{};
  bool fails = false;
  final asked = <String>[];
  @override
  Future<AppFileInfo?> check(String path, String pin) async {
    asked.add(path);
    if (fails) throw const AppFileCheckFailed('gone');
    if (!ok.contains(path) || pin != kReleaseCert) return null;
    return const AppFileInfo(version: '0.6.4', cert: kReleaseCert, abis: []);
  }
}

DropFrame _whole() => DropFrame.whole([
  for (final e in _parts.entries)
    DropFrame(
      host: kDropHost,
      id: e.key,
      key: 'cd' * 32,
      size: e.value.length,
      chunks: 1,
      sum: sha256.convert(e.value).toString(),
      token: 'ef' * 32,
    ),
], sum: _sum);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;
  late _Rows live;
  late _Engine eng;
  late _Checker checker;
  late AppState app;
  var n = 0;
  final io = ArrivalIo();
  final wasTaking = takesAppFiles;

  Future<void> from(String who, String plain) async {
    final c = 'c${n++}';
    io.opens[c] = (who, plain);
    await app.receiveOnion([c]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  Future<String> appDrop(String uid, {String name = 'Kryfo-0.6.4.apk'}) =>
      wrapMessage(
        '',
        msgUid: uid,
        fileName: name,
        drop: _whole(),
        sender: asSender(_x),
      );

  setUp(() async {
    docs = Directory.systemTemp.createTempSync('app_file_arrival');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    setL10nLocale(const Locale('en'));
    // on wi-fi, every kind set to come on its own: the app file still waits
    unmeteredNow = () async => true;
    for (final k in GetKind.values) {
      await saveAutoGet(k, AutoGet.always, HaloContainer.everyday);
    }
    fileWaits.value = const {};
    appFiles.value = const {};
    takesAppFiles = true;
    checker = _Checker();
    appFileChecker = checker;
    appFilePin = () async => kReleaseCert;
    appFileFreeBytes = () async => null;
    live = _Rows()..person(_x, onion: 'o-$_x', xpub: 'x-$_x');
    eng = _Engine();
    useEngineForTest(eng);
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    app = AppState(io: io, router: router)..myId = 'me';
    useDatabasesForTest(live, Session(live));
  });

  tearDown(() {
    takesAppFiles = wasTaking;
    docs.deleteSync(recursive: true);
  });

  Future<String> comes(String uid) async {
    await from(_x, await appDrop(uid));
    final f = (await fetchOf(live.mem, uid))!;
    checker.ok.add(appJoinPathOf(f.path));
    return f.path;
  }

  test('filed at once and waits for a tap, whatever the rules say', () async {
    await from(_x, await appDrop('a1'));
    expect(live.msg('a1'), isNotNull);
    expect((await fetchOf(live.mem, 'a1'))!.state, kFetchAsks);
    expect(fileWaitOf('a1')?.app, isTrue);
    await app.fetchDropsInForTest(live);
    expect(eng.fetched, isEmpty);
    expect((await fetchOf(live.mem, 'a1'))!.state, kFetchAsks);
  });

  test('a tap brings it part by part; it is filed once its signature '
      'checked out here, and every part is let go', () async {
    final at = await comes('a2');
    await fetchState(live.mem, 'a2', kFetchComing);
    await app.fetchDropsInForTest(live);
    expect(eng.fetched, ['aa' * 16, 'bb' * 16]);
    expect(checker.asked, [appJoinPathOf(at)]);
    final path = live.msg('a2')!['file_path'] as String;
    expect(File(path).readAsBytesSync(), [1, 2, 3, 4, 5, 6]);
    expect(appFileOf('a2')?.version, '0.6.4');
    expect(appFileOf('a2')?.out, isFalse);
    expect(eng.gots, ['aa' * 16, 'bb' * 16]);
    expect(await fetchOf(live.mem, 'a2'), isNull);
    expect(fileWaitOf('a2'), isNull);
    for (final p in [at, appJoinPathOf(at), partPathOf(at, 0)]) {
      expect(File(p).existsSync(), isFalse, reason: p);
    }
    // kept for its card after a restart
    appFiles.value = const {};
    await loadAppFiles(live.mem);
    expect(appFileOf('a2')?.version, '0.6.4');
  });

  test('a wrongly signed one is deleted, its message says why, and the '
      'service lets it go', () async {
    final at = await comes('a3');
    checker.ok.clear();
    await fetchState(live.mem, 'a3', kFetchComing);
    await app.fetchDropsInForTest(live);
    final row = live.msg('a3')!;
    expect(row['plaintext'], contains(l10n.shareChatRefused));
    expect(row['file_path'], isNull);
    expect(appFileOf('a3'), isNull);
    expect(eng.gots, ['aa' * 16, 'bb' * 16]);
    expect(await fetchOf(live.mem, 'a3'), isNull);
    for (final p in [
      at,
      appJoinPathOf(at),
      partPathOf(at, 0),
      partPathOf(at, 1),
    ]) {
      expect(File(p).existsSync(), isFalse, reason: p);
    }
  });

  test('a check that could not run keeps what came and tries again without '
      'fetching it again', () async {
    final at = await comes('a4');
    checker.fails = true;
    await fetchState(live.mem, 'a4', kFetchComing);
    await app.fetchDropsInForTest(live);
    expect(
      live.msg('a4')!['plaintext'],
      isNot(contains(l10n.shareChatRefused)),
    );
    expect(File(appJoinPathOf(at)).existsSync(), isTrue);
    expect(await fetchOf(live.mem, 'a4'), isNotNull);
    expect(appFileOf('a4'), isNull);
    expect(eng.gots, isEmpty);
    // the next try finds the joined file and only checks
    checker.fails = false;
    await live.mem.update(
      'file_fetches',
      {'state': kFetchComing, 'next_at': 0},
      where: 'msg_uid = ?',
      whereArgs: ['a4'],
    );
    await app.fetchDropsInForTest(live);
    expect(eng.fetched, hasLength(2));
    expect(appFileOf('a4')?.version, '0.6.4');
  });

  test('a stop before the check files nothing: the joined file is not '
      'the fetch\'s file', () async {
    final at = await comes('a5');
    await fetchState(live.mem, 'a5', kFetchComing);
    File(appJoinPathOf(at))
      ..writeAsBytesSync([1, 2, 3, 4, 5, 6])
      ..setLastModifiedSync(DateTime.now().subtract(const Duration(hours: 1)));
    await app.sealLeftFetches(live, DateTime.now());
    final target = live.msg('a5')!['file_path'] as String?;
    expect(target == null || !File(target).existsSync(), isTrue);
    expect((await fetchOf(live.mem, 'a5'))!.state, kFetchComing);
    expect(checker.asked, isEmpty);
    expect(appFileOf('a5'), isNull);
  });

  test('a pause while a later part comes stops that part, and nothing is '
      'filed', () async {
    await comes('a8');
    await fetchState(live.mem, 'a8', kFetchComing);
    eng.during = (id) async {
      if (id == 'bb' * 16) await app.pauseDownload('a8');
    };
    await app.fetchDropsInForTest(live);
    expect(eng.cancels, contains('f:${'bb' * 16}'));
    expect((await fetchOf(live.mem, 'a8'))?.state, kFetchPaused);
    expect(appFileOf('a8'), isNull);
  });

  test('a pause between two parts stops the next one', () async {
    await comes('a9');
    await fetchState(live.mem, 'a9', kFetchComing);
    // in after part 0's last byte, with no fetch under way to cancel
    eng.during = (id) async {
      if (id == 'aa' * 16) await fetchState(live.mem, 'a9', kFetchPaused);
    };
    await app.fetchDropsInForTest(live);
    expect(eng.fetched, ['aa' * 16]);
    expect((await fetchOf(live.mem, 'a9'))?.state, kFetchPaused);
    expect(appFileOf('a9'), isNull);
  });

  test('hidden chats shut between two parts: the next one never starts',
      () async {
    final vault = _VaultRows()..person(_x, onion: 'o-$_x', xpub: 'x-$_x');
    useDatabasesForTest(live, await Session.withVault(live, vault));
    final at = await fetchPathIn(await HaloContainer.vault.mediaDir());
    await vault.saveMessage(_x, 'in', '', msgUid: 'a12', filePath: '$at.apk');
    await noteFetch(
      vault.mem,
      uid: 'a12',
      sender: _x,
      groupId: null,
      wire: await appDrop('a12'),
      backPair: true,
      size: 6,
      path: at,
      now: DateTime.now().millisecondsSinceEpoch,
      state: kFetchComing,
    );
    checker.ok.add(appJoinPathOf(at));
    // shut after part 0's last byte, with no fetch under way to cancel
    eng.during = (id) async {
      if (id == 'aa' * 16) useDatabasesForTest(live, Session(live));
    };
    await app.fetchDropsInForTest(vault);
    expect(eng.fetched, ['aa' * 16]);
    expect(appFileOf('a12'), isNull);
    expect(checker.asked, isEmpty);
  });

  test('a wipe between two parts: the next one never starts', () async {
    await comes('a13');
    await fetchState(live.mem, 'a13', kFetchComing);
    addTearDown(() => haloWiping = false);
    eng.during = (id) async {
      if (id == 'aa' * 16) haloWiping = true;
    };
    await app.fetchDropsInForTest(live);
    expect(eng.fetched, ['aa' * 16]);
    expect(appFileOf('a13'), isNull);
  });

  test('taken back while a later part comes: that part stops, nothing is '
      'filed', () async {
    await comes('a10');
    await fetchState(live.mem, 'a10', kFetchComing);
    eng.during = (id) async {
      if (id != 'bb' * 16) return;
      await from(
        _x,
        await wrapMessage('', unsend: 'a10', sender: asSender(_x)),
      );
    };
    await app.fetchDropsInForTest(live);
    expect(eng.cancels, contains('f:${'bb' * 16}'));
    expect(await fetchOf(live.mem, 'a10'), isNull);
    expect(appFileOf('a10'), isNull);
  });

  test('a phone that does not take it keeps no fetch', () async {
    takesAppFiles = false;
    await from(_x, await appDrop('a6'));
    expect(await fetchOf(live.mem, 'a6'), isNull);
    expect(eng.fetched, isEmpty);
    expect(live.msg('a6')!['plaintext'], l10n.appAnAttachmentCouldNotShown);
  });

  test('a linked computer keeps no fetch and points to the phone', () async {
    takesAppFiles = false;
    onDesktop = true;
    try {
      await from(_x, await appDrop('a11'));
    } finally {
      onDesktop = false;
    }
    expect(await fetchOf(live.mem, 'a11'), isNull);
    expect(eng.fetched, isEmpty);
    expect(live.msg('a11')!['plaintext'], 'Open it on your phone');
  });

  test('under any other name it is no app file', () async {
    await from(_x, await appDrop('a7', name: 'video.mp4'));
    expect(await fetchOf(live.mem, 'a7'), isNull);
  });

  group('the sender', () {
    late File apk;
    setUp(() {
      apk = File('${docs.path}/base.apk')
        ..writeAsBytesSync(List.generate(kFreeFileBytes + 10, (i) => i % 7));
    });

    test('a wrongly signed own file never goes up', () async {
      final (frame, why) = await app.sendAppFileDrop(
        path: apk.path,
        uid: 's1',
        peer: _x,
      );
      expect(frame, isNull);
      expect(why, 'error: sig');
      expect(eng.sends, isEmpty);
    });

    test('a signed one goes up in parts under one frame', () async {
      checker.ok.add(apk.path);
      final (frame, why) = await app.sendAppFileDrop(
        path: apk.path,
        uid: 's2',
        peer: _x,
      );
      expect(why, 'ok');
      expect(eng.sends, ['s2-p0', 's2-p1']);
      expect(frame!.whole, isTrue);
      expect(frame.size, kFreeFileBytes + 10);
      expect(frame.sum, sha256.convert(apk.readAsBytesSync()).toString());
      // it goes over the wire as the receiver reads it
      expect(DropFrame.fromWire(frame.toWire())?.parts, hasLength(2));
      // the cut parts are gone
      expect(Directory('${docs.path}/app_parts/s2').existsSync(), isFalse);
    });
  });
}
