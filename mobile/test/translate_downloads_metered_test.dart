// SPDX-License-Identifier: GPL-3.0-or-later
// wi-fi only for the packs (translation and voice) means what it means for
// files: a wi-fi android counts as metered, a phone's hotspot or data saver
// start nothing, and a pack begun on wi-fi stops when the network turns
// metered or goes, then goes on from where it was
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/transfers.dart';
import 'package:kryfo/translate/downloads.dart';
import 'package:kryfo/translate/engine_bridge.dart';

import 'translate_fakes.dart';

Future<void> until(bool Function() ok) async {
  for (var i = 0; i < 400 && !ok(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  expect(ok(), isTrue);
}

// NetWatch's words (NetWatch.kt describe)
const _homeWifi =
    '{"on":true,"kind":"wifi","net":1,"metered":false,"saver":false}';
const _meteredWifi =
    '{"on":true,"kind":"wifi","net":2,"metered":true,"saver":false}';
// a phone's hotspot reads as a wi-fi android counts metered
const _hotspot =
    '{"on":true,"kind":"wifi","net":3,"metered":true,"saver":false}';
const _saver = '{"on":true,"kind":"wifi","net":1,"metered":false,"saver":true}';
const _cellular =
    '{"on":true,"kind":"cellular","net":4,"metered":true,"saver":false}';
const _off = '{"on":false}';

void main() {
  late FakeBackend be;
  late ModelDownloads dl;
  var net = _homeWifi;
  var wifiOnly = true;
  final was = unmeteredNow;

  setUp(() {
    be = FakeBackend();
    net = _homeWifi;
    wifiOnly = true;
    unmeteredNow = () async => unmeteredDetail(net) ?? false;
    // no onWifi: the packs ask what the files ask
    dl = ModelDownloads(
      backend: be,
      wifiOnly: () => wifiOnly,
      poll: const Duration(milliseconds: 5),
      netEvery: const Duration(milliseconds: 20),
    );
  });
  tearDown(() {
    dl.dispose();
    unmeteredNow = was;
  });

  for (final (what, json) in [
    ('a metered wi-fi', _meteredWifi),
    ('a phone hotspot', _hotspot),
    ('data saver', _saver),
    ('mobile data', _cellular),
    ('no network', _off),
  ]) {
    test('$what starts no pack under wi-fi only', () async {
      net = json;
      await dl.start('zh');
      expect(dl.of('zh').phase, DlPhase.wifiNeeded);
      expect(be.started, isEmpty);
    });
  }

  test('an unmetered wi-fi starts it', () async {
    await dl.start('zh');
    expect(be.started, ['zh']);
  });

  Future<void> runningAt40() async {
    await dl.start('zh');
    be.status = const FetchStatus('running', done: 40, total: 100);
    be.disk = 40;
    await until(() => dl.of('zh').done == 40);
  }

  test('begun on wi-fi, it stops when the wi-fi turns metered and goes on '
      'from there once it is not', () async {
    await runningAt40();
    net = _meteredWifi;
    await ModelDownloads.netChangedAll();
    expect(be.cancels, 1);
    await until(() => dl.of('zh').phase == DlPhase.wifiNeeded);
    expect(dl.of('zh').done, 40);
    // nothing starts again while it stays metered
    await ModelDownloads.netChangedAll();
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(be.started, ['zh']);
    net = _homeWifi;
    await ModelDownloads.netChangedAll();
    await until(() => be.started.length == 2);
    expect(dl.of('zh').busy, isTrue);
  });

  test('a wi-fi drop to mobile data stops it, even with no network event, '
      'and it resumes on wi-fi by itself', () async {
    await runningAt40();
    net = _cellular;
    // no event: the download's own look at the network sees it
    await until(() => be.cancels == 1);
    await until(() => dl.of('zh').phase == DlPhase.wifiNeeded);
    net = _homeWifi;
    await until(() => be.started.length == 2);
    expect(dl.of('zh').busy, isTrue);
  });

  test('data saver turned on part way stops it', () async {
    await runningAt40();
    net = _saver;
    await ModelDownloads.netChangedAll();
    expect(be.cancels, 1);
    await until(() => dl.of('zh').phase == DlPhase.wifiNeeded);
  });

  test('one the person sent on any network goes on over mobile data', () async {
    net = _cellular;
    await dl.start('zh', anyNetwork: true);
    be.status = const FetchStatus('running', done: 40, total: 100);
    await until(() => dl.of('zh').done == 40);
    await ModelDownloads.netChangedAll();
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(be.cancels, 0);
    expect(dl.of('zh').busy, isTrue);
  });

  test('wi-fi only off: a change of network stops nothing', () async {
    wifiOnly = false;
    await runningAt40();
    net = _cellular;
    await ModelDownloads.netChangedAll();
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(be.cancels, 0);
  });

  test(
    'a cancel by the person stays a pause: wi-fi does not restart it',
    () async {
      await runningAt40();
      dl.cancel('zh');
      await until(() => dl.of('zh').phase == DlPhase.paused);
      await ModelDownloads.netChangedAll();
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(be.started, ['zh']);
    },
  );

  test('cancel while it waits on a metered cut ends the wait', () async {
    await runningAt40();
    net = _meteredWifi;
    await ModelDownloads.netChangedAll();
    await until(() => dl.of('zh').phase == DlPhase.wifiNeeded);
    dl.cancel('zh');
    expect(dl.of('zh').phase, DlPhase.paused);
    net = _homeWifi;
    await ModelDownloads.netChangedAll();
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(be.started, ['zh']);
  });

  test('the live packs ask the files\' question, not "is a wi-fi up"', () {
    for (final f in [
      'lib/translate/hub_live.dart',
      'lib/voice/voice_transcripts.dart',
    ]) {
      final src = File(f).readAsStringSync();
      expect(src.contains('ConnectivityResult.wifi'), isFalse, reason: f);
      expect(src.contains('onWifi: _onWifi'), isFalse, reason: f);
    }
    expect(
      File('lib/app/state_files.dart').readAsStringSync(),
      contains('ModelDownloads.netChangedAll()'),
    );
  });
}
