// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline from a computer pixel for pixel: the content pane of
// the kryfo window at 764 x 760, light and dark, english and arabic. motion
// is off, so each is its last frame
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart';
import 'package:kryfo/share_offline/desk/desk_screens.dart';
import 'package:kryfo/share_offline/desk/desk_session.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_session.dart' show StopWhy;
import 'package:kryfo/theme.dart';

import 'narrow_settings.dart' show loadAppFonts;
import 'share_desk_fakes.dart';
import 'share_offline_fakes.dart';
import 'share_offline_golden_test.dart' show loadIcons;

Widget deskApp(Widget home, Locale locale) => MaterialApp(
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

  for (final (lang, rtl) in [('en', false), ('ar', true)]) {
    for (final (theme, light) in [('light', true), ('dark', false)]) {
      group('$lang $theme', () {
        late FakeDeskShare d;
        late FakeShareServer sv;
        final locale = Locale(lang);
        setUp(() {
          HaloColors.setLight(light);
          setL10nLocale(locale);
          d = FakeDeskShare();
          sv = FakeShareServer();
          deskShare = d;
          shareServer = sv;
          resetDeskPack();
          resetDeskWay();
        });
        tearDown(() {
          HaloColors.setLight(false);
          setL10nLocale(const Locale('en'));
        });

        Future<void> size(WidgetTester t) async {
          t.view.physicalSize = const Size(764, 760);
          t.view.devicePixelRatio = 1;
          addTearDown(t.view.reset);
        }

        Future<void> shot(WidgetTester t, String name) async {
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile(
              'goldens/share_desk_${name}_${rtl ? 'ar_' : ''}$theme.png',
            ),
          );
        }

        Future<void> show(WidgetTester t, Widget w) async {
          await size(t);
          await t.pumpWidget(deskApp(w, locale));
          await t.pumpAndSettle();
        }

        DeskPack pack({
          bool own = true,
          bool phone = false,
          bool older = false,
        }) => DeskPack(
          own: own ? (d.os == DeskOs.windows ? winFile() : linFile()) : null,
          android: [
            if (phone) apkFile(DeskKind.arm64),
            if (older) apkFile(DeskKind.universal),
          ],
        );

        testWidgets('pick, windows', (t) async {
          await show(
            t,
            DeskPickScreen(pack: pack(), way: DeskHotspotWay.own, os: d.os),
          );
          await shot(t, 'pick');
        });

        testWidgets('pick, linux with the android file, no small wi-fi', (
          t,
        ) async {
          d.os = DeskOs.linux;
          await show(
            t,
            DeskPickScreen(
              pack: pack(phone: true),
              way: DeskHotspotWay.none,
              os: d.os,
            ),
          );
          await shot(t, 'pick_linux');
        });

        testWidgets('pick, no installer copy', (t) async {
          await show(
            t,
            DeskPickScreen(
              pack: pack(own: false),
              way: DeskHotspotWay.own,
              os: d.os,
            ),
          );
          await shot(t, 'pick_nocopy');
        });

        Future<DeskShareSession> flow(
          WidgetTester t,
          Future<void> Function(DeskShareSession s) drive, {
          DeskPack? p,
          DeskMode mode = DeskMode.lan,
          DeskHotspotWay way = DeskHotspotWay.own,
        }) async {
          await size(t);
          final s = DeskShareSession(
            desk: d,
            server: sv,
            pack: p ?? pack(),
            mode: mode,
            poll: const Duration(days: 1),
            grace: Duration.zero,
            minStarting: Duration.zero,
            unreached: const Duration(days: 1),
          );
          await t.runAsync(() => drive(s));
          await t.pumpWidget(
            deskApp(
              DeskFlowScreen(pack: s.pack, mode: mode, way: way, session: s),
              locale,
            ),
          );
          await t.pumpAndSettle();
          addTearDown(() async {
            await t.pumpWidget(const SizedBox());
            s.dispose();
          });
          return s;
        }

        testWidgets('making the small wi-fi', (t) async {
          await flow(t, (s) async {}, mode: DeskMode.small);
          await shot(t, 'starting');
        });

        testWidgets('join the small wi-fi', (t) async {
          await flow(t, (s) => s.begin(), mode: DeskMode.small);
          await shot(t, 'join');
        });

        testWidgets('join, linux left its wi-fi and is online', (t) async {
          d.os = DeskOs.linux;
          d.hotspot = const DeskHotspot(
            ssid: 'Share-4821',
            pass: 'tq7m82xkp4',
            ip: '10.42.0.1',
            online: true,
            leftWifi: true,
          );
          await flow(t, (s) => s.begin(), mode: DeskMode.small);
          await shot(t, 'join_left');
        });

        testWidgets('windows hotspot, waiting', (t) async {
          d.hotspot = null;
          await flow(t, (s) => s.begin(), mode: DeskMode.small);
          await shot(t, 'windows');
        });

        testWidgets('windows hotspot, on', (t) async {
          d.hotspot = null;
          d.winIp = '192.168.137.1';
          await flow(t, (s) async {
            await s.begin();
            await Future.delayed(const Duration(milliseconds: 30));
          }, mode: DeskMode.small);
          await shot(t, 'windows_on');
        });

        testWidgets('page on this network, windows asks first', (t) async {
          await flow(t, (s) => s.begin());
          await shot(t, 'page');
        });

        testWidgets('page on this network, android files stay off', (t) async {
          await flow(t, (s) => s.begin(), p: pack(phone: true));
          await shot(t, 'page_lan_phone');
        });

        testWidgets('page on the small wi-fi, a download running', (t) async {
          await flow(
            t,
            (s) async {
              await s.begin();
              await s.connected();
              sv.now = const ShareStatus(
                served: 1,
                visits: 2,
                active: [ShareProgress(40000000, 92400000)],
              );
              s.status = sv.now;
            },
            mode: DeskMode.small,
            p: pack(phone: true),
          );
          await shot(t, 'page_running');
        });

        testWidgets('nobody can reach it', (t) async {
          await flow(t, (s) async {
            await s.begin();
            s.step = DeskStep.blocked;
          });
          await shot(t, 'blocked');
        });

        testWidgets('public network refused', (t) async {
          d.routeIs = const DeskRoute(ip: '85.12.4.20', public: true);
          await flow(t, (s) => s.begin());
          await shot(t, 'public');
        });

        testWidgets('not on a network', (t) async {
          d.routeIs = const DeskRoute();
          await flow(t, (s) => s.begin());
          await shot(t, 'offline');
        });

        testWidgets('the small wi-fi did not start', (t) async {
          d.os = DeskOs.linux;
          d.hotspot = null;
          await flow(t, (s) => s.begin(), mode: DeskMode.small);
          await shot(t, 'failed');
        });

        testWidgets('done', (t) async {
          await flow(t, (s) async {
            await s.begin();
            sv.now = const ShareStatus(served: 3, visits: 3);
            await s.stop();
          });
          await shot(t, 'done');
        });

        testWidgets('stopped, nobody downloaded', (t) async {
          await flow(t, (s) async {
            await s.begin();
            await s.stop();
          });
          await shot(t, 'stopped');
        });

        testWidgets('stopped, the lock', (t) async {
          await flow(t, (s) async {
            await s.begin();
            await s.leave(StopWhy.lock);
          });
          await shot(t, 'stopped_lock');
        });

        testWidgets('usb, pick what to save', (t) async {
          await show(t, DeskUsbScreen(pack: pack(phone: true)));
          await shot(t, 'usb');
        });

        testWidgets('usb, copying', (t) async {
          await show(t, DeskUsbScreen(pack: pack(phone: true)));
          await t.tap(find.text(l10n.shareDeskChooseFolder));
          await t.runAsync(
            () => Future.delayed(const Duration(milliseconds: 20)),
          );
          await t.pump();
          d.progress!(0.42);
          await t.pumpAndSettle();
          await shot(t, 'usb_copying');
          d.saving!.complete(const DeskSave(ok: true));
          await t.pumpAndSettle();
          await shot(t, 'usb_done');
        });

        testWidgets('usb, not enough space', (t) async {
          await show(
            t,
            DeskUsbScreen(
              pack: pack(phone: true),
              place: 'USB Drive (E:)',
              startSpace: true,
            ),
          );
          await shot(t, 'usb_space');
        });

        testWidgets('no installer copy', (t) async {
          await show(t, DeskNoCopyScreen(pack: pack(own: false), os: d.os));
          await shot(t, 'nocopy');
        });

        testWidgets('no installer copy, on this network', (t) async {
          await show(
            t,
            DeskNoCopyScreen(
              pack: pack(own: false, phone: true),
              os: d.os,
              lan: true,
              way: DeskHotspotWay.own,
            ),
          );
          await shot(t, 'nocopy_lan');
        });

        testWidgets('usb, a file with the same name asks first', (t) async {
          d.there = ['kryfo-0.6.4-windows-x64-setup.exe', 'README-CHECK.txt'];
          await show(t, DeskUsbScreen(pack: pack(phone: true)));
          await t.tap(find.text(l10n.shareDeskChooseFolder));
          await t.pumpAndSettle();
          await shot(t, 'usb_replace');
        });

        testWidgets('get the other versions', (t) async {
          await show(t, DeskOtherScreen(pack: pack(), os: d.os));
          await shot(t, 'other');
        });

        testWidgets('get the other versions, running', (t) async {
          d.fetchNow = const FetchStatus(
            running: true,
            files: {
              'arm64': FetchFile(
                state: 'done',
                done: 92400000,
                total: 92400000,
              ),
              'universal': FetchFile(
                state: 'running',
                done: 100200000,
                total: 172700000,
              ),
            },
          );
          await show(
            t,
            DeskOtherScreen(
              pack: pack(),
              os: d.os,
              poll: const Duration(days: 1),
            ),
          );
          await shot(t, 'other_running');
        });

        testWidgets('get the other versions, one refused', (t) async {
          d.fetchNow = const FetchStatus(
            files: {
              'arm64': FetchFile(
                state: 'done',
                done: 92400000,
                total: 92400000,
              ),
              'universal': FetchFile(state: 'failed', why: 'sig'),
            },
          );
          await show(t, DeskOtherScreen(pack: pack(), os: d.os));
          await shot(t, 'other_refused');
        });
      });
    }
  }
}
