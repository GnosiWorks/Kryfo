// SPDX-License-Identifier: GPL-3.0-or-later
// the pack lines follow the send mode: tor on private, our server on fast
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_mode.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/translate/pack_words.dart';

const _fastKeys = [
  'translatePackLineFast',
  'translatePackLineFastDesk',
  'translatePackLineTwoFast',
  'translatePackLineTwoFastDesk',
  'translateDownloadingFast',
  'translatePrivacyNoteFast',
  'translatePrivacyNoteFastDesk',
];

void main() {
  tearDown(() => onDesktop = false);

  test('only private counts as the tor route', () {
    expect(packsFastFor('private'), isFalse);
    expect(packsFastFor('balanced'), isTrue);
    expect(packsFastFor('fast'), isTrue);
  });

  test('private says tor, fast says our server', () {
    for (final desk in [false, true]) {
      onDesktop = desk;
      expect(packLineFor(false, 'German', '40 MB'), contains('over Tor.'));
      expect(
        packLineFor(true, 'German', '40 MB'),
        endsWith('about 40 MB, downloaded once from our server.'),
      );
      expect(
        packLineTwoFor(false, 'Russian', 'German', '80 MB'),
        contains('over Tor.'),
      );
      expect(
        packLineTwoFor(true, 'Russian', 'German', '80 MB'),
        endsWith('about 80 MB together, downloaded once from our server.'),
      );
      expect(packPrivacyNoteFor(false), contains("doesn't learn who asked"));
      expect(
        packPrivacyNoteFor(true),
        endsWith(
          'On Fast, it comes straight from our server. '
          'We see which pack, and keep no record.',
        ),
      );
      expect(
        packPrivacyNoteFor(true),
        contains(desk ? 'this computer' : 'this phone'),
      );
    }
    expect(packDownloadingFor(false), 'Downloading over Tor');
    expect(packDownloadingFor(true), 'Downloading...');
  });

  test('the no-tor failure fits both modes', () {
    expect(
      l10n.translateFailNoTor,
      "Tor isn't connected yet. Try again once it is.",
    );
  });

  test('every language: fast never says tor, private still does', () {
    final dir = Directory('lib/l10n');
    final arbs = dir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.arb'))
        .toList();
    expect(arbs, hasLength(23));
    for (final f in arbs) {
      final arb = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
      for (final k in _fastKeys) {
        final fast = arb[k] as String;
        final priv = arb[k.replaceFirst('Fast', '')] as String;
        expect(fast, isNot(contains('Tor')), reason: '${f.path} $k');
        expect(fast, isNot(priv), reason: '${f.path} $k');
        if (k != 'translateDownloadingFast') {
          expect(priv, contains('Tor'), reason: '${f.path} $k');
        }
      }
    }
  });

  test('the pack screens ask the send mode', () {
    final sheet = File('lib/translate/pack_sheet.dart').readAsStringSync();
    expect(sheet, contains('packLineFor(fast,'));
    expect(sheet, contains('packLineTwoFor(fast,'));
    final page = File('lib/screens/translation_screen.dart').readAsStringSync();
    expect(page, contains('packPrivacyNoteFor(packsFast)'));
    final voice = File('lib/voice/ui/voice_tx_screen.dart').readAsStringSync();
    expect(voice, contains('packDownloadingFor(packsFast)'));
  });
}
