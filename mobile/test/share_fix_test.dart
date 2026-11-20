// SPDX-License-Identifier: GPL-3.0-or-later
// fixes after the offline share review: the computer's own installer is
// matched with the release, the linux small wi-fi keeps its password off
// every command line, a share on the phone's small wi-fi stops when kryfo
// leaves the screen at the join step, and what the page and checks say
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/app_version.dart' show kAppVersion;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart';
import 'package:kryfo/share_offline/desk/desk_screens.dart';
import 'package:kryfo/share_offline/desk/desk_session.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_flow_screen.dart';
import 'package:kryfo/share_offline/share_page.dart';
import 'package:kryfo/share_offline/share_session.dart';
import 'package:kryfo/theme.dart';

import 'share_desk_fakes.dart';
import 'share_offline_fakes.dart';

Widget _app(Widget home) => MaterialApp(
  theme: buildHaloTheme(),
  locale: const Locale('en'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
    child: child!,
  ),
  home: home,
);

void main() {
  setUp(() {
    HaloColors.setLight(true);
    setL10nLocale(const Locale('en'));
  });

  group('the computer installer against the release', () {
    late Directory share;
    late Directory keep;
    const name = 'kryfo-$kAppVersion-windows-x64-setup.exe';
    final real = 'ab' * 32;
    var asked = 0;

    setUp(() async {
      share = await Directory.systemTemp.createTemp('share-');
      keep = await Directory.systemTemp.createTemp('keep-');
      await File('${share.path}/$name').writeAsString('setup');
      asked = 0;
    });
    tearDown(() async {
      await share.delete(recursive: true);
      await keep.delete(recursive: true);
    });

    SystemDeskShare desk({String sum = '', String Function()? release}) =>
        SystemDeskShare(
          shareDir: share.path,
          keepDir: keep.path,
          os: DeskOs.windows,
          fileSum: (_) async => sum.isEmpty ? real : sum,
          releaseSum: (req) async {
            asked++;
            final m = jsonDecode(req) as Map<String, Object?>;
            expect(m['name'], name);
            expect(m['version'], kAppVersion);
            return release?.call() ?? jsonEncode({'ok': true, 'sum': real});
          },
          wordsOf: (_) => kWinWords,
        );

    test('a copy that matches is handed out, and the match is kept', () async {
      final own = await desk().ownInstaller();
      expect(own.state, DeskOwnState.ok);
      expect(own.file?.digest, real);
      expect(asked, 1);
      // the next screen needs no tor
      final again = await desk(
        release: () => jsonEncode({'ok': false, 'why': 'tor'}),
      ).ownInstaller();
      expect(again.state, DeskOwnState.ok);
      expect(asked, 1, reason: 'the kept digest answered');
    });

    test('a swapped copy is never handed out', () async {
      final own = await desk(sum: 'cd' * 32).ownInstaller();
      expect(own.state, DeskOwnState.other);
      expect(own.file, isNull);
      final pack = await loadDeskPack(desk(sum: 'cd' * 32));
      expect(pack.own, isNull);
      expect(pack.all, isEmpty);
      expect(pack.ownState, DeskOwnState.other);
    });

    test('no tor yet: not handed out, and asked again later', () async {
      final own = await desk(
        release: () => jsonEncode({'ok': false, 'why': 'tor'}),
      ).ownInstaller();
      expect(own.state, DeskOwnState.unchecked);
      expect(own.file, isNull);
      expect(File('${keep.path}/$name.sha256').existsSync(), isFalse);
      expect((await desk().ownInstaller()).state, DeskOwnState.ok);
    });

    test('a release that never answers counts as unchecked', () async {
      final own = await desk(release: () => 'not json').ownInstaller();
      expect(own.state, DeskOwnState.unchecked);
    });

    test('a slow answer is kept for the next time', () async {
      final d = SystemDeskShare(
        shareDir: share.path,
        keepDir: keep.path,
        os: DeskOs.windows,
        fileSum: (_) async => real,
        releaseSum: (_) async {
          asked++;
          await Future<void>.delayed(const Duration(milliseconds: 300));
          return jsonEncode({'ok': true, 'sum': real});
        },
        wordsOf: (_) => kWinWords,
      )..releaseWait = const Duration(milliseconds: 20);
      expect((await d.ownInstaller()).state, DeskOwnState.unchecked);
      // a second look while the first ask runs asks nothing new
      expect((await d.ownInstaller()).state, DeskOwnState.unchecked);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect(File('${keep.path}/$name.sha256').readAsStringSync(), real);
      expect((await d.ownInstaller()).state, DeskOwnState.ok);
      expect(asked, 1);
    });

    test('an unchecked installer is asked about on the next open', () async {
      final f = FakeDeskShare()..ownState = DeskOwnState.unchecked;
      deskShare = f;
      resetDeskPack();
      addTearDown(resetDeskPack);
      expect((await deskPack()).ownState, DeskOwnState.unchecked);
      await Future<void>.delayed(Duration.zero);
      f.ownState = DeskOwnState.ok;
      expect((await deskPack()).ownState, DeskOwnState.ok);
      await Future<void>.delayed(Duration.zero);
      // a checked one is read once per run
      expect((await deskPack()).own, isNotNull);
      expect(f.ownAsks, 2);
    });

    test('another version\'s installer is not this one', () async {
      await File('${share.path}/$name').delete();
      await File(
        '${share.path}/kryfo-0.0.1-windows-x64-setup.exe',
      ).writeAsString('old');
      final own = await desk().ownInstaller();
      expect(own.state, DeskOwnState.none);
      expect(asked, 0);
    });

    testWidgets('the screens say why the installer waits', (t) async {
      t.view.physicalSize = const Size(900, 1400);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      for (final st in [DeskOwnState.unchecked, DeskOwnState.other]) {
        await t.pumpWidget(
          _app(
            DeskPickScreen(
              pack: DeskPack(ownState: st),
              way: DeskHotspotWay.own,
              os: DeskOs.windows,
            ),
          ),
        );
        await t.pumpAndSettle();
        expect(
          find.text(
            st == DeskOwnState.unchecked
                ? l10n.shareDeskOwnUnchecked
                : l10n.shareDeskOwnOther,
          ),
          findsOneWidget,
        );
        await t.pumpWidget(
          _app(
            DeskNoCopyScreen(
              pack: DeskPack(ownState: st),
              os: DeskOs.windows,
            ),
          ),
        );
        await t.pumpAndSettle();
        expect(find.text(l10n.shareDeskOwnCheckHead), findsOneWidget);
      }
    });
  });

  group('the linux small wi-fi', () {
    late Directory dir;
    late String log;
    late String fake;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('nm-');
      log = '${dir.path}/log';
      fake = '${dir.path}/nmcli';
      // answers as networkmanager would, and notes every argument list
      // and what the password file looked like while nmcli read it
      await File(fake).writeAsString('''#!/bin/sh
echo "\$*" >> "$log"
case "\$*" in
  "-t -f DEVICE,TYPE device") echo "lo:loopback"; echo "wlp2s0:wifi" ;;
  "-t -f WIFI-PROPERTIES.AP device show wlp2s0") echo "WIFI-PROPERTIES.AP:yes" ;;
  "-t -f GENERAL.STATE device show wlp2s0") echo "GENERAL.STATE:30 (disconnected)" ;;
  "-g IP4.ADDRESS device show wlp2s0") echo "10.42.0.1/24" ;;
  "connection add"*) echo "Connection 'share-1234' (0f3c7e2a-1b2c-4d5e-8f90-123456789abc) successfully added." ;;
  *passwd-file*)
    f=\$(echo "\$*" | sed 's/.*passwd-file //')
    stat -c '%a' "\$f" > "$log.mode"
    stat -c '%a' "\$(dirname "\$f")" > "$log.dirmode"
    cat "\$f" > "$log.secret"
    echo "\$f" > "$log.path" ;;
esac
exit 0
''');
      await Process.run('chmod', ['755', fake]);
    });
    tearDown(() => dir.delete(recursive: true));

    test(
      'the password is never an argument, and its file goes',
      () async {
        final d = SystemDeskShare(os: DeskOs.linux, nmcli: fake);
        final h = await d.startHotspot();
        expect(h, isNotNull);
        expect(h!.ip, '10.42.0.1');
        expect(h.pass.length, 17);
        await d.stopHotspot();
        final lines = await File(log).readAsLines();
        for (final l in lines) {
          expect(l.contains(h.pass), isFalse, reason: l);
        }
        // the profile holds no password and stays in memory
        final add = lines.firstWhere((l) => l.startsWith('connection add'));
        expect(add, contains('save no'));
        expect(add, contains('wifi-sec.psk-flags 2'));
        expect(add, isNot(contains('wifi-sec.psk ')));
        expect(
          (await File('$log.secret').readAsString()).trim(),
          '802-11-wireless-security.psk:${h.pass}',
        );
        expect((await File('$log.mode').readAsString()).trim(), '600');
        expect((await File('$log.dirmode').readAsString()).trim(), '700');
        final path = (await File('$log.path').readAsString()).trim();
        expect(File(path).existsSync(), isFalse);
        expect(Directory(File(path).parent.path).existsSync(), isFalse);
        // it ends by the profile's uuid, never by a name
        const uuid = '0f3c7e2a-1b2c-4d5e-8f90-123456789abc';
        expect(lines, contains('connection down uuid $uuid'));
        expect(lines, contains('connection delete uuid $uuid'));
        expect(lines.where((l) => l.contains(' id ')), isEmpty);
      },
      skip: Platform.isLinux ? false : 'needs sh and stat',
    );
  });

  test('the computer small wi-fi password carries at least 80 bits', () {
    final p = randomHotspotPass();
    final bits = p.length * log(31) / ln2;
    expect(bits, greaterThanOrEqualTo(80));
    expect(RegExp(r'^[a-hjkmnp-z2-9]+$').hasMatch(p), isTrue);
  });

  test('tunnel and vpn interfaces are never a share address', () {
    for (final n in [
      'tun0',
      'wg0',
      'ppp0',
      'utun3',
      'tailscale0',
      'ProtonVPN',
      'WireGuard Tunnel',
      'NordLynx',
      'Mullvad',
    ]) {
      expect(tunnelName(n), isTrue, reason: n);
    }
    for (final n in [
      'wlan0',
      'wlp2s0',
      'eth0',
      'enp3s0',
      'Wi-Fi',
      'Ethernet',
    ]) {
      expect(tunnelName(n), isFalse, reason: n);
    }
  });

  test('powershell gets the folder through the environment', () {
    final src = File('lib/share_offline/desk/desk_api.dart').readAsStringSync();
    expect(src.contains("new(\\'\$root\\')"), isFalse);
    expect(RegExp(r"DriveInfo\]::new\(\\'").hasMatch(src), isFalse);
    expect(r'$env:KRYFO_ROOT'.allMatches(src).length, 2);
  });

  group('the page', () {
    test('names the version and how to leave fewer traces', () {
      final pages = allPages(
        main: const PageFile('arm64', 92300000),
        words: kReleaseWords,
        cert: kReleaseCert,
      );
      for (final loc in AppLocalizations.supportedLocales) {
        final l = lookupAppLocalizations(loc);
        final page = pages[pageTag(loc)]!;
        expect(page, contains(kAppVersion), reason: pageTag(loc));
        expect(
          page,
          contains(const HtmlEscape().convert(l.sharePageAfter)),
          reason: pageTag(loc),
        );
      }
    });

    test('a computer file shows 20 hex characters on the page', () {
      final s = DeskShareSession(
        desk: FakeDeskShare(),
        server: FakeShareServer(),
        pack: DeskPack(own: winFile()),
        mode: DeskMode.lan,
      );
      final en = s.pages()['en']!;
      expect(en, contains('3D0B 65BB CF47 A1E9 C02D'));
      s.dispose();
    });
  });

  testWidgets('the phone small wi-fi goes when kryfo leaves the join step', (
    t,
  ) async {
    final pf = FakeSharePlatform();
    final sv = FakeShareServer();
    sharePlatform = pf;
    shareServer = sv;
    final pack = testPack();
    final s = ShareSession(
      platform: pf,
      server: sv,
      pack: pack,
      poll: const Duration(days: 1),
      grace: Duration.zero,
      minStarting: Duration.zero,
    );
    await t.runAsync(s.begin);
    expect(s.step, ShareStep.join);
    await t.pumpWidget(_app(ShareFlowScreen(pack: pack, session: s)));
    await t.pump();
    final before = pf.hotspotStops;
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await t.runAsync(() => Future<void>.delayed(Duration.zero));
    await t.pump();
    expect(pf.hotspotStops, greaterThan(before));
    expect(s.step, ShareStep.stopped);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pumpWidget(const SizedBox());
    s.dispose();
  });

  testWidgets('their own hotspot\'s step stays when kryfo goes to settings', (
    t,
  ) async {
    final pf = FakeSharePlatform()..canWifi = false;
    final sv = FakeShareServer();
    sharePlatform = pf;
    shareServer = sv;
    final pack = testPack();
    final s = ShareSession(
      platform: pf,
      server: sv,
      pack: pack,
      poll: const Duration(days: 1),
      grace: Duration.zero,
      minStarting: Duration.zero,
    );
    await t.runAsync(s.begin);
    expect(s.step, ShareStep.ownHotspot);
    await t.pumpWidget(_app(ShareFlowScreen(pack: pack, session: s)));
    await t.pump();
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await t.pump();
    expect(s.step, ShareStep.ownHotspot);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pumpWidget(const SizedBox());
    s.dispose();
  });
}
