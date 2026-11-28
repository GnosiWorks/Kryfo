// SPDX-License-Identifier: GPL-3.0-or-later
// a stranger's @name on their request. their phone says which one is
// theirs ('hn'), and that alone shows nothing: anyone can say @kryfo_support.
// it shows once one exact registry read, the one adding by @name makes,
// answers it with an invite whose x key is the very key their session is
// bound to. the words alone are 33 bits: a key for any words is a few
// hours of trying, so they never decide it. until then, and when it does
// not, the request keeps its three words
import 'dart:math';

import 'handle_lookup.dart' show HandleRead;

export 'handle_lookup.dart' show HandleRead;

/// the wire key of the hint, 1:1 frames only
const kHandleHintWire = 'hn';

final _hintShape = RegExp(r'^[a-z0-9_]{3,20}$');

/// [raw] when it has a handle's shape, else null
String? handleHint(Object? raw) =>
    raw is String && _hintShape.hasMatch(raw) ? raw : null;

/// one registry read of a hint: what it gave, and the invite when it gave
/// one
typedef RegistryAnswer = ({HandleRead read, String? invite});

/// whether the registry's invite is [id]'s own key: its words are [id] and
/// its x key is [x], the key their session and their row are bound to. no
/// key on either side binds nothing
bool inviteBindsTo(
  String id,
  String? x, {
  required String? inviteId,
  required String? inviteX,
}) {
  final want = x?.trim().toLowerCase();
  final got = inviteX?.trim().toLowerCase();
  if (want == null || got == null || want.length != 64) return false;
  return inviteId == id && got == want;
}

/// the most a run asks the registry about strangers: a flood of requests
/// does not become a flood of reads
const kRequestLookupsMost = 20;

/// the switch for the read: false reads a stranger's @name a random while
/// after their request lands, and the shade then names it. true reads it
/// only when the requests screen opens, so no read follows a delivery at
/// all; the shade keeps "someone" then
const kRequestNameOnOpenOnly = false;

// the registry and the first relay are one host: a read on the heels of
// a delivery would tie the sender's @name to the one it went to. a random
// wait keeps that link weak, it does not take it away
const _kReadWaitLeast = 30;
const _kReadWaitMost = 120;

/// how long a stranger's @name waits before it is read: 30 to 120 s
Duration requestReadWait([Random? r]) => Duration(
  seconds:
      _kReadWaitLeast +
      (r ?? Random.secure()).nextInt(_kReadWaitMost - _kReadWaitLeast + 1),
);

/// the wait, stood in by the tests
Duration Function()? requestReadWaitForTest;

/// the least time between two reads of someone's @name. tor uses a circuit
/// for new streams about ten minutes, so reads further apart than that never
/// share one: the registry cannot put the names one phone asked about side
/// by side
const kRegistryReadGap = Duration(minutes: 11);

/// the gap, stood in by the tests
Duration Function()? registryReadGapForTest;

/// one read of an @name at a time: each waits its own random while first
/// and then for the gap since the last one, requests and contacts alike
class RegistryPace {
  int _last = 0;
  Future<void> _turn = Future.value();

  /// waits [first], then for the gap since the last read, and counts the
  /// read as made then. reads queue behind one another
  Future<void> turn(Duration first) {
    final mine = _turn.then((_) async {
      await Future<void>.delayed(first);
      final gap =
          (registryReadGapForTest?.call() ?? kRegistryReadGap).inMilliseconds;
      final left = _last + gap - DateTime.now().millisecondsSinceEpoch;
      if (_last > 0 && left > 0) {
        await Future<void>.delayed(Duration(milliseconds: left));
      }
      _last = DateTime.now().millisecondsSinceEpoch;
    });
    _turn = mine.catchError((Object _) {});
    return mine;
  }

  /// a read ended: the gap counts from here
  void done() => _last = DateTime.now().millisecondsSinceEpoch;
}

/// who a run asked about already, answered or not, and the hints still
/// waiting for a read. every read counts: one per person a run, and
/// [kRequestLookupsMost] a run, whatever it gave. memory only
class RequestLookups {
  final _asked = <String>{};
  final _waiting = <String, String>{};

  /// true once for [id], while the run has reads left
  bool take(String id) {
    if (_asked.length >= kRequestLookupsMost || _asked.contains(id)) {
      return false;
    }
    _asked.add(id);
    _waiting.remove(id);
    return true;
  }

  /// a hint that could not be asked about now (no route, or the switch)
  void wait(String id, String hint) {
    if (_asked.contains(id)) return;
    if (_waiting.length < kRequestLookupsMost) _waiting[id] = hint;
  }

  /// the hints waiting, taken out
  Map<String, String> drain() {
    final out = Map.of(_waiting);
    _waiting.clear();
    return out;
  }

  void clear() {
    _asked.clear();
    _waiting.clear();
  }
}
