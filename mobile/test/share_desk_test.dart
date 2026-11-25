// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline from a computer: the pages a browser gets, a share's
// steps from the network or the small wi-fi to the end, the note on the
// stick, and "get the other versions"
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart';
import 'package:kryfo/share_offline/desk/desk_screens.dart';
import 'package:kryfo/share_offline/desk/desk_session.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_page.dart';
import 'package:kryfo/share_offline/share_session.dart' show StopWhy;

import 'share_desk_fakes.dart';
import 'share_desk_golden_test.dart' show deskApp;
import 'share_offline_fakes.dart';

void main() {
  late FakeDeskShare d;
  late FakeShareServer sv;
  setUp(() {
    setL10nLocale(const Locale('en'));
    d = FakeDeskShare();
    sv = FakeShareServer();
    deskShare = d;
    shareServer = sv;
    resetDeskPack();
    resetDeskWay();
  });

  DeskShareSession session(
    DeskPack p, {
    DeskMode mode = DeskMode.lan,
    Duration unreached = const Duration(days: 1),
  }) => DeskShareSession(
    desk: d,
    server: sv,
    pack: p,
    mode: mode,
    poll: const Duration(milliseconds: 5),
    grace: Duration.zero,
    minStarting: Duration.zero,
    unreached: unreached,
  );

  group('pages', () {
    Map<String, String> pages(DeskPack p, {DeskMode mode = DeskMode.lan}) =>
        session(p, mode: mode).pages();

    test('windows: the installer, the hash command, its start and words', () {
      final m = pages(DeskPack(own: winFile()));
      final en = m['en']!;
      expect(en, contains('href="{base}f/windows"'));
      expect(en, contains('Get-FileHash .\\kryfo-0.6.4-windows-x64-setup.exe'));
      expect(en, contains('3D0B 65BB CF47 A1E9 C02D'));
      for (final w in kWinWords) {
        expect(en, contains('<span>$w</span>'));
      }
      expect(en, contains('More info, then Run anyway'));
      expect(en, isNot(contains('<script')));
      // a phone gets told what this computer has, nothing to install
      expect(
        m['android:en'],
        contains('This computer has Kryfo for Windows only.'),
      );
      expect(m['android:en'], isNot(contains('{base}f/')));
      expect(m['ios:en'], contains('App Store'));
    });

    test('linux: sha256sum, no smartscreen line', () {
      d.os = DeskOs.linux;
      final en = pages(DeskPack(own: linFile()))['en']!;
      expect(en, contains('sha256sum kryfo-0.6.4-linux-x64.tar.gz'));
      expect(en, contains('31fa 53c8 45c7 a1e9 c02d'));
      expect(en, isNot(contains('Run anyway')));
    });

    test('with the android files: phones get the most-phones file first', () {
      final m = pages(
        DeskPack(
          own: winFile(),
          android: [apkFile(DeskKind.universal), apkFile(DeskKind.arm64)],
        ),
        mode: DeskMode.small,
      );
      final a = m['android:en']!;
      expect(
        a.indexOf('{base}f/arm64'),
        lessThan(a.indexOf('{base}f/universal')),
      );
      expect(a, contains('awesome'));
      expect(m['en'], contains('{base}f/arm64'));
    });

    test('every language has every page, no slot left unfilled', () {
      final m = pages(
        DeskPack(own: winFile(), android: [apkFile(DeskKind.arm64)]),
        mode: DeskMode.small,
      );
      for (final loc in AppLocalizations.supportedLocales) {
        final tag = pageTag(loc);
        for (final k in [tag, 'android:$tag', 'ios:$tag']) {
          final p = m[k];
          expect(p, isNotNull, reason: k);
          expect(
            RegExp(r'\{(?!base\})[a-z]+\}').hasMatch(p!),
            isFalse,
            reason: k,
          );
          expect(p.contains('\u0000'), isFalse, reason: k);
        }
      }
      expect(m['ar'], contains('dir="rtl"'));
    });

    test('the files go up with their own types', () async {
      final s = session(
        DeskPack(own: winFile(), android: [apkFile(DeskKind.arm64)]),
        mode: DeskMode.small,
      );
      await s.begin();
      await s.connected();
      expect(sv.ip, '192.168.137.1');
      expect(
        [for (final f in sv.files!) f.mime],
        ['application/octet-stream', 'application/vnd.android.package-archive'],
      );
      expect(sv.files!.first.name, 'kryfo-0.6.4-windows-x64-setup.exe');
      s.dispose();
    });
  });

  group('session', () {
    test('a public address: no page', () async {
      d.routeIs = const DeskRoute(ip: '85.12.4.20', public: true);
      final s = session(DeskPack(own: winFile()));
      await s.begin();
      expect(s.step, DeskStep.public);
      expect(sv.starts, 0);
      s.dispose();
    });

    test('no network at all', () async {
      d.routeIs = const DeskRoute();
      final s = session(DeskPack(own: winFile()));
      await s.begin();
      expect(s.step, DeskStep.offline);
      expect(sv.starts, 0);
      s.dispose();
    });

    test('small wi-fi: join, then the page on its address', () async {
      final s = session(DeskPack(own: winFile()), mode: DeskMode.small);
      await s.begin();
      expect(s.step, DeskStep.join);
      expect(s.hotspot!.qr, 'WIFI:T:WPA;S:Share-4821;P:tq7m82xkp4;;');
      await s.connected();
      expect(s.step, DeskStep.page);
      expect(sv.ip, '192.168.137.1');
      sv.now = const ShareStatus(served: 1);
      await s.stop();
      expect(s.step, DeskStep.done);
      await Future.delayed(const Duration(milliseconds: 600));
      expect(d.hotspotStops, greaterThan(0));
      s.dispose();
    });

    test('windows could not make it: its own mobile hotspot', () async {
      d.hotspot = null;
      final s = session(DeskPack(own: winFile()), mode: DeskMode.small);
      await s.begin();
      expect(s.step, DeskStep.windows);
      await s.connected();
      expect(sv.starts, 0, reason: 'no hotspot yet');
      await s.openSettings();
      expect(d.settingsOpened, 1);
      d.winIp = '192.168.137.1';
      await Future.delayed(const Duration(milliseconds: 1100));
      expect(s.windowsIp, '192.168.137.1');
      await s.connected();
      expect(sv.ip, '192.168.137.1');
      await s.stop();
      // kryfo never switches windows' own hotspot off
      expect(d.hotspotStops, 0);
      s.dispose();
    });

    test('linux could not make it: failed, not a windows screen', () async {
      d.os = DeskOs.linux;
      d.hotspot = null;
      final s = session(DeskPack(own: linFile()), mode: DeskMode.small);
      await s.begin();
      expect(s.step, DeskStep.failed);
      s.dispose();
    });

    test('nobody came: the page goes down and says so', () async {
      final s = session(
        DeskPack(own: winFile()),
        unreached: const Duration(milliseconds: 40),
      );
      await s.begin();
      await Future.delayed(const Duration(milliseconds: 120));
      expect(s.step, DeskStep.blocked);
      expect(sv.stops.last.$2, isTrue);
      s.dispose();
    });

    test('a visit keeps the page up', () async {
      final s = session(
        DeskPack(own: winFile()),
        unreached: const Duration(milliseconds: 60),
      );
      await s.begin();
      sv.now = const ShareStatus(visits: 1);
      await Future.delayed(const Duration(milliseconds: 150));
      expect(s.step, DeskStep.page);
      s.dispose();
    });

    test('wrong links: stopped to be safe', () async {
      final s = session(DeskPack(own: winFile()));
      await s.begin();
      sv.now = const ShareStatus(stopped: 'guess');
      await Future.delayed(const Duration(milliseconds: 40));
      expect(s.step, DeskStep.stopped);
      expect(s.why, StopWhy.guess);
      s.dispose();
    });

    test('the lock: stopped with the grace', () async {
      final s = DeskShareSession(
        desk: d,
        server: sv,
        pack: DeskPack(own: winFile()),
        mode: DeskMode.lan,
        poll: const Duration(days: 1),
        grace: const Duration(minutes: 2),
        unreached: const Duration(days: 1),
      );
      await s.begin();
      await s.leave(StopWhy.lock);
      expect(s.step, DeskStep.stopped);
      expect(sv.stops.first, (const Duration(minutes: 2), false));
      s.dispose();
    });

    test('a new start is a new link', () async {
      final s = session(DeskPack(own: winFile()));
      await s.begin();
      final first = s.link!.short;
      await s.stop();
      await s.begin();
      expect(s.link!.short, isNot(first));
      s.dispose();
    });
  });

  test('the note: every file, its hash command and its words', () {
    final note = deskNote([winFile(), apkFile(DeskKind.arm64)], '0.6.4');
    expect(note, contains('Kryfo 0.6.4'));
    expect(note, contains('Get-FileHash .\\kryfo-0.6.4-windows-x64-setup.exe'));
    expect(note, contains('SHA-256 $kWinHex'));
    expect(note, contains('dial forest humble ozone'));
    expect(note, contains('awesome nephew obscure sign'));
  });

  Future<void> show(WidgetTester t, Widget w) async {
    t.view.physicalSize = const Size(764, 760);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(deskApp(w, const Locale('en')));
    await t.pumpAndSettle();
  }

  testWidgets('usb: untick a file, the total follows, and only it is saved', (
    t,
  ) async {
    final p = DeskPack(own: winFile(), android: [apkFile(DeskKind.arm64)]);
    await show(t, DeskUsbScreen(pack: p));
    expect(find.text('132 MB'), findsOneWidget);
    await t.tap(find.text('Kryfo for Android phones'));
    await t.pumpAndSettle();
    expect(find.text('39 MB'), findsWidgets);
    await t.tap(find.text('Choose a folder'));
    await t.runAsync(() => Future.delayed(const Duration(milliseconds: 20)));
    await t.pump();
    expect(d.saved!.map((f) => f.kind), [DeskKind.windows]);
    expect(d.note, contains('dial forest humble ozone'));
    d.saving!.complete(
      const DeskSave(space: true, need: 39200000, free: 10000000),
    );
    await t.pumpAndSettle();
    expect(find.text('Not enough space on USB Drive (E:)'), findsOneWidget);
    // one file: no "fewer" to pick
    expect(find.text('Pick fewer files'), findsNothing);
  });

  testWidgets(
    'get the other versions: most phones by default, nothing before the tap',
    (t) async {
      await show(
        t,
        DeskOtherScreen(
          pack: DeskPack(own: winFile()),
          os: DeskOs.windows,
        ),
      );
      expect(d.fetched, isNull);
      await t.tap(find.text('Android · older phones'));
      await t.pumpAndSettle();
      await t.tap(find.text('Get them'));
      await t.pump();
      expect(d.fetched, [DeskKind.arm64, DeskKind.universal]);
      d.fetchNow = const FetchStatus(
        files: {
          'arm64': FetchFile(state: 'done', total: 92400000, done: 92400000),
          'universal': FetchFile(state: 'failed', why: 'sig'),
        },
      );
      await t.pump(const Duration(milliseconds: 600));
      await t.pumpAndSettle();
      expect(
        find.text('Not signed by Kryfo, so it was deleted'),
        findsOneWidget,
      );
      expect(find.text('Not kept'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    },
  );

  testWidgets('pick: best is the small wi-fi, else the usb row', (t) async {
    await show(
      t,
      DeskPickScreen(
        pack: DeskPack(own: winFile()),
        way: DeskHotspotWay.own,
        os: DeskOs.windows,
      ),
    );
    final best = find.text('Best');
    expect(best, findsOneWidget);
    final smallY = t.getTopLeft(find.text('Make a small Wi-Fi')).dy;
    expect((t.getTopLeft(best).dy - smallY).abs(), lessThan(8));
    await show(
      t,
      DeskPickScreen(
        pack: DeskPack(own: winFile()),
        way: DeskHotspotWay.none,
        os: DeskOs.windows,
      ),
    );
    expect(find.text('Make a small Wi-Fi'), findsNothing);
    // a shared network hands out no android file, so the usb row is best
    expect(find.text('On this Wi-Fi or network'), findsOneWidget);
    expect(find.text('Best'), findsOneWidget);
    final usbY = t.getTopLeft(find.text('Save to a USB stick or folder')).dy;
    expect((t.getTopLeft(find.text('Best')).dy - usbY).abs(), lessThan(8));
  });
}
