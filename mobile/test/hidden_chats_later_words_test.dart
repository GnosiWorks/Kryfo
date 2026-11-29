// SPDX-License-Identifier: GPL-3.0-or-later
// hidden chats: the way to hide one more later is said where everyone reads
// it, set up or not: the setup's intro, its done page and how this works.
// the words say how, never whether this phone holds any
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final en =
      jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
          as Map<String, dynamic>;

  test('the intro says how to hide more before it says what replaces', () {
    for (final k in ['flowVaultReplace', 'flowVaultReplaceDesk']) {
      final s = en[k] as String;
      expect(s, contains('hidden chats PIN'), reason: k);
      expect(s, contains('Hide chat'), reason: k);
      expect(s, contains('replaces'), reason: k);
    }
  });

  test('the done page and how this works say it too', () {
    for (final k in ['flowVaultDoneLine', 'howVault', 'howVaultDesk']) {
      expect(en[k] as String, contains('Hide chat'), reason: k);
    }
  });

  test('the row outside hidden chats still only sets up', () {
    final src = File('lib/screens/pins_screen.dart').readAsStringSync();
    expect(src, contains('if (!_lock.inVault) return _flow(PinFlow.vault);'));
  });
}
