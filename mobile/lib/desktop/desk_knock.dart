// SPDX-License-Identifier: GPL-3.0-or-later
// kryfo's own message sound on a computer. the toast goes silent and the
// app plays the knock itself, through the voice notes' players: wasapi on
// windows, gstreamer's fixed wav pipeline on linux. the file ships in the
// bundle's data folder, not as a flutter asset, so phones never carry it.
// it stays quiet while the computer is set not to disturb
import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show MethodChannel;
import 'package:path/path.dart' as p;

import 'desktop_audio.dart' show AudioPipe;
import 'desktop_mode.dart' show DeskSound, deskSound;
import 'desktop_run.dart' show runChannel;
import 'seal_windows.dart' show openSystemDll;

/// the toast makes the system's sound: only with that picked, and never
/// for a post sent without sound or said by the banner already
bool toastSounds({bool quiet = false}) =>
    !quiet && deskSound.value == DeskSound.system;

/// kryfo plays its own knock with the toast
bool knockFor({bool quiet = false}) =>
    !quiet && deskSound.value == DeskSound.kryfo;

/// the knock's file in the bundle (linux/engine.cmake, windows/natives.cmake)
String knockPath({String? exe}) => p.join(
  p.dirname(exe ?? Platform.resolvedExecutable),
  'data',
  'message.wav',
);

/// one knock at a time: a burst of arrivals, a reconnect's backlog, knocks
/// once
class DeskKnock {
  DeskKnock({
    required this.pipe,
    required this.quiet,
    String? path,
    this.gap = const Duration(milliseconds: 1500),
    DateTime Function()? now,
  }) : path = path ?? knockPath(),
       _now = now ?? DateTime.now;

  final AudioPipe Function() pipe;

  /// true while the computer is set not to disturb
  final Future<bool> Function() quiet;
  final String path;
  final Duration gap;
  final DateTime Function() _now;
  DateTime? _last;

  /// true when it played
  Future<bool> play() async {
    final at = _now();
    final last = _last;
    if (last != null && at.difference(last) < gap) return false;
    _last = at;
    if (await quiet()) return false;
    AudioPipe? one;
    try {
      one = pipe();
      final length = await one.load(path);
      if (length == null) {
        one.dispose();
        return false;
      }
      one.play();
      final held = one;
      Timer(length + const Duration(milliseconds: 300), held.dispose);
      return true;
    } catch (_) {
      one?.dispose();
      return false;
    }
  }
}

/// set by the desktop start; null on the phone and in tests
DeskKnock? deskKnock;

/// the knock with a post that would have made a sound
void knockWith({required bool quiet}) {
  if (!knockFor(quiet: quiet)) return;
  final k = deskKnock;
  if (k != null) unawaited(k.play());
}

/// do not disturb as the computer says it. what cannot be read plays
Future<bool> systemQuiet({MethodChannel channel = runChannel}) async {
  if (Platform.isWindows) return windowsQuiet();
  if (Platform.isLinux) {
    try {
      return await channel.invokeMethod<bool>('notifyQuiet') ?? false;
    } catch (_) {
      return false;
    }
  }
  return false;
}

// SHQueryUserNotificationState's answers that hold toasts back: a full
// screen app, a direct3d game, presentation mode, quiet time, a full
// screen store app. 1 (not present: the lock, the screen saver) plays as
// toasts on the lock do
const _quietStates = {2, 3, 4, 6, 7};

/// windows' answers to both: focus assist's profile, 0 off, 1 priority
/// only, 2 alarms only, and the shell's notification state
@visibleForTesting
bool windowsQuietOf({int? focus, int? shell}) =>
    (focus != null && focus != 0) ||
    (shell != null && _quietStates.contains(shell));

typedef _QunsC = Int32 Function(Pointer<Int32>);
typedef _Quns = int Function(Pointer<Int32>);
typedef _WnfC =
    Int32 Function(
      Pointer<Uint64>,
      Pointer<Void>,
      Pointer<Void>,
      Pointer<Uint32>,
      Pointer<Void>,
      Pointer<Uint32>,
    );
typedef _Wnf =
    int Function(
      Pointer<Uint64>,
      Pointer<Void>,
      Pointer<Void>,
      Pointer<Uint32>,
      Pointer<Void>,
      Pointer<Uint32>,
    );

// WNF_SHEL_QUIETHOURS_ACTIVE_PROFILE_CHANGED: focus assist on windows 10,
// do not disturb on 11. ntdll's, not documented, read as other apps do
const _wnfQuietHours = 0x0D83063EA3BF1C75;

/// focus assist or do not disturb, or a full screen app, on windows
bool windowsQuiet() {
  int? focus, shell;
  final out = calloc<Int32>();
  try {
    final r = openSystemDll(
      'shell32.dll',
    ).lookupFunction<_QunsC, _Quns>('SHQueryUserNotificationState')(out);
    if (r == 0) shell = out.value;
  } catch (_) {
  } finally {
    calloc.free(out);
  }
  final name = calloc<Uint64>(), stamp = calloc<Uint32>();
  final buf = calloc<Uint32>(), size = calloc<Uint32>();
  try {
    name.value = _wnfQuietHours;
    size.value = 4;
    final r = openSystemDll('ntdll.dll').lookupFunction<_WnfC, _Wnf>(
      'NtQueryWnfStateData',
    )(name, nullptr, nullptr, stamp, buf.cast(), size);
    if (r == 0 && size.value >= 4) focus = buf.value;
  } catch (_) {
  } finally {
    calloc.free(name);
    calloc.free(stamp);
    calloc.free(buf);
    calloc.free(size);
  }
  return windowsQuietOf(focus: focus, shell: shell);
}
