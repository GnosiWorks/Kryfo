// SPDX-License-Identifier: GPL-3.0-or-later
// time since boot on a computer, suspend included, as android's
// elapsedRealtime. the pin pad's hold is measured on it
import 'dart:ffi';
import 'dart:io';

int Function()? _ticks;

// windows: GetTickCount64 counts on through sleep and hibernation
int? _windowsUptime() {
  try {
    _ticks ??= DynamicLibrary.open(
      'kernel32.dll',
    ).lookupFunction<Uint64 Function(), int Function()>('GetTickCount64');
    return _ticks!();
  } catch (_) {
    return null;
  }
}

int? _procUptime() {
  try {
    final s = File('/proc/uptime').readAsStringSync().split(' ').first;
    return (double.parse(s) * 1000).round();
  } catch (_) {
    return null;
  }
}

/// ms since the system started, null when it does not say
int? systemUptimeMs() => Platform.isWindows ? _windowsUptime() : _procUptime();
