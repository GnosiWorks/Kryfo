// SPDX-License-Identifier: GPL-3.0-or-later
// review checks for share kryfo offline: what the 4-word check binds and
// how a computer share winds down
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/app_version.dart' show kAppVersion;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/desk/desk_session.dart';
import 'package:kryfo/share_offline/receiver_check_screen.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_check_screen.dart';
import 'package:kryfo/theme.dart';

import 'share_desk_fakes.dart';
import 'share_offline_fakes.dart';

Widget _app(Widget home) => MaterialApp(
  theme: buildHaloTheme(),
  locale: const Locale('en'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
    child: child!,
  ),
  home: home,
);

Future<void> _size(WidgetTester t) async {
  t.view.physicalSize = const Size(390, 844);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
}

void main() {
  setUp(() {
    HaloColors.setLight(true);
    setL10nLocale(const Locale('en'));
  });

  // a computer file's check is the first 11 hex characters (44 bits). the
  // genuine file's hash is public in SHA256SUMS, so a forger appends bytes
  // to their own installer until the start matches: about 2^44 sha-256
  // blocks, minutes on one gpu. 20 characters (80 bits) puts it out of reach
  test('a computer file check carries at least 80 bits', () {
    expect(winFile().hexStart.length, greaterThanOrEqualTo(20));
    expect(linFile().hexStart.length, greaterThanOrEqualTo(20));
  });

  // every genuine android copy of every version shows the same 4 words, so
  // a friend's network can hand over an old kryfo with a known hole and the
  // words still match. the check must name the version on both sides
  testWidgets('the receiver check names its version', (t) async {
    await _size(t);
    await t.pumpWidget(
      _app(
        ReceiverCheckScreen(
          words: const OwnWords(kReleaseWords, true),
          onDone: () {},
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.textContaining(kAppVersion), findsWidgets);
  });

  testWidgets('the sender check names its version', (t) async {
    await _size(t);
    await t.pumpWidget(_app(const ShareCheckScreen(words: kReleaseWords)));
    await t.pumpAndSettle();
    expect(find.textContaining(kAppVersion), findsWidgets);
  });

  // a computer share started again inside the 2-minute grace: the old
  // wind-down must not stop the new server (the phone session waits for it,
  // share_session.dart _settle; the computer session does not)
  test('a new computer share survives the old wind-down', () async {
    final d = FakeDeskShare();
    final sv = _HeldServer();
    final s = DeskShareSession(
      desk: d,
      server: sv,
      pack: DeskPack(own: winFile()),
      mode: DeskMode.lan,
      poll: const Duration(days: 1),
      grace: const Duration(milliseconds: 100),
      minStarting: Duration.zero,
      unreached: const Duration(days: 1),
    );
    await s.begin();
    expect(s.step, DeskStep.page);
    await s.stop();
    await s.begin();
    expect(s.step, DeskStep.page);
    final after = sv.stops.length;
    await Future<void>.delayed(const Duration(milliseconds: 2600));
    expect(
      sv.stops.skip(after).toList(),
      isEmpty,
      reason: 'the first share\'s wind-down stopped the second one',
    );
    s.dispose();
  });
}

// a grace stop keeps the server up, as the engine does while a download
// runs; only a drop takes it down
class _HeldServer extends FakeShareServer {
  @override
  Future<void> stop({Duration grace = Duration.zero, bool drop = false}) async {
    stops.add((grace, drop));
    if (drop) now = const ShareStatus(stopped: 'asked', down: true);
  }
}
