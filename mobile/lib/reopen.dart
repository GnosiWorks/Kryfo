// SPDX-License-Identifier: GPL-3.0-or-later
// closing the app's process and opening it again. a call stuck in a plugin's
// thread holds every call after it, and a retry in the same process only
// waits behind it
import 'dart:io' show Platform, exit;

import 'package:flutter/services.dart';
import 'auto_restart.dart' show BootTime;
import 'dlog.dart';

const _channel = MethodChannel('halo/platform');

/// how long a reopen gets to end this process before the next way is tried
const kReopenWait = Duration(seconds: 5);

// android starts the first screen again in a new process and ends this one.
// the screen's channel first, then the process's own: a screen that went
// while the process stayed (one the service started, kept for days) can
// leave the first unanswered or holding a screen that is gone. false when
// neither ended this process
Future<bool> reopenApp({
  Duration wait = kReopenWait,
  void Function()? end,
  bool? phone,
}) async {
  final android = phone ?? Platform.isAndroid;
  for (final (ch, name) in [(_channel, 'screen'), (_restart, 'process')]) {
    try {
      await ch.invokeMethod<void>('reopen');
    } catch (e) {
      dlog('reopen ($name): ${e.runtimeType}');
      continue;
    }
    // a computer's reopen starts the new run and ends this one itself
    if (!android) return true;
    // the native side ends this process within seconds
    await Future<void>.delayed(wait);
    dlog('reopen ($name): still here');
  }
  // asked to restart and nothing would: on a phone the process ends all
  // the same, and the next open is a new one
  if (android) (end ?? () => exit(0))();
  return false;
}

const _restart = MethodChannel('halo/restart');

// the process's own channel: a process the service started has no screen,
// and the screen's channel is not there

/// the clock since boot and which boot this is, null when unread
Future<BootTime?> bootTime() async {
  try {
    final r = await _restart.invokeListMethod<int>('clock');
    if (r == null || r.length != 2 || r[0] <= 0) return null;
    return BootTime(r[0], r[1]);
  } catch (e) {
    dlog('restart clock: ${e.runtimeType}');
    return null;
  }
}

/// whether android lets the process end with nothing on screen: the
/// service up, the app out of sight and free to start it again, the last
/// one long enough ago. a yes is written down there at once
Future<bool> armQuietRestart() => _ask('arm');

/// the process ends, after a last look that nothing came on screen
Future<bool> endQuietly() => _ask('end');

Future<bool> _ask(String what) async {
  try {
    return await _restart.invokeMethod<bool>(what) ?? false;
  } catch (e) {
    dlog('restart $what: ${e.runtimeType}');
    return false;
  }
}
