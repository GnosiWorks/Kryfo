// SPDX-License-Identifier: GPL-3.0-or-later
// clear for both in a 1:1 chat: the frame, its point and the floors each
// side keeps. the clearer empties its chat at the tap and sends a 'cl'
// frame, sealed on the chat's own session. the other side takes it only
// from that person, only for their 1:1 chat with it, and clears what was
// written up to the point: their rows by the time in the frame, held to
// when it came, and its own rows up to the newest one the clearer held.
// one clear is taken once, an older one never, and what was written before
// it and lands later stays out. nothing about the contact, its keys or any
// group moves
import 'dart:math' as math;

import 'package:sqflite_sqlcipher/sqflite.dart';

/// the envelope's word for a clear
const kClearWire = 'cl';

final _uidShape = RegExp(r'^[A-Za-z0-9_\-]{1,64}$');

/// a clear as the wire has it. [id]: this clear's own, the same on every
/// copy. [theirs]: the newest row of the receiver's the clearer held
class ClearFrame {
  final String id;
  final String? theirs;
  const ClearFrame({required this.id, this.theirs});

  Map<String, String> toWire() => {'i': id, 'o': ?theirs};

  static ClearFrame? fromWire(Object? raw) {
    if (raw is! Map) return null;
    if (raw.keys.any((k) => k != 'i' && k != 'o')) return null;
    final i = raw['i'], o = raw['o'];
    if (i is! String || !_uidShape.hasMatch(i)) return null;
    if (o != null && (o is! String || !_uidShape.hasMatch(o))) return null;
    return ClearFrame(id: i, theirs: o as String?);
  }
}

/// where a clear from them stops for their rows, by this clock: when they
/// wrote it, never later than it came. a clock of theirs set ahead cannot
/// reach past its arrival, one set behind clears less
int clearPointOf({required int written, required int came}) =>
    math.min(written, came);

/// signal_meta: on the side that took a clear from [peer], two numbers:
/// the newest clear's time by their clock, which a clear no newer never
/// passes, and the floor a late frame of theirs is held to, that time no
/// later than it came. a clock of theirs set ahead and put right after
/// keeps nothing of theirs out past the clear's arrival
String clearInKey(String peer) => 'clear_in:$peer';

/// signal_meta: on the side that cleared for both, two numbers by this
/// clock: a frame of [peer]'s that maps at or before the first stays out,
/// and when that was set. while this clock reads earlier (put back since)
/// nothing is kept out
String clearOutKey(String peer) => 'clear_out:$peer';

/// the two numbers kept under [key], null for none
Future<(int, int)?> clearMark(DatabaseExecutor db, String key) async {
  try {
    final r = await db.query(
      'signal_meta',
      columns: ['v'],
      where: 'k = ?',
      whereArgs: [key],
      limit: 1,
    );
    if (r.isEmpty) return null;
    final p = (r.first['v'] as String? ?? '').split(',');
    if (p.length != 2) return null;
    final a = int.tryParse(p[0]), b = int.tryParse(p[1]);
    return a == null || b == null ? null : (a, b);
  } catch (_) {
    return null;
  }
}

/// [a] and [b] kept under [key]; one whose [a] is no newer leaves it
Future<void> clearMarkPut(DatabaseExecutor db, String key, int a, int b) async {
  final had = await clearMark(db, key);
  if (had != null && had.$1 >= a) return;
  await db.insert('signal_meta', {
    'k': key,
    'v': '$a,$b',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

/// both marks of [peer] go with their chat for good
Future<void> clearFloorsDrop(DatabaseExecutor db, String peer) async {
  try {
    await db.delete(
      'signal_meta',
      where: 'k = ? OR k = ?',
      whereArgs: [clearInKey(peer), clearOutKey(peer)],
    );
  } catch (_) {}
}

/// a 1:1 frame from [peer] that lands after a clear: kept out when they
/// wrote it ([written], their clock) at or before the floor of the clear
/// they sent, or when it maps ([mapped], this clock) at or before the one
/// sent to them
Future<bool> clearKeepsOut(
  DatabaseExecutor db,
  String peer, {
  required int? written,
  required int mapped,
  int? now,
}) async {
  final i = await clearMark(db, clearInKey(peer));
  if (i != null && written != null && written <= i.$2) return true;
  final o = await clearMark(db, clearOutKey(peer));
  if (o == null) return false;
  final clock = now ?? DateTime.now().millisecondsSinceEpoch;
  return clock >= o.$2 && mapped <= o.$1;
}

/// whether a frame [clearKeepsOut] kept out is still ticked as delivered:
/// only when this clock shows it was written ([latest], the latest it can
/// have been) no later than the clear that kept it out. one a relay held
/// from before the clear is; one their clock put back says is older, sent
/// after it, is not, so they never see delivered on words left out here
Future<bool> clearKeptTicks(
  DatabaseExecutor db,
  String peer, {
  required int? written,
  required int mapped,
  required int latest,
  int? now,
}) async {
  final i = await clearMark(db, clearInKey(peer));
  if (i != null && written != null && written <= i.$2 && latest <= i.$2) {
    return true;
  }
  final o = await clearMark(db, clearOutKey(peer));
  if (o == null) return false;
  final clock = now ?? DateTime.now().millisecondsSinceEpoch;
  return clock >= o.$2 && mapped <= o.$1 && latest <= o.$2;
}

/// what the sheet shows for a chat: whether the box is there at all, and
/// whether it can be ticked
typedef ClearOffer = ({bool shown, bool peerCan});
