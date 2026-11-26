// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline: which file may be handed out, the wi-fi qr, the
// receiver's page in every language, and a share from start to stop
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_page.dart';
import 'package:kryfo/share_offline/share_session.dart';

import 'share_offline_fakes.dart';

void main() {
  group('own file', () {
    test('a whole release copy is shareable', () {
      expect(ownApk().shareable(strict: true), isTrue);
    });
    test('a split install, another key or a changed file never is', () {
      expect(ownApk(splits: true).shareable(strict: true), isFalse);
      expect(ownApk(cert: kOtherCert).shareable(strict: true), isFalse);
      expect(
        ownApk(fileCert: kOtherCert).shareable(strict: false),
        isFalse,
        reason: 'the file on disk must carry the installed signer',
      );
      expect(
        ownApk(package: 'app.kryfo.bridgetest').shareable(strict: true),
        isFalse,
      );
      expect(ownApk(size: 0).shareable(strict: false), isFalse);
    });
    test('a debug build takes its own key', () {
      expect(
        ownApk(
          cert: kOtherCert,
          package: 'app.kryfo.bridgetest',
        ).shareable(strict: false),
        isTrue,
      );
    });
    test('kind from the abis inside', () {
      expect(ownApk().kind, PackageKind.arm64);
      expect(
        ownApk(abis: const ['arm64-v8a', 'armeabi-v7a']).kind,
        PackageKind.universal,
      );
      expect(ownApk(abis: const ['armeabi-v7a']).kind, PackageKind.arm32);
      expect(ownApk(abis: const ['x86_64']).kind, PackageKind.x86);
    });
  });

  test('wi-fi qr escapes what the format needs', () {
    const h = Hotspot(ssid: r'A;B,C"D\E:F', pass: 'p;w', ip: '1.2.3.4');
    expect(h.qr, r'WIFI:T:WPA;S:A\;B\,C\"D\\E\:F;P:p\;w;;');
    const s = Hotspot(ssid: 'x', pass: 'y', ip: '1', sae: true);
    expect(s.qr, 'WIFI:T:SAE;S:x;P:y;;');
  });

  group('the page', () {
    final pages = allPages(
      main: const PageFile('arm64', 92300000),
      words: kReleaseWords,
      cert: kReleaseCert,
    );

    test('one android and one iphone page per language', () {
      expect(pages.length, AppLocalizations.supportedLocales.length * 2);
      for (final tag in ['en', 'de', 'zh', 'zh_Hant', 'ar', 'my', 'am']) {
        expect(pages[tag], isNotNull, reason: tag);
        expect(pages['ios:$tag'], isNotNull, reason: tag);
      }
    });

    test('no script, no outside load, nothing about the sharer', () {
      for (final e in pages.entries) {
        final p = e.value.toLowerCase();
        expect(p.contains('<script'), isFalse, reason: e.key);
        expect(p.contains('http'), isFalse, reason: e.key);
        expect(p.contains('src='), isFalse, reason: e.key);
        expect(p.contains('style="'), isFalse, reason: e.key);
        expect(p.contains('onclick'), isFalse, reason: e.key);
      }
    });

    test('the css is the one the policy pins', () {
      final css = RegExp(
        r'<style>([\s\S]*?)</style>',
      ).firstMatch(pages['en']!)!.group(1)!;
      final h = base64.encode(sha256.convert(utf8.encode(css)).bytes);
      expect(pageCsp(), contains("style-src 'sha256-$h'"));
      expect(pageCsp(), startsWith("default-src 'none'"));
      expect(pageCsp(), contains("form-action 'none'"));
    });

    test('words, size, link and the fingerprint ends', () {
      final p = pages['en']!;
      for (final w in kReleaseWords) {
        expect(p, contains('<span>$w</span>'));
      }
      expect(p, contains('href="{base}f/arm64"'));
      expect(p, contains('Download Kryfo · 92 MB'));
      expect(p, contains('10928a61'));
      expect(p, contains('5b3473db'));
      // only the newer-phones file here: the page says so
      expect(p, contains('This file is for newer phones'));
    });

    test('right to left where the language is', () {
      expect(pages['ar'], contains('dir="rtl"'));
      expect(pages['fa'], contains('dir="rtl"'));
      expect(pages['ur'], contains('dir="rtl"'));
      expect(pages['de'], contains('dir="ltr"'));
      expect(pages['zh_Hant'], contains('lang="zh-Hant"'));
    });

    test('both apps the same way, the first one first, one line under', () {
      final p = allPages(
        main: const PageFile('arm64', 92825489),
        older: const PageFile('arm32', 86759337),
        words: kReleaseWords,
        cert: kReleaseCert,
      )['en']!;
      expect(p, contains('href="{base}f/arm32"'));
      expect(p, contains('Kryfo · 93 MB'));
      expect(p, contains('Kryfo for older phones · 87 MB'));
      expect(p.indexOf('f/arm64'), lessThan(p.indexOf('f/arm32')));
      expect(
        p,
        contains(
          "Pick the first one. If it won't install, try the other.".replaceAll(
            "'",
            '&#39;',
          ),
        ),
      );
      expect(p, isNot(contains('class="btn g"')));
      expect(p.contains('This file is for newer phones'), isFalse);
    });

    test('one file: one button and no line', () {
      final p = pages['en']!;
      expect(p, isNot(contains('Pick the first one')));
    });

    test('the iphone page promises nothing', () {
      final p = pages['ios:en']!;
      expect(p, contains('This page has Kryfo for Android phones.'));
      expect(p.contains('href'), isFalse);
    });
  });

  group('pack', () {
    tearDown(() => shareExtraPackages = null);
    test('own 64-bit file first, a kept 32-bit one for older phones', () async {
      final pf = FakeSharePlatform();
      shareExtraPackages = (v) async => [
        const ExtraPackage(PackageKind.arm32, '/files/o.apk', 86759337),
      ];
      final pack = (await loadPack(pf, FakeShareServer(), strict: true))!;
      expect(pack.files.map((f) => f.id), ['arm64', 'arm32']);
      expect(pack.main.id, 'arm64');
      expect(pack.older?.size, 86759337);
      expect(pack.missing, isNull);
      expect(pack.words, kReleaseWords);
      expect(pack.fileName, 'Kryfo-0.6.3.apk');
    });

    test(
      'the other file not got yet: it is the one to get, about its size',
      () async {
        final pf = FakeSharePlatform()..own = ownApk(size: 92825489);
        final pack = (await loadPack(pf, FakeShareServer(), strict: true))!;
        expect(pack.older, isNull);
        expect(pack.missing, PackageKind.arm32);
        expect((pack.missingSize / 1e6).round(), 87);
        // a 32-bit phone: its own is the older phones' one, kryfo is to get
        pf.own = ownApk(abis: const ['armeabi-v7a'], size: 86759337);
        final p32 = (await loadPack(pf, FakeShareServer(), strict: true))!;
        expect(p32.main.id, 'arm32');
        expect(p32.missing, PackageKind.arm64);
        expect((p32.missingSize / 1e6).round(), 93);
        // a kept universal one is not the older phones' file
        shareExtraPackages = (v) async => [
          const ExtraPackage(PackageKind.universal, '/files/u.apk', 173955923),
        ];
        pf.own = ownApk();
        expect(
          (await loadPack(pf, FakeShareServer(), strict: true))!.missing,
          PackageKind.arm32,
        );
      },
    );
    test('nothing for a copy that may not be shared', () async {
      final pf = FakeSharePlatform()..own = ownApk(splits: true);
      expect(await loadPack(pf, FakeShareServer(), strict: true), isNull);
      pf.own = null;
      expect(await loadPack(pf, FakeShareServer(), strict: true), isNull);
    });
  });

  group('session', () {
    late FakeSharePlatform pf;
    late FakeShareServer sv;
    late ShareSession s;
    setUp(() {
      setL10nLocale(const Locale('en'));
      pf = FakeSharePlatform();
      sv = FakeShareServer();
      s = ShareSession(
        platform: pf,
        server: sv,
        pack: testPack(),
        poll: const Duration(milliseconds: 5),
        grace: Duration.zero,
        minStarting: Duration.zero,
      );
    });
    tearDown(() => s.dispose());

    Future<void> settle() => Future.delayed(const Duration(milliseconds: 40));

    test('wi-fi, then the page on the hotspot address', () async {
      await s.begin();
      expect(s.step, ShareStep.join);
      expect(s.hotspot!.ssid, 'AndroidShare_4821');
      expect(sv.starts, 0, reason: 'no server before they joined');
      await s.connected();
      expect(s.step, ShareStep.page);
      expect(sv.ip, '192.168.49.1');
      expect(sv.files!.single.id, 'arm64');
      expect(sv.pages!.length, greaterThan(40));
      expect(pf.screenOn.last, isTrue);
    });

    test('a finished download counts and bumps', () async {
      await s.begin();
      await s.connected();
      sv.now = const ShareStatus(
        served: 0,
        active: [ShareProgress(40000000, 92300000)],
      );
      await settle();
      expect(s.running!.at, 40000000);
      sv.now = const ShareStatus(served: 1);
      await settle();
      expect(s.served, 1);
      expect(s.bumps, 1);
      await s.stop();
      expect(s.step, ShareStep.done);
      expect(sv.stops.first.$1, Duration.zero);
      await settle();
      expect(pf.hotspotStops, greaterThan(0), reason: 'the wi-fi goes after');
      expect(pf.screenOn.last, isFalse);
    });

    test('stop before anyone downloaded: stopped, not done', () async {
      await s.begin();
      await s.connected();
      await s.stop();
      expect(s.step, ShareStep.stopped);
      expect(s.why, StopWhy.zero);
    });

    test('too many wrong links stop it', () async {
      await s.begin();
      await s.connected();
      sv.now = const ShareStatus(stopped: 'guess', down: true);
      await settle();
      expect(s.step, ShareStep.stopped);
      expect(s.why, StopWhy.guess);
    });

    test('leaving and the lock end it with their reason', () async {
      await s.begin();
      await s.connected();
      await s.leave(StopWhy.lock);
      expect(s.step, ShareStep.stopped);
      expect(s.why, StopWhy.lock);
    });

    test('each start is a new link', () async {
      await s.begin();
      await s.connected();
      final first = s.link!.short;
      await s.stop();
      await s.begin();
      await s.connected();
      expect(s.link!.short, isNot(first));
    });

    test(
      'no nearby permission or an older android: their own hotspot',
      () async {
        pf.nearby = false;
        await s.begin();
        expect(s.step, ShareStep.ownHotspot);
        expect(s.own, isTrue);
        pf.ownIp = '192.168.43.1';
        pf.backCb!();
        await settle();
        expect(s.ownIp, '192.168.43.1');
        await s.connected();
        expect(sv.ip, '192.168.43.1');
        await s.stop();
        await settle();
        expect(
          pf.hotspotStops,
          0,
          reason: "kryfo can't switch their hotspot off",
        );
      },
    );

    test('android refuses the wi-fi', () async {
      pf.hotspot = null;
      await s.begin();
      expect(s.step, ShareStep.failed);
      expect(s.error, HotspotError.refused);
    });

    test('back from the join step drops the wi-fi', () async {
      await s.begin();
      await s.cancel();
      expect(pf.hotspotStops, 1);
    });

    test('the decoy stops everything at once', () async {
      await s.begin();
      await s.connected();
      await s.stopNow();
      expect(sv.stops.last.$2, isTrue);
      expect(pf.hotspotStops, 1);
    });
  });
}
