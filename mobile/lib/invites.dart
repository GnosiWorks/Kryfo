// SPDX-License-Identifier: GPL-3.0-or-later
// v4 invites: KIN4 frames made here, signed by the
// shim after its own parse, read back through the shim's parser. a row per
// invite with its keys; the main one lives a year and is made again at six
// months, a one-time one lives seven days and goes on its first opener. the
// developer's main invite never expires

import 'dart:convert';
import 'dart:math' show Random, max, min;
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show sha256;
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'identities.dart';
import 'message_envelope.dart' show powBits, verifyPow;
import 'signal_ffi/kryfo_signal.dart';
import 'signal_session.dart';
import 'wire_pad.dart' show kRumorSizes;

/// what an invite is for
const kInviteMain = 'main';
const kInviteOneTime = 'one_time';
const kInviteRoster = 'roster';

/// lives, in hours (question 13)
const kOneTimeHours = 7 * 24;
const kMainHours = 365 * 24;
const kMainReissueHours = 183 * 24;

/// the skew a reader allows both ways, and the grace an owner gives an
/// expired invite's first contacts
const kSkewHours = 24;

/// the link a v4 invite travels in
const kInviteLinkPrefix = 'kryfo://share?v=4&i=';

/// unix hours, as KIN4 counts time
int unixHours([int? nowMs]) =>
    (nowMs ?? DateTime.now().millisecondsSinceEpoch) ~/ 3600000;

/// the main identity's face on its invites: the onion service key, the
/// legacy ed key F and a signature by F (the engine holds it)
class InviteFace {
  const InviteFace({
    required this.onionKey,
    required this.face,
    required this.sign,
  });
  final Uint8List onionKey;
  final Uint8List face;
  // F's ed25519 signature over [msg]
  final Uint8List Function(Uint8List msg) sign;
}

/// one invite of mine, as its row keeps it
class InviteRow {
  const InviteRow({
    required this.ident,
    required this.id,
    required this.kind,
    required this.issued,
    required this.expires,
    required this.link,
    this.qr,
    this.usedAt,
    this.retiredAt,
    this.spkId,
    this.kyberId,
    this.ecId,
    this.neverExpires = false,
  });

  final int ident;
  // 16 bytes, hex
  final String id;
  final String kind;
  // unix hours
  final int issued;
  final int expires;
  // the signed KIN4 with its bundle, and the main one's without (the qr)
  final Uint8List link;
  final Uint8List? qr;
  final int? usedAt;
  final int? retiredAt;
  final int? spkId;
  final int? kyberId;
  final int? ecId;
  final bool neverExpires;

  bool get oneTime => kind == kInviteOneTime;

  /// whether a first contact naming it is still opened at [nowH]: before
  /// its expiry and a day of grace, unused when one-time, and always for
  /// one that never expires. a main invite made again is no longer handed
  /// out (retiredAt) and is still answered until then
  bool openAt(int nowH) =>
      usedAt == null && (neverExpires || nowH <= expires + kSkewHours);

  static InviteRow of(Map<String, Object?> r) => InviteRow(
    ident: r['ident'] as int,
    id: r['id'] as String,
    kind: r['kind'] as String,
    issued: r['issued'] as int,
    expires: r['expires'] as int,
    link: Uint8List.fromList(r['link'] as List<int>),
    qr: r['qr'] == null ? null : Uint8List.fromList(r['qr'] as List<int>),
    usedAt: r['used_at'] as int?,
    retiredAt: r['retired_at'] as int?,
    spkId: r['spk_id'] as int?,
    kyberId: r['kyber_id'] as int?,
    ecId: r['ec_id'] as int?,
    neverExpires: (r['never_expires'] as int? ?? 0) == 1,
  );
}

class _Out {
  final _b = BytesBuilder(copy: false);
  void bytes(List<int> v) => _b.add(v);
  void u8(int v) => _b.addByte(v);
  void u16(int v) => _b.add([(v >> 8) & 0xff, v & 0xff]);
  void u32(int v) =>
      _b.add([(v >> 24) & 0xff, (v >> 16) & 0xff, (v >> 8) & 0xff, v & 0xff]);
  Uint8List done() => _b.toBytes();
}

void _need(List<int> v, int n, String what) {
  if (v.length != n) throw ArgumentError('$what is $n bytes');
}

/// a bundle block: on the frame's identity as device 1 (the phone of every
/// identity), or on [key] as [deviceId] 2..127 (a linked device's KDB1),
/// with an ec prekey when [ec] is given
Uint8List bundleBlock({
  required int registrationId,
  required LsPreKey spk,
  required LsPreKey kyber,
  LsPreKey? ec,
  int deviceId = 1,
  List<int>? key,
}) {
  _need(spk.public, 33, 'a signed prekey');
  _need(kyber.public, 1569, 'a kyber prekey');
  if (deviceId < 1 || deviceId > 127 || (key == null) != (deviceId == 1)) {
    throw ArgumentError('device 1 runs on the identity, 2..127 on a key');
  }
  final o = _Out()
    ..u32(registrationId)
    ..u8(deviceId)
    ..u8((key == null ? 0 : 1) | (ec == null ? 0 : 2));
  if (key != null) {
    _need(key, 33, 'a device key');
    o.bytes(key);
  }
  o
    ..u32(spk.id)
    ..bytes(spk.public)
    ..bytes(spk.signature)
    ..u32(kyber.id)
    ..bytes(kyber.public)
    ..bytes(kyber.signature);
  if (ec != null) {
    _need(ec.public, 33, 'an ec prekey');
    o
      ..u32(ec.id)
      ..bytes(ec.public);
  }
  return o.done();
}

/// "kryfo-face-v4:" || I || the invite id: what a face signs
Uint8List faceText(List<int> identity, List<int> inviteId) =>
    Uint8List.fromList([
      ...utf8.encode('kryfo-face-v4:'),
      ...identity,
      ...inviteId,
    ]);

/// a KIN4 body without its signature, laid out as 2.1 has it
Uint8List kin4Body({
  required bool oneTime,
  required int issued,
  required int expires,
  required List<int> id,
  required List<int> identity,
  required List<int> firstContact,
  List<int>? onion,
  (List<int>, List<int>)? face,
  List<int>? block,
}) {
  _need(id, 16, 'an invite id');
  _need(identity, 33, 'an identity key');
  _need(firstContact, 32, 'a first-contact key');
  final flags =
      (oneTime ? kLsInviteOneTime : 0) |
      (block != null ? kLsInviteBundle : 0) |
      (onion != null ? kLsInviteOnion : 0) |
      (face != null ? kLsInviteFace : 0);
  final o = _Out()
    ..bytes(ascii.encode('KIN4'))
    ..u8(1)
    ..u16(flags)
    ..u32(issued)
    ..u32(expires)
    ..bytes(id)
    ..bytes(identity)
    ..bytes(firstContact);
  if (onion != null) {
    _need(onion, 32, 'an onion key');
    o.bytes(onion);
  }
  if (face != null) {
    _need(face.$1, 32, 'a face key');
    _need(face.$2, 64, 'a face signature');
    o
      ..bytes(face.$1)
      ..bytes(face.$2);
  }
  if (block != null) o.bytes(block);
  return o.done();
}

/// a KHL1 body without its signature: the invite id answered (all
/// zero for a v3 link), the owner's identity key and my signed one-time
/// invite
Uint8List khl1Body({
  required List<int> answers,
  required List<int> owner,
  required List<int> invite,
}) {
  _need(answers, 16, 'an invite id');
  _need(owner, 33, 'an identity key');
  return (_Out()
        ..bytes(ascii.encode('KHL1'))
        ..u8(1)
        ..bytes(answers)
        ..bytes(owner)
        ..bytes(invite))
      .done();
}

/// [body] signed under [context] by [ss]'s identity, then read back through
/// the shim's parser: what goes out is what a reader takes
Uint8List signedFrame(SignalSession ss, LsSigContext context, Uint8List body) {
  final sig = ss.lib.sign(ss.identity, context, body);
  return Uint8List.fromList([...body, ...sig]);
}

String _hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

Uint8List _unhex(String h) => Uint8List.fromList([
  for (var i = 0; i + 1 < h.length; i += 2)
    int.parse(h.substring(i, i + 2), radix: 16),
]);

/// a new invite of [ss]'s identity: its keys, its first-contact key and its
/// row, in one go. [fcPkOf] is the engine's public half of a first-contact
/// key (an error string for one that does not lift). [face] for the main
/// identity's main invite only
Future<InviteRow> makeInvite(
  Database db,
  SignalSession ss, {
  required String kind,
  required String Function(Uint8List sk) fcPkOf,
  InviteFace? face,
  bool neverExpires = false,
  int? nowMs,
  Random? random,
}) async {
  final r = random ?? Random.secure();
  final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
  final oneTime = kind == kInviteOneTime;
  // a roster invite has no bundle: its hellos carry one
  final roster = kind == kInviteRoster;
  if (face != null && (roster || ss.ident != kMainIdent)) {
    throw ArgumentError('only the main identity shows its face');
  }
  late Uint8List id;
  do {
    id = Uint8List.fromList(List.generate(16, (_) => r.nextInt(256)));
  } while (id.every((b) => b == 0));
  final idHex = _hex(id);
  final issued = unixHours(now);
  final expires = issued + (oneTime ? kOneTimeHours : kMainHours);
  final sk = await makeFcKey(
    db,
    ss.ident,
    idHex,
    (sk) => !fcPkOf(sk).startsWith('error'),
    at: now,
  );
  final fc = _unhex(fcPkOf(sk));
  final keys = roster
      ? null
      : await ss.makeInviteKeys(idHex, ec: oneTime, now: now);
  final identity = ss.identity.public;
  (List<int>, List<int>)? f;
  if (face != null) f = (face.face, face.sign(faceText(identity, id)));
  final block = keys == null
      ? null
      : bundleBlock(
          registrationId: ss.registrationId,
          spk: keys.spk,
          kyber: keys.kyber,
          ec: keys.ec,
        );
  Uint8List frame(List<int>? withBlock) => signedFrame(
    ss,
    LsSigContext.invite,
    kin4Body(
      oneTime: oneTime,
      issued: issued,
      expires: expires,
      id: id,
      identity: identity,
      firstContact: fc,
      onion: face?.onionKey,
      face: f,
      block: withBlock,
    ),
  );
  final link = frame(block);
  // the qr form: the same invite without its bundle, signed on its own
  final qr = kind == kInviteMain ? frame(null) : null;
  // both read as a reader reads them
  ss.lib.parseInvite(link);
  if (qr != null) ss.lib.parseInvite(qr);
  final row = InviteRow(
    ident: ss.ident,
    id: idHex,
    kind: kind,
    issued: issued,
    expires: expires,
    link: link,
    qr: qr,
    spkId: keys?.spk.id,
    kyberId: keys?.kyber.id,
    ecId: keys?.ec?.id,
    neverExpires: neverExpires,
  );
  await db.insert('invites', {
    'ident': row.ident,
    'id': row.id,
    'kind': row.kind,
    'issued': row.issued,
    'expires': row.expires,
    'link': row.link,
    'qr': row.qr,
    'spk_id': row.spkId,
    'kyber_id': row.kyberId,
    'ec_id': row.ecId,
    'never_expires': neverExpires ? 1 : 0,
  });
  return row;
}

/// [ident]'s invites, every kind or one
Future<List<InviteRow>> invitesOf(
  DatabaseExecutor db,
  int ident, {
  String? kind,
}) async => [
  for (final r in await db.query(
    'invites',
    where: kind == null ? 'ident = ?' : 'ident = ? AND kind = ?',
    whereArgs: kind == null ? [ident] : [ident, kind],
    orderBy: 'issued',
  ))
    InviteRow.of(r),
];

/// the invite of [ident] with id [idHex], null with none
Future<InviteRow?> inviteOf(
  DatabaseExecutor db,
  int ident,
  String idHex,
) async {
  final rows = await db.query(
    'invites',
    where: 'ident = ? AND id = ?',
    whereArgs: [ident, idHex],
    limit: 1,
  );
  return rows.isEmpty ? null : InviteRow.of(rows.first);
}

/// the main invite handed out now: the newest live one
Future<InviteRow?> currentMainInvite(DatabaseExecutor db, int ident) async {
  final all = await invitesOf(db, ident, kind: kInviteMain);
  for (final r in all.reversed) {
    if (r.retiredAt == null) return r;
  }
  return null;
}

/// after a restore: whether [link], the invite the registry holds for my
/// handle, is one of [ss]'s identity made after the file. its signature
/// checks and names my identity, no row of mine here is it (a retired one
/// counts as mine), and it is issued no earlier than the newest main
/// invite the file held: one issued by [landedMs], when the file was made
/// (an upkeep since the restore makes its own), so an older one of mine
/// shown again never counts
Future<bool> newerInviteOfMine(
  DatabaseExecutor db,
  SignalSession ss,
  String link, {
  int? landedMs,
}) async {
  final b = inviteOfLink(link);
  if (b == null) return false;
  final LsInvite inv;
  try {
    inv = ss.lib.parseInvite(b);
  } on Object {
    return false;
  }
  if (_hex(inv.identity) != _hex(ss.identity.public)) return false;
  final id = _hex(inv.id);
  final rows = await invitesOf(db, ss.ident);
  if (rows.any((r) => r.id == id)) return false;
  final before = landedMs == null ? null : unixHours(landedMs);
  final mains = [
    for (final r in rows)
      if (r.kind == kInviteMain && (before == null || r.issued <= before)) r,
  ];
  if (mains.isEmpty) return true;
  return inv.issued >= mains.map((r) => r.issued).reduce(max);
}

/// the roster invite handed to my groups' admins now: the newest live one
Future<InviteRow?> currentRosterInvite(DatabaseExecutor db, int ident) async {
  final all = await invitesOf(db, ident, kind: kInviteRoster);
  for (final r in all.reversed) {
    if (r.retiredAt == null) return r;
  }
  return null;
}

/// a member's roster invite as a group holds it: the admin keeps the
/// one each member sent, a member the ones the admin passed on
class RosterInviteRow {
  const RosterInviteRow(
    this.member,
    this.id,
    this.issued,
    this.invite, {
    this.kept = 0,
    this.pushed = kRosterPassed,
  });
  final String member;
  final String id;
  final int issued;
  final Uint8List invite;
  // when it was kept here, by this phone's clock
  final int kept;
  final int pushed;

  static RosterInviteRow of(Map<String, Object?> r) => RosterInviteRow(
    r['member'] as String,
    r['id'] as String,
    r['issued'] as int,
    Uint8List.fromList(r['invite'] as List<int>),
    kept: r['kept'] as int? ?? 0,
    pushed: r['pushed'] as int? ?? kRosterPassed,
  );
}

/// a roster invite's pushed: passed on, or kept by a member's phone
const kRosterPassed = 1;

/// an admin's, still to go: a new member's, who is owed the whole set
const kRosterNew = 0;

/// an admin's, still to go: a member's made again, who has the set
const kRosterChanged = 2;

/// a member's roster invite is replaced at most once in this long
const kRosterKeepEvery = Duration(days: 1);

/// [member]'s roster invite [invite] (id [id], issued [issued]) kept for
/// [groupId]. one held already is replaced only by one issued later; with
/// [passOn] (the admin's side) not again within kRosterKeepEvery, and it is
/// still to go to the other members. true when it was kept
Future<bool> keepRosterInvite(
  DatabaseExecutor db,
  String groupId,
  String member,
  Uint8List invite, {
  required String id,
  required int issued,
  bool passOn = false,
  int? nowMs,
}) async {
  final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
  final had = await rosterInviteOf(db, groupId, member);
  if (had != null &&
      (had.id == id ||
          had.issued >= issued ||
          // one kept ahead of now is from a clock set back since: stale
          (passOn &&
              had.kept <= now &&
              now - had.kept < kRosterKeepEvery.inMilliseconds))) {
    return false;
  }
  await db.insert('roster_invites', {
    'group_id': groupId,
    'member': member,
    'id': id,
    'issued': issued,
    'invite': invite,
    'kept': now,
    'pushed': !passOn
        ? kRosterPassed
        : had != null && had.pushed != kRosterNew
        ? kRosterChanged
        : kRosterNew,
  }, conflictAlgorithm: ConflictAlgorithm.replace);
  return true;
}

Future<RosterInviteRow?> rosterInviteOf(
  DatabaseExecutor db,
  String groupId,
  String member,
) async {
  final rows = await db.query(
    'roster_invites',
    where: 'group_id = ? AND member = ?',
    whereArgs: [groupId, member],
    limit: 1,
  );
  return rows.isEmpty ? null : RosterInviteRow.of(rows.first);
}

/// every roster invite [groupId] holds, by member
Future<Map<String, RosterInviteRow>> rosterInvitesIn(
  DatabaseExecutor db,
  String groupId,
) async => {
  for (final r in await db.query(
    'roster_invites',
    where: 'group_id = ?',
    whereArgs: [groupId],
  ))
    r['member'] as String: RosterInviteRow.of(r),
};

/// the groups and members holding roster invite [id]
Future<List<({String groupId, String member})>> rosterInviteHolders(
  DatabaseExecutor db,
  String id,
) async => [
  for (final r in await db.query(
    'roster_invites',
    columns: ['group_id', 'member'],
    where: 'id = ?',
    whereArgs: [id],
  ))
    (groupId: r['group_id'] as String, member: r['member'] as String),
];

/// the groups with a member's roster invite not passed on yet
Future<Set<String>> rosterInvitesToPass(DatabaseExecutor db) async => {
  for (final r in await db.query(
    'roster_invites',
    columns: ['group_id'],
    where: 'pushed IN (?, ?)',
    whereArgs: [kRosterNew, kRosterChanged],
  ))
    r['group_id'] as String,
};

/// [rows] of [groupId] passed on. one replaced since stays to go
Future<void> rosterInvitesPassed(
  DatabaseExecutor db,
  String groupId,
  Iterable<RosterInviteRow> rows,
) async {
  for (final r in rows) {
    await db.update(
      'roster_invites',
      {'pushed': kRosterPassed},
      where: 'group_id = ? AND member = ? AND id = ?',
      whereArgs: [groupId, r.member, r.id],
    );
  }
}

/// a one-time invite took its first opener: its keys and its address go,
/// so a forwarded copy reaches nothing
Future<void> spendOneTime(
  Database db,
  SignalSession ss,
  InviteRow row, {
  int? nowMs,
}) async {
  if (!row.oneTime) return;
  await ss.dropInviteKeys(
    spkId: row.spkId,
    kyberId: row.kyberId,
    ecId: row.ecId,
  );
  await db.update(
    'invites',
    {'used_at': nowMs ?? DateTime.now().millisecondsSinceEpoch},
    where: 'ident = ? AND id = ?',
    whereArgs: [row.ident, row.id],
  );
  await db.delete(
    'fc_keys',
    where: 'ident = ? AND invite_id = ?',
    whereArgs: [row.ident, row.id],
  );
}

/// an invite past its expiry and a day of grace, or a one-time one used:
/// its keys, its first-contact key and its row go. never one that
/// never expires. [rekeyed]: the identity was made again and its signed
/// and kyber prekeys went with the old key, so their ids may name new
/// keys now and only the ec key goes
Future<void> dropInvite(
  Database db,
  SignalSession ss,
  InviteRow row, {
  bool rekeyed = false,
}) async {
  if (row.neverExpires) return;
  await ss.dropInviteKeys(
    spkId: rekeyed ? null : row.spkId,
    kyberId: rekeyed ? null : row.kyberId,
    ecId: row.ecId,
  );
  await db.delete(
    'fc_keys',
    where: 'ident = ? AND invite_id = ?',
    whereArgs: [row.ident, row.id],
  );
  await db.delete(
    'invites',
    where: 'ident = ? AND id = ?',
    whereArgs: [row.ident, row.id],
  );
}

/// what keeping [ss]'s invites did
class InviteUpkeep {
  InviteUpkeep();
  // the main invite made now, when one was
  InviteRow? made;
  // the roster invite made now, when one was: the admins of my groups are
  // told it
  InviteRow? roster;
  // invites whose keys and address went
  final dropped = <String>[];
  // the legacy v3 invite's keys went with them
  bool legacyGone = false;
}

/// invites a key this identity no longer has signed: made before "new
/// words" made the identity again, or showing a [face] the engine no
/// longer holds. they name keys nobody holds and a registry takes no claim
/// on them, so each goes now with its keys, its address and its row. never
/// one that never expires; a row that does not read is left to its expiry
Future<List<String>> dropForeignInvites(
  Database db,
  SignalSession ss, {
  Uint8List? face,
}) async {
  final out = <String>[];
  final me = _hex(ss.identity.public);
  final f = face == null ? null : _hex(face);
  for (final r in await invitesOf(db, ss.ident)) {
    if (r.neverExpires) continue;
    final LsInvite inv;
    try {
      inv = ss.lib.parseInvite(r.link);
    } catch (_) {
      continue;
    }
    final shown = inv.face;
    final rekeyed = _hex(inv.identity) != me;
    if (!rekeyed && (f == null || shown == null || _hex(shown) == f)) {
      continue;
    }
    await dropInvite(db, ss, r, rekeyed: rekeyed);
    out.add(r.id);
  }
  return out;
}

/// the invites of [ss]'s identity kept as 2.3 says: a main one made when
/// there is none, made again at six months (the old one is answered until
/// it expires), every invite past its expiry and a day of grace gone
/// with its keys, and every one an old key signed gone at once
/// (dropForeignInvites). the v3 invite's keys (signed 1, kyber 1, ec 999999)
/// count as the first main invite's predecessor: they go once a v4 main
/// invite has stood for a year and a day. [dev]: the developer's phone,
/// whose main invite is made once and never replaced or dropped
Future<InviteUpkeep> keepInvites(
  Database db,
  SignalSession ss, {
  required String Function(Uint8List sk) fcPkOf,
  InviteFace? face,
  bool dev = false,
  int? nowMs,
}) async {
  final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
  final h = unixHours(now);
  final out = InviteUpkeep();
  // a link, qr or handle shows only the keys held now
  if (!dev) {
    out.dropped.addAll(await dropForeignInvites(db, ss, face: face?.face));
  }
  final mains = await invitesOf(db, ss.ident, kind: kInviteMain);
  final live = mains.where((r) => r.retiredAt == null).toList();
  final made = await _mainMade(db, ss.ident);
  if (dev) {
    // made once, never replaced, never dropped: a phone that
    // made it and lost it makes none, so the pinned card is never silently
    // replaced
    if (mains.isEmpty && !made) {
      out.made = await makeInvite(
        db,
        ss,
        kind: kInviteMain,
        fcPkOf: fcPkOf,
        face: face,
        neverExpires: true,
        nowMs: now,
      );
    }
  } else if (live.isEmpty ||
      (!live.last.neverExpires && h >= live.last.issued + kMainReissueHours)) {
    out.made = await makeInvite(
      db,
      ss,
      kind: kInviteMain,
      fcPkOf: fcPkOf,
      face: face,
      nowMs: now,
    );
    // the one it replaces is answered until it expires, and no longer
    // handed out
    for (final r in live) {
      await db.update(
        'invites',
        {'retired_at': now},
        where: 'ident = ? AND id = ?',
        whereArgs: [r.ident, r.id],
      );
    }
  }
  if (out.made != null && !made) await _noteMainMade(db, ss.ident, now);
  // the roster invite: the main identity's, a year's life and made again
  // at six months; the old one is answered until it expires. no face and
  // no onion (160 bytes): the roster gives both, and a group of fifty
  // carries fifty of them in one frame
  if (ss.ident == kMainIdent && face != null) {
    final rosters = [
      for (final r in await invitesOf(db, ss.ident, kind: kInviteRoster))
        if (r.retiredAt == null) r,
    ];
    if (rosters.isEmpty || h >= rosters.last.issued + kMainReissueHours) {
      out.roster = await makeInvite(
        db,
        ss,
        kind: kInviteRoster,
        fcPkOf: fcPkOf,
        nowMs: now,
      );
      for (final r in rosters) {
        await db.update(
          'invites',
          {'retired_at': now},
          where: 'ident = ? AND id = ?',
          whereArgs: [r.ident, r.id],
        );
      }
    }
  }
  for (final r in await invitesOf(db, ss.ident)) {
    if (r.neverExpires) continue;
    final gone = r.usedAt != null || h > r.expires + kSkewHours;
    if (!gone) continue;
    await dropInvite(db, ss, r);
    out.dropped.add(r.id);
  }
  // the v3 invite's keys: the first v4 main invite's predecessor, counted
  // from when it was made, whatever a reset dropped since
  if (!dev && ss.ident == kMainIdent) {
    final firstH =
        await _mainMadeHour(db, ss.ident) ??
        (mains.isEmpty ? out.made : mains.first)?.issued;
    if (firstH != null && h > firstH + kMainHours + kSkewHours) {
      out.legacyGone = await ss.dropLegacyInviteKeys();
    }
  }
  return out;
}

/// "reset my invite link": every main invite of [ss]'s identity
/// handed out goes now with its keys, its first-contact key and its row,
/// none answered until it expires, and a new one is made when there is a
/// [face] to show (else the next upkeep makes it). never the developer's,
/// which every install pins
Future<InviteUpkeep> resetMainInvite(
  Database db,
  SignalSession ss, {
  required String Function(Uint8List sk) fcPkOf,
  InviteFace? face,
  int? nowMs,
}) async {
  final out = InviteUpkeep();
  final mains = await invitesOf(db, ss.ident, kind: kInviteMain);
  if (mains.any((r) => r.neverExpires)) return out;
  final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
  for (final r in mains) {
    await dropInvite(db, ss, r);
    out.dropped.add(r.id);
  }
  if (face == null) return out;
  out.made = await makeInvite(
    db,
    ss,
    kind: kInviteMain,
    fcPkOf: fcPkOf,
    face: face,
    nowMs: now,
  );
  if (!await _mainMade(db, ss.ident)) await _noteMainMade(db, ss.ident, now);
  return out;
}

// a main v4 invite was made once. kept in the store's
// meta, which every later migration and the phone's own backup keep
String _mainMadeKey(int ident) =>
    ident == kMainIdent ? kMainMadeMeta : 'i$ident:$kMainMadeMeta';

/// the store's meta key of when its main identity's first main invite was
/// made
const kMainMadeMeta = 'kin4_main_made';

/// the decoy store's meta key of when its identity says it was made
const kDecoyBornMeta = 'decoy_born';

Future<bool> _mainMade(DatabaseExecutor db, int ident) async => (await db.query(
  'signal_meta',
  where: 'k = ?',
  whereArgs: [_mainMadeKey(ident)],
  limit: 1,
)).isNotEmpty;

// the unix hour the first main invite was made, null when unknown
Future<int?> _mainMadeHour(DatabaseExecutor db, int ident) async {
  final r = await db.query(
    'signal_meta',
    where: 'k = ?',
    whereArgs: [_mainMadeKey(ident)],
    limit: 1,
  );
  final at = r.isEmpty ? null : int.tryParse('${r.first['v']}');
  return at == null ? null : unixHours(at);
}

Future<void> _noteMainMade(DatabaseExecutor db, int ident, int at) => db.insert(
  'signal_meta',
  {'k': _mainMadeKey(ident), 'v': '$at'},
  conflictAlgorithm: ConflictAlgorithm.ignore,
);

const _hourMs = 3600 * 1000;

// a point in [lo, hi], uniform
int _between(Random r, int lo, int hi) =>
    hi <= lo ? hi : lo + (r.nextDouble() * (hi - lo)).floor();

/// the decoy's main invite, made by the same code as
/// the everyday one on the decoy's own store and never listened on. its
/// times are the ones an everyday phone born at [bornMs] would show: the
/// first one issued at a random point since then, though never before
/// [v4SinceMs] (when this phone first ran v4) nor longer ago than a
/// reissue; each later one at its predecessor's issue plus six months, as
/// an always-on phone makes it, however late the app starts; one past its
/// expiry and a day goes with its keys. [fresh] drops every main invite and
/// makes one now, as a reset does. the current one
Future<InviteRow> keepDecoyInvite(
  Database db,
  SignalSession ss, {
  required String Function(Uint8List sk) fcPkOf,
  required InviteFace face,
  required int bornMs,
  int? v4SinceMs,
  bool fresh = false,
  int? nowMs,
  Random? random,
}) async {
  final r = random ?? Random.secure();
  final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
  const reissue = kMainReissueHours * _hourMs;
  if (fresh) {
    for (final m in await invitesOf(db, ss.ident, kind: kInviteMain)) {
      await dropInvite(db, ss, m);
    }
  }
  final live = [
    for (final m in await invitesOf(db, ss.ident, kind: kInviteMain))
      if (m.retiredAt == null) m,
  ];
  int? at;
  if (live.isEmpty) {
    final lo = [bornMs, v4SinceMs ?? now, now - reissue].reduce(max);
    at = fresh ? now : _between(r, min(lo, now), now);
  } else {
    final last = live.last.issued * _hourMs;
    if (now >= last + reissue) {
      final due = last + ((now - last) ~/ reissue) * reissue;
      at = min(now, due + r.nextInt(_hourMs));
    }
  }
  if (at != null) {
    await makeInvite(
      db,
      ss,
      kind: kInviteMain,
      fcPkOf: fcPkOf,
      face: face,
      nowMs: at,
      random: r,
    );
    for (final m in live) {
      await db.update(
        'invites',
        {'retired_at': at},
        where: 'ident = ? AND id = ?',
        whereArgs: [m.ident, m.id],
      );
    }
    if (!await _mainMade(db, ss.ident)) await _noteMainMade(db, ss.ident, at);
  }
  final h = unixHours(now);
  for (final m in await invitesOf(db, ss.ident)) {
    if (m.usedAt != null || h > m.expires + kSkewHours) {
      await dropInvite(db, ss, m);
    }
  }
  return (await currentMainInvite(db, ss.ident))!;
}

/// why a reader turns an invite away
enum InviteFault {
  // does not parse, a key in another form, a signature that does not hold
  damaged,
  // issued more than a day ahead of this phone's clock
  notYet,
  // expired more than a day ago
  expired,
}

class InviteRefused implements Exception {
  const InviteRefused(this.fault);
  final InviteFault fault;
  @override
  String toString() => 'InviteRefused(${fault.name})';
}

/// [bytes] as a reader takes them: the shim's parse and every signature,
/// then the times with a day of skew both ways. [timeless] reads one
/// without them: the developer's, whose main invite never expires,
/// whatever carries it, a link, a qr or his handle
LsInvite readInvite(
  KryfoSignal lib,
  List<int> bytes, {
  int? nowMs,
  bool Function(LsInvite inv)? timeless,
}) {
  final LsInvite inv;
  try {
    inv = lib.parseInvite(bytes);
  } on LsError {
    throw const InviteRefused(InviteFault.damaged);
  }
  if (timeless != null && timeless(inv)) return inv;
  final h = unixHours(nowMs);
  if (inv.issued > h + kSkewHours) {
    throw const InviteRefused(InviteFault.notYet);
  }
  if (inv.expires + kSkewHours < h) {
    throw const InviteRefused(InviteFault.expired);
  }
  return inv;
}

/// the link of a signed KIN4
String inviteLink(List<int> kin4) =>
    kInviteLinkPrefix + base64Url.encode(kin4).replaceAll('=', '');

/// the KIN4 a v4 link carries, null for anything else. one link, the two
/// parts once each, base64url without padding
Uint8List? inviteOfLink(String raw) {
  raw = raw.trim();
  if (!raw.startsWith('kryfo://share?') || raw.contains(RegExp(r'\s'))) {
    return null;
  }
  try {
    final uri = Uri.parse(raw);
    final all = uri.queryParametersAll;
    if (all.length != 2 || all.values.any((v) => v.length != 1)) return null;
    if (uri.queryParameters['v'] != '4') return null;
    final i = uri.queryParameters['i'];
    if (i == null || i.isEmpty || i.contains('=')) return null;
    if (!RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(i)) return null;
    final pad = (4 - i.length % 4) % 4;
    if (pad == 3) return null;
    final b = base64Url.decode(i + '=' * pad);
    // one encoding per invite: the link it gives back is the one read,
    // whole, with no fragment or other order
    if (inviteLink(b) != raw) return null;
    return b;
  } catch (_) {
    return null;
  }
}

/// whether [raw] is a v4 invite link at all, read or not
bool isV4Link(String raw) {
  final t = raw.trim();
  if (!t.startsWith('kryfo://share?')) return false;
  try {
    return Uri.parse(t).queryParameters['v'] == '4';
  } catch (_) {
    return false;
  }
}

/// how long a hello's hash is kept, so a copy is taken once
const kHelloSeenDays = 16;

/// a hello's name in the seen store
String helloHash(List<int> hello) => sha256.convert(hello).toString();

/// what base64 of "KHL1" starts with: a hello on the wire
const kHelloWireStart = 'S0hMMQ';

/// what a hello's proof of work is ground over: its hash, so the work is
/// the same for every hello and binds all of it (as a first contact)
String helloPowSeed(List<int> hello) => 'khl1:${helloHash(hello)}';

/// whether [nonce] is the proof of work for [hello]
bool helloPowHolds(List<int> hello, int nonce) =>
    verifyPow(helloPowSeed(hello), nonce, powBits);

/// what a hello's wire line is filled to: the second rumor size, the gift
/// wrap a v4 opener lands on, so the relay tells neither from the other at
/// one first-contact address
final kHelloWireLength = kRumorSizes[1];

/// [hello] as it goes on the wire: base64, a dot and its nonce, then a dot
/// and zeros to [kHelloWireLength]. one too long for that throws: a hello
/// never goes unpadded
String helloWireOf(List<int> hello, int nonce) {
  final s = '${base64Encode(hello)}.$nonce';
  final fill = kHelloWireLength - s.length - 1;
  if (fill < 1) throw ArgumentError('hello too long to pad');
  return '$s.${'0' * fill}';
}

/// the hello and nonce of a wire line, null for anything else: base64 that
/// gives back the same text, a dot, a nonce of digits, and the filler of
/// zeros after a second dot, if any
({Uint8List hello, int nonce})? helloOfWire(String line) {
  final parts = line.split('.');
  if (parts.length < 2 ||
      parts.length > 3 ||
      !parts[0].startsWith(kHelloWireStart)) {
    return null;
  }
  if (parts.length == 3 && !RegExp(r'^0+$').hasMatch(parts[2])) return null;
  if (!RegExp(r'^[0-9]{1,15}$').hasMatch(parts[1])) return null;
  try {
    final b = base64Decode(parts[0]);
    if (base64Encode(b) != parts[0]) return null;
    return (hello: b, nonce: int.parse(parts[1]));
  } catch (_) {
    return null;
  }
}

/// a hello of [ss]'s identity answering invite [answers] (all zero for a
/// v3 link) of [owner]: a fresh one-time invite of mine with its bundle,
/// inside a KHL1 signed by me and read back by the shim. the hello and the
/// one-time invite it carries
Future<(Uint8List, InviteRow)> makeHello(
  Database db,
  SignalSession ss, {
  required List<int> answers,
  required List<int> owner,
  required String Function(Uint8List sk) fcPkOf,
  InviteFace? face,
  int? nowMs,
}) async {
  final once = await makeInvite(
    db,
    ss,
    kind: kInviteOneTime,
    fcPkOf: fcPkOf,
    face: face,
    nowMs: nowMs,
  );
  final hello = signedFrame(
    ss,
    LsSigContext.hello,
    khl1Body(answers: answers, owner: owner, invite: once.link),
  );
  ss.lib.parseHello(hello);
  return (hello, once);
}

/// why a hello is dropped; nothing of it is shown or kept
enum HelloFault { shape, invite, answers, seal, used, seen }

/// [bytes] as an owner takes a hello at invite [at] of mine (null: my v3
/// first-contact address, which takes only zero answers), sealed with
/// [sealPk]: the five rules of 3.3. [mine] is my identity key; [sealOf]
/// the hello seal key my identity wants from a sender x key
({LsHello? hello, HelloFault? fault}) checkHello(
  KryfoSignal lib,
  List<int> bytes, {
  required InviteRow? at,
  required List<int> mine,
  required String sealPk,
  required String Function(String senderX) sealOf,
  required bool seen,
  int? nowMs,
}) {
  final LsHello h;
  try {
    // rule 1 and the shape of rule 2: the shim checks the signature, the
    // inner invite's, its bundle and that it is one-time
    h = lib.parseHello(bytes);
  } catch (_) {
    return (hello: null, fault: HelloFault.shape);
  }
  try {
    readInvite(lib, h.inviteBytes, nowMs: nowMs);
  } on InviteRefused {
    return (hello: null, fault: HelloFault.invite);
  }
  final zero = h.answers.every((b) => b == 0);
  // rule 3: one of my invites, live, and mine; zero only on the v3 address
  if (at == null
      ? !zero
      : zero || _hexB(h.answers) != at.id || !at.openAt(unixHours(nowMs))) {
    return (hello: null, fault: HelloFault.answers);
  }
  if (!_eqB(h.owner, mine)) return (hello: null, fault: HelloFault.answers);
  // rule 4: the seal is the hello seal key of the invite's answering key
  // and the sender
  final want = sealOf(_hexB(h.invite.identity.sublist(1)));
  if (want.startsWith('error') || want != sealPk.toLowerCase()) {
    return (hello: null, fault: HelloFault.seal);
  }
  // rule 5
  if (at != null && at.oneTime && at.usedAt != null) {
    return (hello: null, fault: HelloFault.used);
  }
  if (seen) return (hello: null, fault: HelloFault.seen);
  return (hello: h, fault: null);
}

/// whether [hash] was seen by [ident] in the last 16 days; older ones go
Future<bool> helloSeen(
  DatabaseExecutor db,
  int ident,
  String hash, {
  int? nowMs,
}) async {
  final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
  await db.delete(
    'hello_seen',
    where: 'at < ?',
    whereArgs: [now - kHelloSeenDays * 24 * 3600 * 1000],
  );
  return (await db.query(
    'hello_seen',
    where: 'ident = ? AND hash = ?',
    whereArgs: [ident, hash],
    limit: 1,
  )).isNotEmpty;
}

Future<void> noteHelloSeen(
  DatabaseExecutor db,
  int ident,
  String hash, {
  int? nowMs,
}) => db.insert('hello_seen', {
  'ident': ident,
  'hash': hash,
  'at': nowMs ?? DateTime.now().millisecondsSinceEpoch,
}, conflictAlgorithm: ConflictAlgorithm.ignore);

/// crossed hellos: with my hello to them out and theirs in,
/// the one whose sender key is smaller as bytes is answered. true when
/// theirs is the one to answer
bool answerTheirs(List<int> mine, List<int> theirs) {
  for (var i = 0; i < mine.length && i < theirs.length; i++) {
    if (theirs[i] != mine[i]) return theirs[i] < mine[i];
  }
  return theirs.length < mine.length;
}

String _hexB(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

bool _eqB(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
