// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer's start check on stand-ins: a removal the walk brings
// wipes, a list that names it lets sending go, no network says it is
// retrying after its time and goes on until it can tell, and a removal
// that comes then still wipes
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/link_check.dart';
import 'package:kryfo/devices/linked_lock.dart' show LinkedEnd;

class _World {
  final stage = ValueNotifier<LinkCheckStage?>(LinkCheckStage.checking);
  var now = DateTime(2026, 11, 13, 9);
  LinkedEnd? standing;
  var caught = false;
  // one store of two walked
  var some = false;
  var drained = true;
  var online = true;
  var routeUp = false;
  final removed = <LinkedEnd>[];
  var confirmed = 0;
  var over = false;
  // the phone answered this start's ask
  var vouched = false;
  var heals = 0;
  // what the turn after [turns] waits does to the world
  final at = <int, void Function()>{};
  var turns = 0;
  // the stage at each turn
  final seen = <LinkCheckStage?>[];

  LinkCheck check() => LinkCheck(
    stage: stage,
    standing: () async => standing,
    caught: () async => caught
        ? LinkCaught.all
        : some
        ? LinkCaught.some
        : LinkCaught.none,
    drained: () async => drained,
    removed: (why) async {
      removed.add(why);
      over = true;
    },
    confirmed: () => confirmed++,
    over: () => over,
    online: () => online,
    routeUp: () => routeUp,
    vouched: () async => vouched,
    heal: () async => heals++,
    clock: () => now,
    wait: (d) async {
      seen.add(stage.value);
      now = now.add(d);
      turns++;
      at[turns]?.call();
      if (turns > 2000) throw StateError('never ended');
    },
  );

  Duration get since => now.difference(DateTime(2026, 11, 13, 9));
}

void main() {
  test('removed while closed: the walk brings my phone\'s list without '
      'this computer, and it wipes before any chat shows', () async {
    final w = _World();
    w.at[3] = () {
      w.caught = true;
      // the removal is taken as the walk is opened
      w.standing = LinkedEnd.removed;
    };
    await w.check().run();
    expect(w.removed, [LinkedEnd.removed]);
    expect(w.confirmed, 0);
    // the gate stood the whole time: nothing showed, nothing was let go
    expect(w.stage.value, LinkCheckStage.checking);
    expect(w.seen, everyElement(LinkCheckStage.checking));
  });

  test(
    'a removal taken before a kill wipes at once, before any walk',
    () async {
      final w = _World()..standing = LinkedEnd.removed;
      await w.check().run();
      expect(w.removed, [LinkedEnd.removed]);
      expect(w.turns, 0);
    },
  );

  test('still linked: once the walk is in and opened, it opens', () async {
    final w = _World()..routeUp = true;
    w.at[4] = () => w.caught = true;
    await w.check().run();
    expect(w.stage.value, isNull);
    expect(w.confirmed, 1);
    expect(w.removed, isEmpty);
    expect(w.since, const Duration(seconds: 4));
  });

  test('a walk in whose lines were not opened yet does not open it', () async {
    final w = _World()
      ..caught = true
      ..drained = false;
    w.at[6] = () => w.drained = true;
    await w.check().run();
    expect(w.confirmed, 1);
    expect(w.turns, 6);
  });

  test('offline: it says retrying after its time, sending held, and lets '
      'sending go once the list comes', () async {
    final w = _World()..online = false;
    w.at[90] = () {
      w.online = true;
      w.routeUp = true;
    };
    w.at[100] = () => w.caught = true;
    final run = w.check().run();
    await run;
    // retrying from the twentieth second on, never before
    final first = w.seen.indexOf(LinkCheckStage.retrying);
    expect(first, kLinkStuckLeast.inSeconds);
    expect(w.seen.take(first), everyElement(LinkCheckStage.checking));
    expect(w.seen.skip(first), everyElement(LinkCheckStage.retrying));
    expect(w.stage.value, isNull);
    expect(w.confirmed, 1);
    expect(w.removed, isEmpty);
  });

  test('retrying, then the removal comes: it wipes', () async {
    final w = _World()..online = false;
    w.at[200] = () {
      w.caught = true;
      w.standing = LinkedEnd.removed;
    };
    await w.check().run();
    expect(w.seen[150], LinkCheckStage.retrying);
    expect(w.removed, [LinkedEnd.removed]);
    expect(w.confirmed, 0);
    expect(w.stage.value, LinkCheckStage.retrying);
    // after two minutes it looks every five seconds
    expect(w.since, greaterThan(const Duration(minutes: 2)));
  });

  test('tor coming up late: it says checking through tor\'s start and the '
      'fetch, up to its most', () async {
    // the route up at 15 s: retrying at 35 s
    final w = _World();
    w.at[15] = () => w.routeUp = true;
    w.at[60] = () => w.caught = true;
    await w.check().run();
    expect(w.seen.indexOf(LinkCheckStage.retrying), 35);

    // never up: retrying at the most
    final n = _World();
    n.at[80] = () => n.caught = true;
    await n.check().run();
    expect(n.seen.indexOf(LinkCheckStage.retrying), kLinkStuckMost.inSeconds);
  });

  test('a wipe under way ends the check, nothing let go', () async {
    final w = _World();
    w.at[5] = () => w.over = true;
    await w.check().run();
    expect(w.confirmed, 0);
    expect(w.stage.value, LinkCheckStage.checking);
  });

  test('a turn that throws is tried again', () async {
    var n = 0;
    final w = _World();
    final c = LinkCheck(
      stage: w.stage,
      standing: () async => null,
      caught: () async {
        if (++n < 3) throw StateError('not read');
        return LinkCaught.all;
      },
      drained: () async => true,
      removed: (_) async {},
      confirmed: () => w.confirmed++,
      over: () => false,
      online: () => true,
      routeUp: () => true,
      clock: () => w.now,
      wait: (d) async => w.now = w.now.add(d),
    );
    await c.run();
    expect(w.confirmed, 1);
  });

  test('a turn that throws every time, with the route up: retrying after '
      'its least, never confirmed, sending held', () async {
    final w = _World()..routeUp = true;
    final seen = <LinkCheckStage?>[];
    var turns = 0;
    final c = LinkCheck(
      stage: w.stage,
      standing: () async => null,
      caught: () async => throw StateError('no phone pair'),
      drained: () async => true,
      removed: (_) async {},
      confirmed: () => w.confirmed++,
      over: () => turns >= 60,
      online: () => true,
      routeUp: () => true,
      clock: () => w.now,
      wait: (d) async {
        seen.add(w.stage.value);
        w.now = w.now.add(d);
        turns++;
      },
    );
    await c.run();
    expect(w.confirmed, 0);
    expect(seen.indexOf(LinkCheckStage.retrying), kLinkStuckLeast.inSeconds);
    expect(w.stage.value, LinkCheckStage.retrying);
  });

  test('one store walked, the other not: still checking until its time, '
      'and the removal it brings then still wipes', () async {
    final w = _World()
      ..routeUp = true
      ..some = true;
    await w.check().run();
    // retrying 20 s after the route, sending held until two minutes
    expect(w.confirmed, 1);
    expect(w.since, kLinkOneStore);
    expect(w.seen.indexOf(LinkCheckStage.retrying), 20);

    // the second store brings the removal before that
    final r = _World()
      ..routeUp = true
      ..some = true;
    r.at[30] = () {
      r.caught = true;
      r.standing = LinkedEnd.removed;
    };
    await r.check().run();
    expect(r.confirmed, 0);
    expect(r.removed, [LinkedEnd.removed]);
  });

  test('when it says retrying', () {
    bool ends(int s, {bool online = true, int? up, bool failed = false}) =>
        linkCheckStuck(
          since: Duration(seconds: s),
          online: online,
          routeUpFor: up == null ? null : Duration(seconds: up),
          failed: failed,
        );
    expect(ends(19, failed: true), isFalse);
    expect(ends(20, failed: true), isTrue);
    expect(ends(20, up: 5, failed: true), isTrue);
    expect(ends(19, online: false), isFalse);
    expect(ends(20, online: false), isTrue);
    expect(ends(20, up: 19), isFalse);
    expect(ends(20, up: 20), isTrue);
    expect(ends(30, up: 10), isFalse);
    expect(ends(40, up: 20), isTrue);
    expect(ends(44), isFalse);
    expect(ends(45), isTrue);
  });

  test('a walk that never ends: the phone\'s answer to this start\'s ask '
      'confirms it', () async {
    final w = _World()..routeUp = true;
    w.at[90] = () => w.vouched = true;
    await w.check().run();
    expect(w.confirmed, 1);
    expect(w.stage.value, isNull);
    expect(w.seen.contains(LinkCheckStage.retrying), isTrue);
  });

  test(
    'the phone\'s answer never outweighs a removal the walk brought',
    () async {
      final w = _World()..vouched = true;
      w.standing = LinkedEnd.removed;
      await w.check().run();
      expect(w.confirmed, 0);
      expect(w.removed, [LinkedEnd.removed]);
    },
  );

  test('each turn that cannot tell heals, none once it passed', () async {
    final w = _World()..routeUp = true;
    w.at[30] = () => w.caught = true;
    await w.check().run();
    // turns 0 to 29 could not tell
    expect(w.heals, 30);
    expect(w.confirmed, 1);
  });

  test('retry: checking again from the start', () async {
    final w = _World()..routeUp = true;
    late LinkCheck c;
    w.at[50] = () => c.retry();
    w.at[52] = () => w.caught = true;
    c = w.check();
    await c.run();
    expect(w.seen[45], LinkCheckStage.retrying);
    expect(w.seen[51], LinkCheckStage.checking);
    expect(w.confirmed, 1);
  });

  group('the phone asker', () {
    late DateTime now;
    var up = true;
    var sealed = 0;
    var takes = <bool>[];
    final handed = <int>[];

    PhoneAsker<int> asker() => PhoneAsker<int>(
      seal: () async => ++sealed,
      hand: (n) async {
        handed.add(n);
        return takes.isEmpty ? true : takes.removeAt(0);
      },
      routeUp: () => up,
      clock: () => now,
    );

    setUp(() {
      now = DateTime(2026, 11, 25, 9);
      up = true;
      sealed = 0;
      takes = [];
      handed.clear();
    });

    test('nothing sealed or handed while the route is down', () async {
      final a = asker();
      up = false;
      for (var i = 0; i < 100; i++) {
        await a.tick();
        now = now.add(const Duration(minutes: 1));
      }
      expect(sealed, 0);
      expect(handed, isEmpty);
    });

    test('an ask no relay took is handed again, the same one, not sealed '
        'anew', () async {
      final a = asker();
      takes = [false, false, false, true];
      for (var i = 0; i < 40; i++) {
        await a.tick();
        now = now.add(const Duration(seconds: 5));
      }
      // one ask handed four times, taken at 30 s; the next a minute later
      expect(handed.take(4), [1, 1, 1, 1]);
      expect(handed, hasLength(5));
      expect(handed.last, 2);
      expect(sealed, 2);
    });

    test('the gaps double, retry asks at once, an answer ends it', () async {
      final a = asker();
      final at = <int>[];
      final start = now;
      for (var i = 0; i < 8 * 60; i++) {
        final n = handed.length;
        await a.tick();
        if (handed.length > n) at.add(now.difference(start).inMinutes);
        now = now.add(const Duration(minutes: 1));
      }
      expect(at.take(5), [0, 1, 3, 7, 15]);
      a.retry();
      final n = handed.length;
      await a.tick();
      expect(handed.length, n + 1);
      a.answered = true;
      now = now.add(const Duration(hours: 2));
      await a.tick();
      expect(handed.length, n + 1);
    });

    test('an ask the engine stops taking gives way to a fresh one', () async {
      final a = asker();
      takes = List.filled(PhoneAsker.handsMost, false, growable: true);
      for (var i = 0; i < PhoneAsker.handsMost + 1; i++) {
        await a.tick();
        now = now.add(PhoneAsker.handEvery);
      }
      expect(sealed, 2);
    });
  });
}
