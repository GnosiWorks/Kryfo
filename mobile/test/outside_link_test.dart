// SPDX-License-Identifier: GPL-3.0-or-later
// a kryfo link from another app, a web page or a cold start asks before it
// adds or joins anything, never under the lock, and a no changes nothing.
// an invite's id has to be three words and is held up against the people
// here, and a room's name is cleaned before it is shown. words a request,
// an introduction or a group gave someone here, never checked, go on to the
// door, which asks which one keeps them. the door the link
// would go through is a stand-in that counts its calls
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_guard.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/devices/device_state.dart' show linkedDevicesForTest;
import 'package:kryfo/main.dart'
    show LinkKin, linkedRoleForTest, phoneAddsForTest, rootNavKey;
import 'package:kryfo/rooms.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/kryfo_link_text.dart';

import 'source_body.dart';

const _invite =
    'kryfo://share?id=pilgrim-allow-sky&onion=abcdefghijklmnop.onion'
    '&v=3&bundle=QUJDRA';

String _room({int hours = 2, String name = 'Night shift'}) => RoomLink(
  roomId: 'room-one',
  name: name,
  expiresAt: DateTime.now().add(Duration(hours: hours)).millisecondsSinceEpoch,
  creatorPub: 'a' * 64,
  fcPk: 'b' * 64,
).encode();

class _Door {
  final taken = <String>[];
  Future<String> call(String link) async {
    taken.add(link);
    return 'done';
  }
}

class _World {
  var locked = false;
  late final guard = LockGuard(isLocked: () => locked);
  final door = _Door();
  late BuildContext ctx;
  String? result;
  var finished = false;
  // what the invite's id is to the people here
  (LinkKin, String) kin = (LinkKin.stranger, '');
  final kinAsked = <String>[];

  Future<void> start(WidgetTester t) async {
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    await t.pumpWidget(
      MaterialApp(
        theme: buildHaloTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (c) {
            ctx = c;
            return const Scaffold();
          },
        ),
      ),
    );
  }

  Future<void> open(WidgetTester t, String raw, {String? selfId}) async {
    finished = false;
    result = null;
    takeOutsideLink(
      ctx,
      raw,
      guard: guard,
      act: door.call,
      kin: (link) async {
        kinAsked.add(link);
        return kin;
      },
      here: (_) async => false,
      selfId: selfId,
    ).then((r) {
      result = r;
      finished = true;
    });
    await t.pumpAndSettle();
  }

  // a link tapped in a chat
  Future<void> tap(WidgetTester t, String link) async {
    finished = false;
    followKryfoLink(
      ctx,
      link,
      guard: guard,
      self: () => null,
      act: door.call,
      kin: (link) async {
        kinAsked.add(link);
        return kin;
      },
      here: (_) async => false,
    ).then((_) => finished = true);
    await t.pumpAndSettle();
  }
}

void main() {
  // invites and rooms are the phone's: a linked device takes neither, asks
  // nothing and says where they open
  testWidgets('a linked device sends an invite or a room to its phone', (
    t,
  ) async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    addTearDown(() {
      linkedRoleForTest = false;
      linkedDevicesForTest = false;
    });
    final w = _World();
    await w.start(t);
    for (final link in [_invite, _room()]) {
      await w.open(t, link);
      expect(w.finished, isTrue);
      expect(w.result, l10n.linkedLinkOnPhone);
    }
    expect(w.door.taken, isEmpty);
    expect(w.kinAsked, isEmpty);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
  });

  // once its phone said it adds for it, an invite is asked about as on a
  // phone and goes on to the door, which hands it to the phone. a room
  // stays the phone's
  testWidgets('a linked device whose phone adds for it asks about an invite '
      'and hands it on; a room it still sends to its phone', (t) async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    phoneAddsForTest = true;
    addTearDown(() {
      linkedRoleForTest = false;
      linkedDevicesForTest = false;
      phoneAddsForTest = false;
    });
    final w = _World();
    await w.start(t);
    await w.open(t, _room());
    expect(w.result, l10n.linkedLinkOnPhone);
    expect(w.door.taken, isEmpty);
    // an invite: nothing before the answer, and a no hands nothing on
    await w.open(t, _invite);
    expect(find.text(l10n.kryfoLinkTextAdd('pilgrim-allow-sky')), findsOne);
    expect(w.door.taken, isEmpty);
    await t.tap(find.text(l10n.kryfoLinkTextNotNow));
    await t.pumpAndSettle();
    expect(w.result, isNull);
    expect(w.door.taken, isEmpty);
    await w.open(t, _invite);
    await t.tap(find.text(l10n.kryfoLinkTextAddThem));
    await t.pumpAndSettle();
    expect(w.door.taken, [_invite]);
    // never under the lock
    w.locked = true;
    await w.open(t, _invite);
    expect(w.result, isNull);
    expect(w.door.taken, hasLength(1));
    // a room pasted into the add sheet is the phone's too
    w.locked = false;
    String? own;
    takeOwnLink(
      w.ctx,
      _room(),
      guard: w.guard,
      act: w.door.call,
      here: (_) async => false,
    ).then((r) => own = r);
    await t.pumpAndSettle();
    expect(own, l10n.linkedLinkOnPhone);
    expect(w.door.taken, hasLength(1));
    expect(find.text('Night shift'), findsNothing);
  });

  testWidgets('an invite from outside asks first, and a no adds no one', (
    t,
  ) async {
    final w = _World();
    await w.start(t);
    await w.open(t, _invite);
    expect(find.text(l10n.kryfoLinkTextAdd('pilgrim-allow-sky')), findsOne);
    expect(
      find.text(l10n.kryfoLinkTextThisIsAnInvite('pilgrim-allow-sky')),
      findsOne,
    );
    expect(w.door.taken, isEmpty, reason: 'nothing before the answer');
    await t.tap(find.text(l10n.kryfoLinkTextNotNow));
    await t.pumpAndSettle();
    expect(w.finished, isTrue);
    expect(w.result, isNull);
    expect(w.door.taken, isEmpty);

    await w.open(t, _invite);
    await t.tap(find.text(l10n.kryfoLinkTextAddThem));
    await t.pumpAndSettle();
    expect(w.door.taken, [_invite]);
    expect(w.result, 'done');
  });

  testWidgets('a room link from outside asks before it joins', (t) async {
    final w = _World();
    await w.start(t);
    final link = _room();
    await w.open(t, link);
    expect(find.text('Night shift'), findsOne);
    expect(find.text(l10n.kryfoLinkTextBurnerRoom), findsOne);
    expect(w.door.taken, isEmpty);
    await t.tap(find.text(l10n.kryfoLinkTextNotNow));
    await t.pumpAndSettle();
    expect(w.door.taken, isEmpty);

    await w.open(t, link);
    await t.tap(find.text(l10n.kryfoLinkTextJoin2));
    await t.pumpAndSettle();
    expect(w.door.taken, [link]);
  });

  testWidgets('a tap beside the sheet is a no', (t) async {
    final w = _World();
    await w.start(t);
    await w.open(t, _invite);
    await t.tapAt(const Offset(20, 20));
    await t.pumpAndSettle();
    expect(w.finished, isTrue);
    expect(w.door.taken, isEmpty);
  });

  testWidgets('the question goes as the lock comes up, and adds no one', (
    t,
  ) async {
    final w = _World();
    await w.start(t);
    await w.open(t, _invite);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsOne);
    w.locked = true;
    w.guard.locking();
    await t.pumpAndSettle();
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    expect(w.finished, isTrue);
    expect(w.result, isNull);
    expect(w.door.taken, isEmpty);
  });

  testWidgets('under the lock nothing is asked and nothing taken', (t) async {
    final w = _World();
    await w.start(t);
    w.locked = true;
    await w.open(t, _invite);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    expect(w.finished, isTrue);
    expect(w.door.taken, isEmpty);
  });

  testWidgets('what the door cannot read never reaches it', (t) async {
    final w = _World();
    await w.start(t);
    for (final raw in [
      'kryfo://share?onion=x.onion',
      'kryfo://pair?code=123',
      'kryfo://room?id=x',
      'not a link',
    ]) {
      await w.open(t, raw);
      expect(w.result, l10n.kryfoLinkTextThatLinkIsNot, reason: raw);
    }
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    expect(w.door.taken, isEmpty);
  });

  testWidgets('the question is about the link the door would take', (t) async {
    final w = _World();
    await w.start(t);
    // words around it, or a second link behind it, do not change who it adds
    await w.open(t, 'kryfo://x?$_invite kryfo://share?id=other-name-here');
    expect(find.text(l10n.kryfoLinkTextAdd('pilgrim-allow-sky')), findsOne);
    await t.tap(find.text(l10n.kryfoLinkTextAddThem));
    await t.pumpAndSettle();
    expect(w.door.taken, [_invite]);
  });

  testWidgets('one\'s own invite has nothing to ask, and a closed room '
      'says so and joins nothing', (t) async {
    final w = _World();
    await w.start(t);
    await w.open(t, _invite, selfId: 'pilgrim-allow-sky');
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    // the door says what it is and adds nothing
    expect(w.door.taken, [_invite]);
    await w.open(t, _room(hours: -1));
    expect(find.text(l10n.kryfoLinkTextThisRoomHasClosed), findsOne);
    expect(find.text(l10n.kryfoLinkTextJoin2), findsNothing);
    await t.tap(find.text(l10n.appOk));
    await t.pumpAndSettle();
    expect(w.finished, isTrue);
    expect(w.result, isNull);
    expect(w.door.taken, [_invite]);
  });

  test('every link from outside goes through the question', () {
    final app = sourceOf('lib/app/state.dart');
    final stream = RegExp(
      r'uriLinkStream\.listen\(\(uri\) async \{([\s\S]*?)\n    \}\);',
    ).firstMatch(app)?.group(1);
    final cold = RegExp(
      r'getInitialLink\(\)([\s\S]*?)\.catchError',
    ).firstMatch(app)?.group(1);
    for (final body in [stream, cold]) {
      expect(body, isNotNull);
      expect(body, contains('_outsideLink(uri'));
      expect(body, isNot(contains('handleHaloUri')));
    }
    final outside = RegExp(
      r'Future<void> _outsideLink\(Uri uri, String how\) =>([\s\S]*?)\n      \}\);',
    ).firstMatch(app)?.group(1);
    expect(outside, isNotNull);
    expect(outside, contains('lockGuard.afterUnlock'));
    // of those held under the lock, only the latest
    expect(outside, contains("slot: 'outside-link'"));
    expect(outside, contains('takeOutsideLink('));
    expect(outside, isNot(contains('handleHaloUri')));
  });

  testWidgets('one already in the chats, on the same key, is said so and '
      'nothing is added', (t) async {
    final w = _World()..kin = (LinkKin.kept, 'Ana');
    await w.start(t);
    await w.open(t, _invite);
    expect(w.kinAsked, [_invite]);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    expect(w.result, l10n.kryfoLinkTextYouAlreadyHave('Ana'));
    expect(w.door.taken, isEmpty);
  });

  testWidgets('a contact\'s words on another key are never shown as them, '
      'and add no one', (t) async {
    final w = _World()..kin = (LinkKin.otherKey, 'Ana');
    await w.start(t);
    await w.open(t, _invite);
    expect(find.text(l10n.nameTakenTitle), findsOne);
    expect(find.text(l10n.appLinkWordsTaken('pilgrim-allow-sky')), findsOne);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    await t.tap(find.text(l10n.appOk));
    await t.pumpAndSettle();
    expect(w.finished, isTrue);
    expect(w.result, isNull);
    expect(w.door.taken, isEmpty);
  });

  testWidgets('words someone here is called by are asked about as someone '
      'else', (t) async {
    final w = _World()..kin = (LinkKin.lookalike, 'pilgrim-allow-sky');
    await w.start(t);
    await w.open(t, _invite);
    expect(find.text(l10n.kryfoLinkTextAdd('pilgrim-allow-sky')), findsOne);
    expect(
      find.text(l10n.kryfoLinkTextSomeoneElse('pilgrim-allow-sky')),
      findsOne,
    );
    await t.tap(find.text(l10n.kryfoLinkTextAddThem));
    await t.pumpAndSettle();
    expect(w.door.taken, [_invite]);
  });

  testWidgets('an id that is not three words is no invite', (t) async {
    final w = _World();
    await w.start(t);
    for (final id in [
      'Pilgrim-allow-sky',
      'pilgrim-allow-\u202Eyks',
      'a b c',
    ]) {
      await w.open(
        t,
        'kryfo://share?id=${Uri.encodeQueryComponent(id)}'
        '&onion=abcdefghijklmnop.onion&v=3&bundle=QUJDRA',
      );
      expect(w.result, l10n.kryfoLinkTextThatLinkIsNot, reason: id);
    }
    expect(w.kinAsked, isEmpty);
    expect(w.door.taken, isEmpty);
  });

  testWidgets('a room\'s name is shown without controls, on one line, cut '
      'short, under a title of two lines at most', (t) async {
    final w = _World();
    await w.start(t);
    final long = 'Night\u202E shift\n\t\u200Bcrew ${'x' * 80}';
    await w.open(t, _room(name: long));
    final shown = 'Night shift crew ${'x' * 31}';
    expect(roomLinkName(long), shown);
    final title = find.text(shown);
    expect(title, findsOne);
    final text = t.widget<Text>(title);
    expect(text.maxLines, 2);
    expect(text.overflow, TextOverflow.ellipsis);
    await t.tap(find.text(l10n.kryfoLinkTextNotNow));
    await t.pumpAndSettle();
    // the invite's question is held to two lines too
    await w.open(t, _invite);
    expect(
      t
          .widget<Text>(find.text(l10n.kryfoLinkTextAdd('pilgrim-allow-sky')))
          .maxLines,
      2,
    );
  });

  testWidgets('an invite tapped in a chat for one already here, on the same '
      'key, is said so and nothing is added', (t) async {
    final w = _World()..kin = (LinkKin.kept, 'Ana');
    await w.start(t);
    await w.tap(t, _invite);
    expect(w.kinAsked, [_invite]);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    expect(find.text(l10n.kryfoLinkTextYouAlreadyHave('Ana')), findsOne);
    expect(w.finished, isTrue);
    expect(w.door.taken, isEmpty);
    // the toast's own time out
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  testWidgets('an invite tapped in a chat with a contact\'s words on another '
      'key says so and adds no one', (t) async {
    final w = _World()..kin = (LinkKin.otherKey, 'Ana');
    await w.start(t);
    await w.tap(t, _invite);
    expect(find.text(l10n.nameTakenTitle), findsOne);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    await t.tap(find.text(l10n.appOk));
    await t.pumpAndSettle();
    expect(w.finished, isTrue);
    expect(w.door.taken, isEmpty);
  });

  testWidgets('an invite tapped in a chat from a stranger is asked about, '
      'and a room shows its link before it joins', (t) async {
    final w = _World();
    await w.start(t);
    await w.tap(t, _invite);
    expect(find.text(l10n.kryfoLinkTextAdd('pilgrim-allow-sky')), findsOne);
    await t.tap(find.text(l10n.kryfoLinkTextAddThem));
    await t.pumpAndSettle();
    expect(w.door.taken, [_invite]);
    final room = _room();
    await w.tap(t, room);
    expect(find.text('Night shift'), findsOne);
    expect(w.door.taken, [_invite]);
    await t.tap(find.text(l10n.kryfoLinkTextJoin2));
    await t.pumpAndSettle();
    expect(w.door.taken, [_invite, room]);
    await t.pump(const Duration(seconds: 10));
    await t.pumpAndSettle();
  });

  test('a room\'s name keeps the joiners persian and emoji are written '
      'with, and loses the direction marks', () {
    const persian = 'نیم\u200Cفاصله';
    const family = '\u{1F469}\u200D\u{1F469}\u200D\u{1F467}';
    expect(roomLinkName(persian), persian);
    expect(roomLinkName('$family crew'), '$family crew');
    expect(
      roomLinkName(
        'a\u200Eb\u200Fc\u202Ad\u202Be\u202Cf\u202Dg\u202Eh'
        '\u2066i\u2067j\u2068k\u2069l\u200Bm\u00ADn',
      ),
      'abcdefghijklmn',
    );
  });

  testWidgets('words nobody checked go on to the door unasked: the door '
      'asks which one keeps them', (t) async {
    final w = _World()..kin = (LinkKin.claimed, 'pilgrim-allow-sky');
    await w.start(t);
    await w.open(t, _invite);
    expect(find.text(l10n.kryfoLinkTextAddThem), findsNothing);
    expect(find.text(l10n.nameTakenTitle), findsNothing);
    expect(w.door.taken, [_invite]);
    expect(w.result, 'done');
  });

  testWidgets('the question names the words, says the other chat goes when '
      'there is one, answers as tapped, and never comes under the lock', (
    t,
  ) async {
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    await t.pumpWidget(
      MaterialApp(
        navigatorKey: rootNavKey,
        theme: buildHaloTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(),
      ),
    );
    // under the lock nothing is asked, and nothing is let go
    if (lockGuard.isLocked()) {
      expect(await askTakeNameSheet('pilgrim-allow-sky', chat: false), isFalse);
      await t.pump();
      expect(find.text(l10n.nameTakenTitle), findsNothing);
    }
    lockState.openForTest();
    for (final (chat, tap, want) in [
      (false, l10n.nameTakenUse, true),
      (true, l10n.nameTakenKeep, false),
    ]) {
      bool? got;
      askTakeNameSheet('pilgrim-allow-sky', chat: chat).then((r) => got = r);
      await t.pumpAndSettle();
      expect(find.text(l10n.nameTakenTitle), findsOneWidget);
      expect(find.text('pilgrim-allow-sky'), findsOneWidget);
      expect(
        find.text(chat ? l10n.nameTakenChatLine : l10n.nameTakenLine),
        findsOneWidget,
      );
      // a chat goes with a yes: said in the warning colour
      expect(
        t.widget<Text>(find.text(l10n.nameTakenTitle)).style?.color,
        chat ? HaloColors.rose : isNot(HaloColors.rose),
      );
      if (chat) {
        expect(
          l10n.nameTakenChatLine,
          endsWith('Not sure where the link came from? Keep the one you have.'),
        );
      }
      await t.tap(find.text(tap));
      await t.pumpAndSettle();
      expect(got, want);
      expect(find.text(l10n.nameTakenTitle), findsNothing);
    }
  });
}
