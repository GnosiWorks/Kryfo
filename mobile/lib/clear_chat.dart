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

/// signal_meta: on the side that took a clear from [peer], the newest
/// clear's time by their clock. a frame of theirs written at or before it
/// stays out, and so does a clear no newer
String clearInKey(String peer) => 'clear_in:$peer';

/// signal_meta: on the side that cleared for both, by this clock: a frame
/// of [peer]'s that maps at or before it stays out
String clearOutKey(String peer) => 'clear_out:$peer';

Future<int?> clearFloor(DatabaseExecutor db, String key) async {
  try {
    final r = await db.query(
      'signal_meta',
      columns: ['v'],
      where: 'k = ?',
      whereArgs: [key],
      limit: 1,
    );
    return r.isEmpty ? null : int.tryParse(r.first['v'] as String? ?? '');
  } catch (_) {
    return null;
  }
}

/// [at] kept under [key], never moved back
Future<void> clearFloorPut(DatabaseExecutor db, String key, int at) async {
  final had = await clearFloor(db, key);
  if (had != null && had >= at) return;
  await db.insert('signal_meta', {
    'k': key,
    'v': '$at',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

/// both floors of [peer] go with their chat for good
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
/// wrote it at or before the clear they sent ([written], their clock), or
/// when it maps at or before the one sent to them ([mapped], this clock)
Future<bool> clearKeepsOut(
  DatabaseExecutor db,
  String peer, {
  required int? written,
  required int mapped,
}) async {
  final inFloor = await clearFloor(db, clearInKey(peer));
  if (inFloor != null && written != null && written <= inFloor) return true;
  final outFloor = await clearFloor(db, clearOutKey(peer));
  return outFloor != null && mapped <= outFloor;
}

/// what the sheet shows for a chat: whether the box is there at all, and
/// whether it can be ticked
typedef ClearOffer = ({bool shown, bool peerCan});
