// SPDX-License-Identifier: GPL-3.0-or-later
// a held message's reaction bar and action card stay whole inside the part
// of the screen the status bar, the navigation bar, a cutout and the
// keyboard leave: on every screen size, at the top and the bottom, for a
// message taller than the screen, right to left and in large text
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/reactions/react_hint.dart';
import 'package:kryfo/reactions/reaction_bar.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/chat_parts.dart' show kQuickReactions;
import 'package:kryfo/widgets/desk_menu.dart';
import 'package:kryfo/widgets/file_viewer_parts.dart' show openWithAside;
import 'package:kryfo/widgets/menu_backdrop.dart';
import 'package:kryfo/widgets/menu_place.dart';
import 'package:kryfo/widgets/message_menu.dart';

import 'fallback_text.dart';

// the long card a file of theirs gets: its rows, the open-with note
List<MenuAction> _rows() => [
  for (final l in [
    'Copy',
    'Reply',
    'Forward',
    'Pin',
    'Select',
    'View in Kryfo',
    'Save to device',
    'Share',
  ])
    MenuAction(icon: Icons.circle_outlined, label: l, onTap: () {}),
  MenuAction(
    icon: Icons.open_in_new_rounded,
    label: 'Open with',
    apart: true,
    aside: openWithAside,
    onTap: () {},
  ),
  MenuAction(
    icon: Icons.delete_outline,
    label: 'Delete',
    danger: true,
    onTap: () {},
  ),
];

class Screen {
  final String name;
  final Size size;
  // status bar, side cutouts, navigation bar
  final EdgeInsets bars;
  final double keyboard;
  const Screen(this.name, this.size, this.bars, {this.keyboard = 0});
}

const _small = Screen(
  'small phone',
  Size(320, 568),
  EdgeInsets.only(top: 24, bottom: 24),
);
const _phone = Screen(
  'phone, 3-button bar',
  Size(411, 891),
  EdgeInsets.only(top: 24, bottom: 48),
);
const _screens = [
  _small,
  _phone,
  Screen('tablet', Size(800, 1280), EdgeInsets.only(top: 24, bottom: 48)),
  // the buttons on the side, a cutout on the other
  Screen(
    'tablet sideways',
    Size(1280, 800),
    EdgeInsets.only(left: 32, top: 24, right: 48),
  ),
  Screen('desktop', Size(1280, 800), EdgeInsets.zero),
  Screen(
    'phone, keyboard open',
    Size(411, 891),
    EdgeInsets.only(top: 24, bottom: 48),
    keyboard: 320,
  ),
];

Future<void> _pump(
  WidgetTester t,
  Screen s,
  Rect Function(Size room) bubble, {
  bool atEnd = false,
  TextDirection dir = TextDirection.ltr,
  double scale = 1,
  bool hint = false,
  bool noBar = false,
  bool drawn = false,
  VoidCallback? onHintShown,
}) async {
  const ratio = 2.0;
  t.view.physicalSize = s.size * ratio;
  t.view.devicePixelRatio = ratio;
  final pad = FakeViewPadding(
    left: s.bars.left * ratio,
    top: s.bars.top * ratio,
    right: s.bars.right * ratio,
    bottom: s.bars.bottom * ratio,
  );
  t.view.padding = s.keyboard > 0
      ? FakeViewPadding(
          left: pad.left,
          top: pad.top,
          right: pad.right,
          bottom: 0,
        )
      : pad;
  t.view.viewPadding = pad;
  t.view.viewInsets = FakeViewPadding(bottom: s.keyboard * ratio);
  addTearDown(t.view.reset);
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  final barKey = GlobalKey();
  await t.pumpWidget(
    MaterialApp(
      theme: buildHaloTheme(),
      builder: (c, child) => MediaQuery(
        data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: dir, child: child!),
      ),
      home: Builder(
        builder: (c) => Stack(
          children: [
            // the held bubble, drawn for a shot
            if (drawn)
              Positioned.fill(child: ColoredBox(color: HaloColors.surface)),
            if (drawn)
              Positioned.fromRect(
                rect: bubble(MediaQuery.sizeOf(c)),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: HaloColors.surface3,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            Positioned.fill(
              child: MenuPlace(
                bubble: bubble(MediaQuery.sizeOf(c)),
                atEnd: atEnd,
                bar: noBar
                    ? null
                    : MenuPop(
                        key: barKey,
                        fromRight: atEnd,
                        child: ReactionPicker(
                          replyLabel: 'Reply',
                          emojis: kQuickReactions,
                          selected: null,
                          onPick: (_) {},
                          onReply: () {},
                        ),
                      ),
                hint: hint ? ReactHoldHint(bar: barKey, closing: false) : null,
                onHintShown: onHintShown,
                card: MenuPop(
                  fromRight: atEnd,
                  child: MessageMenuCard(actions: _rows()),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
  await t.pump();
  await t.pump(const Duration(milliseconds: 800));
}

// the card and the bar, whole, inside the screen and clear of every bar,
// cutout and the keyboard; the card's first row on screen
void _inside(WidgetTester t, String where) {
  final mq = MediaQuery.of(t.element(find.byType(MenuPlace)));
  final screen = Offset.zero & mq.size;
  final top = [
    mq.padding.top,
    mq.viewPadding.top,
  ].reduce((a, b) => a > b ? a : b);
  final bottom =
      mq.size.height -
      [
        mq.padding.bottom,
        mq.viewPadding.bottom,
        mq.viewInsets.bottom,
      ].reduce((a, b) => a > b ? a : b);
  final left = mq.viewPadding.left;
  final right = mq.size.width - mq.viewPadding.right;
  final card = t.getRect(find.byType(MessageMenuCard));
  final bar = t.getRect(find.byType(ReactionPicker));
  for (final (name, r) in [('card', card), ('bar', bar)]) {
    final at = '$where: the $name $r';
    expect(screen.contains(r.topLeft), isTrue, reason: at);
    expect(
      r.top,
      greaterThanOrEqualTo(top),
      reason: '$at under the status bar',
    );
    expect(
      r.bottom,
      lessThanOrEqualTo(bottom),
      reason: '$at under a bar or keys',
    );
    expect(r.left, greaterThanOrEqualTo(left), reason: '$at in a cutout');
    expect(r.right, lessThanOrEqualTo(right), reason: '$at past the side');
  }
  // they never overlap each other
  expect(card.overlaps(bar), isFalse, reason: '$where: card on the bar');
  final copy = t.getRect(find.text('Copy'));
  expect(card.contains(copy.center), isTrue, reason: '$where: copy hidden');
  expect(copy.top, greaterThanOrEqualTo(top), reason: '$where: copy hidden');
  expectHouseText(where);
}

void main() {
  // a bubble 60 high at the very top, under the chat's own bar; at the very
  // bottom, over the composer; in the middle; taller than the screen
  final spots = <String, Rect Function(Size)>{
    'top': (s) => Rect.fromLTWH(12, 80, 200, 60),
    'bottom': (s) => Rect.fromLTWH(12, s.height - 140, 200, 60),
    'middle': (s) => Rect.fromLTWH(12, s.height / 2 - 30, 200, 60),
    'longer than the screen': (s) =>
        Rect.fromLTWH(12, -400, 200, s.height + 900),
  };

  for (final s in _screens) {
    for (final spot in spots.entries) {
      for (final end in [false, true]) {
        final name = '${s.name}, ${spot.key}${end ? ', ours' : ''}';
        testWidgets(name, (t) async {
          final bubble = s.keyboard > 0 && spot.key == 'bottom'
              // just over the keys
              ? (Size r) =>
                    Rect.fromLTWH(12, r.height - s.keyboard - 80, 200, 60)
              : spot.value;
          await _pump(t, s, bubble, atEnd: end);
          _inside(t, name);
        });
      }
    }
  }

  for (final scale in [1.3, 2.0]) {
    for (final spot in spots.entries) {
      testWidgets('small phone, text at $scale, ${spot.key}', (t) async {
        await _pump(t, _small, spot.value, scale: scale);
        _inside(t, 'scale $scale ${spot.key}');
      });
    }
  }

  for (final spot in spots.entries) {
    testWidgets('small phone, right to left, ${spot.key}', (t) async {
      await _pump(t, _small, spot.value, dir: TextDirection.rtl, atEnd: true);
      _inside(t, 'rtl ${spot.key}');
      // ours sits on the left in a right-to-left language
      final card = t.getRect(find.byType(MessageMenuCard));
      expect(card.left, 12);
    });
  }

  testWidgets('where everything fits, nothing moves: the bar 14 over the '
      'bubble, the card 10 under it', (t) async {
    final b = Rect.fromLTWH(12, 300, 200, 60);
    await _pump(
      t,
      const Screen('tall', Size(411, 1400), EdgeInsets.zero),
      (_) => b,
    );
    final bar = t.getRect(find.byType(MenuPop).first);
    final card = t.getRect(find.byType(MessageMenuCard));
    expect(bar.top, b.top - 54 - 14);
    expect(card.top, b.bottom + 10);
    expect(card.left, 12);
  });

  // no reaction bar (welcome, or no reactions here): no room is kept for
  // it, the card takes the bar's place by the bubble
  group('no bar', () {
    Future<Rect> card(
      WidgetTester t,
      Screen s,
      Rect Function(Size) b, {
      bool drawn = false,
    }) async {
      await _pump(t, s, b, noBar: true, drawn: drawn);
      expect(find.byType(ReactionPicker), findsNothing);
      return t.getRect(find.byType(MessageMenuCard));
    }

    for (final s in [_small, _phone]) {
      testWidgets('${s.name}, top: the card 10 under the bubble', (t) async {
        final b = Rect.fromLTWH(12, 80, 200, 60);
        expect((await card(t, s, (_) => b)).top, b.bottom + 10);
      });

      testWidgets('${s.name}, bottom: the card 14 over the bubble', (t) async {
        late Rect b;
        final r = await card(t, s, (room) {
          b = Rect.fromLTWH(12, room.height - 140, 200, 60);
          return b;
        });
        expect(r.bottom, b.top - 14);
        expect(r.top, greaterThanOrEqualTo(s.bars.top + kMenuSafeTop));
      });
    }

    testWidgets('small phone, middle: the card stays inside', (t) async {
      final r = await card(
        t,
        _small,
        (room) => Rect.fromLTWH(12, room.height / 2 - 30, 200, 60),
      );
      final room = t.view.physicalSize / t.view.devicePixelRatio;
      expect(r.top, greaterThanOrEqualTo(_small.bars.top + kMenuSafeTop));
      expect(
        r.bottom,
        lessThanOrEqualTo(room.height - _small.bars.bottom - kMenuSafeBottom),
      );
    });

    // KRYFO_SHOTS=<dir>: the bottom case on the small phone as a picture
    testWidgets('shot: no bar', (t) async {
      final shots = Platform.environment['KRYFO_SHOTS'];
      if (shots == null) return;
      await card(
        t,
        _small,
        (room) => Rect.fromLTWH(12, room.height - 140, 200, 60),
        drawn: true,
      );
      final layer = t.binding.renderViews.first.debugLayer! as OffsetLayer;
      await t.runAsync(() async {
        final img = await layer.toImage(
          Offset.zero & t.view.physicalSize,
          pixelRatio: 1,
        );
        final png = await img.toByteData(format: ui.ImageByteFormat.png);
        Directory(shots).createSync(recursive: true);
        final name = Platform.environment['KRYFO_SHOT_NAME'] ?? 'nobar';
        File('$shots/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
      });
    });
  });

  testWidgets('the pill shows over a bar with room, inside the screen', (
    t,
  ) async {
    await _pump(
      t,
      _phone,
      (s) => Rect.fromLTWH(12, s.height / 3, 200, 60),
      hint: true,
    );
    final pill = find.byType(ReactHoldHint);
    expect(pill, findsOneWidget);
    expect(t.getRect(pill).top, greaterThanOrEqualTo(24));
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('the pill is spent only when it is drawn', (t) async {
    var seen = 0;
    // a bubble low on a small screen: the card goes over the bar
    await _pump(
      t,
      _small,
      (s) => Rect.fromLTWH(12, s.height - 140, 200, 60),
      hint: true,
      onHintShown: () => seen++,
    );
    var bar = t.getRect(find.byType(ReactionPicker));
    expect(t.getRect(find.byType(MessageMenuCard)).bottom, lessThan(bar.top));
    expect(seen, 0);
    await t.pump(const Duration(seconds: 3));
    await t.pumpWidget(const SizedBox());
    // with room the pill shows, and says so once
    await _pump(
      t,
      _phone,
      (s) => Rect.fromLTWH(12, s.height / 3, 200, 60),
      hint: true,
      onHintShown: () => seen++,
    );
    bar = t.getRect(find.byType(ReactionPicker));
    expect(t.getRect(find.byType(MessageMenuCard)).top, greaterThan(bar.top));
    await t.pump(const Duration(seconds: 3));
    expect(seen, 1);
  });

  testWidgets('a card over the bar takes the pill\'s place', (t) async {
    await _pump(
      t,
      _small,
      (s) => Rect.fromLTWH(12, s.height - 140, 200, 60),
      hint: true,
    );
    // drawn or not, it is never heard or hit outside its room
    final r = t.getRect(find.byType(ReactHoldHint));
    final bar = t.getRect(find.byType(ReactionPicker));
    final card = t.getRect(find.byType(MessageMenuCard));
    if (card.bottom <= bar.top) {
      expect(find.byType(ReactHoldHint).hitTestable(), findsNothing);
    }
    expect(r.height, 24);
    await t.pump(const Duration(seconds: 3));
  });

  group('the computer\'s menu', () {
    const area = Size(1280, 800);
    const menu = Size(232, 400);
    const safe = EdgeInsets.only(top: 30, bottom: 48, right: 40);

    test('stays clear of the system\'s bars at every corner', () {
      for (final p in [
        const Offset(0, 0),
        const Offset(1279, 0),
        const Offset(0, 799),
        const Offset(1279, 799),
        const Offset(640, 400),
      ]) {
        final o = deskMenuSpot(area: area, menu: menu, point: p, safe: safe);
        final r = o & menu;
        expect(r.top, greaterThanOrEqualTo(safe.top), reason: '$p');
        expect(
          r.bottom,
          lessThanOrEqualTo(area.height - safe.bottom),
          reason: '$p',
        );
        expect(
          r.right,
          lessThanOrEqualTo(area.width - safe.right),
          reason: '$p',
        );
        expect(r.left, greaterThanOrEqualTo(0), reason: '$p');
      }
    });

    test('with no bars it is where it was', () {
      expect(
        deskMenuSpot(area: area, menu: menu, point: const Offset(100, 100)),
        deskMenuSpot(
          area: area,
          menu: menu,
          point: const Offset(100, 100),
          safe: EdgeInsets.zero,
        ),
      );
    });

    testWidgets('a long menu in a short window scrolls inside it', (t) async {
      lockState.openForTest();
      t.view.physicalSize = const Size(800, 360);
      t.view.devicePixelRatio = 1;
      t.view.padding = const FakeViewPadding(top: 24, bottom: 40);
      t.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
      addTearDown(t.view.reset);
      late BuildContext ctx;
      await t.pumpWidget(
        MaterialApp(
          theme: buildHaloTheme(),
          home: Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox.expand();
            },
          ),
        ),
      );
      showDeskMenu<void>(
        ctx,
        label: 'Message',
        note: 'not saved here',
        reactions: DeskReactions(
          emojis: kQuickReactions,
          selected: null,
          onPick: (_) {},
        ),
        groups: (_) => deskGroupsOf(_rows()),
      );
      await t.pump();
      await t.pump(const Duration(milliseconds: 400));
      final r = t.getRect(find.byType(DeskMenu));
      expect(r.top, greaterThanOrEqualTo(24));
      expect(r.bottom, lessThanOrEqualTo(360 - 40));
      expectHouseText('desk menu');
    });
  });
}
