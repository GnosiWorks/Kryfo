// SPDX-License-Identifier: GPL-3.0-or-later
// a stranger's @name on their request. their phone says which one is
// theirs ('hn'), and that alone shows nothing: anyone can say @kryfo_support.
// it shows once one exact registry read, the one adding by @name makes,
// answers it with an invite whose id is the very key that wrote. until
// then, and when it does not, the request keeps its three words
import 'handle_lookup.dart' show resolveHandle;

/// the wire key of the hint, 1:1 frames only
const kHandleHintWire = 'hn';

final _hintShape = RegExp(r'^[a-z0-9_]{3,20}$');

/// [raw] when it has a handle's shape, else null
String? handleHint(Object? raw) =>
    raw is String && _hintShape.hasMatch(raw) ? raw : null;

/// [hint] when the registry's invite for it is [id]'s own, else null.
/// [settled] is false when the registry was not reached or busy: asking
/// again later may still answer. [idOfInvite] reads the id an add would
/// take off the invite
Future<({String? handle, bool settled})> checkedHandle(
  String id,
  String hint, {
  required Future<String> Function(String url) fetch,
  required String Function(String pub) idOf,
  String? Function(String invite)? v4FaceOf,
  required String? Function(String invite) idOfInvite,
}) async {
  final h = handleHint(hint);
  if (h == null) return (handle: null, settled: true);
  final inv = await resolveHandle(h, fetch, idOf: idOf, v4FaceOf: v4FaceOf);
  if (inv.startsWith('error:')) {
    final unreached = inv.contains('busy') || inv.contains('reach');
    return (handle: null, settled: !unreached);
  }
  return (handle: idOfInvite(inv) == id ? h : null, settled: true);
}

/// the most a run asks the registry about strangers: a flood of requests
/// does not become a flood of reads
const kRequestLookupsMost = 20;

/// who a run asked about already, answered or not, and the hints still
/// waiting for a read. memory only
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

  /// a read that did not reach the registry: [id] may be asked again
  void giveBack(String id, String hint) {
    _asked.remove(id);
    wait(id, hint);
  }

  /// a hint that could not be asked about now (no route, a quiet session)
  void wait(String id, String hint) {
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
