// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline, the follow-up decisions: no android file on a shared
// network, linux shares without its own wi-fi, the copied link leaves the
// clipboard, saving over a file asks, and what the 4 words are said to prove
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart';
import 'package:kryfo/share_offline/desk/desk_screens.dart';
import 'package:kryfo/share_offline/desk/desk_session.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_page.dart';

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

  DeskPack both() => DeskPack(
    own: winFile(),
    android: [apkFile(DeskKind.arm64), apkFile(DeskKind.universal)],
  );

  DeskShareSession session(DeskPack p, DeskMode mode) => DeskShareSession(
    desk: d,
    server: sv,
    pack: p,
    mode: mode,
    poll: const Duration(days: 1),
    grace: Duration.zero,
    minStarting: Duration.zero,
    unreached: const Duration(days: 1),
  );

  List<String> served() => [for (final f in sv.files!) f.id];

  group('no android file on a shared network', () {
    test('on this network: only the installer goes up', () async {
      final s = session(both(), DeskMode.lan);
      await s.begin();
      expect(s.step, DeskStep.page);
      expect(served(), ['windows']);
      final pages = sv.pages!;
      expect(pages['en'], isNot(contains('{base}f/arm64')));
      expect(pages['en'], isNot(contains('{base}f/universal')));
      for (final loc in AppLocalizations.supportedLocales) {
        final tag = pageTag(loc);
        final a = pages['android:$tag']!;
        expect(a, isNot(contains('{base}f/')), reason: tag);
        expect(
          a,
          contains(htmlEscape(lookupAppLocalizations(loc).sharePageAndroidLan)),
          reason: tag,
        );
      }
      s.dispose();
    });

    test('on its own small wi-fi: the android files go up too', () async {
      final s = session(both(), DeskMode.small);
      await s.begin();
      await s.connected();
      expect(served(), ['windows', 'arm64', 'universal']);
      expect(sv.pages!['android:en'], contains('{base}f/arm64'));
      s.dispose();
    });

    test('on windows\' own mobile hotspot: the android files go up', () async {
      d.hotspot = null;
      final s = session(both(), DeskMode.small);
      await s.begin();
      expect(s.step, DeskStep.windows);
      d.winIp = '192.168.137.1';
      s.windowsIp = '192.168.137.1';
      await s.connected();
      expect(s.viaWindows, isTrue);
      expect(served(), ['windows', 'arm64', 'universal']);
      s.dispose();
    });

    test('switching ways follows the way, both directions', () async {
      d.hotspot = null;
      d.os = DeskOs.linux;
      final s = session(both(), DeskMode.small);
      await s.begin();
      expect(s.step, DeskStep.failed);
      s.mode = DeskMode.lan;
      await s.begin();
      expect(served(), ['windows']);
      await s.stop();
      d.hotspot = const DeskHotspot(
        ssid: 'Share-4821',
        pass: 'tq7m82xkp4abcdefg',
        ip: '10.42.0.1',
      );
      s.mode = DeskMode.small;
      await s.begin();
      await s.connected();
      expect(served(), ['windows', 'arm64', 'universal']);
      s.dispose();
    });

    testWidgets('android only, on this network: nothing opens, it says why', (
      t,
    ) async {
      final p = DeskPack(android: [apkFile(DeskKind.arm64)]);
      await t.pumpWidget(
        deskApp(
          DeskPickScreen(pack: p, way: DeskHotspotWay.own, os: DeskOs.windows),
          const Locale('en'),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.text('On this Wi-Fi or network'));
      await t.pumpAndSettle();
      expect(find.byType(DeskNoCopyScreen), findsOneWidget);
      expect(find.textContaining(l10n.shareDeskLanPhones), findsOneWidget);
      expect(sv.starts, 0);
    });

    testWidgets('the page on this network lists no android file', (t) async {
      t.view.physicalSize = const Size(764, 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final s = session(both(), DeskMode.lan);
      await t.runAsync(s.begin);
      await t.pumpWidget(
        deskApp(
          DeskFlowScreen(
            pack: s.pack,
            mode: DeskMode.lan,
            way: DeskHotspotWay.none,
            session: s,
          ),
          const Locale('en'),
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('Kryfo for Windows'), findsOneWidget);
      expect(find.text('Kryfo for Android phones'), findsNothing);
      expect(find.text(l10n.shareDeskLanPhonesUsb), findsOneWidget);
      await t.pumpWidget(const SizedBox());
      s.dispose();
    });
  });

  group('linux', () {
    late Directory dir;
    late String fake;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('nm-way-');
      fake = '${dir.path}/nmcli';
      await File(fake).writeAsString('''#!/bin/sh
case "\$*" in
  "-t -f DEVICE,TYPE device") echo "wlp2s0:wifi" ;;
  "-t -f WIFI-PROPERTIES.AP device show wlp2s0") echo "WIFI-PROPERTIES.AP:yes" ;;
esac
exit 0
''');
      await Process.run('chmod', ['755', fake]);
    });
    tearDown(() => dir.delete(recursive: true));

    test('makes no small wi-fi in this version, the code stays', () async {
      expect(kLinuxHotspot, isFalse);
      final off = SystemDeskShare(os: DeskOs.linux, nmcli: fake);
      expect(await off.hotspotWay(), DeskHotspotWay.none);
      final on = SystemDeskShare(
        os: DeskOs.linux,
        nmcli: fake,
        linuxHotspot: true,
      );
      expect(await on.hotspotWay(), DeskHotspotWay.own);
    });

    testWidgets('pick: no small wi-fi row, usb is best', (t) async {
      await t.pumpWidget(
        deskApp(
          DeskPickScreen(
            pack: both(),
            way: DeskHotspotWay.none,
            os: DeskOs.linux,
          ),
          const Locale('en'),
        ),
      );
      await t.pumpAndSettle();
      expect(find.text('Make a small Wi-Fi'), findsNothing);
      final best = find.text('Best');
      expect(best, findsOneWidget);
      final usbY = t.getTopLeft(find.text(l10n.shareDeskUsb)).dy;
      expect((t.getTopLeft(best).dy - usbY).abs(), lessThan(8));
      expect(find.text(l10n.shareDeskLanHint), findsOneWidget);
    });
  });

  group('the copied link', () {
    String? clip;
    setUp(() {
      clip = null;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (c) async {
            if (c.method == 'Clipboard.setData') {
              clip = (c.arguments as Map)['text'] as String?;
            } else if (c.method == 'Clipboard.getData') {
              return {'text': clip};
            }
            return null;
          });
    });
    // the app's own channel copies and clears only what is still ours
    const halo = MethodChannel('halo/platform');
    setUp(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(halo, (c) async {
            final text = (c.arguments as Map)['text'] as String?;
            if (c.method == 'copySensitive') {
              clip = text;
              return true;
            }
            if (c.method == 'clearClip') {
              if (clip == text) clip = '';
              return true;
            }
            return null;
          });
    });
    tearDown(() {
      final m =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      m.setMockMethodCallHandler(SystemChannels.platform, null);
      m.setMockMethodCallHandler(halo, null);
    });

    Future<DeskShareSession> page(WidgetTester t) async {
      t.view.physicalSize = const Size(764, 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final s = session(DeskPack(own: winFile()), DeskMode.lan);
      await t.runAsync(s.begin);
      await t.pumpWidget(
        deskApp(
          DeskFlowScreen(
            pack: s.pack,
            mode: DeskMode.lan,
            way: DeskHotspotWay.own,
            session: s,
          ),
          const Locale('en'),
        ),
      );
      await t.pumpAndSettle();
      return s;
    }

    testWidgets('leaves the clipboard after a minute', (t) async {
      final s = await page(t);
      await t.tap(find.text(l10n.settingsCopyLinkHint));
      await t.pump();
      expect(clip, s.link!.qr);
      await t.pump(const Duration(seconds: 59));
      expect(clip, s.link!.qr);
      await t.pump(const Duration(seconds: 2));
      await t.pump();
      expect(clip, '');
      await t.pumpWidget(const SizedBox());
      s.dispose();
    });

    testWidgets('something copied since stays', (t) async {
      final s = await page(t);
      await t.tap(find.text(l10n.settingsCopyLinkHint));
      await t.pump();
      clip = 'their own words';
      await t.pump(const Duration(seconds: 61));
      await t.pump();
      expect(clip, 'their own words');
      await t.pumpWidget(const SizedBox());
      s.dispose();
    });
  });

  group('saving over a file', () {
    Future<void> usb(WidgetTester t) async {
      t.view.physicalSize = const Size(764, 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        deskApp(
          DeskUsbScreen(pack: DeskPack(own: winFile())),
          const Locale('en'),
        ),
      );
      await t.pumpAndSettle();
      await t.tap(find.text('Choose a folder'));
      await t.pumpAndSettle();
    }

    testWidgets('asks first; keep writes nothing', (t) async {
      d.there = ['kryfo-0.6.4-windows-x64-setup.exe', kDeskNoteName];
      await usb(t);
      expect(find.text(l10n.shareDeskReplaceHead), findsOneWidget);
      expect(
        find.text('kryfo-0.6.4-windows-x64-setup.exe\n$kDeskNoteName'),
        findsOneWidget,
      );
      await t.tap(find.text(l10n.confirmSheetKeep));
      await t.pumpAndSettle();
      expect(d.saved, isNull);
      await t.tap(find.text('Choose a folder'));
      await t.pumpAndSettle();
      await t.tap(find.text(l10n.shareDeskReplace));
      await t.pumpAndSettle();
      expect(d.saved!.map((f) => f.kind), [DeskKind.windows]);
      d.saving!.complete(const DeskSave(ok: true));
      await t.pumpAndSettle();
    });

    testWidgets('nothing there: no question', (t) async {
      await usb(t);
      expect(find.text(l10n.shareDeskReplaceHead), findsNothing);
      expect(d.saved, isNotNull);
      d.saving!.complete(const DeskSave(ok: true));
      await t.pumpAndSettle();
    });

    test('the real folder: names found, a linked note replaced, not written '
        'through', () async {
      final dir = await Directory.systemTemp.createTemp('desk-save-');
      addTearDown(() => dir.delete(recursive: true));
      final src = File('${dir.path}/src.exe')..writeAsBytesSync([1, 2, 3]);
      final out = Directory('${dir.path}/stick')..createSync();
      final elsewhere = File('${dir.path}/elsewhere.txt')
        ..writeAsStringSync('keep me');
      Link('${out.path}/$kDeskNoteName').createSync(elsewhere.path);
      final f = DeskFile(
        kind: DeskKind.windows,
        path: src.path,
        size: 3,
        digest: kWinHex,
        words: kWinWords,
      );
      final sys = SystemDeskShare(os: DeskOs.linux);
      final named = File('${out.path}/${f.name}')..writeAsStringSync('old');
      expect(await sys.existing(out.path, [f.name, kDeskNoteName, 'other']), [
        f.name,
        kDeskNoteName,
      ]);
      final r = await sys.save(out.path, [f], 'the note', (_) {});
      expect(r.ok, isTrue);
      expect(named.readAsBytesSync(), [1, 2, 3]);
      expect(elsewhere.readAsStringSync(), 'keep me');
      expect(
        FileSystemEntity.isLinkSync('${out.path}/$kDeskNoteName'),
        isFalse,
      );
      expect(File('${out.path}/$kDeskNoteName').readAsStringSync(), 'the note');
      expect(out.listSync().where((e) => e.path.endsWith('.part')), isEmpty);
    });
  });

  test('the words are said to spot a mix-up, never to prove the key', () {
    expect(
      lookupAppLocalizations(const Locale('en')).shareSameOk,
      "The 4 words help you spot a mix-up. To be sure it's genuine, share it "
      'over your own Wi-Fi or a cable.',
    );
    for (final loc in AppLocalizations.supportedLocales) {
      final l = lookupAppLocalizations(loc);
      expect(l.shareRxSigned, l.shareDeskSameAndroid, reason: '$loc');
      for (final s in [l.shareSameOk, l.shareRxLine, l.shareRxSigned]) {
        expect(s.toLowerCase(), isNot(contains('same key')), reason: '$loc');
        expect(s, isNot(contains('Signed by')), reason: '$loc');
      }
    }
  });
}

String htmlEscape(String s) => const HtmlEscape().convert(s);
