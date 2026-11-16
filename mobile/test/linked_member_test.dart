// SPDX-License-Identifier: GPL-3.0-or-later
// linked audit S2-S4: a linked computer is its phone in a group. its vote,
// a poll it closes, a mention of me and the members it sends to all name
// the phone's id, never the computer's own container id
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/main.dart'
    show appState, linkedRoleForTest, meAsMemberForTest, ownPhoneIdForTest;

void main() {
  tearDown(() {
    linkedRoleForTest = false;
    ownPhoneIdForTest = null;
    appState.myId = '';
  });

  test('a linked computer votes and closes as its phone', () {
    appState.myId = 'desk-container-id';
    linkedRoleForTest = true;
    ownPhoneIdForTest = 'ana-quiet-river';
    expect(meAsMemberForTest(), 'ana-quiet-river');
  });

  test(
    'a phone, or a computer that has not heard its phone yet, is itself',
    () {
      appState.myId = 'ana-quiet-river';
      expect(meAsMemberForTest(), 'ana-quiet-river');
      linkedRoleForTest = true;
      appState.myId = 'desk-container-id';
      expect(meAsMemberForTest(), 'desk-container-id');
      ownPhoneIdForTest = '';
      expect(meAsMemberForTest(), 'desk-container-id');
    },
  );
}
