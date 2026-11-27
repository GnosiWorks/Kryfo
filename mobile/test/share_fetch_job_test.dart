// SPDX-License-Identifier: GPL-3.0-or-later
// the other app file still on its way from an earlier visit: Get again
// follows that fetch, it never says the network failed
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart'
    show FetchFile, FetchStatus;
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_fetch.dart';
import 'package:kryfo/share_offline/share_page.dart';
import 'package:kryfo/share_offline/share_session.dart';

import 'share_offline_fakes.dart';

class _Busy implements PhoneFetch {
  FetchStatus now = const FetchStatus(
    running: true,
    files: {'arm32': FetchFile(state: 'running', done: 10, total: 100)},
  );
  bool free = false;
  @override
  Future<bool> start(String version, PackageKind kind) async => free;
  @override
  Future<FetchStatus> status() async => now;
  @override
  Future<List<ExtraPackage>> kept(String version) async => const [];
}

SharePack _pack() => SharePack(
  own: ownApk(size: 92825489),
  version: '0.6.4',
  cert: kReleaseCert,
  words: kReleaseWords,
  files: const [
    ShareFile(
      id: 'arm64',
      path: '/data/app/app.kryfo-1/base.apk',
      name: 'Kryfo-0.6.4.apk',
    ),
  ],
  main: const PageFile('arm64', 92825489),
  missing: PackageKind.arm32,
  missingSize: 86791831,
);

void main() {
  test(
    'a fetch already running is followed, not taken for a failure',
    () async {
      final f = _Busy();
      phoneFetch = f;
      addTearDown(() => phoneFetch = EnginePhoneFetch());
      final j = PhoneFetchJob(
        pack: _pack(),
        poll: const Duration(milliseconds: 5),
      );
      addTearDown(j.dispose);
      await j.start();
      expect(j.failed, isFalse);
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(j.running, isTrue);
      expect(j.file.done, 10);
      f.now = const FetchStatus(
        files: {'arm32': FetchFile(state: 'done', done: 100, total: 100)},
      );
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(j.done, isTrue);
    },
  );

  test('one that will not start and runs nothing still says so', () async {
    final f = _Busy()..now = const FetchStatus();
    phoneFetch = f;
    addTearDown(() => phoneFetch = EnginePhoneFetch());
    final j = PhoneFetchJob(
      pack: _pack(),
      poll: const Duration(milliseconds: 5),
    );
    addTearDown(j.dispose);
    await j.start();
    expect(j.failed, isTrue);
  });
}
