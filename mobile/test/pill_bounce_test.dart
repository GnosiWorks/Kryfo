// SPDX-License-Identifier: GPL-3.0-or-later
// a deaf spell heals by itself: the engine kicks, bounces and bounces again
// while the app stays in front. each bounce takes tor through "starting",
// and the pill must not flap from "Waiting for a relay" to "Starting Tor"
// and back on every one of them
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/link_view.dart';
import 'package:kryfo/main.dart'
    show AppState, HaloEngine, useEngineForTest, AppStateRoute;
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

class _Engine implements HaloEngine {
  @override
  List? relayRows() => null;
  @override
  Map<String, dynamic> transportState() => {};
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final t0 = DateTime(2026, 11, 25, 12);
  DateTime at(int s) => t0.add(Duration(seconds: s));

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => '.',
        );
    useEngineForTest(_Engine());
  });

  test(
    'a whole deaf spell with its bounces reads one label until it heals',
    () {
      final a = AppState()..sendModeForTest = 'private';
      a.noteOnline(true);
      a.takeTorStatus('publishing|100|1|1|3', now: at(0));
      expect(a.linkViewAt(at(0)).kind, LinkKind.ready);
      // the route goes deaf: tor up, nothing answers
      a.takeTorStatus('publishing|100|1|0|3', now: at(10));
      final kinds = <LinkKind>[];
      void look(int s) => kinds.add(a.linkViewAt(at(s)).kind);
      look(40);
      // the engine's steps, the app in front all along: a kick (no bounce),
      // then bounces at 2, 5 and 10 min. each takes tor through starting
      // for a few polls, one of them for a whole minute (a guard tor is
      // leaving)
      for (final (b, len) in [(120, 3), (300, 60), (600, 2)]) {
        for (var s = b; s < b + len; s++) {
          a.takeTorStatus(
            'starting|${s == b ? 0 : 80}|0|0|${4 + b}',
            now: at(s),
          );
          look(s);
        }
        a.takeTorStatus('publishing|100|1|0|${4 + b}', now: at(b + len));
        look(b + len);
        look(b + len + 30);
      }
      final shown = kinds.toSet();
      expect(shown, {LinkKind.relayWait}, reason: '$kinds');
      // and it heals: a relay answers
      a.takeTorStatus('publishing|100|1|1|604', now: at(700));
      expect(a.linkViewAt(at(700)).kind, LinkKind.ready);
    },
  );

  test('a start that really climbs again says so after the hold', () {
    final a = AppState()..sendModeForTest = 'private';
    a.noteOnline(true);
    a.takeTorStatus('publishing|100|1|1|3', now: at(0));
    a.takeTorStatus('publishing|100|1|0|3', now: at(10));
    a.takeTorStatus('starting|10|0|0|4', now: at(60));
    expect(a.linkViewAt(at(61)).kind, LinkKind.relayWait);
    final late = at(60).add(kBounceHold);
    a.takeTorStatus('starting|20|0|0|4', now: late);
    expect(a.linkViewAt(late).kind, LinkKind.climbing);
  });

  test('the first start of a process is not held: nothing answered yet', () {
    final v = linkViewOf(
      mode: 'private',
      status: TorStatus.starting,
      pct: 10,
      online: true,
      usable: false,
      usableAt: null,
      tryingSince: at(0),
      relayDownSince: null,
      now: at(60),
      everUsable: false,
      bouncedAt: at(50),
    );
    expect(v.kind, LinkKind.climbing);
  });

  test('our relays down while tor carries says so, in words the app has', () {
    final a = AppState()..sendModeForTest = 'private';
    a.noteOnline(true);
    a.takeTorStatus('publishing|100|1|1|3', now: at(0));
    a.takeTorStatus('publishing|100|1|0|3|1', now: at(10));
    final v = a.linkViewAt(at(60));
    expect(v.kind, LinkKind.relayWait);
    expect(v.text, l10n.appServersNotAnswering);
    // tor deaf, nothing carried: the wait it was
    a.takeTorStatus('publishing|100|1|0|3|0', now: at(70));
    expect(a.linkViewAt(at(70)).text, l10n.appWaitingForARelay);
    // an engine without the field says nothing of it
    a.takeTorStatus('publishing|100|1|0|3', now: at(80));
    expect(a.linkViewAt(at(80)).text, l10n.appWaitingForARelay);
  });

  test('a relays-down spell keeps its words through the bounces', () {
    final a = AppState()..sendModeForTest = 'private';
    a.noteOnline(true);
    a.takeTorStatus('publishing|100|1|1|3', now: at(0));
    a.takeTorStatus('publishing|100|1|0|3|1', now: at(10));
    final texts = <String>{};
    void look(int s) => texts.add(a.linkViewAt(at(s)).text);
    look(40);
    for (final b in [120, 300, 600]) {
      for (var s = b; s < b + 3; s++) {
        a.takeTorStatus('starting|0|0|0|${4 + b}|1', now: at(s));
        look(s);
      }
      a.takeTorStatus('publishing|100|1|0|${4 + b}|1', now: at(b + 3));
      look(b + 3);
    }
    expect(texts, {l10n.appServersNotAnswering});
  });

  test('a bounce from a route that carried is a plain start', () {
    final a = AppState()..sendModeForTest = 'private';
    a.noteOnline(true);
    a.takeTorStatus('publishing|100|1|1|3', now: at(0));
    a.takeTorStatus('starting|10|0|0|4', now: at(1));
    // past the grace, still starting: tor's own words, not a relay wait
    expect(a.linkViewAt(at(60)).kind, LinkKind.climbing);
  });
}
