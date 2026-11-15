// SPDX-License-Identifier: GPL-3.0-or-later
// a group's photo, set by its admin alone. it is made as a profile photo
// is (profile_photo.dart): picked, cropped, drawn again at kPhotoSide as a
// fresh jpeg with no tags, and read clean on both sides. it goes to each
// member in slices over their own session, as a 'photo' group control
// through the admin's lanes, with the photo's hash on every slice. a
// member keeps it only from the admin on record who is still in the group,
// and only when the slices join to that hash. a take-back is the same
// control with no bytes. an older app has no case for the control and
// drops it. it lives in the group's row of the container's encrypted
// database, never in a file, and never goes to a server but sealed for one
// member. rooms take none
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/foundation.dart';

import 'group_end.dart' show groupEndOf;
import 'profile_photo.dart'
    show kPhotoAheadMost, kPhotoSliceBytes, kPhotoSlicesMost, photoBook;
import 'typing.dart' show kCapGroupPhoto;

/// the control's type, and the member's ask for it again
const kGroupPhotoCtl = 'photo';
const kGroupPhotoAskCtl = 'photo_ask';

/// on the admin's group messages: the version of the photo its phone holds
/// (one taken back counts too), so a member who missed it asks again
const kGroupPhotoVerWire = 'gpv';

/// a member asks again for the same version no sooner than this
const kGroupPhotoAskGap = Duration(hours: 6);

/// the admin answers one member's ask no sooner than this
const kGroupPhotoAnswerGap = Duration(minutes: 10);

/// half-in slices are let go after this
const kGroupPhotoPartsKeep = Duration(days: 14);

final _hashShape = RegExp(r'^[0-9a-f]{64}$');

/// where the photo book keeps a group's photo. a person's id never starts
/// so, and the banner's chat is named the same
String groupPhotoKey(String groupId) => 'group:$groupId';

/// the hash every slice carries: of the whole photo
String groupPhotoHash(Uint8List photo) => sha256.convert(photo).toString();

/// a slice of a group's photo, its description alone while it waits in a
/// lane, or the take-back when [drop]
@immutable
class GroupPhotoFrame {
  const GroupPhotoFrame.slice({
    required this.version,
    required String this.hash,
    required this.index,
    required this.total,
    this.bytes,
  }) : drop = false;
  const GroupPhotoFrame.drop(this.version)
    : drop = true,
      hash = null,
      index = 0,
      total = 0,
      bytes = null;

  // when the admin set or took it back, ms by the admin's clock, to the
  // minute
  final int version;
  final String? hash;
  final int index;
  final int total;
  final bool drop;
  // null while it waits in a lane: the bytes are read when it goes
  final Uint8List? bytes;

  GroupPhotoFrame withBytes(Uint8List b) => GroupPhotoFrame.slice(
    version: version,
    hash: hash!,
    index: index,
    total: total,
    bytes: b,
  );

  /// what the 0.7 log entry's body will be: the photo described, never its
  /// bytes. the same for every slice of one photo
  Map<String, Object> describe() =>
      drop ? {'v': version, 'x': 1} : {'v': version, 'h': hash!, 'n': total};

  Map<String, Object> toWire() => {
    ...describe(),
    if (!drop) 'i': index,
    if (!drop && bytes != null) 'd': base64Encode(bytes!),
  };

  /// null when it is no frame this version would take
  static GroupPhotoFrame? fromWire(Object? raw) {
    if (raw is! Map) return null;
    final v = raw['v'];
    if (v is! int || v <= 0) return null;
    if (raw['x'] == 1) return GroupPhotoFrame.drop(v);
    final h = raw['h'];
    final i = raw['i'];
    final n = raw['n'];
    if (h is! String || !_hashShape.hasMatch(h)) return null;
    if (i is! int || n is! int) return null;
    if (n < 1 || n > kPhotoSlicesMost || i < 0 || i >= n) return null;
    final d = raw['d'];
    if (d == null) {
      return GroupPhotoFrame.slice(version: v, hash: h, index: i, total: n);
    }
    if (d is! String || d.length > (kPhotoSliceBytes + 2) ~/ 3 * 4) {
      return null;
    }
    final Uint8List b;
    try {
      b = base64Decode(d);
    } catch (_) {
      return null;
    }
    if (b.isEmpty || b.length > kPhotoSliceBytes) return null;
    return GroupPhotoFrame.slice(
      version: v,
      hash: h,
      index: i,
      total: n,
      bytes: b,
    );
  }
}

/// [photo]'s slices as they wait in the lanes: no bytes yet
List<GroupPhotoFrame> groupPhotoSlices(Uint8List photo, int version) {
  final n = (photo.length + kPhotoSliceBytes - 1) ~/ kPhotoSliceBytes;
  if (n < 1 || n > kPhotoSlicesMost) return const [];
  final h = groupPhotoHash(photo);
  return [
    for (var i = 0; i < n; i++)
      GroupPhotoFrame.slice(version: version, hash: h, index: i, total: n),
  ];
}

/// slice [index] of [photo] as it goes, or null when [photo] has none
Uint8List? groupPhotoSliceOf(Uint8List photo, int index) {
  final from = index * kPhotoSliceBytes;
  if (index < 0 || from >= photo.length) return null;
  return Uint8List.sublistView(
    photo,
    from,
    min(photo.length, from + kPhotoSliceBytes),
  );
}

/// a version is taken when it is newer than the one held and not written
/// past tomorrow by the admin's clock
bool groupPhotoVersionTakes(int version, int held, {int? now}) {
  final clock = now ?? DateTime.now().millisecondsSinceEpoch;
  if (version > clock + kPhotoAheadMost.inMilliseconds) return false;
  return version > held;
}

/// a photo for [row] is its admin's on record, still a member, in a group
/// that runs and is no room
bool groupPhotoFrom(
  String sender,
  Map<String, Object?>? row,
  List<String> members,
) =>
    row != null &&
    row['room_pub'] == null &&
    groupEndOf(row) == null &&
    sender.isNotEmpty &&
    row['admin_id'] == sender &&
    members.contains(sender);

/// [me] may set or take back [row]'s photo: the same as a photo from them
bool mayGroupPhoto(
  Map<String, Object?>? row,
  String me,
  List<String> members,
) => groupPhotoFrom(me, row, members);

/// whether the photo goes to [m] unasked: anyone whose app is not known to
/// be one without it. one known to be older gets nothing; it asks once it
/// is updated and hears the admin's version
bool groupPhotoGoesTo(Map<String, Set<String>> caps, String m) {
  final c = caps[m];
  return c == null || c.isEmpty || c.contains(kCapGroupPhoto);
}

/// whether a member asks for [heard], holding [held], having asked for
/// [asked] at [askedAt]
bool groupPhotoAsks({
  required int heard,
  required int held,
  required int asked,
  required int askedAt,
  required int now,
}) {
  if (!groupPhotoVersionTakes(heard, held, now: now)) return false;
  if (asked >= heard && now - askedAt < kGroupPhotoAskGap.inMilliseconds) {
    return false;
  }
  return true;
}

/// the picture a system notification of [chat] may carry once the shade
/// draws faces (CONTEXT_v82 "avatars in notifications", later): a group's
/// photo as this session shows it, else null for the app's own
Uint8List? notifPictureOf(String chat) =>
    chat.startsWith('group:') ? photoBook.of(chat) : null;
