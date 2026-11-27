// SPDX-License-Identifier: GPL-3.0-or-later
// light cover traffic: while Kryfo is in use the engine now and then sends
// a small decoy message to one of this phone's own mailboxes (engine/
// cover.go). the app only says when that may be. nothing of it ever reaches
// the app: no row, no notification, no count, nothing for a linked computer.
//
// on by default, with a switch in settings. always-on only: check-ins are
// too short to matter, and in the helper and google modes the relay knocks
// for every wrap an address registered with it gets, so a dummy would wake
// the phone. registrations left from such a mode count too, until their
// forgets went out (the engine adds a month after the last one it signed).
// a linked computer has no pair of its own to send one on. paused while
// android's data saver is on. the engine checks the route at every draw:
// private, our stores only, their switch on, the route up.

import 'package:shared_preferences/shared_preferences.dart';

import 'container.dart';
import 'delivery_mode.dart';

/// the settings switch, on unless turned off
const kCoverOnKey = 'kryfo.cover.on';

Future<bool> loadCoverOn() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(kCoverOnKey) ?? true;
}

Future<void> saveCoverOn(bool on) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(kCoverOnKey, on);
}

/// the decoy's switch: its own, kept under the decoy's prefix, and never
/// told to the engine. the everyday cover runs on whichever is open
const kCoverDecoyKey = 'kryfo.cover.decoy';

// the decoy's switch as last read or saved this run, so its row draws it
// at once. read again at each decoy unlock, dropped at the everyday one
final _coverDecoyMem = <String, bool>{};

Future<bool> loadCoverDecoyOn(HaloContainer c) async {
  var on = true;
  try {
    final prefs = await SharedPreferences.getInstance();
    on = prefs.getBool(c.key(kCoverDecoyKey)) ?? true;
  } catch (_) {}
  _coverDecoyMem[c.key(kCoverDecoyKey)] = on;
  return on;
}

/// the decoy's switch without a wait, null when not read this run
bool? coverDecoyOnNow(HaloContainer c) => _coverDecoyMem[c.key(kCoverDecoyKey)];

void coverDecoyForget() => _coverDecoyMem.clear();

Future<void> saveCoverDecoyOn(HaloContainer c, bool on) async {
  _coverDecoyMem[c.key(kCoverDecoyKey)] = on;
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(c.key(kCoverDecoyKey), on);
}

/// whether the engine may send cover now
bool coverWanted({
  required DeliveryMode mode,
  required bool linked,
  required bool forgetsLeft,
  bool switchOn = true,
  bool dataSaver = false,
}) =>
    switchOn &&
    !dataSaver &&
    mode == DeliveryMode.always &&
    !linked &&
    !forgetsLeft;

/// android's data saver from the net watch's json, false when it does not say
bool dataSaverIn(Map<dynamic, dynamic> m) => m['saver'] == true;
