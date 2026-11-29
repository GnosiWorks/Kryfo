// SPDX-License-Identifier: GPL-3.0-or-later
// rooms, pairing codes and hidden chats go through tor on every route: on
// fast they ask for it when used, and once a short wait passed with tor
// still not up the place says so in one calm line, and nowhere else
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart' show AppState, AppStateRoute;
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:kryfo/widgets/tor_wait_line.dart';

void main() {
  test('only on fast, past the wait, while tor is not connected', () {
    expect(
      torWaitLineFor(sendMode: 'balanced', torUp: false, overdue: true),
      l10n.torNeedsTrying,
    );
    expect(
      torWaitLineFor(sendMode: 'balanced', torUp: false, overdue: false),
      isNull,
    );
    expect(
      torWaitLineFor(sendMode: 'balanced', torUp: true, overdue: true),
      isNull,
    );
    // the private route waits on tor for everything, and says so already
    expect(
      torWaitLineFor(sendMode: 'private', torUp: false, overdue: true),
      isNull,
    );
  });

  test('tor connected with the direct route down says nothing', () {
    final app = AppState()..sendModeForTest = 'balanced';
    final t0 = DateTime.now().subtract(const Duration(minutes: 1));
    app.setTorStatusForTest(TorStatus.starting);
    app.torWanted(now: t0);
    expect(torWaitLine(app), l10n.torNeedsTrying);
    app.setTorStatusForTest(TorStatus.bootstrapped);
    app.setRouteOKForTest(false);
    expect(torWaitLine(app), isNull);
  });
}
