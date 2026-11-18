// SPDX-License-Identifier: GPL-3.0-or-later
// the window's minimize, maximize and close stay on top in every section:
// each tab of the rail, settings over them, a linked computer's rail and
// its start check's pill. nothing a page draws, its own app bar or a
// surface that fills the window, reaches over the bar or takes its clicks
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/desktop/title_bar.dart';
import 'package:kryfo/devices/device_state.dart' show linkedDevicesForTest;
import 'package:kryfo/devices/link_check.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show appState, AppStateRoute, linkedRoleForTest;
import 'package:kryfo/screens/chat_door.dart';
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/screens/settings_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/wide/wide_home.dart' show WideRail;
import 'package:kryfo/widgets/link_check_pill.dart';
import 'package:kryfo/widgets/nav_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dev_chat_fakes.dart';

final _nav = GlobalKey<NavigatorState>();

Widget _app(Widget home) => MaterialApp(
  navigatorKey: _nav,
  theme: buildHaloTheme(),
  locale: const Locale('en'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  // as app_shell: the bar above everything the navigator holds
  builder: (ctx, child) => deskFramed(
    MediaQuery(
      data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
      child: child!,
    ),
  ),
  home: home,
);

Widget _home() => ListenableBuilder(
  listenable: appState,
  builder: (context, _) => HomeScreen(
    haloId: 'neon-tiger-saturn',
    contacts: appState.contacts,
    onAddContact: () {},
    onNewGroup: () {},
    onNewRoom: () {},
    onOpenDev: () {},
    onOpenSettingsDirect: () => _nav.currentState!.push(
      MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
    ),
    onOpenChat: (id) => openChatAt(context, peer: id),
    onOpenGroup: (_) {},
  ),
);

Future<void> _settle(WidgetTester t) async {
  for (var i = 0; i < 4; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 300));
  }
}

// each of the three is there, inside the window, and the topmost thing a
// click at its middle meets
void _buttonsOnTop(WidgetTester t, String where) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  final window = Offset.zero & size;
  for (final label in [
    l10n.deskBarMinimize,
    deskWindow.maximized ? l10n.deskBarRestore : l10n.deskBarMaximize,
    l10n.commonClose,
  ]) {
    final f = find.bySemanticsLabel(label);
    expect(f, findsOneWidget, reason: '$where: $label');
    final r = t.getRect(f);
    expect(window.contains(r.center), isTrue, reason: '$where: $label $r');
    final bar = t.getRect(find.byType(DeskTitleBar));
    expect(bar.contains(r.center), isTrue, reason: '$where: $label');
    final hit = t.hitTestOnBinding(r.center);
    final first = hit.path.first.target;
    final button = t.renderObject(f);
    var inside = false;
    for (RenderObject? o = first as RenderObject?; o != null; o = o.parent) {
      if (identical(o, button)) inside = true;
    }
    expect(inside, isTrue, reason: '$where: $label is covered');
  }
}

void main() {
  final calls = <String>[];

  setUp(() {
    onDesktop = true;
    homeClock = () => DateTime(2026, 10, 29, 12);
    chatPageForTest = ({String? groupId, String? peer, String? uid}) =>
        Scaffold(body: Center(child: Text('chat $peer')));
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('kryfo/desktop'), (
          c,
        ) async {
          calls.add(c.method);
          return null;
        });
  });
  tearDown(() {
    onDesktop = false;
    homeClock = DateTime.now;
    chatPageForTest = null;
    linkedRoleForTest = false;
    linkedDevicesForTest = null;
    deskWindow.heard({'custom': false});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('kryfo/desktop'), null);
  });

  for (final style in ['windows', 'gnome']) {
    for (final linked in [false, true]) {
      testWidgets('$style, ${linked ? 'linked computer' : 'own account'}: the '
          'buttons show on every tab and over settings', (t) async {
        final handle = t.ensureSemantics();
        SharedPreferences.setMockInitialValues({
          'battery_opt_prompt_seen': true,
          'miui_autostart_prompt_seen': true,
        });
        FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
        appState.sendModeForTest = 'balanced';
        lockState.openForTest();
        if (linked) {
          linkedDevicesForTest = true;
          linkedRoleForTest = true;
        }
        await t.runAsync(
          () => devWorld(chats: [('amber-new-river', 5, false)]),
        );
        t.view.physicalSize = const Size(1280, 800);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        setL10nLocale(const Locale('en'));
        deskWindow.heard({
          'custom': true,
          'style': style,
          'layout': 'appmenu:minimize,maximize,close',
        });
        await t.pumpWidget(_app(_home()));
        await _settle(t);
        expect(
          shownTabs,
          linked ? [HaloTab.chats, HaloTab.tools, HaloTab.me] : HaloTab.values,
        );
        for (final tab in shownTabs) {
          await t.tap(
            find.descendant(
              of: find.byType(WideRail),
              matching: find.text(navTabLabel(tab)),
            ),
          );
          await _settle(t);
          _buttonsOnTop(t, tab.name);
          // maximized too: the restore button takes the maximize's place
          deskWindow.heard({
            'custom': true,
            'max': true,
            'style': style,
            'layout': 'appmenu:minimize,maximize,close',
          });
          await t.pump();
          _buttonsOnTop(t, '${tab.name} maximized');
          deskWindow.heard({
            'custom': true,
            'style': style,
            'layout': 'appmenu:minimize,maximize,close',
          });
          await t.pump();
        }
        _nav.currentState!.push(
          MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
        );
        await _settle(t);
        _buttonsOnTop(t, 'settings');
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(seconds: 2));
        handle.dispose();
      });
    }

    testWidgets('$style: the buttons stay on top beside a linked computer\'s '
        'start check pill, in a narrow window too', (t) async {
      final handle = t.ensureSemantics();
      SharedPreferences.setMockInitialValues({
        'battery_opt_prompt_seen': true,
        'miui_autostart_prompt_seen': true,
      });
      FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
      appState.sendModeForTest = 'balanced';
      lockState.openForTest();
      linkedDevicesForTest = true;
      linkedRoleForTest = true;
      await t.runAsync(() => devWorld(chats: [('amber-new-river', 5, false)]));
      addTearDown(() => linkCheck.value = null);
      setL10nLocale(const Locale('en'));
      deskWindow.heard({
        'custom': true,
        'style': style,
        'layout': 'appmenu:minimize,maximize,close',
      });
      for (final width in [1280.0, 640.0]) {
        t.view.physicalSize = Size(width, 800);
        t.view.devicePixelRatio = 1;
        for (final stage in LinkCheckStage.values) {
          linkCheck.value = stage;
          await t.pumpWidget(_app(_home()));
          await _settle(t);
          expect(find.byType(LinkCheckPill), findsOneWidget);
          _buttonsOnTop(t, 'link check $stage $width');
        }
      }
      t.view.reset();
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 2));
      handle.dispose();
    });
  }
}
