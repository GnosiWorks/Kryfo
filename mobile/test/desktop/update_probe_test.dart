// SPDX-License-Identifier: GPL-3.0-or-later
// the linux runner's probe: the updater asks a new copy whether it runs
// here before it takes over, and the copy answers before any of the app
// runs. built here with the system's compiler when there is one
@TestOn('linux')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('main.cc answers the probe before the app is made', () {
    final cc = File('linux/runner/main.cc').readAsStringSync();
    final probe = cc.indexOf('getenv(KRYFO_UPDATE_PROBE_ENV)');
    expect(probe, greaterThan(0));
    expect(probe, lessThan(cc.indexOf('my_application_new()')));
    expect(
      File('linux/runner/update_probe.h').readAsStringSync(),
      contains('#define KRYFO_UPDATE_PROBE_ENV "KRYFO_UPDATE_PROBE"'),
    );
  });

  test('every library beside it must load', () async {
    final gxx = Process.runSync('sh', ['-c', 'command -v g++']);
    if (gxx.exitCode != 0) {
      markTestSkipped('no g++');
      return;
    }
    final w = Directory.systemTemp.createTempSync('probe');
    addTearDown(() => w.deleteSync(recursive: true));
    final runner = p.absolute('linux/runner');
    File(p.join(w.path, 'p.cc')).writeAsStringSync(
      '#include "update_probe.h"\n'
      'int main(int, char** argv) { return kryfo_update_probe(argv[1]); }\n',
    );
    final probe = p.join(w.path, 'probe');
    final built = Process.runSync('g++', [
      '-I$runner',
      '-o',
      probe,
      p.join(w.path, 'p.cc'),
      '-ldl',
    ]);
    expect(built.exitCode, 0, reason: '${built.stderr}');
    File(
      p.join(w.path, 'good.c'),
    ).writeAsStringSync('int kryfo_x(void) { return 1; }\n');

    String app(String name) {
      final dir = p.join(w.path, name);
      Directory(p.join(dir, 'lib')).createSync(recursive: true);
      File(p.join(dir, 'kryfo')).writeAsStringSync('');
      return dir;
    }

    int run(String dir) =>
        Process.runSync(probe, [p.join(dir, 'kryfo')]).exitCode;

    final good = app('good');
    for (final so in ['libgood.so', 'libgood2.so.0']) {
      final r = Process.runSync('gcc', [
        '-shared',
        '-fPIC',
        '-o',
        p.join(good, 'lib', so),
        p.join(w.path, 'good.c'),
      ]);
      expect(r.exitCode, 0, reason: '${r.stderr}');
    }
    expect(run(good), 0);

    // a library that does not load here (another system's, cut short)
    final bad = app('bad');
    File(
      p.join(good, 'lib', 'libgood.so'),
    ).copySync(p.join(bad, 'lib', 'libgood.so'));
    File(p.join(bad, 'lib', 'libbroken.so.1')).writeAsStringSync('not elf');
    expect(run(bad), 3);

    // no libraries at all is no kryfo
    expect(run(app('empty')), 3);
    expect(run(p.join(w.path, 'nowhere')), 3);
  });
}
