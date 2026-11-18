// SPDX-License-Identifier: GPL-3.0-or-later
// the pill under a message on its way: its words read in both themes, and
// it rests when the phone asks for no movement
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/motion.dart';

import 'a11y_fakes.dart';

void main() {
  tearDown(() => HaloColors.setLight(false));

  for (final light in [true, false]) {
    final theme = light ? 'light' : 'dark';
    for (final (mode, delivered) in [
      (PrivacyMode.normal, false),
      (PrivacyMode.private, false),
      (PrivacyMode.fast, true),
      (PrivacyMode.private, true),
    ]) {
      testWidgets('the $mode pill${delivered ? ', delivered,' : ''} reads '
          'at 4.5:1 in $theme', (t) async {
        await t.pumpWidget(
          bare(
            const Scaffold(
              body: Center(child: SendPill(mode: PrivacyMode.fast)),
            ),
            light: light,
            still: true,
          ),
        );
        await t.pumpWidget(
          bare(
            Scaffold(
              body: Center(
                child: SendPill(mode: mode, delivered: delivered),
              ),
            ),
            light: light,
            still: true,
          ),
        );
        final box = t.widget<Container>(
          find
              .descendant(
                of: find.byType(SendPill),
                matching: find.byType(Container),
              )
              .first,
        );
        final tint = (box.decoration! as BoxDecoration).color!;
        for (final g in [HaloColors.surface, HaloColors.ink]) {
          final ground = Color.alphaBlend(tint, g);
          final words = inks(t, find.byType(SendPill));
          expect(words, isNotEmpty);
          for (final c in words) {
            expect(
              ratio(c, ground),
              greaterThanOrEqualTo(4.5),
              reason: '$c on $ground',
            );
          }
        }
      });
    }
  }

  for (final mode in [PrivacyMode.normal, PrivacyMode.private]) {
    testWidgets('the $mode pill stands still with reduced motion', (t) async {
      await t.pumpWidget(
        bare(
          Scaffold(
            body: Center(child: SendPill(mode: mode)),
          ),
          still: true,
        ),
      );
      // a pill that loops never settles
      await t.pumpAndSettle();
      expect(t.binding.hasScheduledFrame, isFalse);
    });

    testWidgets('the $mode pill turns with motion on', (t) async {
      await t.pumpWidget(
        bare(
          Scaffold(
            body: Center(child: SendPill(mode: mode)),
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 100));
      expect(t.binding.hasScheduledFrame, isTrue);
      await t.pumpWidget(const SizedBox());
    });
  }

  for (final light in [true, false]) {
    testWidgets('a pill waiting for an accept says so and reads at 4.5:1 in '
        '${light ? 'light' : 'dark'}', (t) async {
      await t.pumpWidget(
        bare(
          const Scaffold(
            body: Center(
              child: SendPill(mode: PrivacyMode.private, waiting: true),
            ),
          ),
          light: light,
          still: true,
        ),
      );
      expect(find.text(l10n.pairCodeWaitingForThem), findsOneWidget);
      expect(find.text(l10n.motion3Hops), findsNothing);
      final box = t.widget<Container>(
        find
            .descendant(
              of: find.byType(SendPill),
              matching: find.byType(Container),
            )
            .first,
      );
      final tint = (box.decoration! as BoxDecoration).color!;
      for (final g in [HaloColors.surface, HaloColors.ink]) {
        final ground = Color.alphaBlend(tint, g);
        for (final c in inks(t, find.byType(SendPill))) {
          expect(ratio(c, ground), greaterThanOrEqualTo(4.5));
        }
      }
    });
  }

  for (final mode in PrivacyMode.values) {
    testWidgets('a $mode pill waiting for an accept stands still with motion '
        'on, and turns once they accept', (t) async {
      Widget pill(bool waiting) => bare(
        Scaffold(
          body: Center(
            child: SendPill(mode: mode, waiting: waiting),
          ),
        ),
      );
      await t.pumpWidget(pill(true));
      await t.pumpAndSettle();
      expect(t.binding.hasScheduledFrame, isFalse);
      expect(find.text(l10n.pairCodeWaitingForThem), findsOneWidget);
      await t.pumpWidget(pill(false));
      await t.pump(const Duration(milliseconds: 100));
      if (mode != PrivacyMode.fast) {
        expect(t.binding.hasScheduledFrame, isTrue);
      }
      await t.pumpWidget(const SizedBox());
    });
  }

  OnionHopPainter hop(WidgetTester t) =>
      t.widget<CustomPaint>(find.byKey(const ValueKey('onion-hop'))).painter!
          as OnionHopPainter;

  testWidgets('3 hops: a pip fills the three onions, again every 1.4 s', (
    t,
  ) async {
    await t.pumpWidget(
      bare(
        const Scaffold(
          body: Center(child: SendPill(mode: PrivacyMode.private)),
        ),
      ),
    );
    await t.pump(const Duration(milliseconds: 100));
    // the bubble lands first: nothing yet
    expect(hop(t).c, lessThan(0));
    expect(hop(t).pip, 0);
    await t.pump(const Duration(milliseconds: 600));
    // 400 ms into the run: the pip is out, the first onion full
    expect(hop(t).pip, greaterThan(0));
    expect(hop(t).fill(0), closeTo(1, 0.01));
    expect(hop(t).fill(2), 0);
    await t.pump(const Duration(milliseconds: 400));
    expect(hop(t).fill(2), closeTo(1, 0.01));
    await t.pump(const Duration(milliseconds: 400));
    // they empty for the next run
    await t.pump(const Duration(milliseconds: 150));
    expect(hop(t).fill(0), 0);
    await t.pump(const Duration(milliseconds: 450));
    // the second run, with no lead
    expect(hop(t).c, closeTo(400, 20));
    expect(hop(t).fill(0), closeTo(1, 0.01));
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('a pill switched from 1 hop to 3 hops takes the 3-hop pace', (
    t,
  ) async {
    Widget pill(PrivacyMode m) =>
        bare(Scaffold(body: Center(child: SendPill(mode: m))));
    await t.pumpWidget(pill(PrivacyMode.normal));
    await t.pump(const Duration(milliseconds: 300));
    await t.pumpWidget(pill(PrivacyMode.private));
    await t.pump(const Duration(milliseconds: 1000));
    final a = hop(t).c;
    await t.pump(const Duration(milliseconds: 100));
    final b = hop(t).c;
    // 100 ms of clock is 100 ms of hop, not 175
    expect((b - a) % OnionHopPainter.run, closeTo(100, 10));
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('3 hops with reduced motion: the onions rest full', (t) async {
    await t.pumpWidget(
      bare(
        const Scaffold(
          body: Center(child: SendPill(mode: PrivacyMode.private)),
        ),
        still: true,
      ),
    );
    await t.pump(const Duration(milliseconds: 500));
    for (var i = 0; i < 3; i++) {
      expect(hop(t).fill(i), 1);
    }
    expect(hop(t).pip, 0);
  });

  testWidgets('1 hop keeps its padlock, fast has no marks', (t) async {
    await t.pumpWidget(
      bare(
        const Scaffold(
          body: Center(child: SendPill(mode: PrivacyMode.normal)),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('onion-hop')), findsNothing);
    expect(find.text(l10n.motion1Hop), findsOneWidget);
    await t.pumpWidget(
      bare(
        const Scaffold(
          body: Center(child: SendPill(mode: PrivacyMode.fast)),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('onion-hop')), findsNothing);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('the onions keep the pill as tall as before', (t) async {
    await t.pumpWidget(
      bare(
        const Scaffold(
          body: Center(child: SendPill(mode: PrivacyMode.normal)),
        ),
      ),
    );
    final one = t.getSize(find.byType(SendPill)).height;
    await t.pumpWidget(
      bare(
        const Scaffold(
          body: Center(child: SendPill(mode: PrivacyMode.private)),
        ),
      ),
    );
    expect(t.getSize(find.byType(SendPill)).height, one);
    await t.pumpWidget(const SizedBox());
  });
}
