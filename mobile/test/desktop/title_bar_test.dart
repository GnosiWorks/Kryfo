// SPDX-License-Identifier: GPL-3.0-or-later
// the window's own title bar: drawn only when the runner says the app owns
// the frame, names the section and never a chat, and its buttons ask the
// runner for what the system's would do
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/desktop/title_bar.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';

const _channel = MethodChannel('kryfo/desktop');

class _Counter extends StatefulWidget {
  const _Counter();
  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int n = 0;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => setState(() => n++),
    child: Container(
      color: const Color(0xFF000000),
      alignment: Alignment.center,
      child: Text('taps $n h ${MediaQuery.sizeOf(context).height.round()}'),
    ),
  );
}

Widget _app({Widget? home, bool Function()? plain, Listenable? watch}) =>
    MaterialApp(
      theme: buildHaloTheme(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (_, child) => deskFramed(child!, plain: plain, watch: watch),
      home: home ?? const _Counter(),
    );

void _window({
  bool custom = true,
  bool max = false,
  bool active = true,
  String style = 'windows',
  String? layout,
}) => deskWindow.heard({
  'custom': custom,
  'max': max,
  'active': active,
  'style': style,
  'layout': ?layout,
});

void main() {
  final calls = <String>[];
  final rects = <List<int>>[];

  setUp(() {
    onDesktop = true;
    calls.clear();
    rects.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (call) async {
          calls.add(call.method);
          if (call.method == 'titleBar') {
            rects.add((call.arguments as List).cast<int>());
          }
          return null;
        });
  });

  tearDown(() {
    onDesktop = false;
    deskBarSaysRects = Platform.isWindows;
    deskWindow.heard({'custom': false});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  });

  test('gtk layouts become the buttons of each side', () {
    const min = DeskBarButton.minimize;
    const max = DeskBarButton.maximize;
    const close = DeskBarButton.close;
    void sides(String layout, List<DeskBarButton> a, List<DeskBarButton> b) {
      final got = barLayoutOf(layout);
      expect(got.$1, a, reason: layout);
      expect(got.$2, b, reason: layout);
    }

    sides('appmenu:close', [], [close]);
    sides('close,minimize,maximize:', [close, min, max], []);
    sides('icon:minimize,maximize,close', [], [min, max, close]);
    sides('', [], []);
  });

  test('both runners answer what the bar asks', () {
    final win = File('windows/runner/flutter_window.cpp').readAsStringSync();
    for (final m in [
      'windowState',
      'titleBar',
      'windowMin',
      'windowMax',
      'windowClose',
    ]) {
      expect(win, contains('call.method_name() == "$m"'), reason: m);
    }
    expect(win, contains('InvokeMethod("window"'));
    expect(win, contains('InvokeMethod("maxButton"'));
    final linux = File('linux/runner/my_application.cc').readAsStringSync();
    for (final m in [
      'windowState',
      'windowMin',
      'windowMax',
      'windowClose',
      'windowDrag',
      'windowDouble',
      'windowMenu',
    ]) {
      expect(linux, contains('fl_method_call_get_name(call), "$m"'), reason: m);
    }
    // windows: the caption is the app's, the snap layouts' button is told
    // to the system, a contrast theme gets the system's bar back
    final frame = File('windows/runner/win32_window.cpp').readAsStringSync();
    for (final w in [
      'WM_NCCALCSIZE',
      'HTMAXBUTTON',
      'HTCAPTION',
      'HTTRANSPARENT',
      'SPI_GETHIGHCONTRAST',
    ]) {
      expect(frame, contains(w), reason: w);
    }
    // the window's own name never follows the screen: the taskbar and a
    // screen share's picker say Kryfo
    final bar = File('lib/desktop/title_bar.dart').readAsStringSync();
    expect(bar, isNot(contains('setTitle')));
    expect(win, isNot(contains('SetWindowText')));
    expect(linux, isNot(contains('gtk_window_set_title(window, section')));
    // the escape hatch takes only KRYFO_SYSTEM_TITLE=1; a resize step that
    // changes nothing is not said; the view's own proc survives its window;
    // gtk's settings let go of the window with it
    expect(frame, contains("v[0] == L'1'"));
    expect(win, contains('if (said == said_frame_) return;'));
    expect(frame, contains('CallWindowProc(g_child_proc,'));
    expect(
      linux,
      contains(
        'g_signal_connect_object(gtk_settings_get_default(),\n'
        '                            "notify::gtk-decoration-layout"',
      ),
    );
  });

  testWidgets('the phone gets no bar and no extra widget', (t) async {
    onDesktop = false;
    _window();
    await t.pumpWidget(_app());
    expect(find.byType(DeskTitleBar), findsNothing);
    expect(find.text('taps 0 h 600'), findsOneWidget);
  });

  testWidgets('no bar until the runner says the app owns the frame', (t) async {
    await t.pumpWidget(_app());
    expect(find.byType(DeskTitleBar), findsNothing);
    expect(find.text('taps 0 h 600'), findsOneWidget);
    await t.tap(find.byType(_Counter));
    _window();
    await t.pump();
    // 32 px of bar, the app under it keeps its state and knows its height
    expect(t.getSize(find.byType(DeskTitleBar)).height, 32);
    expect(find.text('taps 1 h 568'), findsOneWidget);
    // a contrast theme: the system's bar again
    _window(custom: false);
    await t.pump();
    expect(find.byType(DeskTitleBar), findsNothing);
    expect(find.text('taps 1 h 600'), findsOneWidget);
  });

  testWidgets('the bar names the section, and only Kryfo while locked', (
    t,
  ) async {
    _window();
    final locked = ValueNotifier(false);
    final name = ValueNotifier('Chats');
    await t.pumpWidget(
      _app(
        watch: locked,
        plain: () => locked.value,
        home: ValueListenableBuilder(
          valueListenable: name,
          builder: (_, n, _) => DeskSection(name: n, child: const _Counter()),
        ),
      ),
    );
    await t.pumpAndSettle();
    Finder inBar(String s) =>
        find.descendant(of: find.byType(DeskTitleBar), matching: find.text(s));
    expect(inBar('Chats'), findsOneWidget);
    name.value = 'Tools';
    await t.pumpAndSettle();
    expect(inBar('Tools'), findsOneWidget);
    expect(inBar('Chats'), findsNothing);
    locked.value = true;
    await t.pumpAndSettle();
    expect(inBar('Kryfo'), findsOneWidget);
    expect(inBar('Tools'), findsNothing);
    locked.value = false;
    await t.pumpAndSettle();
    expect(inBar('Tools'), findsOneWidget);
    // a page over the tab names itself, and gives the name back
    final token = Object();
    deskSectionEnter(token, 'Settings');
    await t.pumpAndSettle();
    expect(inBar('Settings'), findsOneWidget);
    deskSectionLeave(token);
    await t.pumpAndSettle();
    expect(inBar('Tools'), findsOneWidget);
  });

  testWidgets('the three buttons are named and ask the runner', (t) async {
    final handle = t.ensureSemantics();
    _window();
    await t.pumpWidget(_app());
    await t.pump();
    await t.tap(find.bySemanticsLabel(l10n.deskBarMinimize));
    await t.tap(find.bySemanticsLabel(l10n.deskBarMaximize));
    await t.tap(find.bySemanticsLabel(l10n.commonClose));
    await t.pump();
    expect(calls.where((c) => c.startsWith('window')), [
      'windowMin',
      'windowMax',
      'windowClose',
    ]);
    // windows' own word for the button of a maximized window
    _window(max: true);
    await t.pump();
    expect(find.bySemanticsLabel(l10n.deskBarRestore), findsOneWidget);
    expect(find.bySemanticsLabel(l10n.deskBarMaximize), findsNothing);
    // 46 by 32 each, the close button at the window's corner
    final close = t.getRect(find.bySemanticsLabel(l10n.commonClose));
    expect(close.size, const Size(46, 32));
    expect(close.topRight, const Offset(800, 0));
    // the seal and the name are decoration to a screen reader
    expect(find.bySemanticsLabel('Kryfo'), findsNothing);
    handle.dispose();
  });

  testWidgets('the buttons stay on the right in a right-to-left language', (
    t,
  ) async {
    final handle = t.ensureSemantics();
    _window();
    await t.pumpWidget(
      Directionality(textDirection: TextDirection.rtl, child: _app()),
    );
    await t.pump();
    expect(
      t.getRect(find.bySemanticsLabel(l10n.commonClose)).topRight,
      const Offset(800, 0),
    );
    handle.dispose();
  });

  for (final dpr in [1.0, 1.5]) {
    testWidgets('windows hears the bar\'s hit test rects at dpr $dpr', (
      t,
    ) async {
      final handle = t.ensureSemantics();
      deskBarSaysRects = true;
      t.view.devicePixelRatio = dpr;
      t.view.physicalSize = Size(800 * dpr, 600 * dpr);
      addTearDown(t.view.reset);
      int px(double v) => (v * dpr).round();
      for (final max in [false, true]) {
        _window(max: max);
        await t.pumpWidget(_app());
        await t.pump();
        // height, maximize l t r b, the buttons' start and end, in view pixels
        final m = t.getRect(
          find.bySemanticsLabel(
            max ? l10n.deskBarRestore : l10n.deskBarMaximize,
          ),
        );
        final f = t.getRect(find.bySemanticsLabel(l10n.deskBarMinimize));
        final c = t.getRect(find.bySemanticsLabel(l10n.commonClose));
        expect(rects.last, [
          px(32),
          px(m.left),
          px(m.top),
          px(m.right),
          px(m.bottom),
          px(f.left),
          px(c.right),
        ], reason: 'max $max');
        expect(rects.last[6], px(800), reason: 'close reaches the edge');
        expect(rects.last[5], px(800 - 138));
      }
      // nothing new laid out: nothing said again
      final said = rects.length;
      await t.pump();
      expect(rects.length, said);
      // the bar goes: the whole view is the app's again
      _window(custom: false);
      await t.pump();
      expect(rects.last, [0, 0, 0, 0, 0, 0, 0]);
      handle.dispose();
    });
  }

  testWidgets('the maximize pill follows what windows says of the pointer', (
    t,
  ) async {
    final handle = t.ensureSemantics();
    deskBarSaysRects = true;
    _window();
    await t.pumpWidget(_app());
    await t.pump();
    Color pill() {
      final max = find.bySemanticsLabel(l10n.deskBarMaximize);
      final box = t.widget<AnimatedContainer>(
        find.descendant(of: max, matching: find.byType(AnimatedContainer)),
      );
      return (box.decoration! as BoxDecoration).color!;
    }

    final away = pill();
    expect(away.a, 0);
    deskWindow.heardMaxButton(1);
    await t.pumpAndSettle();
    final over = pill();
    expect(over, HaloColors.surface3);
    deskWindow.heardMaxButton(2);
    await t.pumpAndSettle();
    expect(pill(), HaloColors.line2);
    deskWindow.heardMaxButton(0);
    await t.pumpAndSettle();
    expect(pill().a, 0);
    // flutter's own hover cannot light it while windows owns the pointer
    final g = await t.createGesture(kind: PointerDeviceKind.mouse);
    await g.addPointer(
      location: t.getCenter(find.bySemanticsLabel(l10n.deskBarMaximize)),
    );
    await t.pumpAndSettle();
    expect(pill().a, 0);
    await g.removePointer();
    handle.dispose();
  });

  testWidgets('gnome: the person\'s buttons, and the bar drags the window', (
    t,
  ) async {
    final handle = t.ensureSemantics();
    _window(style: 'gnome', layout: 'appmenu:close');
    await t.pumpWidget(_app());
    await t.pump();
    expect(t.getSize(find.byType(DeskTitleBar)).height, 46);
    expect(find.bySemanticsLabel(l10n.commonClose), findsOneWidget);
    expect(find.bySemanticsLabel(l10n.deskBarMinimize), findsNothing);
    expect(find.bySemanticsLabel(l10n.deskBarMaximize), findsNothing);
    // close on the left when the person put it there
    _window(style: 'gnome', layout: 'close,minimize,maximize:');
    await t.pump();
    expect(
      t.getCenter(find.bySemanticsLabel(l10n.commonClose)).dx,
      lessThan(40),
    );
    expect(find.bySemanticsLabel(l10n.deskBarMinimize), findsOneWidget);
    await t.drag(find.byType(DeskTitleBar), const Offset(60, 0));
    await t.pump();
    expect(calls, contains('windowDrag'));
    // the right button opens the desktop's window menu
    final g = await t.startGesture(
      const Offset(400, 20),
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await g.up();
    await t.pump();
    expect(calls, contains('windowMenu'));
    handle.dispose();
    // the double tap's timer
    await t.pump(const Duration(milliseconds: 400));
  });

  testWidgets('gnome: a button answers at once and never meets the drag', (
    t,
  ) async {
    final handle = t.ensureSemantics();
    _window(style: 'gnome', layout: 'appmenu:minimize,maximize,close');
    await t.pumpWidget(_app());
    await t.pump();
    final close = find.bySemanticsLabel(l10n.commonClose);
    final min = find.bySemanticsLabel(l10n.deskBarMinimize);
    // one click: closed now, not after a double click's wait
    await t.tap(close);
    await t.pump();
    expect(calls, ['windowClose']);
    calls.clear();
    // a quick double click on close closes, it never maximizes
    await t.tap(close);
    await t.pump(const Duration(milliseconds: 60));
    await t.tap(close);
    await t.pump(const Duration(milliseconds: 400));
    expect(calls, ['windowClose', 'windowClose']);
    calls.clear();
    // a shaky click on a button presses it, it does not drag the window
    await t.drag(min, const Offset(6, 0));
    await t.pump(const Duration(milliseconds: 400));
    expect(calls, isNot(contains('windowDrag')));
    calls.clear();
    // the bar's empty room still double clicks and drags
    await t.tapAt(const Offset(400, 20));
    await t.pump(const Duration(milliseconds: 60));
    await t.tapAt(const Offset(400, 20));
    await t.pump();
    expect(calls, ['windowDouble']);
    await t.pump(const Duration(milliseconds: 400));
    handle.dispose();
  });
}
