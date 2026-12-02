// SPDX-License-Identifier: GPL-3.0-or-later
// a tablet turns and lays out as a computer's window does: list and chat
// side by side in landscape, the phone's page in portrait. a turn keeps the
// open chat and its draft, android's back closes the pane's page first, the
// keyboard lifts the composer once, and the lock and the first steps fit
// sideways. a phone stays a phone, and so does a tablet-sized test screen
// until the android app says tablets turn
import 'package:flutter/material.dart' hide LockState;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart' show AppStateRefresh, appState, homeOnly;
import 'package:kryfo/orientation.dart';
import 'package:kryfo/screens/camera_screen.dart';
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/screens/lock_screen.dart';
import 'package:kryfo/screens/onboarding_screen.dart';
import 'package:kryfo/screens/settings_screen.dart';
import 'package:kryfo/wide/wide_home.dart';
import 'package:kryfo/widgets/nav_bar.dart';

import 'a11y_fakes.dart' show bare;
import 'camera_screen_test.dart' as cam;
import 'pin_flow_fakes.dart';
import 'tablet_fakes.dart';

const _landscape = Size(1280, 800);
const _portrait = Size(800, 1280);
// the smallest landscape that counts as a tablet
const _small = Size(960, 600);
const _bars = EdgeInsets.only(top: 24, bottom: 20);

Finder _chat(String id) =>
    find.byWidgetPredicate((w) => w is ChatScreen && w.peerHaloId == id);

Finder get _composer =>
    find.descendant(of: _chat(tabA), matching: find.byType(TextField)).last;

Future<void> _turn(WidgetTester t, Size size) async {
  t.view.physicalSize = size * 2;
  await t.pump();
  await tabletSettle(t);
}

Future<void> _home(WidgetTester t, Size size) async {
  await tabletWorld(t, size, bars: _bars);
  await t.pumpWidget(tabletApp(tabletHome()));
  await tabletSettle(t);
}

void main() {
  setUp(() => tabletsTurn = true);
  tearDown(() => tabletsTurn = false);

  test('a short side of 600 dp or more turns, a phone stays upright', () {
    const up = [DeviceOrientation.portraitUp];
    expect(orientationsFor(const Size(390, 844)), up);
    expect(orientationsFor(const Size(599, 960)), up);
    for (final s in [_landscape, _portrait, _small]) {
      expect(orientationsFor(s), hasLength(4));
      expect(tabletSized(s), isTrue);
    }
    // only the android app turns: the tests' own 800x600 screen stays a phone
    tabletsTurn = false;
    expect(orientationsFor(_landscape), up);
    expect(tabletSized(_landscape), isFalse);
  });

  testWidgets('two upright holds: the screen turns again after the last', (
    t,
  ) async {
    t.view.physicalSize = _landscape * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    final asked = <String>[];
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (c) async {
        if (c.method == 'SystemChrome.setPreferredOrientations') {
          asked.add((c.arguments as List).join(','));
        }
        return null;
      },
    );
    addTearDown(
      () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    const up = 'DeviceOrientation.portraitUp';
    holdUpright();
    holdUpright();
    expect(orientationHeld, isTrue);
    letGoUpright();
    // the other still holds: nothing turns, a size change asks nothing
    askAppOrientations(again: true);
    reaskUpright();
    expect(orientationHeld, isTrue);
    expect(asked, [up, up, up]);
    letGoUpright();
    expect(orientationHeld, isFalse);
    expect(asked.last.split(','), hasLength(4));
    // a let-go too many changes nothing
    letGoUpright();
    expect(asked, hasLength(4));
  });

  testWidgets('a phone keeps its own page', (t) async {
    await _home(t, const Size(390, 844));
    expect(find.byType(WideHome), findsNothing);
    expect(find.byType(HaloNavBar), findsOneWidget);
    await tabletClose(t);
  });

  testWidgets('landscape: the rail, the list and the chat side by side', (
    t,
  ) async {
    await _home(t, _landscape);
    expect(find.byType(WideHome), findsOneWidget);
    expect(find.byType(WideRail), findsOneWidget);
    expect(find.byType(HaloNavBar), findsNothing);
    await t.tap(find.text(tabA).first);
    await tabletSettle(t);
    expect(_chat(tabA), findsOneWidget);
    // the list stays beside it
    expect(find.text(tabB).hitTestable(), findsWidgets);
    final chat = t.getRect(_chat(tabA));
    expect(chat.left, greaterThan(kRailWidth + kListMin - 1));
    // none of the computer's keys: ctrl+n adds no one, esc closes nothing
    await t.sendKeyDownEvent(LogicalKeyboardKey.escape);
    await t.sendKeyUpEvent(LogicalKeyboardKey.escape);
    await tabletSettle(t);
    expect(_chat(tabA), findsOneWidget);
    await tabletClose(t);
  });

  testWidgets('portrait: the phone\'s page, the chat over the list', (t) async {
    await _home(t, _portrait);
    expect(find.byType(WideHome), findsOneWidget);
    expect(find.byType(WideRail), findsNothing);
    expect(find.byType(HaloNavBar), findsOneWidget);
    await t.tap(find.text(tabA).first);
    await tabletSettle(t);
    expect(_chat(tabA), findsOneWidget);
    expect(t.getRect(_chat(tabA)).width, _portrait.width);
    await tabletClose(t);
  });

  testWidgets('a side inset is taken once: the rail the start\'s, the pane '
      'the end\'s', (t) async {
    await _home(t, _landscape);
    await t.tap(find.text(tabA).first);
    await tabletSettle(t);
    final row = t.getRect(find.text(tabB).first);
    final typing = t.getRect(_composer);
    // a cutout on the left (32 dp), android's bar on the right (48 dp): the
    // whole row moves over by the cutout once, the chat stops short of the bar
    t.view.padding = const FakeViewPadding(left: 64, top: 48, right: 96);
    t.view.viewPadding = t.view.padding;
    await t.pump();
    await tabletSettle(t);
    expect(t.getRect(find.byType(WideRail)).left, 32);
    expect(t.getRect(find.text(tabB).first).left, row.left + 32);
    expect(t.getRect(_composer).left, typing.left + 32);
    expect(
      t.getRect(_composer).right,
      lessThanOrEqualTo(_landscape.width - 48),
    );
    expect(t.getRect(_composer).right, greaterThan(typing.right - 48 - 32));
    await tabletClose(t);
  });

  testWidgets('a turn keeps the open chat and what was typed', (t) async {
    await _home(t, _landscape);
    await t.tap(find.text(tabA).first);
    await tabletSettle(t);
    await t.enterText(_composer, 'half a thought');
    await t.pump();
    for (final s in [_portrait, _landscape, _portrait]) {
      await _turn(t, s);
      expect(_chat(tabA), findsOneWidget);
      expect(t.widget<TextField>(_composer).controller?.text, 'half a thought');
    }
    await tabletClose(t);
  });

  testWidgets('the chat list (a plain notification, a new language) closes '
      'the pane\'s chat too', (t) async {
    await _home(t, _portrait);
    await t.tap(find.text(tabA).first);
    await tabletSettle(t);
    expect(_chat(tabA), findsOneWidget);
    homeOnly();
    await tabletSettle(t);
    expect(_chat(tabA), findsNothing);
    expect(find.text(tabA).hitTestable(), findsWidgets);
    await tabletClose(t);
  });

  testWidgets('the camera from a chat in the pane covers the whole screen', (
    t,
  ) async {
    // the other chat: the turn test leaves a draft in this one's composer
    await _home(t, _landscape);
    await t.tap(find.text(tabB).first);
    await tabletSettle(t);
    cam.plugin(t);
    final sem = t.ensureSemantics();
    await t.pump();
    await t.tap(find.bySemanticsLabel(l10n.chatOpenTheCamera).hitTestable());
    await tabletSettle(t);
    expect(find.byType(CameraScreen), findsOneWidget);
    expect(t.getRect(find.byType(CameraScreen)), Offset.zero & _landscape);
    await t.tap(find.bySemanticsLabel(l10n.cameraClose));
    await tabletSettle(t);
    expect(find.byType(CameraScreen), findsNothing);
    expect(_chat(tabB), findsOneWidget);
    sem.dispose();
    await tabletClose(t);
  });

  testWidgets('back closes the pane\'s page first, on the tab it was on', (
    t,
  ) async {
    await _home(t, _portrait);
    await t.tap(find.text(tabA).first);
    await tabletSettle(t);
    await t.binding.handlePopRoute();
    await tabletSettle(t);
    expect(_chat(tabA), findsNothing);
    expect(find.text(tabA).hitTestable(), findsWidgets);

    // a page opened from the me tab: back closes it and stays on the tab
    await t.tap(find.text(l10n.navBarMe).last);
    await tabletSettle(t);
    await t.tap(find.byTooltip(l10n.commonSettings).last);
    await tabletSettle(t);
    expect(find.byType(SettingsScreen), findsOneWidget);
    await t.binding.handlePopRoute();
    await tabletSettle(t);
    expect(find.byType(SettingsScreen), findsNothing);
    expect(find.text(l10n.profileProfile).hitTestable(), findsOneWidget);
    await tabletClose(t);
  });

  testWidgets('the keyboard lifts the composer once, in both shapes', (
    t,
  ) async {
    for (final size in [_landscape, _portrait]) {
      await _home(t, size);
      await t.tap(find.text(tabA).first);
      await tabletSettle(t);
      const kb = 320.0;
      t.view.viewInsets = const FakeViewPadding(bottom: kb * 2);
      await t.pump();
      await tabletSettle(t);
      final r = t.getRect(_composer);
      expect(r.bottom, lessThanOrEqualTo(size.height - kb));
      // once, not twice: it sits close over the keyboard
      expect(r.bottom, greaterThan(size.height - kb - 120));
      t.view.resetViewInsets();
      await tabletClose(t);
      await t.runAsync(appState.refreshContacts);
    }
  });

  for (final size in [_landscape, _portrait, _small]) {
    final name = '${size.width.round()}x${size.height.round()}';
    testWidgets('the lock screen fits at $name', (t) async {
      await tabletWorld(t, size, bars: _bars);
      final lock = await makeLock(appOnly);
      lock.state.lock();
      await t.pumpWidget(bare(LockScreen(lock: lock.state), still: true));
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
      expect(find.text('5').hitTestable(), findsOneWidget);
      expect(
        find.bySemanticsLabel(l10n.commonDone).hitTestable(),
        findsWidgets,
      );
      await t.pumpWidget(const SizedBox());
    });

    testWidgets('the first steps fit at $name', (t) async {
      await tabletWorld(t, size, bars: _bars);
      await t.pumpWidget(
        tabletApp(OnboardingScreen(appState: appState, onComplete: () {})),
      );
      await tabletSettle(t);
      expect(t.takeException(), isNull);
      expect(find.text(l10n.onboardingBegin).hitTestable(), findsOneWidget);
      // a phone's column, centred
      expect(
        t.getRect(find.text(l10n.onboardingBegin)).center.dx,
        moreOrLessEquals(size.width / 2, epsilon: 1),
      );
      await tabletClose(t);
    });
  }
}
