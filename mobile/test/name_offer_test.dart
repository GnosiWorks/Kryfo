// SPDX-License-Identifier: GPL-3.0-or-later
// the @name on the profile: offered while there is none, the way to it once
// held, never on a linked device. the release sheet says no 30 days before
// the registry keeps them, and the search switch says what each side does
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/device_state.dart' show linkedDevicesForTest;
import 'package:kryfo/handle_claim.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        HaloEngine,
        appState,
        linkedRoleForTest,
        useEngineForTest,
        AppStateProfile,
        AppStateRoute;
import 'package:kryfo/name_offer.dart';
import 'package:kryfo/screens/handle_screen.dart';
import 'package:kryfo/screens/profile_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';

class _Releases implements HaloEngine {
  _Releases(this.answer);
  final String answer;
  @override
  Future<String> handleRelease(String h) async => answer;
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw StateError('the engine was asked for ${i.memberName}');
}

Widget _app(Widget home) => MaterialApp(
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
    child: child!,
  ),
  home: home,
);

Future<void> _world(WidgetTester t, {String? handle}) async {
  SharedPreferences.setMockInitialValues({});
  FlutterSecureStorage.setMockInitialValues({'my_handle': ?handle});
  lockState.openForTest();
  await t.runAsync(() => devWorld());
  await t.runAsync(() => appState.loadMyHandle());
  addTearDown(() => appState.setMyHandle(null));
}

Future<void> _profile(WidgetTester t) async {
  await devOpen(
    t,
    const ProfileScreen(),
    size: const Size(780, 1688),
    still: true,
  );
  await t.pump(const Duration(seconds: 2));
}

void main() {
  testWidgets('profile: get an @name while there is none', (t) async {
    await _world(t);
    await _profile(t);
    expect(find.text(l10n.nameOfferTitle), findsOneWidget);
    expect(find.text(l10n.nameOfferLine), findsOneWidget);
    expect(find.text(l10n.nameOfferYours), findsNothing);
    // a claim elsewhere: the row becomes the @name
    await t.runAsync(() => appState.setMyHandle('wrens'));
    await t.pump(const Duration(seconds: 1));
    expect(find.text(l10n.nameOfferTitle), findsNothing);
    expect(find.text(l10n.nameOfferYours), findsOneWidget);
    expect(find.textContaining('@wrens'), findsOneWidget);
    await devClose(t);
  });

  testWidgets('profile: the held @name opens its page', (t) async {
    await _world(t, handle: 'wrens');
    await devOpen(
      t,
      const ProfileScreen(),
      size: const Size(780, 1688),
      still: true,
      routes: true,
    );
    await t.pump(const Duration(seconds: 2));
    await t.tap(find.text(l10n.nameOfferYours));
    await t.pump();
    await t.pump(const Duration(seconds: 1));
    expect(find.byType(HandleScreen), findsOneWidget);
    await devClose(t);
  });

  testWidgets('profile: no @name row on a linked device', (t) async {
    linkedDevicesForTest = true;
    linkedRoleForTest = true;
    addTearDown(() {
      linkedRoleForTest = false;
      linkedDevicesForTest = null;
    });
    await _world(t);
    await _profile(t);
    expect(find.text(l10n.nameOfferTitle), findsNothing);
    expect(find.text(l10n.nameOfferYours), findsNothing);
    await devClose(t);
  });

  Future<void> handlePage(WidgetTester t) async {
    t.view.physicalSize = const Size(720, 1600);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await _world(t, handle: 'wrens');
    appState.sendModeForTest = 'balanced';
    await t.pumpWidget(_app(const HandleScreen()));
    await t.pump(const Duration(seconds: 1));
  }

  testWidgets('remove my @name: the 30 days are said now the registry keeps '
      'them', (t) async {
    await handlePage(t);
    await t.tap(find.text(l10n.handleDeleteThisHandle));
    await t.pump();
    await t.pump(const Duration(seconds: 1));
    expect(find.text(l10n.handleDeleteTitle('wrens')), findsOneWidget);
    expect(kNameLockLive, isTrue);
    expect(
      find.text('${l10n.handleDeleteLine} ${l10n.handleRemoveLock('wrens')}'),
      findsOneWidget,
    );
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('show me in search: off by default, its own line', (t) async {
    await handlePage(t);
    expect(find.text(l10n.handleListOff), findsOneWidget);
    expect(find.text(l10n.handleListOn), findsNothing);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('a name this phone let go lately: it alone takes it back', (
    t,
  ) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({
      'my_handle_released': 'wrens $now',
    });
    await t.runAsync(() => devWorld());
    await t.runAsync(() => appState.loadMyHandle());
    handleCheckForTest = (h) async => 'taken';
    addTearDown(() => handleCheckForTest = null);
    final ctrl = TextEditingController();
    final c = HandleClaimer(ctrl);
    addTearDown(c.dispose);
    Future<String> typed(String v) async {
      ctrl.text = v;
      c.onTyped(v);
      await t.pump(const Duration(milliseconds: 600));
      await t.runAsync(() => Future<void>.delayed(Duration.zero));
      await t.pump();
      return c.state;
    }

    expect(await typed('wrens'), 'back');
    expect(c.free, isTrue);
    expect(await typed('kites'), 'taken');
    expect(c.free, isFalse);
    // past 31 days the phone keeps nothing of it
    FlutterSecureStorage.setMockInitialValues({
      'my_handle_released':
          'wrens ${now - const Duration(days: 32).inMilliseconds}',
    });
    await t.runAsync(() => appState.loadMyHandle());
    expect(await typed('wrens'), 'taken');
  });

  testWidgets('a release a registry took with a lock can be taken back; one '
      'it took with none cannot', (t) async {
    for (final (answer, back) in [('ok', true), ('ok nolock', false)]) {
      await _world(t, handle: 'wrens');
      useEngineForTest(_Releases(answer));
      final r = await t.runAsync(() => appState.releaseHandle('wrens'));
      expect(r, 'ok', reason: answer);
      expect(appState.myHandle, isNull, reason: answer);
      expect(appState.releasedHandle, back ? 'wrens' : isNull, reason: answer);
      await t.runAsync(() => appState.forgetReleased());
    }
  });
}
