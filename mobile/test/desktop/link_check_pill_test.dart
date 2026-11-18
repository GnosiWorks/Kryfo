// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer's start check shows as a pill in the title bar: what
// it says checking and retrying, gone once it passes, never over the lock,
// over the chat list where the system draws the bar, in every language in
// a narrow window. the chats and the composer are there meanwhile
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/desktop/title_bar.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/devices/link_check.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        appState,
        useDatabasesForTest,
        linkSendsHeld,
        AppStateOutbox,
        AppStateRefresh,
        AppStateRoute;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/link_check_pill.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dev_chat_fakes.dart' show devApp;
import '../mem_db.dart';
import '../say_hi_fakes.dart';

const _channel = MethodChannel('kryfo/desktop');

Widget _app({
  Widget? home,
  bool Function()? plain,
  Listenable? watch,
  Locale locale = const Locale('en'),
}) => MaterialApp(
  theme: buildHaloTheme(),
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (_, child) => deskFramed(child!, plain: plain, watch: watch),
  home: home ?? const Scaffold(body: LinkCheckListPill()),
);

Finder _inBar(String s) =>
    find.descendant(of: find.byType(DeskTitleBar), matching: find.text(s));

void main() {
  setUp(() {
    onDesktop = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (_) async => null);
  });
  tearDown(() {
    onDesktop = false;
    linkCheck.value = null;
    deskWindow.heard({'custom': false});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  });

  for (final style in ['windows', 'gnome']) {
    testWidgets('$style: checking, then retrying, then gone once it passes', (
      t,
    ) async {
      deskWindow.heard({'custom': true, 'style': style});
      setL10nLocale(const Locale('en'));
      linkCheck.value = LinkCheckStage.checking;
      await t.pumpWidget(_app());
      await t.pump();
      await t.pump(const Duration(milliseconds: 400));
      await t.pump();
      expect(_inBar('Checking link…'), findsOneWidget);
      // the bar carries it: none over the list
      expect(
        find.descendant(
          of: find.byType(LinkCheckListPill),
          matching: find.byType(LinkCheckPill),
        ),
        findsNothing,
      );
      linkCheck.value = LinkCheckStage.retrying;
      await t.pump();
      await t.pump(const Duration(milliseconds: 400));
      await t.pump();
      expect(_inBar('Checking link…'), findsNothing);
      expect(_inBar('Couldn\'t check, retrying'), findsOneWidget);
      linkCheck.value = null;
      await t.pump();
      await t.pump(const Duration(milliseconds: 400));
      await t.pump();
      expect(_inBar('Couldn\'t check, retrying'), findsNothing);
      expect(find.byType(LinkCheckPill), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(LinkCheckPill),
          matching: find.byType(Text),
        ),
        findsNothing,
      );
    });
  }

  testWidgets('never over the lock: the bar says only Kryfo', (t) async {
    deskWindow.heard({'custom': true, 'style': 'gnome'});
    setL10nLocale(const Locale('en'));
    final locked = ValueNotifier(true);
    linkCheck.value = LinkCheckStage.checking;
    await t.pumpWidget(_app(watch: locked, plain: () => locked.value));
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(_inBar('Kryfo'), findsOneWidget);
    expect(_inBar('Checking link…'), findsNothing);
    locked.value = false;
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(_inBar('Checking link…'), findsOneWidget);
  });

  testWidgets('the system draws the bar: the pill shows over the chat list', (
    t,
  ) async {
    deskWindow.heard({'custom': false});
    setL10nLocale(const Locale('en'));
    linkCheck.value = LinkCheckStage.checking;
    await t.pumpWidget(_app());
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.byType(DeskTitleBar), findsNothing);
    expect(find.text('Checking link…'), findsOneWidget);
    linkCheck.value = null;
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.text('Checking link…'), findsNothing);
  });

  testWidgets('every language in a narrow window, big text and reduced '
      'motion: no overflow, the buttons keep their room', (t) async {
    t.view.physicalSize = const Size(420, 300);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    for (final style in ['windows', 'gnome']) {
      deskWindow.heard({
        'custom': true,
        'style': style,
        'layout': 'appmenu:minimize,maximize,close',
      });
      for (final loc in AppLocalizations.supportedLocales) {
        setL10nLocale(loc);
        for (final stage in LinkCheckStage.values) {
          linkCheck.value = stage;
          await t.pumpWidget(
            MediaQuery(
              data: const MediaQueryData(
                size: Size(420, 300),
                textScaler: TextScaler.linear(2),
                disableAnimations: true,
              ),
              child: _app(locale: loc),
            ),
          );
          await t.pump();
          expect(t.takeException(), isNull, reason: '$style $loc $stage');
          final text = linkCheckPillText(stage);
          expect(text.trim(), isNotEmpty);
          final pill = t.getRect(find.byType(LinkCheckPill));
          final close = t.getRect(find.bySemanticsLabel(l10n.commonClose));
          expect(pill.right, lessThanOrEqualTo(close.left), reason: '$loc');
        }
      }
    }
    setL10nLocale(const Locale('en'));
  });

  testWidgets('a chat while the check runs: the composer is there and takes '
      'what is typed, sending still held', (t) async {
    onDesktop = false;
    const peer = 'amber-new-river';
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    await t.runAsync(() async {
      final mem = MemDb();
      await devChatTables(mem, now: 1);
      await mem.insert('contacts', {
        'halo_id': peer,
        'onion': '',
        'xpub': 'ab' * 32,
        'first_seen': 1,
        'last_seen': 1,
        'accepted': 1,
        'back_paired': 1,
      });
      final db = SayHiDb(mem);
      useDatabasesForTest(db, Session(db));
      await appState.refreshContacts();
    });
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    for (final c in ['com.llfbandit.record/messages', 'halo/platform']) {
      m.setMockMethodCallHandler(MethodChannel(c), (_) async => null);
      addTearDown(() => m.setMockMethodCallHandler(MethodChannel(c), null));
    }
    setL10nLocale(const Locale('en'));
    linkCheck.value = LinkCheckStage.checking;
    await t.pumpWidget(
      devApp(
        const ChatScreen(
          peerHaloId: peer,
          peerOnion: '',
          peerXPub: '',
          avatarSeed: peer,
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(linkSendsHeld, isTrue);
    expect(appState.everydayHeld, isTrue);
    expect(find.text(l10n.linkCheckWaitLine), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
    await t.enterText(find.byType(TextField), 'hello there');
    await t.pump();
    expect(find.text('hello there'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 2));
  });
}
