// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline's motion: the done mark draws itself in about a
// second and then rests, the arcs and the live dot ring while motion is on,
// and under reduced motion all of it simply shows, with nothing ticking
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/share_widgets.dart';
import 'package:kryfo/theme.dart';

Widget _host(Widget w, {required bool still}) => MaterialApp(
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: still),
    child: child!,
  ),
  home: Scaffold(body: Center(child: w)),
);

void main() {
  testWidgets('done mark: about a second, then still', (t) async {
    await t.pumpWidget(_host(const DoneMark(), still: false));
    expect(t.binding.hasScheduledFrame, isTrue);
    await t.pump(const Duration(milliseconds: 700));
    expect(t.binding.hasScheduledFrame, isTrue);
    await t.pump(const Duration(milliseconds: 800));
    await t.pump();
    expect(t.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('reduced motion: nothing ticks', (t) async {
    await t.pumpWidget(
      _host(
        const Column(
          mainAxisSize: MainAxisSize.min,
          children: [DoneMark(), WifiArcs(), LiveDot(), StepBar(2)],
        ),
        still: true,
      ),
    );
    await t.pump();
    expect(t.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('arcs and the live dot ring on while motion is on', (t) async {
    await t.pumpWidget(
      _host(
        const Column(
          mainAxisSize: MainAxisSize.min,
          children: [WifiArcs(), LiveDot()],
        ),
        still: false,
      ),
    );
    await t.pump(const Duration(seconds: 3));
    expect(t.binding.hasScheduledFrame, isTrue);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('tiles light up one after another', (t) async {
    setL10nLocale(const Locale('en'));
    Widget tiles(bool ok) => _host(
      WordTiles(const ['a', 'b', 'c', 'd'], row: false, ok: ok),
      still: false,
    );
    await t.pumpWidget(tiles(false));
    await t.pumpWidget(tiles(true));
    await t.pump(const Duration(milliseconds: 50));
    // the first has begun, the last waits its 330 ms
    expect(find.byIcon(Icons.check_rounded), findsNothing);
    await t.pump(const Duration(milliseconds: 200));
    expect(find.byIcon(Icons.check_rounded), findsWidgets);
    await t.pumpAndSettle();
    expect(find.byIcon(Icons.check_rounded), findsNWidgets(4));
  });
}
