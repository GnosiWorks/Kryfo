// SPDX-License-Identifier: GPL-3.0-or-later
// a restore's database key, from before the restored file moves in until
// the restore's last step: held under a name of its own, with a mark of the
// file it opens. a start that finds one looks at the file in place, and the
// key goes to the file it belongs to, so a restore cut short anywhere still
// opens: the restored file with its key, or the old one with its own
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';

import 'container.dart';
import 'desktop/desktop_mode.dart' show rawFiles;
import 'secure_store.dart';

String _heldName(String keyName) => '$keyName.next';

/// a mark of a database file: its first page, where an encrypted one keeps
/// its own random salt. null when there is no file
Future<String?> dbMark(String path) async {
  final RandomAccessFile raf;
  try {
    raf = await rawFiles(() => File(path).open());
  } on FileSystemException {
    return null;
  }
  try {
    final head = await raf.read(4096);
    return head.isEmpty ? null : sha256.convert(head).toString();
  } finally {
    await raf.close();
  }
}

/// before the restored database at [staged] moves in for [c]. [made] is the
/// backup's time, for what a start finishes of the everyday restore
Future<void> holdRestoredKey(
  HaloContainer c,
  String staged,
  String key, {
  Object? made,
}) async {
  final mark = await dbMark(staged);
  if (mark == null) throw StateError('no database to restore');
  await secureStore.write(
    key: _heldName(c.keyName!),
    value: jsonEncode({'key': key, 'mark': mark, 'made': ?made}),
  );
}

/// every step of the restore is done
Future<void> letRestoredKeyGo(HaloContainer c) =>
    secureStore.delete(key: _heldName(c.keyName!));

/// at a start, before [c]'s database opens. what the held record carried
/// when the restored file is the one in place, so the start finishes what
/// the restore did not; null when there was none or the old file stayed
Future<Map<String, Object?>?> settleRestoredKey(HaloContainer c) async {
  final name = c.keyName;
  if (name == null) return null;
  final raw = await keyStoreCall(() => secureStore.read(key: _heldName(name)));
  if (raw == null) return null;
  Map<String, Object?>? landed;
  try {
    final rec = jsonDecode(raw);
    final key = rec is Map ? rec['key'] : null;
    final mark = rec is Map ? rec['mark'] : null;
    if (key is String &&
        mark is String &&
        await dbMark(await c.dbPath()) == mark) {
      await keyStoreCall(() => secureStore.write(key: name, value: key));
      landed = {'made': (rec as Map)['made']};
    }
  } on FormatException {
    // not a record this wrote: nothing to settle
  }
  await keyStoreCall(() => secureStore.delete(key: _heldName(name)));
  return landed;
}
