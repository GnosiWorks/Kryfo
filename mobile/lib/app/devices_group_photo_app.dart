// SPDX-License-Identifier: GPL-3.0-or-later
// a group's photo set or removed on my phone reaches my linked devices: the
// members get it from the admin's lanes, my own computers from the phone.
// the phone tells it in pieces as a state op ('gph'); a device joins them,
// checks the hash and hands the photo to whoever keeps group photos
// (ownGroupPhotoTake). nothing of it from a device, the decoy, a quiet run,
// a hidden group or a room

part of '../main.dart';

/// the bytes of one piece of a group photo in a 'gph' op: its base64 stays
/// well under kOwnOpMost with the op's own words
const kGroupPhotoPiece = 8 * 1024;

/// the most pieces a group photo comes in (a photo is at most 96 KB)
const kGroupPhotoPiecesMost = 16;

/// signal_meta on a linked device: the pieces of a group's photo so far
const kGroupPhotoPartsMeta = 'own_gph:';

/// signal_meta on a linked device: the last version of a group's photo
/// taken here
const kGroupPhotoVersionMeta = 'own_gph_v:';

/// on a linked device: keeps a group's photo my phone told, [bytes] null
/// for one removed; true when it was kept. set by whoever keeps group
/// photos (it checks the picture as a member's take-in does); null keeps
/// nothing
Future<bool> Function(String groupId, int version, Uint8List? bytes)?
ownGroupPhotoTake;

final _gphHash = RegExp(r'^[0-9a-f]{64}$');

extension AppStateOwnGroupPhoto on AppState {
  /// on my phone: [groupId]'s photo, version [version], is [bytes] now, or
  /// gone (null): told to every linked device of mine that shares the
  /// group. false when it went to none
  Future<bool> ownGroupPhotoTell(
    String groupId,
    int version,
    Uint8List? bytes,
  ) async {
    final own = _ownSync;
    if (!linkedDevicesOn || own == null || linkedRole || !_ownSends) {
      return false;
    }
    if (version <= 0) return false;
    final chat = (id: groupId, group: true);
    try {
      if (!await _ownChatKnown(chat)) return false;
      if (bytes == null) {
        return await own.op(kMainIdent, 'gph', chat, {'v': version, 'x': 1});
      }
      final n = (bytes.length + kGroupPhotoPiece - 1) ~/ kGroupPhotoPiece;
      if (n < 1 || n > kGroupPhotoPiecesMost) return false;
      final h = sha256.convert(bytes).toString();
      var any = false;
      for (var i = 0; i < n; i++) {
        final end = min((i + 1) * kGroupPhotoPiece, bytes.length);
        any =
            await own.op(kMainIdent, 'gph', chat, {
              'v': version,
              'h': h,
              'n': n,
              'i': i,
              'd': base64Encode(bytes.sublist(i * kGroupPhotoPiece, end)),
            }) ||
            any;
      }
      return any;
    } catch (e) {
      dlog('own: a group photo not told (${e.runtimeType})');
      return false;
    }
  }

  // on a linked device: a piece of a group's photo from my phone, or its
  // removal. kept once whole, newer than the one here, and its hash right
  Future<bool> _ownGroupPhotoIn(OwnChat chat, Map<String, dynamic> a) async {
    if (!linkedRole || !chat.group) return false;
    if (!await _ownChatKnown(chat)) return false;
    final v = a['v'];
    if (v is! int || v <= 0) return false;
    final d = await live.open();
    final vk = '$kGroupPhotoVersionMeta${chat.id}';
    final pk = '$kGroupPhotoPartsMeta${chat.id}';
    final had = await d.query(
      'signal_meta',
      columns: ['v'],
      where: 'k = ?',
      whereArgs: [vk],
      limit: 1,
    );
    final held = had.isEmpty ? 0 : int.tryParse(had.first['v'] as String) ?? 0;
    // one as old as the one here or older says nothing new
    if (v <= held) return true;
    Future<bool> take(Uint8List? bytes) async {
      await d.delete('signal_meta', where: 'k = ?', whereArgs: [pk]);
      final keep = ownGroupPhotoTake;
      if (keep == null || !await keep(chat.id, v, bytes)) return false;
      await d.insert('signal_meta', {
        'k': vk,
        'v': '$v',
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return true;
    }

    if (a['x'] == 1) return take(null);
    final h = a['h'], n = a['n'], i = a['i'], piece = a['d'];
    if (h is! String || !_gphHash.hasMatch(h)) return false;
    if (n is! int || n < 1 || n > kGroupPhotoPiecesMost) return false;
    if (i is! int || i < 0 || i >= n || piece is! String) return false;
    final Uint8List bytes;
    try {
      bytes = base64Decode(piece);
    } catch (_) {
      return false;
    }
    if (bytes.isEmpty || bytes.length > kGroupPhotoPiece) return false;
    // the pieces so far, of this version and hash alone
    final r = await d.query(
      'signal_meta',
      columns: ['v'],
      where: 'k = ?',
      whereArgs: [pk],
      limit: 1,
    );
    var parts = <String, dynamic>{};
    if (r.isNotEmpty) {
      try {
        final j = jsonDecode(r.first['v'] as String);
        if (j is Map && j['v'] == v && j['h'] == h && j['n'] == n) {
          parts = (j['p'] as Map).cast<String, dynamic>();
        }
      } catch (_) {
        // pieces that do not read start again
      }
    }
    parts['$i'] = piece;
    if (parts.length < n) {
      await d.insert('signal_meta', {
        'k': pk,
        'v': jsonEncode({'v': v, 'h': h, 'n': n, 'p': parts}),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return true;
    }
    final whole = <int>[];
    for (var k = 0; k < n; k++) {
      final p = parts['$k'];
      if (p is! String) return false;
      whole.addAll(base64Decode(p));
    }
    final photo = Uint8List.fromList(whole);
    if (sha256.convert(photo).toString() != h) {
      await d.delete('signal_meta', where: 'k = ?', whereArgs: [pk]);
      return false;
    }
    return take(photo);
  }
}
