// SPDX-License-Identifier: GPL-3.0-or-later
// a request from a code or link add waits on this phone until they answer
// the hello: its bubble says it sends when they accept, once, in place of
// waiting to send and waiting for them
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/widgets/motion.dart';

import 'source_body.dart';

void main() {
  test('the words', () {
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync()) as Map;
    expect(en['chatSendsWhenAccepted'], 'Sends when they accept');
  });

  test('a bubble parked for the hello says it, in the pill and the clock', () {
    final src = sourceOf('lib/screens/chat_screen.dart');
    expect(src, contains('final helloParked = parked && helloWaits;'));
    final flat = src.replaceAll(RegExp(r'\s+'), ' ');
    expect(
      flat,
      contains(
        'waitingLabel: helloParked ? l10n.chatSendsWhenAccepted : null,',
      ),
    );
    expect(flat, contains('helloParked: helloParked,'));
    expect(flat, contains('helloWaits: _helloWait.waits,'));
    expect(
      flat,
      contains(
        'semanticLabel: helloParked ? l10n.chatSendsWhenAccepted '
        ': l10n.chatWaitsToSend,',
      ),
    );
  });

  testWidgets('the pill reads the line it is given', (t) async {
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SendPill(
            mode: PrivacyMode.private,
            waiting: true,
            waitingLabel: l10n.chatSendsWhenAccepted,
          ),
        ),
      ),
    );
    expect(find.text(l10n.chatSendsWhenAccepted), findsOneWidget);
    expect(find.text(l10n.pairCodeWaitingForThem), findsNothing);
  });
}
