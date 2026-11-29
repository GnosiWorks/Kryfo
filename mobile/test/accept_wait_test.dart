// SPDX-License-Identifier: GPL-3.0-or-later
// a link or code request, accepted: their words wait on their phone until
// our answer reaches them, so the chat says they are on the way, a minute
// at most, and then it is the plain empty chat again
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/accept_wait.dart';

import 'source_body.dart';

void main() {
  test('a minute from the answer, then nothing', () {
    final t0 = DateTime(2026, 11, 28, 22);
    expect(acceptWaitLeft('a', now: t0), isNull);
    noteAcceptWait('a', now: t0);
    expect(
      acceptWaitLeft('a', now: t0.add(const Duration(seconds: 20))),
      const Duration(seconds: 40),
    );
    expect(acceptWaitLeft('a', now: t0.add(kAcceptWait)), isNull);
    // gone for good once it ran out
    expect(acceptWaitLeft('a', now: t0), isNull);
    noteAcceptWait('b', now: t0);
    endAcceptWait('b');
    expect(acceptWaitLeft('b', now: t0), isNull);
  });

  test('only an answered hello starts it', () {
    final src = sourceOf('lib/app/invites_app.dart');
    final from = src.indexOf('Future<void> answerHello(String haloId)');
    expect(from, greaterThan(0));
    final body = src.substring(from, src.indexOf('\n  }\n', from));
    final at = body.indexOf('noteAcceptWait(haloId);');
    expect(at, greaterThan(body.indexOf('if (rows.isEmpty) return;')));
  });

  test('the empty chat says their words are coming while it runs', () {
    final src = sourceOf('lib/screens/chat_screen.dart');
    expect(src, contains('acceptWaitLeft(widget.peerHaloId)'));
    expect(src, contains('l10n.chatTheirWordsComing'));
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync()) as Map;
    expect(en['chatTheirWordsComing'], 'Their messages are on the way…');
  });
}
