// SPDX-License-Identifier: GPL-3.0-or-later
// a photo on its way says why it waits: connecting while the connection
// is not up, preparing while its proof is ground or the files service asks
// its work, then its share. and the steps before the upload, timed on real
// phone photos, stay short next to the wait for the connection
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/image_strip.dart' show cleanSavedPhoto;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        HaloDb,
        HaloEngine,
        appState,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute;
import 'package:kryfo/media_progress.dart';
import 'package:kryfo/media_send.dart';
import 'package:kryfo/message_envelope.dart' show grindPow, powBits;
import 'package:kryfo/session.dart';
import 'package:kryfo/typing.dart' show kCapDrops;
import 'package:kryfo/widgets/file_bubble.dart' show FileCard, FileSendRing;
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart' show asSender;
import 'mem_db.dart';

// real phone files stay outside the repo: KRYFO_CORPUS names their folder
final _root = Platform.environment['KRYFO_CORPUS'];
final _noCorpus = _root == null ? 'needs KRYFO_CORPUS' : null;
final _corpus = p.join(_root ?? '', 'cleaner-corpus', 'samsung');

const _peer = 'peer-who-waits';

class _Rows extends HaloDb {
  _Rows(this.mem);
  final MemDb mem;
  @override
  Future<Database> open() async => mem;
}

// the engine: an upload to the files service waits until the test ends it,
// and says which proofs were already being ground when it began
class _Wire implements HaloEngine {
  final sends = <Completer<String>>[];
  List<String> keptAtUpload = const [];
  @override
  Future<String> fileSend(String job) {
    keptAtUpload = [...mediaPowKeys];
    final c = Completer<String>();
    sends.add(c);
    return c.future;
  }

  @override
  ({int done, int total, bool preparing})? fileProgressOf(String key) => null;
  @override
  void fileCancel(String key) {}
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('engine: ${i.memberName}');
}

Future<void> _until(bool Function() ok, {int ms = 10000}) async {
  final end = DateTime.now().add(Duration(milliseconds: ms));
  while (!ok()) {
    if (DateTime.now().isAfter(end)) fail('timed out waiting');
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() {
    for (final u in ['w1', 'w2', 'w3']) {
      mediaProgressEnd(u);
    }
    stopMediaSweeper();
  });

  test('connecting while it waits for the connection, then preparing, then '
      'its share', () {
    expect(sendProgressText('w1'), isNull);
    mediaWaitingNetSet('w1', true);
    expect(sendProgressText('w1'), l10n.bridgesConnectingDots);
    mediaWaitingNetSet('w1', false);
    expect(sendProgressText('w1'), isNull);
    mediaProgressStart('w1', bytes: 3000000);
    expect(sendProgressText('w1'), l10n.mediaProgressPreparingNow);
    mediaProgressUpdate('w1', 0.42);
    mediaPreparingSet('w1', true);
    expect(sendProgressText('w1'), l10n.mediaProgressPreparingNow);
    mediaPreparingSet('w1', false);
    expect(sendProgressText('w1'), '42%');
  });

  test('a gif or a voice note says connecting, and no share', () {
    mediaWaitingNetSet('w1', true);
    expect(sendProgressText('w1'), l10n.bridgesConnectingDots);
    mediaWaitingNetSet('w1', false);
    mediaProgressStart('w1', quiet: true);
    mediaProgressUpdate('w1', 0.5);
    expect(sendProgressText('w1'), isNull);
  });

  test('an album says connecting while any of it waits, never a share', () {
    mediaProgressStart('w1');
    mediaProgressUpdate('w1', 0.3);
    expect(sendProgressText('w1', album: ['w1', 'w2']), isNull);
    mediaWaitingNetSet('w2', true);
    expect(
      sendProgressText('w1', album: ['w1', 'w2']),
      l10n.bridgesConnectingDots,
    );
  });

  test('the end of a send lets go of its wait', () {
    mediaWaitingNetSet('w3', true);
    mediaProgressEnd('w3');
    expect(mediaWaitingNet, isNot(contains('w3')));
  });

  testWidgets('the photo\'s label says connecting, then its share', (t) async {
    await t.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: SendProgressLabel(msgUid: 'w1')),
      ),
    );
    expect(find.byType(Text), findsNothing);
    mediaWaitingNetSet('w1', true);
    await t.pump();
    expect(find.text(l10n.bridgesConnectingDots), findsOneWidget);
    mediaWaitingNetSet('w1', false);
    mediaProgressStart('w1', bytes: 3000000);
    mediaProgressUpdate('w1', 0.42);
    await t.pump();
    expect(find.text(l10n.bridgesConnectingDots), findsNothing);
    expect(find.text('42%'), findsOneWidget);
  });

  testWidgets('the file card says connecting with its ring, then '
      'preparing', (t) async {
    await t.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FileCard(
            path: null,
            name: 'route.pdf',
            isOut: true,
            sendingUid: 'w2',
          ),
        ),
      ),
    );
    await t.pump();
    expect(find.byType(FileSendRing), findsNothing);
    mediaWaitingNetSet('w2', true);
    await t.pump();
    expect(find.byType(FileSendRing), findsOneWidget);
    expect(find.text(l10n.bridgesConnectingDots), findsOneWidget);
    expect(find.text(l10n.chatWaitsToSend), findsNothing);
    mediaWaitingNetSet('w2', false);
    mediaProgressStart('w2', bytes: 3000000);
    await t.pump();
    expect(find.text(l10n.bridgesConnectingDots), findsNothing);
    expect(find.text(l10n.mediaProgressPreparingNow), findsOneWidget);
    mediaProgressEnd('w2');
    await t.pumpAndSettle();
  });

  group('a send that runs', () {
    late Directory dir;
    late _Wire wire;
    late File file;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({});
      dir = Directory.systemTemp.createTempSync('photo-wait');
      file = File(p.join(dir.path, 'notes.bin'))
        ..writeAsBytesSync(List.filled(3 * 12288, 7));
      wire = _Wire();
      useEngineForTest(wire);
      final mem = MemDb();
      await mem.insert('contacts', {
        'halo_id': _peer,
        'onion': '',
        'xpub': 'ab' * 32,
        'first_seen': 1,
        'last_seen': 1,
        'accepted': 1,
        'back_paired': 1,
        // its phone fetches from the files service
        'caps': kCapDrops,
      });
      final db = _Rows(mem);
      useDatabasesForTest(db, Session(db));
      appState
        ..myId = 'me-who-sends'
        ..sendModeForTest = 'fast';
    });
    tearDown(() {
      for (final c in wire.sends) {
        if (!c.isCompleted) c.complete('error: gone');
      }
      appState.sendModeForTest = 'fast';
      dir.deleteSync(recursive: true);
    });

    Future<String> send(String uid, {bool pow = false, String caption = ''}) =>
        sendChunkedMediaTo(
          peerId: _peer,
          peerOnion: '',
          peerXPub: 'ab' * 32,
          backPaired: true,
          needPow: pow,
          path: file.path,
          msgUid: uid,
          caption: caption,
          fileName: 'notes.bin',
          sender: asSender('me-who-sends'),
          progressKey: _peer,
        );

    test(
      'connecting while the connection is not up, gone when it ends',
      () async {
        appState.sendModeForTest = 'private';
        expect(appState.torReady, isFalse);
        final going = send('w1');
        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(mediaWaitingNet, contains('w1'));
        expect(sendProgressText('w1'), l10n.bridgesConnectingDots);
        cancelMediaSend('w1');
        expect(await going.timeout(const Duration(seconds: 2)), 'cancelled');
        expect(mediaWaitingNet, isNot(contains('w1')));
        expect(sendProgressText('w1'), isNull);
        expect(wire.sends, isEmpty);
      },
    );

    test('a stranger\'s proof is ground while the file goes up, not '
        'after', () async {
      final caption = 'early-${DateTime.now().microsecondsSinceEpoch}';
      final key = sha256.convert(utf8.encode(caption)).toString();
      final going = send('w2', pow: true, caption: caption);
      await _until(() => wire.sends.isNotEmpty);
      // the upload has begun, and the grind with it
      expect(wire.keptAtUpload, contains(key));
      cancelMediaSend('w2');
      wire.sends.single.complete('error: cancelled');
      expect(await going.timeout(const Duration(seconds: 5)), 'cancelled');
      // the grind ends on its own and is kept for the next send
      await mediaPow(caption);
    });
  });

  // the steps before the upload, timed: what a phone does before a byte
  // goes. printed for the lane notes; the bounds are loose, for a pc
  test('the clean and the proof on real phone photos', () async {
    final tmp = await Directory.systemTemp.createTemp('photo-time');
    addTearDown(() => tmp.delete(recursive: true));
    for (final name in ['20261022_135215.jpg', '20261022_135238.jpg']) {
      final f = await File(p.join(_corpus, name)).copy(p.join(tmp.path, name));
      final bytes = await f.length();
      final w = Stopwatch()..start();
      final cleaned = await cleanSavedPhoto(f.path);
      final cleanMs = w.elapsedMilliseconds;
      expect(cleaned, isNotNull);
      // a clean file is not cleaned again: an outbox pass costs a read
      w.reset();
      expect(await cleanSavedPhoto(f.path), isFalse);
      final againMs = w.elapsedMilliseconds;
      final slices = await mediaSliceCount(f.path);
      // ignore: avoid_print
      print(
        'time $name ${bytes ~/ 1024} kB: clean ${cleanMs}ms, '
        'again ${againMs}ms, $slices slices',
      );
      expect(cleanMs, lessThan(20000));
    }
    final seed = 'time-${DateTime.now().microsecondsSinceEpoch}';
    final w = Stopwatch()..start();
    grindPow(seed, powBits);
    final grindMs = w.elapsedMilliseconds;
    w.reset();
    await mediaPow(seed);
    await mediaPow(seed);
    final keptMs = w.elapsedMilliseconds;
    // ignore: avoid_print
    print(
      'time pow $powBits bits: grind ${grindMs}ms, first and kept ${keptMs}ms',
    );
  }, skip: _noCorpus);
}
