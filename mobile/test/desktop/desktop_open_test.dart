// SPDX-License-Identifier: GPL-3.0-or-later
// "Open with" on a computer: a plain copy in Downloads/Kryfo opened by the
// default app; nothing that runs ever goes; names that cannot hurt; a
// failed open takes its copy away again
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_open.dart';

void main() {
  late Directory tmp;
  setUp(() => tmp = Directory.systemTemp.createTempSync('kryfo-open-'));
  tearDown(() => tmp.deleteSync(recursive: true));

  test('only kinds that open go to the default app; nothing that runs', () {
    for (final n in [
      'a.pdf',
      'Lease.docx',
      'q3.XLSX',
      'deck.pptx',
      'notes.txt',
      'IMG_1.jpg',
      'IMG_2.heic',
      'song.mp3',
      'clip.mp4',
      'photos.zip',
      'budget.csv',
    ]) {
      expect(openableOutside(n), isTrue, reason: n);
    }
    for (final n in [
      'setup.exe',
      'run.bat',
      'run.cmd',
      'x.ps1',
      'x.vbs',
      'x.js',
      'x.hta',
      'x.lnk',
      'x.msi',
      'x.scr',
      'x.jar',
      'x.apk',
      'page.html',
      'page.htm',
      'logo.svg',
      'x.sh',
      'x.desktop',
      'x.AppImage',
      'x.py',
      'macro.docm',
      'macro.xlsm',
      'invoice.pdf.exe',
      'noext',
      'trailing.',
    ]) {
      expect(openableOutside(n), isFalse, reason: n);
    }
  });

  test('a name never leaves its folder and fits every computer', () {
    expect(outsideName('../../evil.pdf'), 'evil.pdf');
    expect(outsideName(r'..\..\evil.pdf'), 'evil.pdf');
    expect(outsideName('a:b?c*d|e"f<g>h.pdf'), 'a_b_c_d_e_f_g_h.pdf');
    expect(outsideName('CON.txt'), '_CON.txt');
    expect(outsideName('nul'), '_nul');
    expect(outsideName('x.pdf. . '), 'x.pdf');
    expect(outsideName(''), 'file');
  });

  test('a name taken gets a number, never overwrites', () {
    File('${tmp.path}/a.pdf').writeAsStringSync('old');
    File('${tmp.path}/a (2).pdf').writeAsStringSync('old');
    expect(freePath(tmp.path, 'a.pdf'), '${tmp.path}/a (3).pdf');
    expect(freePath(tmp.path, 'b.pdf'), '${tmp.path}/b.pdf');
  });

  test(
    'a copy goes to the folder, marked, and the default app gets it',
    () async {
      final src = File(
        '${tmp.path}/in_x.pdf',
      )..writeAsBytesSync(Uint8List.fromList(List.generate(3 << 20, (i) => i)));
      final out = '${tmp.path}/Downloads/Kryfo';
      final launched = <String>[];
      final marked = <String>[];
      final o = DesktopOpen(
        folder: () async => out,
        launch: (p) async {
          launched.add(p);
          return true;
        },
        mark: marked.add,
      );
      expect(await o.open(src.path, 'Lease.pdf'), isTrue);
      expect(launched, ['$out/Lease.pdf']);
      expect(marked, ['$out/Lease.pdf']);
      expect(File('$out/Lease.pdf').readAsBytesSync(), src.readAsBytesSync());
      expect(File('$out/Lease.pdf.part').existsSync(), isFalse);
      // again: a second copy beside it, the first untouched
      expect(await o.open(src.path, 'Lease.pdf'), isTrue);
      expect(launched.last, '$out/Lease (2).pdf');
    },
  );

  test('a kind that runs is never copied out or launched: it saves', () async {
    final src = File('${tmp.path}/in_x.exe')..writeAsStringSync('MZ');
    final out = '${tmp.path}/Kryfo';
    var launched = 0;
    final o = DesktopOpen(
      folder: () async => out,
      launch: (_) async {
        launched++;
        return true;
      },
      mark: (_) {},
    );
    expect(await o.open(src.path, 'setup.exe'), 'refused');
    expect(await o.open(src.path, 'Lease.pdf.bat'), 'refused');
    expect(launched, 0);
    expect(Directory(out).existsSync(), isFalse);
  });

  test('nothing opened it: the copy goes again and it saves', () async {
    final src = File('${tmp.path}/in_x.pdf')..writeAsStringSync('%PDF-1.4');
    final out = '${tmp.path}/Kryfo';
    final o = DesktopOpen(
      folder: () async => out,
      launch: (_) async => false,
      mark: (_) {},
    );
    expect(await o.open(src.path, 'a.pdf'), 'refused');
    expect(Directory(out).listSync(), isEmpty);
    final none = DesktopOpen(
      folder: () async => null,
      launch: (_) async => true,
      mark: (_) {},
    );
    expect(await none.open(src.path, 'a.pdf'), 'refused');
  });

  test(
    'xdg-open still running past its wait has opened it: the copy stays',
    () async {
      final hangs = Completer<ProcessResult>();
      expect(
        await xdgOpened(
          () => hangs.future,
          limit: const Duration(milliseconds: 50),
        ),
        isTrue,
      );
      expect(await xdgOpened(() async => ProcessResult(1, 0, '', '')), isTrue);
      expect(await xdgOpened(() async => ProcessResult(1, 4, '', '')), isFalse);
      expect(
        await xdgOpened(
          () async => throw const ProcessException('xdg-open', []),
        ),
        isFalse,
      );
    },
  );
}
