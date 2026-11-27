// SPDX-License-Identifier: GPL-3.0-or-later
// the other app file got for one version goes once the app is a newer one:
// share-pkgs keeps this version's folder alone
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/share_offline/share_fetch.dart' show sweepOtherVersions;
import 'package:path/path.dart' as p;

void main() {
  late Directory root;
  setUp(() => root = Directory.systemTemp.createTempSync('pkgs'));
  tearDown(() => root.deleteSync(recursive: true));

  File put(String version, String name) =>
      File(p.join(root.path, version, name))
        ..createSync(recursive: true)
        ..writeAsStringSync('apk');

  test(
    'an older version folder goes, this one and anything else stay',
    () async {
      final old = put('0.6.4', 'Kryfo-0.6.4-arm32.apk');
      final older = put('0.6.3', 'Kryfo-0.6.3-arm64.apk');
      final now = put('0.7.0', 'Kryfo-0.7.0-arm32.apk');
      final other = put('notes', 'x.txt');
      final loose = File(p.join(root.path, 'loose.txt'))
        ..writeAsStringSync('x');
      await sweepOtherVersions(root.path, '0.7.0');
      expect(old.existsSync(), isFalse);
      expect(older.existsSync(), isFalse);
      expect(Directory(p.join(root.path, '0.6.4')).existsSync(), isFalse);
      expect(now.existsSync(), isTrue);
      expect(other.existsSync(), isTrue);
      expect(loose.existsSync(), isTrue);
    },
  );

  test('no folder yet: nothing happens', () async {
    await sweepOtherVersions(p.join(root.path, 'none'), '0.7.0');
    expect(Directory(p.join(root.path, 'none')).existsSync(), isFalse);
  });
}
