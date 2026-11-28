// SPDX-License-Identifier: GPL-3.0-or-later
// every surface drawn over the screens, in an overlay entry or a raw route,
// keeps the house text style: none falls back to flutter's error style with
// its yellow double underline. each is shown over a page with no material,
// as an entry finds the app
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/app_localizations.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart' show lockState;
import 'package:kryfo/reactions/react_hint.dart';
import 'package:kryfo/reactions/reaction_bar.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/chat_parts.dart' show kQuickReactions;
import 'package:kryfo/widgets/desk_menu.dart';
import 'package:kryfo/widgets/file_viewer_parts.dart' show openWithAside;
import 'package:kryfo/widgets/in_app_banner.dart';
import 'package:kryfo/widgets/menu_backdrop.dart';
import 'package:kryfo/widgets/message_menu.dart';
import 'package:kryfo/widgets/motion.dart';
import 'package:kryfo/widgets/text_ground.dart';

import 'fallback_text.dart';

// a page with no material under it, as the navigator's overlay has
Future<BuildContext> bare(WidgetTester t, {bool ground = false}) async {
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  late BuildContext ctx;
  await t.pumpWidget(
    MaterialApp(
      theme: buildHaloTheme(),
      builder: ground ? (_, c) => AppTextGround(child: c!) : null,
      home: ColoredBox(
        color: HaloColors.surface,
        child: Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox.expand();
          },
        ),
      ),
    ),
  );
  return ctx;
}

Future<void> entry(WidgetTester t, BuildContext ctx, Widget child) async {
  Overlay.of(ctx).insert(OverlayEntry(builder: (_) => child));
  await t.pump();
  await t.pump(const Duration(milliseconds: 600));
}

final _actions = [
  MenuAction(icon: Icons.copy_rounded, label: 'Copy', onTap: () {}),
  MenuAction(
    icon: Icons.open_in_new_rounded,
    label: l10n.fileOpenWith,
    apart: true,
    aside: openWithAside,
    onTap: () {},
  ),
];

void main() {
  setUp(lockState.openForTest);

  testWidgets('the check sees text with no ground', (t) async {
    final ctx = await bare(t);
    await entry(t, ctx, const Center(child: Text('loose')));
    expect(fallbackText(), ['loose']);
  });

  testWidgets('the app grounds text in any entry', (t) async {
    final ctx = await bare(t, ground: true);
    await entry(t, ctx, const Center(child: Text('loose')));
    expectHouseText('app ground');
  });

  testWidgets('the long-press card: its rows, the open-with note and the '
      'line under it', (t) async {
    final ctx = await bare(t);
    await entry(
      t,
      ctx,
      Stack(
        children: [
          Positioned(
            top: 100,
            left: 12,
            child: MenuPop(
              fromRight: false,
              child: MessageMenuCard(note: 'not saved here', actions: _actions),
            ),
          ),
        ],
      ),
    );
    expect(find.text(openWithAside), findsOneWidget);
    expectHouseText('message card');
  });

  testWidgets('the reaction bar and its first-time pill', (t) async {
    final ctx = await bare(t);
    final bar = GlobalKey();
    await entry(
      t,
      ctx,
      Stack(
        children: [
          Positioned(
            top: 200,
            left: 12,
            child: MenuPop(
              key: bar,
              fromRight: false,
              child: ReactionPicker(
                replyLabel: 'Reply',
                emojis: kQuickReactions,
                selected: null,
                onPick: (_) {},
                onReply: () {},
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 200 - kReactHintRise,
            height: 24,
            child: ReactHoldHint(bar: bar, closing: false),
          ),
        ],
      ),
    );
    expectHouseText('reaction bar');
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('the computer\'s menu, its reactions and its note', (t) async {
    final ctx = await bare(t);
    showDeskMenu<void>(
      ctx,
      label: 'Message',
      note: 'not saved here',
      reactions: DeskReactions(
        emojis: kQuickReactions,
        selected: null,
        onPick: (_) {},
      ),
      groups: (_) => deskGroupsOf(_actions),
    );
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('not saved here'), findsOneWidget);
    expectHouseText('desk menu');
  });

  testWidgets('a toast', (t) async {
    final ctx = await bare(t);
    showHaloToast(ctx, 'Copied');
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Copied'), findsOneWidget);
    expectHouseText('toast');
    await t.pump(const Duration(seconds: 5));
  });

  testWidgets('the decline toast fits a small phone at 200% in every '
      'language', (t) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    for (final locale in AppLocalizations.supportedLocales) {
      final line = lookupAppLocalizations(locale).requestsDeclinedNotKept;
      late BuildContext ctx;
      await t.pumpWidget(
        MaterialApp(
          theme: buildHaloTheme(),
          builder: (c, child) => MediaQuery(
            data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(2)),
            child: child!,
          ),
          home: Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox.expand();
            },
          ),
        ),
      );
      showHaloToast(ctx, line);
      await t.pump();
      await t.pump(const Duration(milliseconds: 400));
      expect(t.takeException(), isNull, reason: '$locale');
      final box = t.getRect(find.text(line));
      expect(box.left, greaterThanOrEqualTo(0), reason: '$locale');
      expect(box.right, lessThanOrEqualTo(320), reason: '$locale');
      expect(box.bottom, lessThanOrEqualTo(640), reason: '$locale');
      await t.pump(const Duration(seconds: 5));
    }
  });

  testWidgets('the in-app banner', (t) async {
    final ctx = await bare(t);
    final overlay = Overlay.of(ctx);
    bannerOverlay = () => overlay;
    addTearDown(() {
      clearInAppBanner();
      bannerOverlay = null;
    });
    showInAppBanner(
      const BannerNote(chat: 'c', title: 'Ana', body: 'are you there'),
    );
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text('Ana'), findsOneWidget);
    expectHouseText('banner');
    clearInAppBanner();
    await t.pump(const Duration(seconds: 5));
  });

  testWidgets('a raw page with no scaffold', (t) async {
    final ctx = await bare(t);
    Navigator.of(ctx).push(haloRoute<void>(const Text('bare')));
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text('bare'), findsOneWidget);
    expectHouseText('raw page');
  });
}
