// SPDX-License-Identifier: GPL-3.0-or-later
// a language pack's download as the app sees it: it starts only when asked,
// waits for wi-fi when told to, shows how far it got, stops and resumes,
// and says why it failed. the engine is a stand-in moved along by hand
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/translate/downloads.dart';
import 'package:kryfo/translate/pack_sheet.dart' show failLine;
import 'package:kryfo/translate/pack_words.dart' show packNoteLine;
import 'package:kryfo/voice/ui/model_sheet.dart' show voiceFailLine;
import 'package:kryfo/translate/engine_bridge.dart';

import 'translate_fakes.dart';

Future<void> until(bool Function() ok) async {
  for (var i = 0; i < 400 && !ok(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  expect(ok(), isTrue);
}

void main() {
  late FakeBackend be;
  late ModelDownloads dl;
  var wifi = true;
  var wifiOnly = false;
  var quiet = false;

  setUp(() {
    be = FakeBackend();
    wifi = true;
    wifiOnly = false;
    quiet = false;
    dl = ModelDownloads(
      backend: be,
      onWifi: () async => wifi,
      wifiOnly: () => wifiOnly,
      quiet: () => quiet,
      poll: const Duration(milliseconds: 5),
    );
  });
  tearDown(() => dl.dispose());

  test('nothing on the phone: absent, and nothing fetched', () async {
    expect(dl.of('zh').phase, DlPhase.unknown);
    await dl.refresh('zh');
    expect(dl.of('zh').phase, DlPhase.absent);
    expect(be.started, isEmpty);
  });

  test('a pack already there reads as installed with its size', () async {
    be.finish('zh');
    await dl.refresh('zh');
    expect(dl.of('zh').phase, DlPhase.installed);
    expect(dl.of('zh').onDisk, greaterThan(0));
    expect(dl.installed('zh'), isTrue);
  });

  test('the decoy sees none of the phone\'s packs and fetches none', () async {
    be.finish('zh');
    await dl.refresh('zh');
    expect(dl.installed('zh'), isTrue);
    quiet = true;
    await dl.refresh('zh');
    expect(dl.of('zh').phase, DlPhase.absent);
    final going = dl.start('zh');
    expect(dl.of('zh').phase, DlPhase.starting);
    await going;
    expect(dl.of('zh').phase, DlPhase.failed);
    expect(dl.of('zh').fail, DlFail.network);
    expect(be.started, isEmpty);
    expect(await dl.remove('zh'), isTrue);
    expect(be.have, contains('zh'));
    quiet = false;
    expect(dl.installed('zh'), isTrue);
  });

  test('start, progress, done', () async {
    final seen = <DlPhase>[];
    dl.addListener(() => seen.add(dl.of('zh').phase));
    await dl.start('zh');
    expect(be.started, ['zh']);
    be.status = const FetchStatus('running', done: 10, total: 100);
    await until(() => dl.of('zh').done == 10);
    expect(dl.of('zh').phase, DlPhase.running);
    expect(dl.of('zh').share, closeTo(0.1, 1e-9));
    be.finish('zh');
    await until(() => dl.of('zh').phase == DlPhase.installed);
    expect(seen.first, DlPhase.starting);
    expect(dl.of('zh').onDisk, be.disk);
    // done: a second start fetches nothing
    await dl.start('zh');
    expect(be.started, ['zh']);
  });

  test('waiting for tor and a stall say so; bytes again clear it', () async {
    await dl.start('zh');
    be.status = const FetchStatus(
      'running',
      done: 10,
      total: 100,
      route: 'tor',
      wait: 'tor',
    );
    await until(() => dl.of('zh').note == DlNote.waitingTor);
    expect(packNoteLine(dl.of('zh')), l10n.translateWaitingTor);
    expect(dl.of('zh').phase, DlPhase.running);
    // the engine says stalled: a minute with no byte
    be.status = const FetchStatus(
      'running',
      done: 10,
      total: 100,
      route: 'direct',
      stalled: true,
    );
    await until(() => dl.of('zh').note == DlNote.stalled);
    expect(packNoteLine(dl.of('zh')), l10n.translateStalled);
    // fast on the direct way, bytes coming: the count alone
    be.status = const FetchStatus(
      'running',
      done: 20,
      total: 100,
      route: 'direct',
    );
    await until(() => dl.of('zh').done == 20);
    expect(dl.of('zh').note, isNull);
    expect(packNoteLine(dl.of('zh')), isNull);
    // a stop drops it
    be.status = const FetchStatus('running', done: 20, total: 100, wait: 'tor');
    await until(() => dl.of('zh').note == DlNote.waitingTor);
    dl.cancel('zh');
    await until(() => dl.of('zh').phase == DlPhase.paused);
    expect(dl.of('zh').note, isNull);
    // as the engine writes it
    final p = FetchStatus.parse(
      '{"state":"running","done":1,"total":2,"route":"tor","wait":"tor",'
      '"stalled":true}',
    );
    expect((p.route, p.wait, p.stalled), ('tor', 'tor', true));
    final q = FetchStatus.parse('{"state":"running","done":1,"total":2}');
    expect((q.route, q.wait, q.stalled), ('', '', false));
  });

  test('cancel pauses; a start resumes from there', () async {
    await dl.start('zh');
    be.status = const FetchStatus('running', done: 40, total: 100);
    be.disk = 40;
    await until(() => dl.of('zh').done == 40);
    dl.cancel('zh');
    expect(be.cancels, 1);
    await until(() => dl.of('zh').phase == DlPhase.paused);
    await until(() => dl.of('zh').onDisk == 40);
    expect(dl.of('zh').done, 40);
    await dl.start('zh');
    expect(be.started, ['zh', 'zh']);
    expect(dl.of('zh').busy, isTrue);
  });

  test('a cancel with nothing going does nothing', () {
    dl.cancel('zh');
    expect(be.cancels, 0);
  });

  test('wi-fi only waits for wi-fi, unless told to go now', () async {
    wifiOnly = true;
    wifi = false;
    await dl.start('zh');
    expect(dl.of('zh').phase, DlPhase.wifiNeeded);
    expect(be.started, isEmpty);
    await dl.start('zh', anyNetwork: true);
    expect(be.started, ['zh']);
    wifi = true;
  });

  test('on wi-fi, wi-fi only goes at once', () async {
    wifiOnly = true;
    await dl.start('zh');
    expect(be.started, ['zh']);
  });

  test('no tor: a failure that says so, and nothing fetched', () async {
    be.startAnswer = 'error: tor: not started';
    await dl.start('zh');
    expect(dl.of('zh').phase, DlPhase.failed);
    expect(dl.of('zh').fail, DlFail.noTor);
  });

  test('an engine without downloads says so', () async {
    be.startAnswer = 'error: engine has no downloads';
    await dl.start('zh');
    expect(dl.of('zh').fail, DlFail.noEngine);
  });

  test('a cut is a network failure; a bad hash says so', () async {
    await dl.start('zh');
    be.status = const FetchStatus('failed', kind: 'net', err: 'eof');
    await until(() => dl.of('zh').phase == DlPhase.failed);
    expect(dl.of('zh').fail, DlFail.network);
    // try again
    await dl.start('zh');
    expect(dl.of('zh').fail, isNull);
    be.status = const FetchStatus('failed', kind: 'hash');
    await until(() => dl.of('zh').phase == DlPhase.failed);
    expect(dl.of('zh').fail, DlFail.badFile);
  });

  test('fast, its direct way blocked and tor never up: no tor', () async {
    await dl.start('zh');
    expect(dl.of('zh').fail, isNull);
    be.status = const FetchStatus('failed', kind: 'tor');
    await until(() => dl.of('zh').phase == DlPhase.failed);
    expect(dl.of('zh').fail, DlFail.noTor);
  });

  test('a full disk says the phone is full, not that it stopped', () async {
    await dl.start('zh');
    be.status = const FetchStatus('failed', kind: 'disk', err: 'no room');
    await until(() => dl.of('zh').phase == DlPhase.failed);
    expect(dl.of('zh').fail, DlFail.noSpace);
    expect(failLine(DlFail.noSpace), l10n.commonPhoneFull);
    expect(voiceFailLine(DlFail.noSpace), l10n.commonPhoneFull);
  });

  test('a part download left from before reads as paused', () async {
    be.disk = 1234;
    await dl.refresh('zh');
    expect(dl.of('zh').phase, DlPhase.paused);
    expect(dl.of('zh').onDisk, 1234);
  });

  test('remove takes it off, but not while it downloads', () async {
    be.finish('zh');
    await dl.refresh('zh');
    expect(await dl.remove('zh'), isTrue);
    expect(dl.of('zh').phase, DlPhase.absent);
    be.status = const FetchStatus('idle');
    await dl.start('zh');
    expect(await dl.remove('zh'), isFalse);
  });

  test('the engine progress answer parses, and junk is a failure', () {
    final s = FetchStatus.parse(
      '{"state":"failed","done":3,"total":9,"kind":"hash","err":"x"}',
    );
    expect(s.state, 'failed');
    expect(s.done, 3);
    expect(s.kind, 'hash');
    expect(FetchStatus.parse('error: what').state, 'failed');
  });
}
