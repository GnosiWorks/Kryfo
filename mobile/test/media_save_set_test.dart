// SPDX-License-Identifier: GPL-3.0-or-later
// an album saved in one go: every item put in turn, a copy that fails does
// not stop the rest, every clean copy shredded, and one line for all of it
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/file_kind.dart' show pictureNameByBytes;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/media_save_set.dart';

// a gif's first bytes: 1x1, a 2-colour palette
const _gif = [0x47, 0x49, 0x46, 0x38, 0x39, 0x61, 1, 0, 1, 0, 0x80, 0, 0];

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

  // a received picture is kept as in_x.jpg whatever it is: the save goes by
  // its bytes, or a gallery shows a gif as one still frame
  Future<List<(String, String)>> saved(List<int> bytes, String name) async {
    final put = <(String, String)>[];
    final f = File('${dir.path}/in_ab12.jpg')..writeAsBytesSync(bytes);
    await saveEach(
      [(path: f.path, name: name)],
      stage: dir,
      clean: (path, name, stage) async => (path: path, copy: null),
      put: (_, name, mime) async {
        put.add((name, mime));
        return true;
      },
    );
    return put;
  }

  test('a gif kept as .jpg is saved as a gif', () async {
    expect(await saved(_gif, 'Kryfo-20261130-152209.jpg'), [
      ('Kryfo-20261130-152209.gif', 'image/gif'),
    ]);
    // one of ours keeps its .gif and says so
    expect(await saved(_gif, 'Kryfo-20261130-152209.gif'), [
      ('Kryfo-20261130-152209.gif', 'image/gif'),
    ]);
  });

  test('a png kept as .jpg is saved as a png, a jpeg as it was', () async {
    final png = [0x89, ...'PNG'.codeUnits, 13, 10, 26, 10, 0, 0, 0, 13];
    expect(await saved(png, 'Kryfo-1.jpg'), [('Kryfo-1.png', 'image/png')]);
    final jpeg = [0xff, 0xd8, 0xff, 0xe0, 0, 16, ...'JFIF'.codeUnits, 0];
    expect(await saved(jpeg, 'Kryfo-1.jpg'), [('Kryfo-1.jpg', 'image/jpeg')]);
    expect(await saved(jpeg, 'IMG_1.jpeg'), [('IMG_1.jpeg', 'image/jpeg')]);
  });

  test('a file the save does not know keeps its name', () async {
    expect(await saved([1, 2, 3], 'notes.txt'), hasLength(1));
    expect((await saved([1, 2, 3], 'notes.txt')).single.$1, 'notes.txt');
    // a gif sent as a document under another picture name goes by its bytes
    expect((await saved(_gif, 'cat.png')).single.$1, 'cat.gif');
  });

  test('a real gif kept as .jpg saves as a gif', () async {
    final real = File(
      '${Platform.environment['KRYFO_CORPUS']}'
      '/telegram-study/telegram/chat-folders-2020.gif',
    );
    if (!real.existsSync()) return markTestSkipped('no real gif here');
    expect(await saved(real.readAsBytesSync(), 'Kryfo-1.jpg'), [
      ('Kryfo-1.gif', 'image/gif'),
    ]);
  });

  test('a picture name by its bytes', () async {
    final f = File('${dir.path}/in_cd34.jpg')..writeAsBytesSync(_gif);
    expect(await pictureNameByBytes(f.path, 'Kryfo-1.jpg'), 'Kryfo-1.gif');
    expect(await pictureNameByBytes(f.path, 'clip.mp4'), 'clip.mp4');
    expect(await pictureNameByBytes(f.path, 'noext'), 'noext');
    expect(await pictureNameByBytes('${dir.path}/gone', 'a.jpg'), 'a.jpg');
    // only what an arrived picture can be: a jpeg, a png or a gif
    final heif = File('${dir.path}/h')
      ..writeAsBytesSync([0, 0, 0, 24, ...'ftypavif'.codeUnits, 0, 0, 0, 0]);
    expect(await pictureNameByBytes(heif.path, 'x.avif'), 'x.avif');
    expect(await pictureNameByBytes(heif.path, 'x.jpg'), 'x.jpg');
    final jpeg = File('${dir.path}/j')
      ..writeAsBytesSync([0xff, 0xd8, 0xff, 0xe0, 0, 16, ...'JFIF'.codeUnits]);
    expect(await pictureNameByBytes(jpeg.path, 'x.jfif'), 'x.jfif');
    expect(await pictureNameByBytes(jpeg.path, 'x.gif'), 'x.jpg');
  });

  test('a name taken in the folder gets a number', () {
    File('${dir.path}/a.jpg').writeAsBytesSync([1]);
    File('${dir.path}/a (2).jpg').writeAsBytesSync([1]);
    expect(freeNameIn(dir.path, 'a.jpg'), '${dir.path}/a (3).jpg');
    expect(freeNameIn(dir.path, 'b.jpg'), '${dir.path}/b.jpg');
  });
}
