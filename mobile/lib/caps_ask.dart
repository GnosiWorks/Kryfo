// SPDX-License-Identifier: GPL-3.0-or-later
// asking a contact's phone what it understands. its caps list rides on
// every 1:1 frame it seals, receipts included (typing.dart), so a row is
// stale only while nothing came from that phone since it updated. when a
// file would be held to the old limit by such a row, one small frame asks:
// a phone that knows the word answers with a frame of nothing, which
// carries the list. an older kryfo reads the ask as a frame with no uid and
// nothing to draw, and shows nothing (as a screenshot block word)

/// at most one ask to a contact, and one answer to them, this often
const kCapsAskEvery = Duration(minutes: 10);

/// once per contact per [kCapsAskEvery], in memory only
class CapsAskPacer {
  CapsAskPacer({DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Map<String, DateTime> _last = {};

  /// true, and noted, when one may go to [peer] now
  bool take(String peer) {
    final now = _clock();
    final was = _last[peer];
    if (was != null && now.difference(was) < kCapsAskEvery) return false;
    _last[peer] = now;
    // a long run of contacts never grows it past a few hundred
    if (_last.length > 512) {
      _last.removeWhere((_, t) => now.difference(t) >= kCapsAskEvery);
    }
    return true;
  }
}
