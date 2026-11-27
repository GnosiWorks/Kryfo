// SPDX-License-Identifier: GPL-3.0-or-later
// before someone accepts, two messages can be sent to them, and no photo or
// file at all (a stranger's request is words alone). to the developer chat
// a photo or a file takes its slot only once it is cleaned and the chat has
// started, right before its row is written: nothing that is not sent ever
// holds one
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/main.dart' show passableContact;

import 'source_body.dart';

// the code alone, without its comments
String code(String s) => s
    .split('\n')
    .map((l) => l.contains('//') ? l.substring(0, l.indexOf('//')) : l)
    .join('\n');

void main() {
  final src = sourceOf('lib/screens/chat_screen.dart');
  final body = bodyOf(src, 'Future<void> _sendReady(');

  test('the slot is taken only once nothing can stop the send', () {
    final start = body.indexOf('_ensureDevStarted()');
    final locked = body.indexOf('if (_requestLocked || _sayMediaLater())');
    final taken = body.indexOf('_sentCount++');
    final sent = body.indexOf('session.saveMessage(');
    expect(start, greaterThan(0));
    expect(locked, greaterThan(start));
    expect(taken, greaterThan(locked));
    expect(sent, greaterThan(taken));
    expect('return;'.allMatches(body.substring(taken, sent)), isEmpty);
    // no await between the last look and the slot: a second send cannot
    // slip past the cap
    final looked = body.indexOf('}', locked);
    expect('await'.allMatches(body.substring(looked, taken)), isEmpty);
  });

  test('a file and a photo both take it there and nowhere else', () {
    for (final fn in [
      'Future<bool> _sendFileFrom(',
      'Future<void> _sendOneImage(',
      'Future<_Ready?> _readyFile(',
      'Future<_Ready?> _readyPhoto(',
    ]) {
      expect(bodyOf(src, fn), isNot(contains('_sentCount')), reason: fn);
    }
    expect(
      '_sentCount++'.allMatches(bodyOf(src, 'Future<void> _sendReady(')),
      hasLength(1),
    );
  });
  // every way out of the chat for something of ours: words and stickers
  // take a slot before any await, everything else waits for the accept
  test('every send path stops at the cap', () {
    final words = bodyOf(src, 'Future<void> _sendBody(');
    final locked = words.indexOf('if (_requestLocked) return;');
    final taken = words.indexOf('_sentCount++');
    expect(locked, greaterThan(0));
    expect(taken, greaterThan(locked));
    expect('await '.allMatches(code(words.substring(locked, taken))), isEmpty);
    // a row that failed stays and its retry goes: only one never saved
    // gives its slot back
    expect('_sentCount--'.allMatches(words), hasLength(1));
    for (final fn in [
      'Future<void> _sendAppFile(',
      'Future<void> _sendFromSheet(',
      'Future<void> _sendVoice(',
      'Future<bool> _sendFileFrom(',
      'Future<void> _sendFileSet(',
      'Future<void> _sendOneImage(',
      'Future<void> _sendTray(',
    ]) {
      var b = bodyOf(src, fn);
      // a helper it only defines runs nothing before the check
      if (b.contains('Future<void> drop(')) {
        b = b.replaceFirst(bodyOf(b, 'Future<void> drop('), '');
      }
      final at = b.indexOf('_requestLocked || _sayMediaLater()');
      expect(at, greaterThan(0), reason: fn);
      expect(
        // the developer chat's start is the one wait before it
        'await '.allMatches(
          code(b.substring(0, at)).replaceAll('await _ensureDevStarted', ''),
        ),
        isEmpty,
        reason: fn,
      );
    }
    // shared in from another app: the lock first, then the media wait
    final shared = bodyOf(src, 'Future<void> _sendSharedIn(');
    expect(shared, contains('if (!_composerShown)'));
    expect(shared, contains('if (_sayMediaLater()) return;'));
  });

  test('a computer cannot answer into a request through the phone', () {
    final c = {'accepted': 1, 'back_paired': 1, 'blocked': 0, 'shots_on': 0};
    expect(passableContact(c), isTrue);
    expect(passableContact({...c, 'back_paired': 0}), isFalse);
    expect(passableContact({...c, 'accepted': 0}), isFalse);
  });
}
