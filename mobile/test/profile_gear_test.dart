// SPDX-License-Identifier: GPL-3.0-or-later
// the me tab gear: 28 px in the words full colour on a soft round, its
// tap box 48 as the plain icon button had it, 6 px in from the end
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/screens/profile_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';

void main() {
  final gear = find.byIcon(Icons.settings_outlined);
  final button = find.ancestor(of: gear, matching: find.byType(IconButton));
  final round = find.descendant(of: button, matching: find.byType(Material));

  Future<void> open(WidgetTester t, {bool light = false}) async {
    SharedPreferences.setMockInitialValues({});
    lockState.openForTest();
    HaloColors.setLight(light);
    addTearDown(() => HaloColors.setLight(false));
    await t.runAsync(() => devWorld());
    await devOpen(
      t,
      const ProfileScreen(),
      size: const Size(780, 1688),
      still: true,
    );
    await t.pump(const Duration(seconds: 2));
  }

  for (final light in [false, true]) {
    testWidgets('gear on a touch screen, ${light ? 'light' : 'dark'}', (
      t,
    ) async {
      await open(t, light: light);
      expect(t.getSize(gear), const Size.square(kGearIcon));
      expect(kGearIcon, 28);
      final icon = t.widget<Icon>(gear);
      expect(icon.color, HaloColors.text);
      // the tap box keeps 48 and its centre; the round is 44
      expect(t.getSize(button), const Size.square(48));
      expect(t.getSize(round.first), const Size.square(kGearRound));
      expect(t.getCenter(round.first), t.getCenter(button));
      expect(t.getCenter(gear), const Offset(390 - 24 - kGearInset, 28));
      expect(t.widget<Material>(round.first).color, HaloColors.surface3);
      // the words a screen reader and a long press give
      expect(find.byTooltip(l10n.commonSettings), findsOneWidget);
      await devClose(t);
    });
  }

  testWidgets(
    'gear under a computer\'s compact density',
    (t) async {
      await open(t);
      // the round shrinks with the density, the tap box and centre stay
      expect(t.getSize(button), const Size.square(48));
      expect(t.getSize(round.first), const Size.square(40));
      expect(t.getSize(gear), const Size.square(kGearIcon));
      expect(t.getCenter(gear), const Offset(390 - 24 - kGearInset, 28));
      await devClose(t);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.linux),
  );

  testWidgets('a press, a hover and the focus shade the round', (t) async {
    await open(t);
    final style = t.widget<IconButton>(button).style!;
    final ink = HaloColors.text;
    expect(
      style.overlayColor!.resolve({WidgetState.pressed}),
      ink.withValues(alpha: 0.12),
    );
    expect(style.overlayColor!.resolve({WidgetState.focused}), isNotNull);
    expect(style.overlayColor!.resolve({WidgetState.hovered}), isNotNull);
    await devClose(t);
  });
}
