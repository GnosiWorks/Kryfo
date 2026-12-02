// SPDX-License-Identifier: GPL-3.0-or-later
// the supporter badge as the approved mockup has it: a mark per tier on its
// amber disc, drawn once when given, whole at once with reduced motion
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/supporter.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/supporter_mark.dart';

import 'narrow_settings.dart' show loadAppFonts;

const _tiers = [
  SupporterTier.supporter,
  SupporterTier.patron,
  SupporterTier.guardian,
];

Widget _host(
  Widget child, {
  bool still = false,
  double scale = 1,
  TextDirection dir = TextDirection.ltr,
}) => MaterialApp(
  theme: buildHaloTheme(),
  debugShowCheckedModeBanner: false,
  home: MediaQuery(
    data: MediaQueryData(
      size: const Size(360, 640),
      disableAnimations: still,
      textScaler: TextScaler.linear(scale),
    ),
    child: Directionality(
      textDirection: dir,
      child: Scaffold(
        backgroundColor: HaloColors.ink,
        body: Center(child: child),
      ),
    ),
  ),
);

// what the phone was asked to buzz
List<String> _haptics() {
  final out = <String>[];
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(SystemChannels.platform, (c) async {
        if (c.method == 'HapticFeedback.vibrate') out.add('${c.arguments}');
        return null;
      });
  addTearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null),
  );
  return out;
}

// [big]: the mockup's large disc too; the fit checks use the app's sizes only
Widget _board({bool big = true}) => SizedBox(
  width: 360,
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final t in _tiers)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (big) SupporterMark(tier: t, size: 88),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Eleni', style: HaloType.sans(size: 14)),
                  BadgeBesideName(on: true, tier: t),
                ],
              ),
              SupporterChip(tier: t, label: tierLabel(t)),
            ],
          ),
        ),
    ],
  ),
);

void main() {
  // read from disk outside the fake clock
  setUpAll(loadAppFonts);

  testWidgets('each tier, large, beside a name and in its chip', (t) async {
    t.view.physicalSize = const Size(360, 400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(_host(RepaintBoundary(child: _board())));
    await t.pump();
    await expectLater(
      find.byType(RepaintBoundary).first,
      matchesGoldenFile('goldens/badge_marks_dark.png'),
    );
  });

  testWidgets('the mark beside a name is the mockup\'s, about 21% bigger', (
    t,
  ) async {
    await t.pumpWidget(_host(const BadgeBesideName(on: true)));
    expect(t.getSize(find.byType(SupporterMark)), const Size(19.4, 19.4));
  });

  for (final tier in _tiers) {
    testWidgets('${tier.name} draws once, then rests and buzzes once', (
      t,
    ) async {
      final buzz = _haptics();
      await t.pumpWidget(_host(SupporterMark(tier: tier, reveal: true)));
      await t.pump(const Duration(milliseconds: 100));
      expect(t.hasRunningAnimations, isTrue);
      expect(buzz, isEmpty);
      // its clock starts on the frame after it is asked to draw
      await t.pump(badgeDrawTime(tier, kBadgeBesideName));
      await t.pump(const Duration(milliseconds: 120));
      expect(t.hasRunningAnimations, isFalse);
      expect(buzz, [
        tier == SupporterTier.guardian
            ? 'HapticFeedbackType.lightImpact'
            : 'HapticFeedbackType.selectionClick',
      ]);
    });
  }

  test('each stroke takes 150 to 250 ms; guardian\'s ring is the one 600', () {
    expect(
      badgeDrawTime(SupporterTier.supporter, 88),
      const Duration(milliseconds: 530),
    );
    expect(
      badgeDrawTime(SupporterTier.guardian, 88),
      const Duration(milliseconds: 1480),
    );
    // at list size the leaflets, sparks and ring stay out
    expect(
      badgeDrawTime(SupporterTier.guardian, kBadgeBesideName),
      const Duration(milliseconds: 900),
    );
  });

  testWidgets('reduced motion: whole at once, no buzz', (t) async {
    final buzz = _haptics();
    await t.pumpWidget(
      _host(
        const SupporterChip(
          tier: SupporterTier.guardian,
          label: 'Guardian',
          reveal: true,
        ),
        still: true,
      ),
    );
    expect(t.hasRunningAnimations, isFalse);
    await t.pump(const Duration(seconds: 2));
    expect(buzz, isEmpty);
  });

  testWidgets('still where it is not given: nothing ticks', (t) async {
    await t.pumpWidget(_host(_board()));
    expect(t.hasRunningAnimations, isFalse);
  });

  testWidgets('a badge that arrives fades in within 180 ms', (t) async {
    await t.pumpWidget(_host(const BadgeBesideName(on: false)));
    await t.pumpWidget(_host(const BadgeBesideName(on: true)));
    double shown() => t
        .widget<FadeTransition>(
          find.descendant(
            of: find.byType(BadgeBesideName),
            matching: find.byType(FadeTransition),
          ),
        )
        .opacity
        .value;
    await t.pump(const Duration(milliseconds: 60));
    expect(shown(), inExclusiveRange(0, 1));
    await t.pump(const Duration(milliseconds: 180));
    expect(shown(), 1);
  });

  for (final lang in ['de', 'ar']) {
    testWidgets('the chips fit in $lang at 200%, right to left in ar', (
      t,
    ) async {
      setL10nLocale(Locale(lang));
      addTearDown(() => setL10nLocale(const Locale('en')));
      await t.pumpWidget(
        _host(
          _board(big: false),
          scale: 2,
          dir: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        ),
      );
      expect(t.takeException(), isNull);
      // the mark grows with the text, up to half again
      expect(
        t.getSize(find.byType(SupporterMark).first).width,
        closeTo(kBadgeBesideName * 1.5, 0.01),
      );
      if (lang == 'ar') {
        // the disc sits before the word, on the right
        final chip = find.byType(SupporterChip).first;
        final mark = find.descendant(
          of: chip,
          matching: find.byType(SupporterMark),
        );
        final word = find.descendant(of: chip, matching: find.byType(Text));
        expect(t.getCenter(mark).dx, greaterThan(t.getCenter(word).dx));
      }
    });
  }

  testWidgets('light theme: ink on wax, no overflow', (t) async {
    HaloColors.setLight(true);
    addTearDown(() => HaloColors.setLight(false));
    await t.pumpWidget(_host(_board()));
    expect(t.takeException(), isNull);
    // the word on the chip is ink on the wax, about 7 to 1
    final w = t.widget<Text>(find.text(tierLabel(SupporterTier.supporter)));
    expect(w.style!.color, kBadgeInk);
  });
}
