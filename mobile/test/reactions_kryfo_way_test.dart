// SPDX-License-Identifier: GPL-3.0-or-later
// board 01 and 02: the bar has seven reactions with fokia last; a tap picks;
// holding ❤️ 🔥 😂 or fokia fills a ring for 450 ms, then plays its big
// effect and picks it held; holding 👍 😮 or 😢 is a tap; ours lands with a
// burst; a chip always shows its count and ours wears an amber ring; an
// effect someone held plays once, never twice; reduced motion plays none
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/reactions/fokia_face.dart';
import 'package:kryfo/reactions/reaction_fx.dart';
import 'package:kryfo/reactions/reaction_kinds.dart';
import 'package:kryfo/reactions/replay_store.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/chat_parts.dart';

Widget _app(Widget child, {bool still = false}) => MaterialApp(
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Builder(
    builder: (c) => MediaQuery(
      data: MediaQuery.of(c).copyWith(disableAnimations: still),
      child: Scaffold(body: Center(child: child)),
    ),
  ),
);

Finder _painter<T>() =>
    find.byWidgetPredicate((w) => w is CustomPaint && w.painter is T);

void main() {
  setUp(() {
    setL10nLocale(const Locale('en'));
    reactionPulse.clear();
  });

  test('seven reactions, fokia the seventh, 😢 kept; four go big', () {
    expect(kQuickReactions, ['❤️', '👍', '😂', '😮', '😢', '🔥', kFokia]);
    expect(kBigReactions, {'❤️', '🔥', '😂', kFokia});
  });

  group('the bar', () {
    late List<String> picks, holds;
    Widget bar() => ReactionPicker(
      replyLabel: 'Reply',
      emojis: kQuickReactions,
      selected: '👍',
      onPick: picks.add,
      onHold: holds.add,
      onReply: () {},
    );
    setUp(() {
      picks = [];
      holds = [];
    });

    testWidgets('a tap picks; fokia is drawn, named for a screen reader', (
      t,
    ) async {
      await t.pumpWidget(_app(bar()));
      await t.pumpAndSettle();
      expect(find.byType(FokiaFace), findsOneWidget);
      expect(find.bySemanticsLabel('Fokia'), findsOneWidget);
      expect(find.bySemanticsLabel('Thumbs up, yours'), findsOneWidget);
      await t.tap(find.text('😮'));
      await t.pump();
      expect(picks, ['😮']);
      expect(holds, isEmpty);
    });

    testWidgets('holding a big one 450 ms plays its effect and holds it', (
      t,
    ) async {
      await t.pumpWidget(_app(bar()));
      await t.pumpAndSettle();
      final g = await t.startGesture(t.getCenter(find.text('🔥')));
      await t.pump(const Duration(milliseconds: 300));
      expect(holds, isEmpty);
      await t.pump(const Duration(milliseconds: 200));
      expect(holds, ['🔥']);
      await t.pump();
      expect(_painter<BigEffectPainter>(), findsOneWidget);
      await g.up();
      expect(picks, isEmpty);
      await t.pump(const Duration(seconds: 2));
      await t.pumpAndSettle();
      expect(_painter<BigEffectPainter>(), findsNothing);
    });

    testWidgets('holding 👍 is a tap', (t) async {
      await t.pumpWidget(_app(bar()));
      await t.pumpAndSettle();
      final g = await t.startGesture(t.getCenter(find.text('😢')));
      await t.pump(const Duration(milliseconds: 700));
      await g.up();
      await t.pump();
      expect(holds, isEmpty);
      expect(picks, ['😢']);
    });

    testWidgets('reduced motion: a hold is a tap, no effect', (t) async {
      await t.pumpWidget(_app(bar(), still: true));
      await t.pumpAndSettle();
      final g = await t.startGesture(t.getCenter(find.text('❤️')));
      await t.pump(const Duration(milliseconds: 700));
      await g.up();
      await t.pump();
      expect(holds, isEmpty);
      expect(picks, ['❤️']);
      expect(_painter<BigEffectPainter>(), findsNothing);
    });
  });

  group('chips', () {
    testWidgets('a count even at one; ours in amber; labels say whose', (
      t,
    ) async {
      await t.pumpWidget(
        _app(
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReactionChip(emoji: '❤️', count: 1, popKey: 'a:❤️', mine: true),
              ReactionChip(emoji: kFokia, count: 2, popKey: 'a:f'),
            ],
          ),
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(
        find.bySemanticsLabel('Heart, 1, yours. Tap to take it back'),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel('Fokia, 2. Tap to add yours'),
        findsOneWidget,
      );
      final mine = t.widget<Container>(
        find
            .descendant(
              of: find.byType(ReactionChip).first,
              matching: find.byType(Container),
            )
            .first,
      );
      final border = (mine.decoration! as BoxDecoration).border! as Border;
      expect(border.top.color, HaloColors.amber);
      expect(border.top.width, 1.5);
    });

    testWidgets('ours lands with a burst in its colour', (t) async {
      reactionPulse.send('🔥');
      await t.pumpWidget(
        _app(
          const ReactionChip(emoji: '🔥', count: 1, popKey: 'b:🔥', mine: true),
        ),
      );
      await t.pump();
      await t.pump(const Duration(milliseconds: 16));
      final burst = t.widget<CustomPaint>(_painter<BurstPainter>());
      expect((burst.painter! as BurstPainter).colour, reactionColour('🔥'));
      await t.pumpAndSettle();
      expect(_painter<BurstPainter>(), findsNothing);
    });

    testWidgets('someone else adding plays no burst', (t) async {
      await t.pumpWidget(
        _app(const ReactionChip(emoji: '😂', count: 1, popKey: 'c:😂')),
      );
      await t.pump(const Duration(milliseconds: 16));
      expect(_painter<BurstPainter>(), findsNothing);
      await t.pumpAndSettle();
    });

    testWidgets('reduced motion: no burst', (t) async {
      reactionPulse.send('❤️');
      await t.pumpWidget(
        _app(
          const ReactionChip(emoji: '❤️', count: 1, popKey: 'd:❤️', mine: true),
          still: true,
        ),
      );
      await t.pump();
      await t.pump(const Duration(milliseconds: 16));
      expect(_painter<BurstPainter>(), findsNothing);
      await t.pumpAndSettle();
    });

    testWidgets('a held effect owed plays once, and never again', (t) async {
      replayStore.owe('m7', '❤️');
      await t.pumpWidget(
        _app(const ReactionChip(emoji: '❤️', count: 1, popKey: 'm7:❤️')),
      );
      await t.pump();
      await t.pump(const Duration(milliseconds: 500));
      expect(_painter<BigEffectPainter>(), findsOneWidget);
      expect(replayStore.owes('m7', '❤️'), isFalse);
      await t.pump(const Duration(seconds: 2));
      await t.pumpAndSettle();
      // drawn again: nothing owed, nothing plays
      await t.pumpWidget(_app(const SizedBox()));
      await t.pumpWidget(
        _app(const ReactionChip(emoji: '❤️', count: 1, popKey: 'm7:❤️')),
      );
      await t.pump(const Duration(milliseconds: 600));
      expect(_painter<BigEffectPainter>(), findsNothing);
      await t.pumpAndSettle();
    });

    testWidgets('a chip at zero shrinks out, the row closes up', (t) async {
      Widget row(List<String> es) => _app(
        ReactionChipWrap(
          children: [
            for (final e in es)
              ReactionChip(
                key: ValueKey(e),
                emoji: e,
                count: 1,
                popKey: 'r:$e',
              ),
          ],
        ),
      );
      await t.pumpWidget(row(['❤️', '😂']));
      await t.pumpAndSettle();
      await t.pumpWidget(row(['😂']));
      await t.pump(const Duration(milliseconds: 80));
      // still there on its way out
      expect(find.text('❤️'), findsOneWidget);
      await t.pumpAndSettle();
      expect(find.text('❤️'), findsNothing);
      expect(find.text('😂'), findsOneWidget);
    });
  });

  test('fokia blinks between .53 and .75 of her pop', () {
    expect(fokiaLid(0.2), 0);
    expect(fokiaLid(0.64), 1);
    expect(fokiaLid(0.9), 0);
    expect(fokiaPose(0.13).$2, closeTo(0.82, 0.01));
  });
}
