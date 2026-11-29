// SPDX-License-Identifier: GPL-3.0-or-later
// a request by link or code, accepted: what they wrote waits on their phone
// until our answer reaches them. their chat says it is on the way, for a
// minute at most, then it is the empty chat again
const kAcceptWait = Duration(minutes: 1);

final _since = <String, DateTime>{};

/// [id]'s hello was just answered
void noteAcceptWait(String id, {DateTime? now}) =>
    _since[id] = now ?? DateTime.now();

/// how long [id]'s chat still says their words are coming. null: it does not
Duration? acceptWaitLeft(String id, {DateTime? now}) {
  final at = _since[id];
  if (at == null) return null;
  final left = kAcceptWait - (now ?? DateTime.now()).difference(at);
  if (left > Duration.zero) return left;
  _since.remove(id);
  return null;
}

void endAcceptWait(String id) => _since.remove(id);
