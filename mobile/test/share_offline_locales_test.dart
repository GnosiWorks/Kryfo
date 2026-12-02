// SPDX-License-Identifier: GPL-3.0-or-later
// every share screen in all 23 languages on a narrow phone with large text:
// nothing overflows, every line fits somewhere
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/app_file.dart';
import 'package:kryfo/share_offline/receiver_check_screen.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_chat.dart';
import 'package:kryfo/share_offline/share_check_screen.dart';
import 'package:kryfo/share_offline/share_flow_screen.dart';
import 'package:kryfo/share_offline/share_pick_screen.dart';
import 'package:kryfo/share_offline/share_session.dart';
import 'package:kryfo/share_offline/share_sheets.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/transfers.dart';

import 'narrow_settings.dart' show loadAppFonts;
import 'share_offline_fakes.dart';

void main() {
  setUpAll(loadAppFonts);

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('every share screen fits, ${locale.toLanguageTag()}', (
      t,
    ) async {
      t.view.physicalSize = const Size(320, 640);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      setL10nLocale(locale);
      addTearDown(() => setL10nLocale(const Locale('en')));
      HaloColors.setLight(false);
      final pf = FakeSharePlatform();
      final sv = FakeShareServer();
      sharePlatform = pf;
      shareServer = sv;

      Future<void> show(Widget w) async {
        await t.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: buildHaloTheme(),
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (ctx, child) => MediaQuery(
              data: MediaQuery.of(ctx).copyWith(
                disableAnimations: true,
                textScaler: const TextScaler.linear(1.3),
              ),
              child: child!,
            ),
            home: w,
          ),
        );
        await t.pumpAndSettle();
      }

      final pack = testPack();
      await show(SharePickScreen(pack: pack));

      final s = ShareSession(
        platform: pf,
        server: sv,
        pack: pack,
        poll: const Duration(days: 1),
        grace: Duration.zero,
        minStarting: Duration.zero,
      );
      Future<void> step(Future<void> Function() drive) async {
        await t.runAsync(drive);
        await show(ShareFlowScreen(pack: pack, session: s));
      }

      await step(() async {});
      await step(s.begin);
      await step(s.connected);
      sv.now = const ShareStatus(served: 3);
      await step(s.stop);
      await step(() async {
        await s.begin();
        await s.connected();
        await s.leave(StopWhy.guess);
      });
      pf.canWifi = false;
      pf.ownIp = '192.168.43.1';
      await step(() async {
        await s.begin();
        await Future.delayed(const Duration(milliseconds: 20));
      });
      pf.hotspot = null;
      pf.canWifi = true;
      await step(s.begin);
      await t.pumpWidget(const SizedBox());
      s.dispose();

      await show(const ShareCheckScreen(words: kReleaseWords));
      await show(
        ReceiverCheckScreen(
          words: const OwnWords(kReleaseWords, true),
          onDone: () {},
        ),
      );
      await show(
        ReceiverCheckScreen(
          words: const OwnWords(kFakeWords, false),
          onDone: () {},
        ),
      );
      await show(
        UsbSaveScreen(pack: pack, uri: 'content://x', place: 'SanDisk'),
      );
      pf.saving!.complete(
        const SaveOutcome(space: true, free: 31000000, need: 92300000),
      );
      await t.pumpAndSettle();

      // send in a chat: the sheet with each kind of contact, and the cards
      // at their narrowest, the two buttons side by side
      appFileTargets = () async => const [
        AppFileTarget(id: 'river-tiger-salt', reach: AppFileReach.ready),
        AppFileTarget(
          id: 'quiet-maple-ox',
          nickname: 'Omar',
          reach: AppFileReach.old,
        ),
        AppFileTarget(id: 'warm-cloud-pin', reach: AppFileReach.unknown),
        AppFileTarget(id: 'bright-stone-elk', reach: AppFileReach.cant),
      ];
      await show(
        Builder(
          builder: (c) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => showSendInChatSheet(c, pack),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      const facts = AppFileFacts(
        version: '0.6.4',
        size: 173000000,
        words: kReleaseWords,
        out: false,
      );
      setAppFile('c1', facts);
      setAppFile(
        'c3',
        const AppFileFacts(
          version: '0.6.4',
          size: 173000000,
          words: kReleaseWords,
          out: true,
        ),
      );
      appFileFree['c2'] = 120000000;
      setFileWait(
        'c2',
        const FileWait(
          size: 173000000,
          state: WaitState.asks,
          rule: AutoGet.always,
          app: true,
          full: true,
        ),
      );
      setFileWait(
        'c4',
        const FileWait(
          size: 173000000,
          state: WaitState.coming,
          rule: AutoGet.always,
          app: true,
          share: 0.5,
        ),
      );
      AppFileCard cardOf(String uid, bool out) => AppFileCard(
        uid: uid,
        isOut: out,
        path: '/x/$uid.apk',
        sending: out,
        onGet: (_) {},
        onPause: (_) {},
        onCancel: () {},
      );
      await show(
        Scaffold(
          body: ListView(
            children: [
              for (final (u, out) in [
                ('c1', false),
                ('c2', false),
                ('c3', true),
                ('c4', false),
              ])
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: cardOf(u, out),
                ),
            ],
          ),
        ),
      );
      setAppFile('c1', null);
      setAppFile('c3', null);
      setFileWait('c2', null);
      setFileWait('c4', null);
      expect(t.takeException(), isNull);
    });
  }
}
