// SPDX-License-Identifier: GPL-3.0-or-later
// my @name to the people who know me: once to each accepted contact and to
// each member of my groups, from the identity that owns it, and again when
// it changes or goes. never to a hidden chat, a decoy's people, another
// identity's, a room or the dev chat. what their phone gets is a hint only:
// it shows once the registry answers it with an invite whose x key is the
// very key their session with me runs on (request_name.dart), read a while
// later, never at once
import 'dart:convert';
import 'dart:math';

import 'request_name.dart' show handleHint;

/// the wire word of the frame (the caps word is typing.dart's kCapNames)
const kNameWire = 'nm';

/// a frame with a version this far ahead of the clock is not taken
const kNameAheadMost = Duration(days: 1);

/// a send waits a random while in this window, so one change is no burst
/// of reads at the registry for one name
const kNameSpreadFrom = Duration(minutes: 1);
const kNameSpreadTo = Duration(hours: 6);

/// a name that came in is read at the registry a random while later: far
/// later in the background (no read follows its delivery), soon when a
/// screen asks for it (requestReadWait)
const kNameReadFrom = Duration(minutes: 10);
const kNameReadTo = Duration(hours: 6);

/// the background read's time, stood in by the tests
int Function(int now)? nameReadAtForTest;

/// when a background read goes
int nameReadAt(int now, Random r) {
  final stood = nameReadAtForTest;
  if (stood != null) return stood(now);
  final from = kNameReadFrom.inMilliseconds;
  return now + from + r.nextInt(kNameReadTo.inMilliseconds - from);
}

/// a send this far past its time was missed (the app was not running): it
/// is spread again over [kNameCatchUpTo] instead of going with the rest
const kNameLate = Duration(minutes: 10);
const kNameCatchUpTo = Duration(hours: 1);

/// when a missed send goes
int nameCatchUpAt(int now, Random r) {
  final from = kNameSpreadFrom.inMilliseconds;
  return now + from + r.nextInt(kNameCatchUpTo.inMilliseconds - from);
}

/// how long a failed send waits, step by step
const kNameBackoff = [
  Duration(minutes: 2),
  Duration(minutes: 10),
  Duration(minutes: 30),
  Duration(hours: 2),
  Duration(hours: 6),
];

/// what the frame says: my @name, or '' for none any more, under a version
/// that only grows
class NameFrame {
  const NameFrame(this.handle, this.ver);
  final String handle;
  final int ver;
  bool get gone => handle.isEmpty;

  Map<String, Object> toWire() => {'h': handle, 'v': ver};

  /// null for anything that is not one
  static NameFrame? fromWire(Object? raw) {
    if (raw is! Map) return null;
    final v = raw['v'];
    final h = raw['h'];
    if (v is! int || v <= 0 || h is! String) return null;
    if (h.isEmpty) return NameFrame('', v);
    final ok = handleHint(h);
    return ok == null ? null : NameFrame(ok, v);
  }
}

/// a 1:1 frame of nothing but the name. the seal adds the caps
String wrapNameFrame(NameFrame f, {required int writtenAt}) =>
    'halo/1:${jsonEncode({kNameWire: f.toWire(), 'w': writtenAt})}';

/// the same for a member of [groupId], with the group's caps
String wrapGroupNameFrame(
  NameFrame f, {
  required String groupId,
  required int writtenAt,
  required List<String> caps,
}) =>
    'halo/1:${jsonEncode({kNameWire: f.toWire(), 'w': writtenAt, 'g': groupId, 'cp': caps})}';

/// a version for a change at [now]: above [was] whatever the clock says
int nameVersion(int was, int now) => max(was + 1, now);

/// whether a frame's version is one to take over [had]
bool nameVerTakes(int ver, int had, int now) =>
    ver > had && ver <= now + kNameAheadMost.inMilliseconds;

/// when a newly owed send goes
int nameFirstAt(int now, Random r) {
  final from = kNameSpreadFrom.inMilliseconds;
  final span = kNameSpreadTo.inMilliseconds - from;
  return now + from + r.nextInt(span);
}

/// when a send that failed [tries] times goes again
int nameRetryAt(int now, int tries, Random r) {
  final step = kNameBackoff[min(tries, kNameBackoff.length - 1)];
  return now + step.inMilliseconds + r.nextInt(60000);
}

/// who my name goes to, as a row says it. [viaGroup]: reached only as a
/// member of a group of mine, not as a contact
class NameTargetFacts {
  const NameTargetFacts({
    required this.dev,
    required this.room,
    required this.blocked,
    required this.mainIdentity,
    required this.support,
    required this.peerCan,
    required this.accepted,
    required this.backPaired,
    required this.viaGroup,
  });
  final bool dev;
  final bool room;
  final bool blocked;
  final bool mainIdentity;
  final bool support;
  final bool peerCan;
  final bool accepted;
  final bool backPaired;
  final bool viaGroup;
}

/// a contact who answered me, or a member of a running group of mine; on
/// the main identity, and a phone that takes the frame. a request of mine
/// still waiting has the request hint instead
bool nameGoesTo(NameTargetFacts f) {
  if (f.dev || f.room || f.blocked || f.support) return false;
  if (!f.mainIdentity || !f.peerCan) return false;
  if (f.viaGroup) return true;
  return f.accepted && f.backPaired;
}
