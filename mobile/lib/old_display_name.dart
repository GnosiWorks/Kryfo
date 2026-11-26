// SPDX-License-Identifier: GPL-3.0-or-later
// the name a person once typed for themselves (0.2, gone since 2026-09):
// it never left the phone and nothing reads it. a phone from then may still
// hold it, so it goes once, at a start
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dlog.dart';

const kOldDisplayNameKey = 'display_name';
const kOldDisplayNameGone = 'old_display_name_gone';

/// takes the old key away once. a store that fails tries again next start
Future<void> dropOldDisplayName(FlutterSecureStorage store) async {
  try {
    final p = await SharedPreferences.getInstance();
    if (p.getBool(kOldDisplayNameGone) ?? false) return;
    await store.delete(key: kOldDisplayNameKey);
    await p.setBool(kOldDisplayNameGone, true);
  } catch (e) {
    dlog('old name: not dropped (${e.runtimeType})');
  }
}
