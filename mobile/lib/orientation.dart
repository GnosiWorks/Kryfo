// SPDX-License-Identifier: GPL-3.0-or-later
// a phone stays portrait; a tablet turns with the device and lays out wide
// in landscape. the camera stays portrait and reads which way up the device
// is held from the accelerometer instead, to turn its icons and captures
import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// a screen this many dp across its short side is a tablet's. the same line
/// as Turn.kt, which turns a tablet's screen before dart runs
const kTabletSide = 600.0;

/// whether a screen may be a tablet's at all: the android app sets it in
/// main. a plain flag, as onDesktop is: tests of the phone run at the test
/// screen's 800x600 and stay phones
bool tabletsTurn = false;

/// a screen [size] dp big is a tablet's
bool tabletSized(Size size) => tabletsTurn && size.shortestSide >= kTabletSide;

const _phone = [DeviceOrientation.portraitUp];
// all four: android's full user, which keeps to the rotation lock
const _tablet = [
  DeviceOrientation.portraitUp,
  DeviceOrientation.landscapeLeft,
  DeviceOrientation.portraitDown,
  DeviceOrientation.landscapeRight,
];

/// the sides the app takes on a screen [size] dp big
List<DeviceOrientation> orientationsFor(Size size) =>
    tabletSized(size) ? _tablet : _phone;

Size? _screen() {
  final views = WidgetsBinding.instance.platformDispatcher.views;
  if (views.isEmpty) return null;
  final v = views.first;
  if (v.physicalSize.isEmpty || v.devicePixelRatio <= 0) return null;
  return v.physicalSize / v.devicePixelRatio;
}

/// the sides the app takes on the screen it is on, the phone's while the
/// screen has no size yet
List<DeviceOrientation> get appOrientations {
  final s = _screen();
  return s == null ? _phone : orientationsFor(s);
}

// cameras holding the screen upright: one may open over another, and each
// lets go once
int _holds = 0;

/// whether something holds the screen upright now
bool get orientationHeld => _holds > 0;

/// the screen upright until [letGoUpright], whatever the device
void holdUpright() {
  _holds++;
  unawaited(SystemChrome.setPreferredOrientations(_phone));
}

/// asked again on return while held: a screen made again starts from the
/// app's own sides
void reaskUpright() {
  if (_holds > 0) {
    unawaited(SystemChrome.setPreferredOrientations(_phone));
  }
}

/// one hold less; the last gives the app's sides back
void letGoUpright() {
  if (_holds == 0) return;
  _holds--;
  if (_holds == 0) askAppOrientations(again: true);
}

List<DeviceOrientation>? _asked;

/// asks android for the sides the app takes, once the screen has a size (a
/// tablet asked too early would be held upright) and only when they changed,
/// as a fold opening does. [again]: ask whatever was asked before
void askAppOrientations({bool again = false}) {
  if (orientationHeld) return;
  final s = _screen();
  if (s == null) return;
  final o = orientationsFor(s);
  if (!again && listEquals(o, _asked)) return;
  _asked = o;
  // not awaited: with no activity attached it never answers
  unawaited(SystemChrome.setPreferredOrientations(o));
}

/// asks again whenever the screen's size changes
class OrientationAsk with WidgetsBindingObserver {
  const OrientationAsk();
  @override
  void didChangeMetrics() => askAppOrientations();

  // a screen made again over the running engine starts from Turn.kt:
  // dart's word stands
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) askAppOrientations(again: true);
  }
}

const _tilt = EventChannel('kryfo/tilt');

// degrees past the halfway mark before a new side is taken, so a phone held
// near 45 degrees does not flip back and forth
const tiltSlack = 15;

// where each side sits on the sensor's clock: clockwise from upright, as
// android's orientation listener counts
int _centre(DeviceOrientation o) => switch (o) {
  DeviceOrientation.portraitUp => 0,
  DeviceOrientation.landscapeRight => 90,
  DeviceOrientation.portraitDown => 180,
  DeviceOrientation.landscapeLeft => 270,
};

int _apart(int a, int b) {
  final d = (a - b) % 360;
  return d > 180 ? 360 - d : d;
}

// the side [angle] reads as, given the side it was on. -1 is flat, which
// keeps whatever was there
DeviceOrientation? tiltSide(int angle, DeviceOrientation? now) {
  if (angle < 0) return now;
  if (now != null && _apart(angle, _centre(now)) <= 45 + tiltSlack) {
    return now;
  }
  DeviceOrientation? best;
  for (final o in DeviceOrientation.values) {
    if (best == null ||
        _apart(angle, _centre(o)) < _apart(angle, _centre(best))) {
      best = o;
    }
  }
  return best;
}

// turns, clockwise, that keep an icon upright on a portrait screen
double tiltTurns(DeviceOrientation o) => switch (o) {
  DeviceOrientation.portraitUp => 0,
  DeviceOrientation.landscapeLeft => 0.25,
  DeviceOrientation.portraitDown => 0.5,
  DeviceOrientation.landscapeRight => -0.25,
};

// [target] plus whole turns, the one closest to [from]: an icon never spins
// the long way round
double nearestTurns(double from, double target) =>
    target + (from - target).round();

// the side the phone is held on, each time it changes. nothing until the
// sensor has a reading
Stream<DeviceOrientation> tilts([Stream<int>? angles]) {
  DeviceOrientation? side;
  return (angles ?? _tilt.receiveBroadcastStream().cast<int>())
      .map((a) => side = tiltSide(a, side))
      .where((o) => o != null)
      .cast<DeviceOrientation>()
      .distinct();
}
