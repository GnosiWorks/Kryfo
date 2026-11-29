// SPDX-License-Identifier: GPL-3.0-or-later
// the limit a file to a 1:1 chat is held to: what their phone takes, never
// the route of the moment. 0.6.3 read a contact whose phone says 'fb' as
// one before the files service while tor was asleep or still starting off
// the private route, and refused a 30.9 mb video with "until everyone in
// it updates Kryfo". and the ask for a stale list
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/caps_ask.dart';
import 'package:kryfo/file_drop.dart';
import 'package:kryfo/file_kind.dart' show fileFits;
import 'package:kryfo/main.dart';
import 'package:kryfo/media_send.dart' show mediaCancelled;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/widgets/media_bubbles.dart' show fileTooBigLine;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'dev_chat_fakes.dart';
import 'mem_db.dart';

const _them = 'silver-coat-mango';
const _older = 'older-phone-here';

Future<void> _contact(MemDb mem, String id, String caps) =>
    mem.insert('contacts', {
      'halo_id': id,
      'onion': '',
      'xpub': 'ab' * 32,
      'first_seen': 1,
      'last_seen': 1,
      'accepted': 1,
      'back_paired': 1,
      'caps': caps,
      'caps_at': 1000,
    });

// an engine that counts the asks for tor off the private route
class _TorSpy implements HaloEngine {
  int wants = 0;
  @override
  void wantTor() => wants++;
  @override
  dynamic noSuchMethod(Invocation i) => null;
}

class _Db extends DevTestDb {
  _Db(super.mem);
  @override
  Future<Database> open() async => mem;
  @override
  Future<Map<String, Object?>?> getContact(String haloId) async {
    for (final r in mem.rows('contacts')) {
      if (r['halo_id'] == haloId) return r;
    }
    return null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const mb = 1024 * 1024;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    final mem = MemDb(except: {'devchat'});
    // a 0.6.3 phone's list, as its frames carry it
    await _contact(mem, _them, 'fb,gs,pp,pq,sv,ty');
    // a phone from before the files service
    await _contact(mem, _older, 'gs,pp,ty');
    final db = _Db(mem);
    useDatabasesForTest(db, Session(db));
  });

  group('the limit is their phone\'s', () {
    for (final mode in ['balanced', 'private']) {
      test(
        '$mode, tor not carrying yet: 50 mb to a phone that says fb',
        () async {
          appState.sendModeForTest = mode;
          // tor asleep or starting: the services lane is not up
          expect(appState.servicesReady, isFalse);
          expect(await appState.fileLimitFor(_them), 50 * mb);
          // the video that was refused goes
          expect(
            fileFits((30.9 * mb).round(), await appState.fileLimitFor(_them)),
            isTrue,
          );
        },
      );
    }

    test(
      '15 mb only to a phone before the files service, and the line says why',
      () async {
        appState.sendModeForTest = 'balanced';
        final most = await appState.fileLimitFor(_older);
        expect(most, kOldFileBytes);
        expect(fileTooBigLine(31 * mb, most), contains('updates Kryfo'));
      },
    );

    test(
      'a file past the slices waits for the files service, never refused',
      () async {
        final src = File('lib/app/state_files.dart').readAsStringSync();
        expect(src, contains('fileLimit(drops: await dropsFor(peer))'));
        final send = File('lib/media_send.dart').readAsStringSync();
        expect(
          send,
          contains('bytes > kOldFileBytes && !await appState.filesLaneUp('),
        );
        final group = File('lib/app/state_groups.dart').readAsStringSync();
        expect(group, contains('!await filesLaneUp(msgUid)'));
      },
    );
  });

  group('the wait for the files service', () {
    // no native engine here: the asks for tor go to a counter
    setUp(() => useEngineForTest(_TorSpy()));

    test('off the private route a big file waits, then says tor', () async {
      appState.sendModeForTest = 'balanced';
      expect(appState.servicesReady, isFalse);
      final t = Stopwatch()..start();
      expect(
        await appState.filesLaneUp('w1', wait: const Duration(seconds: 1)),
        isFalse,
      );
      expect(t.elapsedMilliseconds, greaterThanOrEqualTo(900));
      expect(dropNeedsTor('error: drop tor'), isTrue);
    });

    // a cold start on fast with automatic left tor off the network for
    // good: the wait asks the engine for tor, private never does
    for (final mode in ['balanced', 'private']) {
      test('$mode: the wait asks for tor only off the private route', () async {
        final spy = _TorSpy();
        useEngineForTest(spy);
        appState.sendModeForTest = mode;
        expect(appState.servicesReady, isFalse);
        expect(
          await appState.filesLaneUp('w$mode', wait: const Duration(seconds: 1)),
          isFalse,
        );
        expect(spy.wants, mode == 'private' ? 0 : 1);
      });
    }

    test('a stop on the bubble ends the wait at once', () async {
      appState.sendModeForTest = 'balanced';
      mediaCancelled.add('w2');
      addTearDown(mediaCancelled.clear);
      final t = Stopwatch()..start();
      expect(
        await appState.filesLaneUp('w2', wait: const Duration(seconds: 5)),
        isFalse,
      );
      expect(t.elapsedMilliseconds, lessThan(1500));
    });
  });

  group('the ask', () {
    test(
      'a frame of nothing: no uid, nothing to draw, an older app shows nothing',
      () async {
        final w = await wrapMessage('', capsAsk: true);
        final env = unwrapMessage(w);
        expect(env.capsAsk, isTrue);
        expect(env.msgUid, isNull);
        expect(env.message, isEmpty);
        expect(env.writtenAt, isNotNull);
        expect(unwrapMessage(await wrapMessage('')).capsAsk, isFalse);
      },
    );

    test('once per contact every ten minutes', () {
      var now = DateTime(2026, 11, 26, 13, 34);
      final pace = CapsAskPacer(clock: () => now);
      expect(pace.take(_them), isTrue);
      expect(pace.take(_them), isFalse);
      expect(pace.take(_older), isTrue);
      now = now.add(const Duration(minutes: 9));
      expect(pace.take(_them), isFalse);
      now = now.add(const Duration(minutes: 1));
      expect(pace.take(_them), isTrue);
    });

    test(
      'never for a file the old limit takes, or a phone that says fb',
      () async {
        appState.sendModeForTest = 'balanced';
        expect(await appState.askCapsFor(_older, 10 * mb), isFalse);
        expect(await appState.askCapsFor(_them, 30 * mb), isFalse);
      },
    );
  });
}
