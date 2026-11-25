// SPDX-License-Identifier: GPL-3.0-or-later
// the computer's update: a download starts only for a newer signed
// version, a refused one is never offered or fetched again, nothing
// installs without Update, and Update checks again before anything runs
import 'dart:convert';
import 'dart:io';

import 'package:ed25519_edwards/ed25519_edwards.dart' as ed;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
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
  int cancels = 0;

  @override
  Future<void> cancel() async => cancels++;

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

  bool probeOk = true;
  String backAnswer = 'ok';
  // answered first, one each, before backAnswer / settleAnswer
  final backFirst = <String>[];
  final settleFirst = <String>[];
  final probes = <String>[];
  final backs = <Map<String, Object?>>[];

  @override
  Future<bool> probe(String exe) async {
    probes.add(exe);
    return probeOk;
  }

  @override
  Future<String> back(Map<String, Object?> req) async {
    backs.add(req);
    return backFirst.isNotEmpty ? backFirst.removeAt(0) : backAnswer;
  }

  final settles = <Map<String, Object?>>[];

  @override
  Future<String> settle(Map<String, Object?> req) async {
    settles.add(req);
    return settleFirst.isNotEmpty ? settleFirst.removeAt(0) : 'ok';
  }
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
  late bool tor;
  late bool here;
  late DateTime now;
  late FakeHost host;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    served = '0.6.5';
    quiet = false;
    tor = true;
    here = true;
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
    torUp: () => tor,
    quiet: () => quiet,
    container: () => HaloContainer.everyday,
    playBuild: false,
    install: () async => const InstallInfo(version: '0.6.4'),
    now: () => now,
    pause: () async {},
    pubKeyB64: base64.encode(k.publicKey.bytes),
  );

  PcUpdater updater(
    UpdateNotice n, {
    String os = 'windows',
    String dir = '/data/update',
  }) => PcUpdater(
    notice: n,
    host: host,
    os: os,
    dir: dir,
    exe: os == 'windows'
        ? r'C:\Users\a\AppData\Local\Programs\Kryfo\kryfo.exe'
        : '/home/a/.local/opt/kryfo/kryfo',
    quiet: () => quiet,
    canInstall: () => here,
    running: '0.6.4',
    now: () => now,
    poll: const Duration(hours: 9),
    again: Duration.zero,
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

  test('no route yet: no fetch and no failure, then one', () async {
    final n = notice();
    await n.check();
    tor = false;
    final u = updater(n);
    await u.poke();
    expect(host.fetches, isEmpty);
    tor = true;
    await u.poke();
    expect(host.fetches, hasLength(1));
    u.dispose();
  });

  test('a copy Update cannot replace keeps the download page', () async {
    here = false;
    final n = notice();
    final u = updater(n);
    await n.check();
    await u.poke();
    expect(host.fetches, isEmpty);
    expect(u.phase, PcUpdatePhase.none);
    u.dispose();
  });

  test('the card put away stops the download', () async {
    final n = notice();
    final u = updater(n);
    await n.check();
    await pumpEventQueue();
    expect(u.phase, PcUpdatePhase.fetching);
    await n.dismiss();
    await pumpEventQueue();
    expect(host.cancels, 1);
    expect(u.phase, PcUpdatePhase.none);
    u.dispose();
  });

  test('a finished fetch of another version is never ready', () async {
    final n = notice();
    final u = updater(n);
    await n.check();
    await pumpEventQueue();
    host.state = const PcFetchState(
      state: 'done',
      version: '0.6.3',
      path: '/x',
    );
    await u.tick();
    await pumpEventQueue();
    expect(u.phase, isNot(PcUpdatePhase.ready));
    expect(u.phase, isNot(PcUpdatePhase.refused));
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
    // the new copy was asked whether it runs here before this one quit
    expect(host.probes, ['/home/a/.local/opt/kryfo/kryfo']);
    expect(host.backs, isEmpty);
    expect(host.quits, ['/home/a/.local/opt/kryfo/kryfo']);
    u.dispose();
  });

  test('linux: a new copy that cannot run goes back, the page stays', () async {
    final dir = Directory.systemTemp.createTempSync('pcu');
    addTearDown(() => dir.deleteSync(recursive: true));
    final n = notice();
    final u = updater(n, os: 'linux', dir: dir.path);
    await n.check();
    await pumpEventQueue();
    host.state = _done;
    await u.tick();
    host.probeOk = false;
    expect(await u.install(), PcInstallEnd.noFolder);
    expect(host.backs.single, {'dest': '/home/a/.local/opt/kryfo'});
    expect(host.quits, isEmpty);
    expect(u.phase, PcUpdatePhase.none);
    // this version is never fetched or swapped in again
    final u2 = updater(n, os: 'linux', dir: dir.path);
    await u2.poke();
    expect(host.fetches, hasLength(1));
    expect(u2.phase, PcUpdatePhase.none);
    // and not refused: the plain card with the download page
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('kryfo.update.refusedFile'), isNull);
    u.dispose();
    u2.dispose();
  });

  test('linux: a busy way back after a failed probe is tried again', () async {
    final dir = Directory.systemTemp.createTempSync('pcu');
    addTearDown(() => dir.deleteSync(recursive: true));
    final n = notice();
    final u = updater(n, os: 'linux', dir: dir.path);
    await n.check();
    await pumpEventQueue();
    host.state = _done;
    await u.tick();
    host.probeOk = false;
    host.backFirst.add('error: busy');
    expect(await u.install(), PcInstallEnd.noFolder);
    expect(host.backs, hasLength(2));
    u.dispose();
  });

  test(
    'signed sums with no file for this system: the page, no refusal',
    () async {
      final n = notice();
      final u = updater(n);
      await n.check();
      await pumpEventQueue();
      host.state = const PcFetchState(state: 'failed', why: 'none');
      await u.tick();
      expect(u.phase, PcUpdatePhase.none);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('kryfo.update.refusedFile'), isNull);
      now = now.add(const Duration(hours: 3));
      await u.poke();
      expect(host.fetches, hasLength(1));
      u.dispose();
    },
  );

  group('the start after a linux update', () {
    late Directory root;
    late String exe;
    late String prev;
    late String upd;
    setUp(() {
      root = Directory.systemTemp.createTempSync('pcs');
      exe = p.join(root.path, 'opt', 'kryfo', 'kryfo');
      prev = p.join(root.path, 'opt', '.kryfo.previous');
      upd = p.join(root.path, 'data', 'update');
      File(exe).createSync(recursive: true);
    });
    tearDown(() => root.deleteSync(recursive: true));

    void mark(String? word) {
      File(p.join(prev, 'kryfo')).createSync(recursive: true);
      if (word != null) {
        File(p.join(prev, '.kryfo-update')).writeAsStringSync(word);
      }
    }

    Future<PcStartEnd> start() =>
        pcUpdateAtStart(exe: exe, dir: upd, host: host, running: '0.6.5');

    test('nothing kept beside: nothing to do', () async {
      expect(await start(), PcStartEnd.none);
      expect(host.backs, isEmpty);
    });

    test('the first run of the new version marks its try', () async {
      mark('new 0.6.5\n');
      expect(await start(), PcStartEnd.trying);
      expect(
        File(p.join(prev, '.kryfo-update')).readAsStringSync().trim(),
        'tried 0.6.5',
      );
      expect(host.backs, isEmpty);
      expect(host.settles, isEmpty);
      // started cleanly: the old folder goes
      await pcUpdateSettle(exe, host);
      expect(host.settles.single, {'dest': p.dirname(exe)});
    });

    for (final first in ['error: busy', 'error: mark']) {
      test('a settle that answers $first is tried once more', () async {
        host.settleFirst.add(first);
        await pcUpdateSettle(exe, host, again: Duration.zero);
        expect(host.settles, hasLength(2));
      });
    }

    test('a settle refused twice gives up, the run goes on', () async {
      host.settleFirst.addAll(['error: busy', 'error: busy']);
      await pcUpdateSettle(exe, host, again: Duration.zero);
      expect(host.settles, hasLength(2));
    });

    test('a settle cut short is a leftover, never put back', () async {
      mark('tried 0.6.5\n');
      // what a settle that stopped after the mark leaves
      File(p.join(prev, '.kryfo-update')).deleteSync();
      Directory(p.join(prev, 'lib')).createSync();
      Directory(p.join(prev, 'data')).createSync();
      expect(await start(), PcStartEnd.none);
      await pumpEventQueue();
      expect(host.backs, isEmpty);
      expect(host.settles.single, {'dest': p.dirname(exe)});
    });

    // a copy put in by hand since (install.sh, another tarball) is not the
    // version the mark is about: it never swaps the old one back
    for (final word in ['tried 0.6.4', 'new 0.6.4', 'tried 0.6.6']) {
      test('a mark for another version ($word) is a leftover', () async {
        mark('$word\n');
        expect(await start(), PcStartEnd.none);
        await pumpEventQueue();
        expect(host.backs, isEmpty);
        expect(host.settles.single, {'dest': p.dirname(exe)});
        expect(File(p.join(upd, 'failed-start')).existsSync(), isFalse);
      });
    }

    test('a try that never started cleanly puts the old one back', () async {
      mark('tried 0.6.5\n');
      expect(await start(), PcStartEnd.back);
      expect(host.backs.single, {'dest': p.dirname(exe)});
      expect(
        File(p.join(upd, 'failed-start')).readAsStringSync().trim(),
        '0.6.5',
      );
    });

    test('a swap back that fails starts the new one as it is', () async {
      mark('tried 0.6.5\n');
      host.backAnswer = 'error: swap';
      expect(await start(), PcStartEnd.none);
    });

    test('an old folder with no mark is a leftover and goes', () async {
      mark(null);
      expect(await start(), PcStartEnd.none);
      await pumpEventQueue();
      expect(host.settles.single, {'dest': p.dirname(exe)});
      expect(host.backs, isEmpty);
    });
  });

  test(
    'linux: a folder that could not be put back sends to the page',
    () async {
      final n = notice();
      final u = updater(n, os: 'linux');
      await n.check();
      await pumpEventQueue();
      host.state = _done;
      await u.tick();
      host.swapAnswer = 'error: swapback';
      expect(await u.install(), PcInstallEnd.noFolder);
      expect(host.quits, isEmpty);
      u.dispose();
    },
  );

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

  test('typographic quotes are doubled too, powershell by its full path', () {
    final s = windowsUpdateArgs(
      7,
      'C:\\Users\\O\u2019Brien\\update\\setup.exe',
      'C:\\Users\\O\u2018Brien\\Kryfo\\kryfo.exe',
    ).last;
    expect(s, contains('O\u2019\u2019Brien'));
    expect(s, contains('O\u2018\u2018Brien'));
    expect(
      windowsPowerShell({'SystemRoot': r'C:\WINDOWS'}),
      r'C:\WINDOWS\System32\WindowsPowerShell\v1.0\powershell.exe',
    );
    for (final env in [
      <String, String>{},
      {'SystemRoot': r'.\evil'},
      {'SystemRoot': ''},
    ]) {
      expect(
        windowsPowerShell(env),
        r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe',
      );
    }
  });

  test('only the installed windows copy and a writable linux folder', () {
    expect(pcCanInstallHere('windows', r'C:\nowhere\kryfo.exe'), isFalse);
    expect(
      pcCanInstallHere('linux', '/app/bin/kryfo', env: {'FLATPAK_ID': 'x'}),
      isFalse,
    );
    expect(pcCanInstallHere('linux', '/usr/lib/kryfo/kryfo', env: {}), isFalse);
  });

  group('card', () {
    Widget app(Widget child) => MaterialApp(
      home: Scaffold(body: Column(children: [child])),
    );

    testWidgets('tor coming up starts the fetch through the hint', (t) async {
      final n = notice();
      updateNoticeForTest = n;
      await t.runAsync(() async {
        await n.check();
      });
      tor = false;
      final u = updater(n);
      pcUpdaterForTest = u;
      await t.pumpWidget(app(const UpdateHint()));
      await t.runAsync(() => pumpEventQueue());
      expect(host.fetches, isEmpty);
      tor = true;
      t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await t.runAsync(() => pumpEventQueue());
      expect(host.fetches, hasLength(1));
      u.dispose();
    });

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
