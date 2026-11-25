// SPDX-License-Identifier: GPL-3.0-or-later
// send in a kryfo chat, pixel for pixel, light and dark, and arabic for
// the right-to-left side: the pick screen with its chat row, the sheet with
// who can and cannot take it, and the app file's card on both sides of a
// chat. motion is off, so each is its last frame
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/media_progress.dart' show mediaSendProgress;
import 'package:kryfo/share_offline/app_file.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_chat.dart';
import 'package:kryfo/share_offline/share_pick_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/transfers.dart';

import 'narrow_settings.dart' show loadAppFonts;
import 'share_offline_fakes.dart';
import 'share_offline_golden_test.dart' show loadIcons;

Widget app(Widget home, Locale locale) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: buildHaloTheme(),
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
    child: child!,
  ),
  home: home,
);

// a chat's bubbles around the cards, as the chat draws them: ours in
// amber at the end, theirs at the start
Widget chat(List<(Widget, bool)> cards) => Scaffold(
  backgroundColor: HaloColors.surface,
  body: SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          for (final (c, out) in cards)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Align(
                alignment: out
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: out ? HaloColors.amber : HaloColors.surface3,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: c,
                ),
              ),
            ),
        ],
      ),
    ),
  ),
);

AppFileCard card(String uid, {required bool out, bool sending = false}) =>
    AppFileCard(
      uid: uid,
      isOut: out,
      path: out ? null : '/x/$uid.apk',
      sending: sending,
      onGet: (_) {},
      onPause: (_) {},
    );

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await loadIcons();
  });

  for (final (name, light, locale) in [
    ('light', true, const Locale('en')),
    ('dark', false, const Locale('en')),
    ('ar', false, const Locale('ar')),
  ]) {
    group(name, () {
      setUp(() {
        HaloColors.setLight(light);
        setL10nLocale(locale);
        sharePlatform = FakeSharePlatform();
        shareServer = FakeShareServer();
        appFiles.value = const {};
        fileWaits.value = const {};
        shareInChat = ShareChatHook(
          label: l10n.shareInChat,
          hint: l10n.shareInChatHint,
          open: (_, _) {},
        );
        appFileTargets = () async => const [
          AppFileTarget(id: 'river-tiger-salt', reach: AppFileReach.ready),
          AppFileTarget(
            id: 'calm-river-ink',
            nickname: 'Lena',
            reach: AppFileReach.ready,
          ),
          AppFileTarget(
            id: 'quiet-maple-ox',
            nickname: 'Omar',
            reach: AppFileReach.old,
          ),
          AppFileTarget(
            id: 'warm-cloud-pin',
            nickname: 'Sara',
            reach: AppFileReach.unknown,
          ),
        ];
      });
      tearDown(() {
        HaloColors.setLight(false);
        shareInChat = null;
      });

      Future<void> size(WidgetTester t) async {
        t.view.physicalSize = const Size(390, 844);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
      }

      Future<void> shot(String file) => expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/share_chat_${file}_$name.png'),
      );

      testWidgets('pick with the chat row', (t) async {
        await size(t);
        await t.pumpWidget(app(SharePickScreen(pack: testPack()), locale));
        await t.pumpAndSettle();
        expect(find.text(l10n.shareInChat), findsOneWidget);
        await shot('pick');
      });

      testWidgets('the sheet', (t) async {
        await size(t);
        await t.pumpWidget(
          app(
            Builder(
              builder: (c) => Scaffold(
                backgroundColor: HaloColors.surface,
                body: Center(
                  child: TextButton(
                    onPressed: () => showSendInChatSheet(c, testPack()),
                    child: const Text('go'),
                  ),
                ),
              ),
            ),
            locale,
          ),
        );
        await t.tap(find.text('go'));
        await t.pumpAndSettle();
        await shot('sheet');
      });

      testWidgets('cards: sending, and theirs to download', (t) async {
        await size(t);
        setAppFile(
          'o1',
          const AppFileFacts(
            version: '0.6.4',
            size: 92300000,
            words: kReleaseWords,
            out: true,
          ),
        );
        setFileWait(
          'i1',
          const FileWait(
            size: 92300000,
            state: WaitState.asks,
            rule: AutoGet.always,
            app: true,
          ),
        );
        mediaSendProgress['o1'] = 0.3;
        addTearDown(() => mediaSendProgress.remove('o1'));
        await t.pumpWidget(
          app(
            chat([
              (card('o1', out: true, sending: true), true),
              (card('i1', out: false), false),
            ]),
            locale,
          ),
        );
        await t.pumpAndSettle();
        await shot('cards_new');
      });

      testWidgets('cards: sent, and theirs coming', (t) async {
        await size(t);
        setAppFile(
          'o1',
          const AppFileFacts(
            version: '0.6.4',
            size: 92300000,
            words: kReleaseWords,
            out: true,
          ),
        );
        setFileWait(
          'i1',
          const FileWait(
            size: 92300000,
            state: WaitState.coming,
            rule: AutoGet.always,
            app: true,
            share: 0.42,
          ),
        );
        await t.pumpWidget(
          app(
            chat([
              (card('o1', out: true), true),
              (card('i1', out: false), false),
            ]),
            locale,
          ),
        );
        await t.pumpAndSettle();
        await shot('cards_coming');
      });

      testWidgets('cards: theirs checked, and a full phone', (t) async {
        await size(t);
        setAppFile(
          'i2',
          const AppFileFacts(
            version: '0.6.4',
            size: 92300000,
            words: kReleaseWords,
            out: false,
          ),
        );
        appFileFree['i3'] = 120000000;
        setFileWait(
          'i3',
          const FileWait(
            size: 92300000,
            state: WaitState.asks,
            rule: AutoGet.always,
            app: true,
            full: true,
          ),
        );
        await t.pumpWidget(
          app(
            chat([
              (card('i3', out: false), false),
              (card('i2', out: false), false),
            ]),
            locale,
          ),
        );
        await t.pumpAndSettle();
        await shot('cards_checked');
      });
    });
  }

  // the setUp's l10n stays english for the next file's tests
  tearDownAll(() => setL10nLocale(const Locale('en')));
  // keeps the platform channel quiet for the sheet's haptics
  TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
      .setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
}
