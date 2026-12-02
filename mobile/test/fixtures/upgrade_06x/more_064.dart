// SPDX-License-Identifier: GPL-3.0-or-later
// what only 0.6.4 writes, for its own fixture (make_06x.sh with the 0.6.4
// label): the files library's index and a group photo, so an older
// version put back on the folder meets them
import 'dart:io';
import 'dart:typed_data';

import 'package:kryfo/main.dart';

final photo = Platform.environment['UPGRADE_PHOTO']!;

Future<void> more(HaloDb db, String gid) async {
  await db.fillFileIndex();
  await db.sizeFileIndex();
  await db.putGroupPhoto(
    gid,
    1,
    Uint8List.fromList(File(photo).readAsBytesSync()),
  );
}
