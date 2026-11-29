// SPDX-License-Identifier: GPL-3.0-or-later
// fast is direct, private is tor. on fast, automatic
// keeps tor off the network after a cold start until something asks
// (HaloWantTor). hidden chats, rooms, pair codes and the badge service
// still go through tor: each asks when it is used, never at the start, and
// private never asks. past a short wait without tor the place says one calm
// line instead of hanging. big files go straight on fast and ask nothing
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/badge_client.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        AppStateFiles,
        HaloEngine,
        appState,
        pairHooks,
        useEngineForTest,
        AppStateRoute;
import 'package:kryfo/transfers.dart' show torTimeLine;
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:kryfo/widgets/tor_wait_line.dart';
import 'package:shared_preferences/shared_preferences.dart';

// an engine that counts the asks for tor, and whose tor calls fail fast
class _TorSpy implements HaloEngine {
  int wants = 0;
  @override
  void wantTor() => wants++;
  @override
  Future<String> torGetJson(String url) async => 'error: no tor';
  @override
  Future<String> torPost(String url, String body) async => 'error: no tor';
  @override
  dynamic noSuchMethod(Invocation i) => null;
}

// the body of the first function named [name] in [src], up to the next
// member at the same indent
String _body(String src, String name) {
  final at = src.indexOf(name);
  expect(at, greaterThanOrEqualTo(0), reason: '$name not found');
  final end = src.indexOf('\n  }\n', at);
  return src.substring(at, end < 0 ? src.length : end);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _TorSpy spy;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    spy = _TorSpy();
    useEngineForTest(spy);
  });

  for (final mode in ['balanced', 'private']) {
    final asks = mode == 'private' ? 0 : 1;

    test('$mode: the ask itself', () {
      appState.sendModeForTest = mode;
      appState.torWanted();
      expect(spy.wants, asks);
    });

    test('$mode: a pair code, shared or joined', () {
      appState.sendModeForTest = mode;
      pairHooks();
      expect(spy.wants, asks);
    });

    test('$mode: a big file outside hidden chats', () async {
      appState.sendModeForTest = mode;
      final t = Stopwatch()..start();
      final up = await appState.filesLaneUp(
        'big$mode',
        wait: const Duration(seconds: 1),
      );
      // fast goes straight: no wait, no ask. private waits for tor as ever
      expect(up, mode != 'private');
      expect(spy.wants, 0);
      if (mode != 'private') expect(t.elapsedMilliseconds, lessThan(300));
    });

    test('$mode: the badge service', () async {
      appState.sendModeForTest = mode;
      await warmBadgeService();
      expect(spy.wants, asks);
      spy.wants = 0;
      await fetchReceipt('ab' * 16);
      expect(spy.wants, asks);
      spy.wants = 0;
      await createInvoice('bronze', wanted: () => false);
      expect(spy.wants, greaterThanOrEqualTo(asks));
      if (mode == 'private') expect(spy.wants, 0);
    });
  }

  group('asked where the feature is used', () {
    test('rooms: made, joined, previewed and opened', () {
      final rooms = File('lib/app/state_rooms.dart').readAsStringSync();
      expect(
        _body(rooms, 'Future<String> createRoom('),
        contains('torWanted()'),
      );
      expect(_body(rooms, 'Future<String> joinRoom('), contains('torWanted()'));
      final preview = File(
        'lib/screens/room_preview_sheet.dart',
      ).readAsStringSync();
      expect(_body(preview, 'void initState()'), contains('torWanted()'));
      final chat = File(
        'lib/screens/group_chat_screen.dart',
      ).readAsStringSync();
      expect(_body(chat, 'void initState()'), contains('torWanted()'));
    });

    test('hidden chats: as the hidden space opens', () {
      final s = File('lib/app/state_session.dart').readAsStringSync();
      final open = s.indexOf('lockState.inVault = true;');
      expect(open, greaterThanOrEqualTo(0));
      expect(s.substring(open, open + 200), contains('torWanted()'));
    });

    test("big files: a hidden chat's wait asks, nothing else waits", () {
      final f = File('lib/app/state_files.dart').readAsStringSync();
      expect(_body(f, 'Future<bool> filesLaneUp('), contains('torWanted()'));
    });

    test('never at the start', () {
      for (final f in [
        'lib/app/state_boot.dart',
        'lib/app/state.dart',
        'lib/main.dart',
      ]) {
        expect(
          File(f).readAsStringSync(),
          isNot(contains('torWanted()')),
          reason: f,
        );
      }
    });
  });

  group('the line after a short wait', () {
    test('only on fast, only once asked and past the grace, until tor', () {
      expect(
        torWaitLineFor(sendMode: 'balanced', torUp: false, overdue: true),
        l10n.torNeedsTrying,
      );
      expect(
        torWaitLineFor(sendMode: 'balanced', torUp: false, overdue: false),
        isNull,
      );
      expect(
        torWaitLineFor(sendMode: 'balanced', torUp: true, overdue: true),
        isNull,
      );
      expect(
        torWaitLineFor(sendMode: 'private', torUp: false, overdue: true),
        isNull,
      );
      expect(AppState.torAskGrace, const Duration(seconds: 25));
    });

    test('the clock starts at the first ask, not at the start', () {
      final app = AppState()..sendModeForTest = 'balanced';
      app.setTorStatusForTest(TorStatus.starting);
      final t0 = DateTime(2026, 11, 29, 12);
      expect(app.torAskOverdueAt(t0.add(const Duration(minutes: 5))), isFalse);
      app.torWanted(now: t0);
      expect(app.torAskOverdueAt(t0.add(const Duration(seconds: 24))), isFalse);
      expect(app.torAskOverdueAt(t0.add(const Duration(seconds: 25))), isTrue);
      app.setTorStatusForTest(TorStatus.bootstrapped);
      expect(app.torAskOverdueAt(t0.add(const Duration(minutes: 1))), isFalse);
    });

    test('hidden chats: the pill says it while the hidden space is open', () {
      final src = File('lib/app/state_route.dart').readAsStringSync();
      expect(
        _body(src, 'LinkView linkViewAt('),
        contains('torNeeded: lockState.inVault && torAskOverdue'),
      );
    });
  });

  group('the send time says the way it goes', () {
    test('fast: straight, no tor in the words, and quicker', () {
      appState.sendModeForTest = 'balanced';
      final fast = torTimeLine(20 * 1024 * 1024);
      expect(fast.toLowerCase(), isNot(contains('tor')));
      appState.sendModeForTest = 'private';
      expect(torTimeLine(20 * 1024 * 1024), l10n.trayTimeMinutes('6'));
    });
  });
}
