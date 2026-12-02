// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline pixel for pixel, light and dark: pick how, every step
// of phone to phone, the ends, the two sheets, the usb copy and the first
// start check on the receiving phone. motion is off, so each is its last
// frame; the motion itself is checked in share_offline_motion_test.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/receiver_check_screen.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_check_screen.dart';
import 'package:kryfo/share_offline/share_flow_screen.dart';
import 'package:kryfo/share_offline/share_pick_screen.dart';
import 'package:kryfo/share_offline/share_session.dart';
import 'package:kryfo/share_offline/share_sheets.dart';
import 'package:kryfo/theme.dart';

import 'narrow_settings.dart' show loadAppFonts;
import 'share_offline_fakes.dart';

Future<void> loadIcons() async {
  final f = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/flutter'}'
    '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (!f.existsSync()) return;
  final l = FontLoader('MaterialIcons')
    ..addFont(f.readAsBytes().then((b) => ByteData.sublistView(b)));
  await l.load();
}

Widget app(Widget home, {Locale locale = const Locale('en')}) => MaterialApp(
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

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await loadIcons();
  });

  for (final (theme, light) in [('light', true), ('dark', false)]) {
    group(theme, () {
      late FakeSharePlatform pf;
      late FakeShareServer sv;
      setUp(() {
        HaloColors.setLight(light);
        setL10nLocale(const Locale('en'));
        pf = FakeSharePlatform();
        sv = FakeShareServer();
        sharePlatform = pf;
        shareServer = sv;
      });
      tearDown(() => HaloColors.setLight(false));

      Future<void> shot(WidgetTester t, String name) async {
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/share_${name}_$theme.png'),
        );
      }

      Future<void> size(WidgetTester t) async {
        t.view.physicalSize = const Size(390, 844);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
      }

      testWidgets('pick', (t) async {
        await size(t);
        await t.pumpWidget(app(SharePickScreen(pack: testPack())));
        await t.pumpAndSettle();
        await shot(t, 'pick');
      });

      testWidgets('pick, older android', (t) async {
        await size(t);
        pf.canWifi = false;
        await t.pumpWidget(app(SharePickScreen(pack: testPack())));
        await t.pumpAndSettle();
        await shot(t, 'pick_own');
      });

      // the flow at a step the session is driven to
      Future<ShareSession> flow(
        WidgetTester t,
        Future<void> Function(ShareSession s) drive, {
        SharePack? pack,
        Duration poll = const Duration(days: 1),
      }) async {
        await size(t);
        final s = ShareSession(
          platform: pf,
          server: sv,
          pack: pack ?? testPack(),
          poll: poll,
          grace: Duration.zero,
          minStarting: Duration.zero,
        );
        await t.runAsync(() => drive(s));
        await t.pumpWidget(
          app(ShareFlowScreen(pack: pack ?? testPack(), session: s)),
        );
        await t.pumpAndSettle();
        addTearDown(() async {
          await t.pumpWidget(const SizedBox());
          s.dispose();
        });
        return s;
      }

      testWidgets('starting', (t) async {
        await flow(t, (s) async {});
        await shot(t, 'starting');
      });

      testWidgets('join', (t) async {
        await flow(t, (s) => s.begin());
        await shot(t, 'join');
      });

      testWidgets('join, the phone left its wi-fi', (t) async {
        pf.hotspot = const Hotspot(
          ssid: 'AndroidShare_4821',
          pass: 'q7xk2mzp9w',
          ip: '192.168.49.1',
          leftWifi: true,
        );
        await flow(t, (s) => s.begin());
        await shot(t, 'join_left');
      });

      testWidgets('own hotspot, waiting', (t) async {
        pf.canWifi = false;
        await flow(t, (s) => s.begin());
        await shot(t, 'own_waiting');
      });

      testWidgets('own hotspot, on', (t) async {
        pf.canWifi = false;
        pf.ownIp = '192.168.43.1';
        await flow(t, (s) async {
          await s.begin();
          await Future.delayed(const Duration(milliseconds: 20));
        });
        await shot(t, 'own_on');
      });

      testWidgets('page, waiting', (t) async {
        await flow(t, (s) async {
          await s.begin();
          await s.connected();
        });
        await shot(t, 'page');
      });

      testWidgets('page, downloading', (t) async {
        await flow(t, (s) async {
          await s.begin();
          await s.connected();
          sv.now = const ShareStatus(
            served: 1,
            active: [ShareProgress(40000000, 92300000)],
          );
          await Future.delayed(const Duration(milliseconds: 60));
        }, poll: const Duration(milliseconds: 10));
        await t.pumpAndSettle();
        await shot(t, 'page_running');
      });

      testWidgets('done', (t) async {
        await flow(t, (s) async {
          await s.begin();
          await s.connected();
          sv.now = const ShareStatus(served: 2);
          await s.stop();
        });
        await shot(t, 'done');
      });

      testWidgets('done, own hotspot', (t) async {
        pf.canWifi = false;
        pf.ownIp = '192.168.43.1';
        await flow(t, (s) async {
          await s.begin();
          await Future.delayed(const Duration(milliseconds: 20));
          await s.connected();
          sv.now = const ShareStatus(served: 1);
          await s.stop();
        });
        await shot(t, 'done_own');
      });

      for (final w in StopWhy.values) {
        testWidgets('stopped, ${w.name}', (t) async {
          await flow(t, (s) async {
            await s.begin();
            await s.connected();
            await s.leave(w);
          });
          await shot(t, 'stopped_${w.name}');
        });
      }

      testWidgets('failed', (t) async {
        pf.hotspot = null;
        await flow(t, (s) => s.begin());
        await shot(t, 'failed');
      });

      testWidgets('check, the sharer', (t) async {
        await size(t);
        await t.pumpWidget(app(const ShareCheckScreen(words: kReleaseWords)));
        await t.pumpAndSettle();
        await shot(t, 'check');
      });

      Future<void> sheet(
        WidgetTester t,
        void Function(BuildContext) open,
      ) async {
        await size(t);
        await t.pumpWidget(
          app(
            Builder(
              builder: (ctx) => Scaffold(
                backgroundColor: HaloColors.surface,
                body: Center(
                  child: TextButton(
                    onPressed: () => open(ctx),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          ),
        );
        await t.tap(find.text('open'));
        await t.pumpAndSettle();
      }

      testWidgets('file sheet', (t) async {
        await sheet(t, (c) => showFileSheet(c, testPack()));
        await shot(t, 'file_sheet');
        await t.tap(find.text('Choose an app'));
        await t.pumpAndSettle();
        expect(pf.shared.single.$2, 'Kryfo-0.6.3.apk');
      });

      testWidgets('usb sheet', (t) async {
        await sheet(t, (c) => showUsbSheet(c, testPack()));
        await shot(t, 'usb_sheet');
      });

      Future<void> usb(WidgetTester t) async {
        await size(t);
        await t.pumpWidget(
          app(
            UsbSaveScreen(
              pack: testPack(),
              uri: 'content://tree/1234',
              place: 'SanDisk',
            ),
          ),
        );
        await t.pump();
      }

      testWidgets('usb copying', (t) async {
        await usb(t);
        pf.progress!(42);
        await t.pumpAndSettle();
        await shot(t, 'usb_copying');
        expect(pf.note, contains('awesome nephew obscure sign'));
        expect(pf.note, contains('{sha256}'));
        pf.saving!.complete(const SaveOutcome(cancelled: true));
      });

      testWidgets('usb saved', (t) async {
        await usb(t);
        pf.saving!.complete(const SaveOutcome(ok: true));
        await t.pumpAndSettle();
        await shot(t, 'usb_done');
      });

      testWidgets('usb, no space', (t) async {
        await usb(t);
        pf.saving!.complete(
          const SaveOutcome(space: true, free: 31000000, need: 92300000),
        );
        await t.pumpAndSettle();
        await shot(t, 'usb_space');
      });

      Future<void> rx(WidgetTester t, {bool kryfo = true}) async {
        await size(t);
        await t.pumpWidget(
          app(
            ReceiverCheckScreen(
              words: OwnWords(kryfo ? kReleaseWords : kFakeWords, kryfo),
              onDone: () {},
            ),
          ),
        );
        await t.pumpAndSettle();
      }

      testWidgets('receiver, compare', (t) async {
        await rx(t);
        await shot(t, 'rx_compare');
      });

      testWidgets('receiver, they match', (t) async {
        await rx(t);
        await t.tap(find.text('They match'));
        await t.pump(const Duration(milliseconds: 600));
        await shot(t, 'rx_matched');
        await t.pump(const Duration(milliseconds: 800));
        await t.pumpAndSettle();
        await shot(t, 'rx_welcome');
      });

      testWidgets("receiver, they don't", (t) async {
        await rx(t);
        await t.tap(find.text("They don't"));
        await t.pumpAndSettle();
        await shot(t, 'rx_bad');
        await t.tap(find.text('Delete this app'));
        expect(pf.uninstalls, 1);
      });

      testWidgets('receiver, not signed by kryfo', (t) async {
        await rx(t, kryfo: false);
        await shot(t, 'rx_red');
        expect(find.text('They match'), findsNothing);
      });
    });
  }

  // right to left, the pick screen and the page step
  testWidgets('pick, arabic', (t) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    setL10nLocale(const Locale('ar'));
    addTearDown(() => setL10nLocale(const Locale('en')));
    sharePlatform = FakeSharePlatform();
    await t.pumpWidget(
      app(SharePickScreen(pack: testPack()), locale: const Locale('ar')),
    );
    await t.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/share_pick_rtl.png'),
    );
  });

  testWidgets('page, arabic', (t) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    setL10nLocale(const Locale('ar'));
    addTearDown(() => setL10nLocale(const Locale('en')));
    final pf = FakeSharePlatform();
    final sv = FakeShareServer();
    final s = ShareSession(
      platform: pf,
      server: sv,
      pack: testPack(),
      poll: const Duration(days: 1),
      grace: Duration.zero,
      minStarting: Duration.zero,
    );
    await t.runAsync(() async {
      await s.begin();
      await s.connected();
    });
    await t.pumpWidget(
      app(
        ShareFlowScreen(pack: testPack(), session: s),
        locale: const Locale('ar'),
      ),
    );
    await t.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/share_page_rtl.png'),
    );
    await t.pumpWidget(const SizedBox());
    s.dispose();
  });
}
