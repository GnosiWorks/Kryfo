// SPDX-License-Identifier: GPL-3.0-or-later
// a computer is linked from one place alone: the phone's linked computers
// page, its link button, its own scanner. no other scanner, link, paste or
// card starts a link, and the phone says plainly what a link gives away
// before the numbers are confirmed
import 'dart:io';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';

// every dart file under lib/ whose source holds [what], by path
List<String> _holding(Pattern what) => [
  for (final f in Directory('lib').listSync(recursive: true))
    if (f is File &&
        f.path.endsWith('.dart') &&
        !f.path.startsWith('lib/l10n/') &&
        f.readAsStringSync().contains(what))
      f.path,
]..sort();

void main() {
  setUpAll(() => setL10nLocale(const Locale('en')));

  test('only the linked computers page opens the link scanner and runs a '
      'link', () {
    expect(_holding('ScanScreen(link: true)'), [
      'lib/screens/linked_devices_screen.dart',
    ]);
    expect(_holding('.linkFlow('), ['lib/screens/linked_devices_screen.dart']);
    expect(_holding('PhoneLinkFlow('), [
      'lib/app/link_app.dart',
      'lib/devices/link_flow.dart',
    ]);
    // the page's own link button is the way to that scanner
    final page = File(
      'lib/screens/linked_devices_screen.dart',
    ).readAsStringSync();
    expect(RegExp(r'LinkDeviceScreen\(').allMatches(page), hasLength(2));
  });

  test('a link code is taken by the link scanner alone, never by a deep '
      'link or the everyday scanner', () {
    final scan = File('lib/screens/scan_screen.dart').readAsStringSync();
    expect(
      scan,
      contains(
        'widget.link\n'
        '      ? raw.startsWith(kLinkCodePrefix)\n'
        "      : raw.startsWith('kryfo://')",
      ),
    );
    // the code's prefix is a scheme of its own, which no link handler reads
    expect(_holding("'kryfo-link:'"), [
      'lib/devices/link_flow.dart',
      'lib/screens/scan_screen.dart',
    ]);
    final boot = File('lib/app/state_boot.dart').readAsStringSync();
    expect(boot, contains("if (uri.scheme != 'kryfo') return;"));
  });

  test('the phone\'s numbers step says what a link gives away', () {
    final s = File('lib/screens/link_screens.dart').readAsStringSync();
    expect(s, contains('warn: l10n.devicesLinkOwnWarning'));
    expect(
      l10n.devicesLinkOwnWarning,
      'Only link a computer you own and have in front of you. Anyone you '
      'link can read and send all your messages.',
    );
  });
}
