// SPDX-License-Identifier: GPL-3.0-or-later
// the screen kept on while a voice note is recorded or played, and let
// sleep again once nothing holds it. each holder lets go for itself; the
// screen sleeps only once the last has
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart' show MethodChannel;

import 'desktop/desktop_mode.dart' show onDesktop;
import 'dlog.dart';

const _platform = MethodChannel('halo/platform');

final Set<Object> _holders = {};

/// what turns the screen's keep-on flag on or off. a computer's screen is
/// left to it
@visibleForTesting
Future<void> Function(bool on) screenAwakeSet = _set;

Future<void> _set(bool on) async {
  if (onDesktop) return;
  try {
    await _platform.invokeMethod<void>('keepScreenOn', on);
  } catch (e) {
    dlog('screen awake: ${e.runtimeType}');
  }
}

/// [who] needs the screen on. a second hold by the same one is the same
void holdScreenAwake(Object who) {
  if (_holders.add(who) && _holders.length == 1) screenAwakeSet(true);
}

/// [who] is done. the screen may sleep once no one holds it
void letScreenSleep(Object who) {
  if (_holders.remove(who) && _holders.isEmpty) screenAwakeSet(false);
}

@visibleForTesting
bool get screenHeldAwake => _holders.isNotEmpty;

@visibleForTesting
void resetScreenAwakeForTest() => _holders.clear();
