// SPDX-License-Identifier: GPL-3.0-or-later
// first-time tips: each is shown once per identity, then kept as told in
// that identity's settings (as the notes' hold line is). read ahead with
// [warm] so a screen can ask without waiting
import 'package:shared_preferences/shared_preferences.dart';

import '../main.dart' show session;

// the reaction bar's "hold for the big effect" pill
const kReactHoldTold = 'react_hold_told';
// the composer's formatting tip
const kFormatTipTold = 'format_tip_told';

class OnceTold {
  OnceTold._();
  static final Map<String, bool> _told = {};

  static String? _key(String name) {
    try {
      return session.container.key(name);
    } catch (_) {
      return null;
    }
  }

  /// reads it into memory; true while it is unknown
  static Future<bool> warm(String name) async {
    final k = _key(name);
    if (k == null) return true;
    final known = _told[k];
    if (known != null) return known;
    try {
      final p = await SharedPreferences.getInstance();
      return _told[k] ??= p.getBool(k) == true;
    } catch (_) {
      return true;
    }
  }

  /// whether it was told already; a tip not read yet counts as told
  static bool told(String name) {
    final k = _key(name);
    return k == null || (_told[k] ?? true);
  }

  static void tell(String name) {
    final k = _key(name);
    if (k == null || _told[k] == true) return;
    _told[k] = true;
    SharedPreferences.getInstance().then((p) => p.setBool(k, true));
  }

  // tests start from a clean phone
  static void forgetForTest() => _told.clear();
}
