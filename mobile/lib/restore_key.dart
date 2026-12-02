// SPDX-License-Identifier: GPL-3.0-or-later
// a restore's database key, from before the restored file moves in until
// the restore's last step: held under a name of its own, with a mark of the
// file it opens and what the restore still has to do once that file is in
// place. a start that finds one looks at the file in place: the restored
// one gets its key and the rest of the restore (backup.dart
// finishHeldRestores), the old one keeps its own
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'container.dart';
import 'desktop/desktop_mode.dart' show rawFiles;
import 'secure_store.dart';

String _heldName(String keyName) => '$keyName.next';

/// set before a record is held, gone after it: a start without it reads
/// no record. prefs are written through at once (commit)
const kRestoreHeldPref = 'restore.held';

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

/// before the restored database at [staged] moves in for [c]. [tail] is
/// what the restore does after the move, for a start to finish it
Future<void> holdRestoredKey(
  HaloContainer c,
  String staged,
  String key, {
  Map<String, Object?> tail = const {},
}) async {
  final mark = await dbMark(staged);
  if (mark == null) throw StateError('no database to restore');
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(kRestoreHeldPref, true);
  await secureStore.write(
    key: _heldName(c.keyName!),
    value: jsonEncode({'key': key, 'mark': mark, 'tail': tail}),
  );
}

/// every step of the restore is done
Future<void> letRestoredKeyGo(HaloContainer c) async {
  await keyStoreCall(() => secureStore.delete(key: _heldName(c.keyName!)));
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(kRestoreHeldPref);
}

/// whether a start has a record to read. prefs that will not read had no
/// mark written either
Future<bool> restoreHeld() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(kRestoreHeldPref) == true;
  } catch (_) {
    return false;
  }
}

/// at a start, before [c]'s database opens: when the restored file is the
/// one in place, its key is written and what the restore still had to do
/// comes back. the record stays until letRestoredKeyGo. null when there was
/// none, or the old file stayed (its record goes)
Future<Map<String, Object?>?> settleRestoredKey(HaloContainer c) async {
  final name = c.keyName;
  if (name == null) return null;
  final raw = await keyStoreCall(() => secureStore.read(key: _heldName(name)));
  if (raw == null) return null;
  try {
    final rec = jsonDecode(raw);
    final key = rec is Map ? rec['key'] : null;
    final mark = rec is Map ? rec['mark'] : null;
    if (key is String &&
        mark is String &&
        await dbMark(await c.dbPath()) == mark) {
      await keyStoreCall(() => secureStore.write(key: name, value: key));
      final tail = (rec as Map)['tail'];
      return tail is Map ? tail.cast<String, Object?>() : <String, Object?>{};
    }
  } on FormatException {
    // not a record this wrote: nothing to settle
  }
  await keyStoreCall(() => secureStore.delete(key: _heldName(name)));
  return null;
}
