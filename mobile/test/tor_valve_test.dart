// SPDX-License-Identifier: GPL-3.0-or-later
// the way out of a send stuck on tor: nothing until the oldest waiting send
// is a minute old, then a plain line and a reconnect. the button rests after
// a reconnect tor took. a reconnect tor would not take, or one that brings
// nothing back within a minute, turns it into a restart that keeps the queue
// and the drafts, never while a file moves or a voice note records. never in
// a decoy, never outside onion, never with no network at all, and the same
// with the phone asking for no movement
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/drafts.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/media_progress.dart';
import 'package:kryfo/tor_valve.dart';
import 'package:kryfo/widgets/card_action.dart';
import 'package:kryfo/widgets/reconnect_valve.dart';

// a container's draft rows in memory, each write logged into [log]
class _KeptRows implements DraftRows {
  _KeptRows(this.log);
  final List<String> log;
  final rows = <String, String>{};
  @override
  HaloContainer get container => HaloContainer.everyday;
  @override
  bool get isOpen => true;
  @override
  Future<Draft?> draftOf(String chatId, {required bool group}) async =>
      rows[chatId] == null ? null : Draft(rows[chatId]!);
  @override
  Future<void> putDraft(String chatId, Draft d, {required bool group}) async {
    log.add('draft');
    rows[chatId] = d.text;
  }

  @override
  Future<void> dropDraftRow(String chatId, {required bool group}) async =>
      rows.remove(chatId);
  @override
  Future<List<({String chat, bool group})>> spentDrafts(int now) async => [];
}

void main() {
  final t0 = DateTime(2026, 10, 10, 12);

  ValveStage at(
    Duration waited, {
    bool private = true,
    bool quiet = false,
    bool online = true,
    bool linkUp = false,
    bool busy = false,
    Duration? triedAgo,
    bool failed = false,
    bool blocked = false,
    bool moving = false,
  }) => valveStageAt(
    private: private,
    quiet: quiet,
    online: online,
    waitingSince: t0,
    now: t0.add(waited),
    linkUp: linkUp,
    busy: busy,
    triedAt: triedAgo == null ? null : t0.add(waited).subtract(triedAgo),
    triedFailed: failed,
    restartBlocked: blocked,
    moving: moving,
  );

  // a photo at 90 % over tor, and the chat said "Still
  // connecting" with a reconnect. bytes moving are the connection working
  test('a transfer moving keeps the way out hidden, however long the wait', () {
    expect(at(const Duration(minutes: 3), moving: true), ValveStage.hidden);
    expect(
      at(
        const Duration(minutes: 3),
        moving: true,
        triedAgo: const Duration(minutes: 2),
        failed: true,
      ),
      ValveStage.hidden,
    );
    final v = TorValve(
      reconnect: () async => 'ok',
      restart: () async {},
      clock: () => t0.add(const Duration(minutes: 3)),
    );
    addTearDown(() => transferMovedAt(null));
    transferMovedAt(
      t0.add(const Duration(minutes: 3) - const Duration(seconds: 10)),
    );
    expect(
      v.stageFor(
        private: true,
        quiet: false,
        online: true,
        waitingSince: t0,
        linkUp: false,
      ),
      ValveStage.hidden,
    );
    // the bytes stopped half a minute ago: the way out comes back
    transferMovedAt(t0.add(const Duration(minutes: 2)));
    expect(
      v.stageFor(
        private: true,
        quiet: false,
        online: true,
        waitingSince: t0,
        linkUp: false,
      ),
      ValveStage.offer,
    );
  });

  test('nothing in the first minute, a reconnect after it', () {
    expect(at(const Duration(seconds: 59)), ValveStage.hidden);
    expect(at(const Duration(seconds: 61)), ValveStage.offer);
  });

  test('a send held for their accept is no wait on tor: no way out, and '
      'once their answer lets it go it gets a minute from there', () {
    ValveStage stage(DateTime? from, DateTime now) => valveStageAt(
      private: true,
      quiet: false,
      online: true,
      waitingSince: from,
      now: now,
      linkUp: true,
      busy: false,
      triedAt: null,
      triedFailed: false,
    );
    final written = t0;
    // held two minutes for the accept: nothing shown
    final held = valveWaitFrom(written, awaitsAnswer: true);
    expect(held, isNull);
    expect(stage(held, t0.add(const Duration(minutes: 2))), ValveStage.hidden);
    // the answer came at two minutes: the send is warming, not stuck
    final answered = t0.add(const Duration(minutes: 2));
    final going = valveWaitFrom(
      written,
      awaitsAnswer: false,
      answeredAtMs: answered.millisecondsSinceEpoch,
    );
    expect(going, answered);
    expect(
      stage(going, answered.add(const Duration(seconds: 5))),
      ValveStage.hidden,
    );
    expect(
      stage(going, answered.add(const Duration(seconds: 59))),
      ValveStage.hidden,
    );
    // still not out a minute after the answer: then it is the route
    expect(
      stage(going, answered.add(const Duration(seconds: 61))),
      ValveStage.offer,
    );
    // an answer from before the send changes nothing
    expect(
      valveWaitFrom(
        written,
        awaitsAnswer: false,
        answeredAtMs: t0
            .subtract(const Duration(minutes: 5))
            .millisecondsSinceEpoch,
      ),
      written,
    );
    expect(valveWaitFrom(null, awaitsAnswer: false), isNull);
  });

  test('never in a decoy, never outside onion, never offline', () {
    expect(at(const Duration(minutes: 5), quiet: true), ValveStage.hidden);
    expect(at(const Duration(minutes: 5), private: false), ValveStage.hidden);
    // airplane mode: no restart line, whatever the last reconnect said
    expect(
      at(
        const Duration(minutes: 5),
        online: false,
        triedAgo: const Duration(seconds: 1),
        failed: true,
      ),
      ValveStage.hidden,
    );
  });

  test('a reconnect tor would not take offers the restart at once', () {
    expect(
      at(
        const Duration(minutes: 2),
        triedAgo: const Duration(seconds: 1),
        failed: true,
      ),
      ValveStage.restart,
    );
    // not while a file moves or a voice note records
    expect(
      at(
        const Duration(minutes: 2),
        triedAgo: const Duration(seconds: 1),
        failed: true,
        blocked: true,
      ),
      ValveStage.offer,
    );
  });

  test('one tor took rests a minute, then offers the restart', () {
    const w = Duration(minutes: 3);
    expect(at(w, triedAgo: const Duration(seconds: 30)), ValveStage.cooling);
    expect(at(w, triedAgo: const Duration(seconds: 61)), ValveStage.restart);
    expect(
      at(w, triedAgo: const Duration(seconds: 61), linkUp: true),
      ValveStage.offer,
    );
  });

  test(
    'no hammering: a second reconnect inside the rest is not sent',
    () async {
      var now = t0;
      var calls = 0;
      final v = TorValve(
        reconnect: () async {
          calls++;
          return 'ok';
        },
        restart: () async {},
        clock: () => now,
      );
      await v.tryReconnect();
      now = now.add(const Duration(seconds: 20));
      await v.tryReconnect();
      expect(calls, 1);
      // the route came back inside the rest: still resting
      v.sawLink(true);
      expect(v.triedAt, isNotNull);
      now = now.add(const Duration(seconds: 50));
      await v.tryReconnect();
      expect(calls, 2);
    },
  );

  test('the engine saying tor sleeps on purpose is not a failure', () async {
    final v = TorValve(
      reconnect: () async => 'error: tor is asleep',
      restart: () async {},
      clock: () => t0,
    );
    await v.tryReconnect();
    expect(v.triedFailed, isFalse);
  });

  test('automatic finding its way in is not a failure', () async {
    Future<bool> failed(String answer, {bool runs = true}) async {
      final v = TorValve(
        reconnect: () async => answer,
        restart: () async {},
        passRuns: () => runs,
        clock: () => t0,
      );
      await v.tryReconnect();
      return v.triedFailed;
    }

    for (final a in [
      'error: automatic is connecting',
      'error: automatic has no way in yet',
      'error: bridges could not start',
    ]) {
      expect(await failed(a), isFalse, reason: a);
    }
    // listeners down with no pass to start them
    expect(await failed('error: bridges could not start', runs: false), isTrue);
  });

  test('no network is not a failure either', () async {
    final v = TorValve(
      reconnect: () async => 'error: no network',
      restart: () async {},
      clock: () => t0,
    );
    await v.tryReconnect();
    expect(v.triedFailed, isFalse);
  });

  test('a wait that goes on reconnects by itself, once', () async {
    var now = t0;
    var calls = 0;
    final v = TorValve(
      reconnect: () async {
        calls++;
        return 'ok';
      },
      restart: () async {},
      clock: () => now,
    );
    Future<void> look({bool linkUp = false, bool online = true}) => v.autoTry(
      private: true,
      quiet: false,
      online: online,
      waitingSince: t0,
      linkUp: linkUp,
    );
    // the strip shows at a minute and gets half a minute for a tap
    now = t0.add(const Duration(seconds: 80));
    await look();
    expect(calls, 0);
    // offline, or the route back: nothing to do
    now = t0.add(kValveAutoAfter);
    await look(online: false);
    await look(linkUp: true);
    expect(calls, 0);
    await look();
    expect(calls, 1);
    // tried in this wait, and tor took it: nobody asked for a restart, so
    // the reconnect stays offered, by hand from now on
    now = now.add(const Duration(minutes: 10));
    await look();
    expect(calls, 1);
    ValveStage stage() => v.stageFor(
      private: true,
      quiet: false,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    expect(stage(), ValveStage.offer);
    // the route came back and went again, the same send still waiting
    v.sawLink(true);
    final back = now;
    now = back.add(const Duration(minutes: 1));
    await look();
    expect(calls, 2);
    v.sawLink(true);
    // never more often than kValveAutoEvery, however the route flaps
    now = back.add(const Duration(minutes: 1, seconds: 70));
    v.sawLink(true);
    await look();
    expect(calls, 2);
    now = back.add(const Duration(minutes: 1) + kValveAutoEvery);
    v.sawLink(true);
    await look();
    expect(calls, 3);
  });

  test('one the strip made that tor would not take offers the restart, '
      'one by hand after it as before', () async {
    var now = t0.add(const Duration(minutes: 2));
    final v = TorValve(
      reconnect: () async => 'ok',
      autoReconnect: () async => 'error: control port timeout',
      restart: () async {},
      clock: () => now,
    );
    ValveStage stage() => v.stageFor(
      private: true,
      quiet: false,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    await v.autoTry(
      private: true,
      quiet: false,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    expect(stage(), ValveStage.restart);

    final w = TorValve(
      reconnect: () async => 'ok',
      autoReconnect: () async => 'ok',
      restart: () async {},
      clock: () => now,
    );
    ValveStage wStage() => w.stageFor(
      private: true,
      quiet: false,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    await w.autoTry(
      private: true,
      quiet: false,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    now = now.add(kValveGrace);
    expect(wStage(), ValveStage.offer);
    await w.tryReconnect();
    now = now.add(kValveGrace);
    expect(wStage(), ValveStage.restart);
  });

  test('the strip makes its own engine call, and none in a decoy', () async {
    final calls = <String>[];
    final v = TorValve(
      reconnect: () async {
        calls.add('hand');
        return 'ok';
      },
      autoReconnect: () async {
        calls.add('strip');
        return 'error: too soon';
      },
      restart: () async {},
      clock: () => t0.add(const Duration(minutes: 2)),
    );
    await v.autoTry(
      private: true,
      quiet: true,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    expect(calls, isEmpty);
    await v.autoTry(
      private: true,
      quiet: false,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    expect(calls, ['strip']);
    // a fresh bounce made it wait: the strip still offers the reconnect
    expect(
      v.stageFor(
        private: true,
        quiet: false,
        online: true,
        waitingSince: t0,
        linkUp: false,
      ),
      ValveStage.offer,
    );
  });

  test('an automatic reconnect told to wait still offers one', () async {
    var now = t0.add(const Duration(minutes: 2));
    final v = TorValve(
      reconnect: () async => 'error: automatic is connecting',
      restart: () async {},
      passRuns: () => true,
      clock: () => now,
    );
    await v.autoTry(
      private: true,
      quiet: false,
      online: true,
      waitingSince: t0,
      linkUp: false,
    );
    now = now.add(const Duration(minutes: 2));
    expect(
      v.stageFor(
        private: true,
        quiet: false,
        online: true,
        waitingSince: t0,
        linkUp: false,
      ),
      ValveStage.offer,
    );
  });

  test('the restart keeps the drafts first, and waits for files', () async {
    final order = <String>[];
    var moving = true;
    final v = TorValve(
      reconnect: () async => 'error: control port timeout',
      restart: () async => order.add('restart'),
      beforeRestart: () async => order.add('drafts'),
      busyElsewhere: () => moving,
      clock: () => t0,
    );
    await v.tryRestart();
    expect(order, isEmpty);
    moving = false;
    final mic = Object();
    restartHolds.add(mic);
    await v.tryRestart();
    expect(order, isEmpty);
    restartHolds.remove(mic);
    await v.tryRestart();
    expect(order, ['drafts', 'restart']);
  });

  test('a restart writes every draft still waiting first', () async {
    endProcessForTest();
    final order = <String>[];
    final rows = _KeptRows(order);
    typedDraft(rows, 'alice', const Draft('half a thought'), group: false);
    typedDraft(rows, 'g1', const Draft('see you'), group: true);
    await restartKeepingDrafts(() async {
      order.add('restart');
      return true;
    });
    expect(order, ['draft', 'draft', 'restart']);
    expect(rows.rows, {'alice': 'half a thought', 'g1': 'see you'});
  });

  Widget strip(
    TorValve v, {
    DateTime? since,
    bool online = true,
    bool linkUp = false,
    bool still = false,
  }) => MaterialApp(
    home: MediaQuery(
      data: MediaQueryData(disableAnimations: still),
      child: Scaffold(
        body: ReconnectValve(
          valve: v,
          waitingSince: since,
          private: true,
          quiet: false,
          online: online,
          linkUp: linkUp,
        ),
      ),
    ),
  );

  for (final still in [false, true]) {
    testWidgets('the strip, reconnect then restart (reduced motion: $still)', (
      tester,
    ) async {
      var now = t0;
      final calls = <String>[];
      final v = TorValve(
        reconnect: () async {
          calls.add('reconnect');
          return 'error: control port timeout on DisableNetwork 1';
        },
        restart: () async => calls.add('restart'),
        clock: () => now,
      );
      // the oldest waiting send was written 50s ago: not yet
      now = t0.add(const Duration(seconds: 50));
      await tester.pumpWidget(strip(v, since: t0, still: still));
      expect(find.text(l10n.valveStillConnecting), findsNothing);
      // its own clock, not the screen's: ten seconds on, it shows
      now = t0.add(const Duration(seconds: 61));
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text(l10n.valveStillConnecting), findsOneWidget);

      await tester.tap(find.text(l10n.homeReconnect));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(calls, ['reconnect']);
      expect(find.text(l10n.valveRestartKryfo), findsOneWidget);
      await tester.tap(find.text(l10n.valveRestartKryfo));
      await tester.pump();
      expect(calls, ['reconnect', 'restart']);

      await tester.pumpWidget(strip(v, linkUp: true, still: still));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text(l10n.valveStillConnecting), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a send written long ago shows the way out at once', (
    tester,
  ) async {
    final v = TorValve(
      reconnect: () async => 'ok',
      restart: () async {},
      clock: () => t0,
    );
    await tester.pumpWidget(
      strip(v, since: t0.subtract(const Duration(minutes: 3))),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(l10n.valveStillConnecting), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the strip reconnects by itself when nobody taps', (
    tester,
  ) async {
    var calls = 0;
    final v = TorValve(
      reconnect: () async {
        calls++;
        return 'ok';
      },
      restart: () async {},
      clock: () => t0,
    );
    await tester.pumpWidget(
      strip(v, since: t0.subtract(const Duration(minutes: 2))),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(calls, 0);
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(milliseconds: 400));
    expect(calls, 1);
    expect(find.text(l10n.homeReconnecting), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    expect(calls, 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('airplane mode: no line, no restart', (tester) async {
    final v = TorValve(
      reconnect: () async => 'error: control port timeout',
      restart: () async {},
      clock: () => t0,
    );
    await v.tryReconnect();
    await tester.pumpWidget(
      strip(v, since: t0.subtract(const Duration(minutes: 3)), online: false),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(l10n.valveStillConnecting), findsNothing);
    expect(find.text(l10n.valveCouldNotReconnect), findsNothing);
    expect(find.text(l10n.valveRestartKryfo), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('after a reconnect tor took, the button rests', (tester) async {
    var now = t0;
    var calls = 0;
    final v = TorValve(
      reconnect: () async {
        calls++;
        return 'ok';
      },
      restart: () async {},
      clock: () => now,
    );
    await tester.pumpWidget(
      strip(v, since: t0.subtract(const Duration(minutes: 2))),
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text(l10n.homeReconnect));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(l10n.homeReconnect), findsNothing);
    await tester.tap(find.text(l10n.homeReconnecting));
    await tester.pump();
    expect(calls, 1);
    // a minute on with nothing back: now the restart
    now = now.add(const Duration(seconds: 61));
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(l10n.valveRestartKryfo), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a card answer that changes its words with reduced motion', (
    tester,
  ) async {
    Widget card(String label) => MaterialApp(
      home: MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: Scaffold(
          body: Center(
            child: CardAction(
              label: label,
              onTap: () {},
              fill: Colors.red,
              ink: Colors.black,
              swap: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpWidget(card('Reconnect'));
    await tester.pumpWidget(card('Restart Kryfo'));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Restart Kryfo'), findsOneWidget);
  });
}
