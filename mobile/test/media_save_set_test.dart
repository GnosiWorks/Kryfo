// SPDX-License-Identifier: GPL-3.0-or-later
// an album saved in one go: every item put in turn, a copy that fails does
// not stop the rest, every clean copy shredded, and one line for all of it
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/media_save_set.dart';

void main() {
  late Directory dir;
  setUp(() {
    dir = Directory.systemTemp.createTempSync('save_set');
  });
  tearDown(() => dir.deleteSync(recursive: true));

  // a clean copy per item in its own folder, as cleanedForSave makes one
  Future<({String? path, String? copy})> clean(
    String path,
    String name,
    Directory stage,
  ) async {
    final d = Directory('${stage.path}/c${stage.listSync().length}')
      ..createSync();
    final f = File('${d.path}/$name')..writeAsBytesSync([1, 2, 3]);
    return (path: f.path, copy: d.path);
  }

  List<MediaOut> three() => [
    for (var i = 0; i < 3; i++)
      (path: '${dir.path}/in$i.png', name: 'Kryfo-2026010$i-101010.png'),
  ];

  test('every photo is put, each once, in order', () async {
    final put = <String>[];
    final s = await saveEach(
      three(),
      stage: dir,
      clean: clean,
      put: (from, name, mime) async {
        put.add(name);
        return true;
      },
    );
    expect(put, [
      'Kryfo-20260100-101010.png',
      'Kryfo-20260101-101010.png',
      'Kryfo-20260102-101010.png',
    ]);
    expect((s.photos, s.videos, s.total), (3, 0, 3));
    expect(setSavedLine(s), '3 photos saved');
    // the clean copies are gone
    expect(dir.listSync(), isEmpty);
  });

  test('one that fails does not stop the others', () async {
    var n = 0;
    final s = await saveEach(
      three(),
      stage: dir,
      clean: clean,
      put: (_, _, _) async => n++ != 1,
    );
    expect(n, 3);
    expect(s.saved, 2);
    expect(setSavedLine(s), l10n.mediaSetSavedSome('2', '3'));
    expect(dir.listSync(), isEmpty);
  });

  test('one that does not clean is not put, and the rest go', () async {
    final put = <String>[];
    final s = await saveEach(
      three(),
      stage: dir,
      clean: (path, name, stage) async => path.endsWith('in0.png')
          ? (path: null, copy: null)
          : clean(path, name, stage),
      put: (_, name, _) async {
        put.add(name);
        return true;
      },
    );
    expect(put, hasLength(2));
    expect(s.saved, 2);
  });

  test('a throw on one is that one not saved', () async {
    final s = await saveEach(
      three(),
      stage: dir,
      clean: clean,
      put: (_, name, _) async {
        if (name.contains('20260101')) throw const FileSystemException('full');
        return true;
      },
    );
    expect(s.saved, 2);
    expect(dir.listSync(), isEmpty);
  });

  test('videos and a mix say what went', () {
    expect(setSavedLine(const SetSaved(0, 2, 2)), '2 videos saved');
    expect(setSavedLine(const SetSaved(1, 0, 1)), '1 photo saved');
    expect(setSavedLine(const SetSaved(2, 1, 3)), '3 photos and videos saved');
    expect(setSavedLine(const SetSaved(0, 0, 3)), l10n.fileNotSaved);
  });

  test('a name taken in the folder gets a number', () {
    File('${dir.path}/a.jpg').writeAsBytesSync([1]);
    File('${dir.path}/a (2).jpg').writeAsBytesSync([1]);
    expect(freeNameIn(dir.path, 'a.jpg'), '${dir.path}/a (3).jpg');
    expect(freeNameIn(dir.path, 'b.jpg'), '${dir.path}/b.jpg');
  });
}
