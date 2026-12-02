// SPDX-License-Identifier: GPL-3.0-or-later
// a computer's start: what came while it was off is held, then said once
// as a count. read on the phone, read here or taken back: not counted, and
// older unread messages are not new. nothing held, nothing said
import 'dart:async';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desk_catch_up.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/notifications.dart' show catchUpLine;

void main() {
  final db = Object();
  late Map<String, int> unread;
  late List<(int, int)> said;
  late DeskCatchUp c;

  setUp(() {
    unread = {};
    said = [];
    c = DeskCatchUp(
      unreadOf: (on, chat) async => unread[chat] ?? 0,
      show: (m, n) async => said.add((m, n)),
    );
  });

  test('before it begins nothing is held', () {
    expect(c.hold('lena', db, 'u1'), isFalse);
    expect(c.holding, isFalse);
  });

  test('held while it catches up, then one line for all', () async {
    c.begin();
    for (var i = 0; i < 9; i++) {
      expect(c.hold('lena', db, 'l$i'), isTrue);
    }
    for (var i = 0; i < 5; i++) {
      c.hold('group:g1', db, 'g$i');
    }
    unread = {'lena': 9, 'group:g1': 5};
    final done = Completer<void>();
    final run = c.run(() => done.future);
    expect(said, isEmpty);
    done.complete();
    await run;
    expect(said, [(14, 2)]);
    expect(c.holding, isFalse);
    // caught up: the next one rings as any does
    expect(c.hold('lena', db, 'l9'), isFalse);
  });

  test('read on the phone meanwhile: not counted', () async {
    c.begin();
    c.hold('lena', db, 'l1');
    c.hold('mo', db, 'm1');
    c.hold('mo', db, 'm2');
    // the phone's read came with the sync: the row says none
    unread = {'lena': 0, 'mo': 2};
    await c.run(() async {});
    expect(said, [(2, 1)]);
  });

  test('a chat read, or a message taken back, while it waits', () async {
    c.begin();
    c.hold('lena', db, 'l1');
    c.hold('mo', db, 'm1');
    c.hold('mo', db, 'm2');
    unread = {'lena': 1, 'mo': 2};
    c.read('lena');
    c.gone('m2');
    await c.run(() async {});
    expect(said, [(1, 1)]);
  });

  test('older unread messages are not new', () async {
    c.begin();
    c.hold('lena', db, 'l1');
    unread = {'lena': 40};
    await c.run(() async {});
    expect(said, [(1, 1)]);
  });

  test('nothing new: nothing said', () async {
    c.begin();
    c.hold('lena', db, 'l1');
    await c.run(() async {});
    expect(said, isEmpty);
  });

  test('a wait that never ends stops at its limit', () async {
    final quick = DeskCatchUp(
      unreadOf: (_, _) async => 1,
      show: (m, n) async => said.add((m, n)),
      most: const Duration(milliseconds: 50),
    )..begin();
    quick.hold('lena', db, 'l1');
    await quick.run(() => Completer<void>().future);
    expect(said, [(1, 1)]);
  });

  test('the words: one chat, and several', () {
    expect(catchUpLine(1, 1), '1 new message');
    expect(catchUpLine(3, 1), '3 new messages');
    expect(catchUpLine(14, 5), '14 new messages in 5 chats');
    setL10nLocale(const Locale('ar'));
    addTearDown(() => setL10nLocale(const Locale('en')));
    expect(catchUpLine(14, 5), contains('١٤'));
  });
}
