// SPDX-License-Identifier: GPL-3.0-or-later
// the computer's update: a download starts only for a newer signed
// version, a refused one is never offered or fetched again, nothing
// installs without Update, and Update checks again before anything runs
import 'dart:convert';

import 'package:ed25519_edwards/ed25519_edwards.dart' as ed;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/desktop/pc_update.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/update_check.dart';
import 'package:kryfo/widgets/update_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeHost implements PcUpdateHost {
  String fetchAnswer = 'ok';
  PcFetchState state = const PcFetchState(state: 'running');
  String checkAnswer = 'ok';
  String swapAnswer = 'ok';
  bool installerStarts = true;
  final fetches = <Map<String, Object?>>[];
  final checks = <Map<String, Object?>>[];
  final swaps = <Map<String, Object?>>[];
  final installers = <String>[];
  final quits = <String?>[];

  @override
  Future<String> fetch(Map<String, Object?> req) async {
    fetches.add(req);
    return fetchAnswer;
  }

  @override
  Future<PcFetchState> status() async => state;

  @override
  Future<String> check(Map<String, Object?> req) async {
    checks.add(req);
    return checkAnswer;
  }

  @override
  Future<String> swap(Map<String, Object?> req) async {
    swaps.add(req);
    return swapAnswer;
  }

  @override
  Future<bool> startInstaller(String setup, String exe) async {
    installers.add(setup);
    return installerStarts;
  }

  @override
  Future<void> quit({String? exe}) async => quits.add(exe);
}

const _done = PcFetchState(
  state: 'done',
  path: '/data/update/0.6.5/kryfo-0.6.5-windows-x64-setup.exe',
  asset: 'kryfo-0.6.5-windows-x64-setup.exe',
  sums: '/data/update/0.6.5/SHA256SUMS-windows',
  sig: '/data/update/0.6.5/SHA256SUMS-windows.sig',
);

void main() {
  final k = ed.generateKey();
  late String served;
  late bool quiet;
  late DateTime now;
  late FakeHost host;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    served = '0.6.5';
    quiet = false;
    now = DateTime(2026, 11, 25, 9);
    host = FakeHost();
  });

  tearDown(() {
    updateNoticeForTest = null;
    pcUpdaterForTest = null;
  });

  UpdateNotice notice() => UpdateNotice(
    get: (url) async {
      final body = '{"app":"kryfo","version":"$served"}\n';
      return url == kVersionUrl
          ? body
          : base64.encode(ed.sign(k.privateKey, utf8.encode(body)));
    },
    torUp: () => true,
    quiet: () => quiet,
    container: () => HaloContainer.everyday,
    playBuild: false,
    install: () async => const InstallInfo(version: '0.6.4'),
    now: () => now,
    pause: () async {},
    pubKeyB64: base64.encode(k.publicKey.bytes),
  );

  PcUpdater updater(UpdateNotice n, {String os = 'windows'}) => PcUpdater(
    notice: n,
    host: host,
    os: os,
    dir: '/data/update',
    exe: os == 'windows'
        ? r'C:\Users\a\AppData\Local\Programs\Kryfo\kryfo.exe'
        : '/home/a/.local/opt/kryfo/kryfo',
    quiet: () => quiet,
    running: '0.6.4',
    now: () => now,
    poll: const Duration(hours: 9),
  );

  test('a newer signed version starts one fetch, nothing installs', () async {
    final n = notice();
    final u = updater(n);
    await n.check();
    await pumpEventQueue();
    expect(host.fetches, hasLength(1));
    expect(host.fetches.single, {
      'version': '0.6.5',
      'running': '0.6.4',
      'os': 'windows',
      'dir': '/data/update',
    });
    expect(u.phase, PcUpdatePhase.fetching);
    await u.poke();
    expect(host.fetches, hasLength(1));
    host.state = _done;
    await u.tick();
    expect(u.phase, PcUpdatePhase.ready);
    expect(u.version, '0.6.5');
    expect(host.installers, isEmpty);
    expect(host.quits, isEmpty);
    u.dispose();
  });

  test('no newer version, no fetch', () async {
    served = '0.6.4';
    final n = notice();
    final u = updater(n);
    await n.check();
    await u.poke();
    expect(host.fetches, isEmpty);
    expect(u.phase, PcUpdatePhase.none);
    u.dispose();
  });

  test('a quiet session never fetches', () async {
    final n = notice();
    final u = updater(n);
    await n.check();
    quiet = true;
    host.fetches.clear();
    final u2 = updater(n);
    await u2.poke();
    expect(host.fetches, isEmpty);
    u.dispose();
    u2.dispose();
  });

  test('no key pinned: no fetch, the download page stays', () async {
    host.fetchAnswer = 'error: nokey';
    final n = notice();
    final u = updater(n);
    await n.check();
    await pumpEventQueue();
    expect(u.phase, PcUpdatePhase.none);
    await u.poke();
    expect(host.fetches, hasLength(1));
    u.dispose();
  });

  for (final why in ['hash', 'sig']) {
    test('a $why refusal is said and never fetched again', () async {
      final n = notice();
      final u = updater(n);
      await n.check();
      await pumpEventQueue();
      host.state = PcFetchState(state: 'failed', why: why);
      await u.tick();
      expect(u.phase, PcUpdatePhase.refused);
      expect(await u.install(), PcInstallEnd.failed);
      expect(host.installers, isEmpty);
      // the next start remembers it
      final u2 = updater(n);
      await u2.poke();
      expect(u2.phase, PcUpdatePhase.refused);
      expect(host.fetches, hasLength(1));
      u.dispose();
      u2.dispose();
    });
  }

  test('offline: tried again an hour later, not before', () async {
    final n = notice();
    final u = updater(n);
    await n.check();
    await pumpEventQueue();
    host.state = const PcFetchState(state: 'failed', why: 'tor');
    await u.tick();
    expect(u.phase, PcUpdatePhase.none);
    now = now.add(const Duration(minutes: 20));
    await u.poke();
    expect(host.fetches, hasLength(1));
    now = now.add(const Duration(hours: 1));
    await u.poke();
    expect(host.fetches, hasLength(2));
    u.dispose();
  });

  test('windows: Update checks again, starts the installer, quits', () async {
    final n = notice();
    final u = updater(n);
    await n.check();
    await pumpEventQueue();
    host.state = _done;
    await u.tick();
    expect(await u.install(), PcInstallEnd.started);
    expect(host.checks.single, {
      'name': 'SHA256SUMS-windows',
      'version': '0.6.5',
      'sums': _done.sums,
      'sig': _done.sig,
      'file': _done.asset,
      'path': _done.path,
    });
    expect(host.installers, [_done.path]);
    expect(host.quits, [null]);
    u.dispose();
  });

  test('a file changed after the download is refused at Update', () async {
    final n = notice();
    final u = updater(n);
    await n.check();
    await pumpEventQueue();
    host.state = _done;
    await u.tick();
    host.checkAnswer = 'error: hash';
    expect(await u.install(), PcInstallEnd.refused);
    expect(host.installers, isEmpty);
    expect(host.quits, isEmpty);
    expect(u.phase, PcUpdatePhase.refused);
    u.dispose();
  });

  test('linux: the folder swapped, then the new program', () async {
    final n = notice();
    final u = updater(n, os: 'linux');
    await n.check();
    await pumpEventQueue();
    host.state = const PcFetchState(
      state: 'done',
      path: '/data/update/0.6.5/kryfo-0.6.5-linux-x64.tar.gz',
      asset: 'kryfo-0.6.5-linux-x64.tar.gz',
      sums: '/data/update/0.6.5/SHA256SUMS-linux',
      sig: '/data/update/0.6.5/SHA256SUMS-linux.sig',
    );
    await u.tick();
    expect(await u.install(), PcInstallEnd.started);
    expect(host.checks.single['name'], 'SHA256SUMS-linux');
    expect(host.swaps.single, {
      'tarball': '/data/update/0.6.5/kryfo-0.6.5-linux-x64.tar.gz',
      'dest': '/home/a/.local/opt/kryfo',
      'version': '0.6.5',
    });
    expect(host.quits, ['/home/a/.local/opt/kryfo/kryfo']);
    u.dispose();
  });

  test('linux: a folder it cannot write sends to the page', () async {
    final n = notice();
    final u = updater(n, os: 'linux');
    await n.check();
    await pumpEventQueue();
    host.state = _done;
    await u.tick();
    host.swapAnswer = 'error: notwritable';
    expect(await u.install(), PcInstallEnd.noFolder);
    expect(host.quits, isEmpty);
    expect(u.phase, PcUpdatePhase.ready);
    u.dispose();
  });

  test('the windows helper waits, installs, reopens, quotes paths', () {
    final a = windowsUpdateArgs(
      4242,
      r"C:\Users\o'neil\AppData\Local\Kryfo\update\0.6.5\setup.exe",
      r"C:\Users\o'neil\AppData\Local\Programs\Kryfo\kryfo.exe",
    );
    expect(a.first, '-NoProfile');
    final s = a.last;
    expect(s, contains('Wait-Process -Id 4242'));
    expect(s, contains(r"'C:\Users\o''neil\AppData\Local\Kryfo\update"));
    expect(s, contains('/SILENT'));
    expect(s, contains('/SUPPRESSMSGBOXES'));
    expect(s, isNot(contains('/VERYSILENT')));
    expect(
      s.indexOf('Wait-Process'),
      lessThan(s.indexOf('/SILENT')),
      reason: 'the installer runs after kryfo ended',
    );
    expect(
      s.lastIndexOf('Start-Process'),
      greaterThan(s.indexOf('/SILENT')),
      reason: 'kryfo opens after the install',
    );
  });

  group('card', () {
    Widget app(Widget child) => MaterialApp(
      home: Scaffold(body: Column(children: [child])),
    );

    testWidgets('ready: Update and Later, Later puts it away', (t) async {
      final n = notice();
      updateNoticeForTest = n;
      final u = updater(n);
      pcUpdaterForTest = u;
      await t.runAsync(() async {
        await n.check();
        await pumpEventQueue();
        host.state = _done;
        await u.tick();
      });
      await t.pumpWidget(app(const UpdateHint()));
      await t.pumpAndSettle();
      expect(find.text(l10n.pcUpdateReadyTitle('0.6.5')), findsOneWidget);
      expect(find.text(l10n.pcUpdateNow), findsOneWidget);
      await t.tap(find.text(l10n.pcUpdateLater));
      await t.pumpAndSettle();
      expect(find.text(l10n.pcUpdateNow), findsNothing);
      expect(host.installers, isEmpty);
      u.dispose();
    });

    testWidgets('refused: the plain card says so', (t) async {
      final n = notice();
      updateNoticeForTest = n;
      final u = updater(n);
      pcUpdaterForTest = u;
      await t.runAsync(() async {
        await n.check();
        await pumpEventQueue();
        host.state = const PcFetchState(state: 'failed', why: 'sig');
        await u.tick();
      });
      await t.pumpWidget(app(const UpdateHint()));
      await t.pumpAndSettle();
      expect(find.text(l10n.pcUpdateRefused), findsOneWidget);
      expect(find.text(l10n.pcUpdateNow), findsNothing);
      u.dispose();
    });
  });
}
