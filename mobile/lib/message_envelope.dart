// SPDX-License-Identifier: GPL-3.0-or-later
// wraps outgoing text with its metadata as "halo/1:" + json, so plain
// messages without the prefix pass through unchanged.

import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'album.dart' show AlbumTag, kFileSetWire;
import 'bidi_safe.dart';
import 'chat_shots.dart' show ShotsWord, kShotsWire;
import 'clear_chat.dart' show ClearFrame, kClearWire;
import 'dlog.dart';
import 'file_drop.dart' show DropFrame, kDropWire;
import 'format/format_spans.dart';
import 'group_photo.dart' show GroupPhotoFrame, kGroupPhotoVerWire;
import 'group_shots.dart' show GroupShotsWord, kGroupNudgeWire, kGroupShotsWire;
import 'media_resend.dart';
import 'pow_grind.dart';
import 'request_name.dart' show handleHint, kHandleHintWire;
import 'profile_photo.dart' show PhotoFrame, kPhotoWire;
import 'my_name.dart' show NameFrame, kNameWire;
import 'stickers/sticker_wire.dart' show StickerWire;
import 'typing.dart'
    show
        capsFromWire,
        kCapsAskWire,
        kCapsWire,
        kRecordingWire,
        kTypingWire,
        myGroupCaps,
        recordingFromWire;
import 'voice_format.dart' show kOpusWire;
import 'zip_glance.dart' show ZipGlance, kZipGlanceWire;

const _envelopePrefix = kEnvelopePrefix;

/// what every envelope starts with
const kEnvelopePrefix = 'halo/1:';

/// the envelope's word for a pq restart's KDB1 (pq_restart.dart), and the
/// most base64 it may hold: a KDB1 is about 2,300 bytes
const kPqRestartWire = 'rq';

// a message sent without sound (hold send): no sound, no buzz, no heads-up
// on the far side
const kSilentWire = 'sl';
const kPqRestartMost = 4096;

class UnwrappedMessage {
  final String message;
  final String? senderHaloId; // 'h' field
  final String? senderEdPub; // 'e' field, hex
  final String? senderOnion; // 'o' field
  final String? senderXPub; // 'x' field, hex
  final int? senderAvatar; // 'av': the face they picked, drawn from a number
  // 'hn': the @name they say is theirs, unchecked (request_name.dart)
  final String? senderHandle;
  final int? burnSeconds; // 'b' field: seconds-from-receive
  final String? msgUid; // 'u' field: stable cross-device message id
  final ReactionFrame? reaction; // 'r' field: present on reaction control msgs
  final PinFrame? pin; // 'pn' field: shared pin/unpin control msgs
  final EditFrame? edit; // 'ed' field: present on edit control msgs
  final String? replyTo; // 'q' field: msg_uid this message replies to
  final String? groupId; // 'g' field: present for group messages
  final GroupControl? groupControl; // 'gc' field: present on group control msgs
  final String? imageB64; // 'i' field: base64-encoded compressed jpeg
  final String? unsend; // 'un' field: recalled msg_uid
  final ClearFrame? clear; // 'cl': the sender cleared our 1:1 chat for both
  final String? fileB64; // 'f' field: base64 file bytes
  final String? fileName; // 'fn' field: original display name
  final bool voice; // 'vo' field: true when the file is a voice note
  final bool voiceDisguised; // 'vd' field: voice note was pitch-shifted
  final Map<String, String>? preview; // 'pv' field: link preview card data
  final String? mediaId; // 'mid': groups chunks of one big media together
  final int? chunkIndex; // 'ci': this chunk's position, 0-based
  final int? chunkTotal; // 'ct': how many chunks make the whole media
  final bool pvImg; // 'pi': reassembled chunks are a preview thumbnail
  final List<String>? roster; // 'rs': admin's full member list, self-heals
  final List<Map<String, String>>?
  rosterParticipants; // 'rp': {h,o,x} keys for roster members
  final int? powNonce; // 'pw': proof-of-work nonce (first-contact only)
  final int? powBitsUsed; // 'pb': difficulty the sender solved to
  final String? supporterBadge; // 'bg': sender's shared supporter tier
  final String? deliveredUid; // 'dr': receipt: uid the peer just stored
  final bool secure; // 'sc': sender asked that this not be screenshotted
  final IntroFrame? intro; // 'in': a contact's card, vouched by the sender
  final NeedFrame? need; // 'nd': slices of a file the receiver never got
  final bool canResend; // 'cr': on a slice: this sender answers an 'nd'
  final Object? poll; // 'pl': the options of a poll; the question is 'm'
  final VoteFrame? vote; // 'vt': a vote on a poll
  final PollCloseFrame? pollClose; // 'pc': the creator closed a poll
  final String? sticker; // 'st': pack:id:since, drawn from our own pack
  final int? supportMarker; // 'sp': written in a chat with the developer
  // 'ge': an ended group's words for versions that cannot read its end.
  // they show it as a message, this version never keeps it
  final bool endNotice;
  // 'op': the sender's phone plays opus voice notes (voice_format.dart)
  final bool playsOpus;
  // 'bl': the file is on the files service, not in slices (file_drop)
  final DropFrame? drop;
  final ShotsWord? shots; // 'ss': a 1:1 chat's screenshot block (chat_shots)
  // 'gs': the admin's word on the group's screenshot block (group_shots)
  final GroupShotsWord? groupShots;
  // 'gpv': the version of the group's photo its admin holds (group_photo)
  final int? groupPhotoVer;
  // 'gu': the admin's words for versions that cannot block in groups. they
  // show it as a message, this version never keeps it
  final bool shotsNudge;
  // 'ty': the sender is typing in a 1:1 chat (typing.dart). nothing else
  // in the frame counts
  final bool typing;
  // 'ca': asks their phone for its caps list (typing.dart): an answer
  // carries it. no uid and nothing to draw, so an older app shows nothing
  final bool capsAsk;
  // 'vr' on a typing frame: true a voice note records, false it stopped,
  // null plain typing
  final bool? recording;
  // 'cp': what the sender's phone understands, on every 1:1 and group
  // frame. null from a version without it
  final List<String>? caps;
  // a v4 opener's: 'pg' the protocol generation, 'as'
  // the pair's address seed in hex, 'fs' the face signature in hex
  final int? protoGen;
  final String? addrSeed;
  final String? faceSig;
  // 'rq': a KDB1 of the sender's phone in base64, inside a held classic
  // session: the pq restart. nothing else in the
  // frame counts
  final String? pqRestart;
  // 'pp': a slice of the sender's profile photo, or its take-back
  // (profile_photo.dart). nothing else in the frame counts
  final PhotoFrame? photo;
  // 'nm': the sender's @name, or none any more (my_name.dart). a hint
  // only, shown once checked. nothing else in the frame counts
  final NameFrame? name;
  final AlbumTag? album; // 'al': its place in an album, on every slice
  final bool spoiler; // 'sv': a photo blurred until it is tapped
  // 'zg': what a zip holds, by its sender: shown, never trusted
  final ZipGlance? zipGlance;
  final bool gif; // 'gf': the picture is a gif, which comes with no share
  // 'w': when the sender wrote it, ms by their clock. set once and kept on
  // every retry, so a copy wrapped again still says when it was written.
  // null from a version without it
  final int? writtenAt;
  // 'm' as it was sent, before the direction controls came out: the
  // proof of work was done over these characters
  final String? powText;
  // 'sl': sent without sound. an older app reads past it and rings
  final bool silent;
  // 'fm': the words' formatting, checked against them (format_spans.dart)
  final List<FormatSpan> format;
  UnwrappedMessage(
    this.message, {
    this.format = const [],
    this.powText,
    this.silent = false,
    this.secure = false,
    this.senderHaloId,
    this.senderEdPub,
    this.senderOnion,
    this.senderXPub,
    this.senderAvatar,
    this.senderHandle,
    this.burnSeconds,
    this.msgUid,
    this.reaction,
    this.edit,
    this.replyTo,
    this.pin,
    this.groupId,
    this.groupControl,
    this.imageB64,
    this.unsend,
    this.clear,
    this.fileB64,
    this.fileName,
    this.voice = false,
    this.voiceDisguised = false,
    this.preview,
    this.mediaId,
    this.chunkIndex,
    this.chunkTotal,
    this.pvImg = false,
    this.roster,
    this.rosterParticipants,
    this.powNonce,
    this.powBitsUsed,
    this.supporterBadge,
    this.deliveredUid,
    this.intro,
    this.need,
    this.canResend = false,
    this.poll,
    this.vote,
    this.pollClose,
    this.sticker,
    this.supportMarker,
    this.shots,
    this.groupShots,
    this.groupPhotoVer,
    this.shotsNudge = false,
    this.album,
    this.spoiler = false,
    this.zipGlance,
    this.gif = false,
    this.writtenAt,
    this.endNotice = false,
    this.playsOpus = false,
    this.typing = false,
    this.capsAsk = false,
    this.recording,
    this.caps,
    this.drop,
    this.protoGen,
    this.addrSeed,
    this.faceSig,
    this.pqRestart,
    this.photo,
    this.name,
  });
}

/// a group state update. the 'm' body is ignored when this is present.
class GroupControl {
  // 'create' | 'add' | 'remove' | 'rename' | 'leave' | 'end' | 'shots' |
  // 'caps' | 'ri' (a member's roster invite to the admin) | 'roster' (the
  // admin's roster invites to the members) | 'pair' (a member pair's first
  // frame, and its answer) | 'photo' (a slice of the group's photo, or its
  // take-back) | 'photo_ask' (a member's ask for it, 'v' the version)
  final String type;
  final String? name; // present on 'create' and 'rename'
  final List<String>?
  members; // full member list on 'create'; the target kryfo id list on 'add'/'remove'
  // keys for members the receiver may not have as contacts, on 'create' and
  // 'add'. receivers make contact stubs from it so group sends work.
  final List<Map<String, String>>? participants;
  // on 'create': when the admin made this roster, above every one before.
  // an older roster arriving late never replaces a newer one
  final int? stamp;
  // on a room's 'create': the address its link knocks on now, so the link
  // a member shares is the one the maker last reset to
  final String? fc;
  // on a room's 'remove': each key taken out with the hashes of the last
  // messages the admin took from it (roomEntry). members still take
  // those, sent before the remove and landing after it, and no other.
  // older versions ignore it and take none
  final Map<String, List<String>>? lateUids;
  // on 'shots' and a group's 'create': the screenshot block as the admin
  // holds it (group_shots.dart)
  final GroupShotsWord? shots;
  // on 'ri': the sender's roster invite, a KIN4 in base64. a participant's
  // 'ri' is the same, on 'create', 'add' and 'roster'
  final String? invite;
  // on 'photo': the slice or the take-back (group_photo.dart)
  final GroupPhotoFrame? photo;
  const GroupControl({
    required this.type,
    this.name,
    this.members,
    this.participants,
    this.stamp,
    this.fc,
    this.lateUids,
    this.shots,
    this.invite,
    this.photo,
  });

  Map<String, dynamic> toWire() => {
    't': type,
    'n': ?name,
    'm': ?members,
    'p': ?participants,
    'v': ?stamp,
    'fc': ?fc,
    'lu': ?lateUids,
    'ss': ?shots?.toWire(),
    'ri': ?invite,
    'ph': ?photo?.toWire(),
  };

  static GroupControl? fromWire(Object? raw) {
    if (raw is! Map) return null;
    final membersRaw = raw['m'];
    final partsRaw = raw['p'];
    List<Map<String, String>>? parts;
    if (partsRaw is List) {
      parts = [];
      for (final e in partsRaw) {
        if (e is Map) {
          parts.add(e.map((k, v) => MapEntry(k.toString(), v.toString())));
        }
      }
    }
    final stamp = raw['v'];
    final fc = raw['fc'];
    final lu = raw['lu'];
    final late = <String, List<String>>{
      if (lu is Map && lu.length <= _kLateKeys)
        for (final e in lu.entries)
          if (e.key is String && e.value is List)
            e.key as String: [
              for (final h in (e.value as List).take(_kLateUids))
                if (h is String && _lateHash.hasMatch(h)) h,
            ],
    }..removeWhere((_, v) => v.isEmpty);
    return GroupControl(
      type: raw['t'] is String ? raw['t'] as String : '',
      name: raw['n'] is String ? raw['n'] as String : null,
      members: membersRaw is List
          ? membersRaw.map((e) => e.toString()).toList()
          : null,
      participants: parts,
      stamp: stamp is int && stamp > 0 ? stamp : null,
      fc: fc is String ? fc : null,
      lateUids: late.isEmpty ? null : late,
      shots: GroupShotsWord.fromWire(raw['ss']),
      invite: raw['ri'] is String ? raw['ri'] as String : null,
      photo: GroupPhotoFrame.fromWire(raw['ph']),
    );
  }

  // what a remove may name: a room's cap of keys, kRoomRecent hashes each
  static const _kLateKeys = 64;
  static const _kLateUids = 32;
  static final _lateHash = RegExp(r'^[0-9a-f]{32}$');
}

/// a reaction added or removed on an earlier message
class ReactionFrame {
  final String targetUid; // the msg_uid this reaction applies to
  final String emoji; // '' means remove the reactor's reaction
  // held for the big effect: the far side plays it once ('x')
  final bool big;
  const ReactionFrame({
    required this.targetUid,
    required this.emoji,
    this.big = false,
  });

  /// a queued body ([reactBody]) made into a frame
  factory ReactionFrame.ofBody(String targetUid, String body) {
    final (emoji, big) = reactBodyParts(body);
    return ReactionFrame(targetUid: targetUid, emoji: emoji, big: big);
  }

  // fokia goes as the seal with a 'k': an older kryfo shows the seal
  Map<String, Object> toWire() => {
    'u': targetUid,
    'e': emoji,
    if (big && emoji.isNotEmpty) 'x': 1,
    if (emoji == kFokia) 'k': 'fokia',
  };

  static ReactionFrame fromWire(Map raw) {
    final e = (raw['e'] as String?) ?? '';
    return ReactionFrame(
      targetUid: (raw['u'] as String?) ?? '',
      emoji: raw['k'] == 'fokia' && e.isNotEmpty ? kFokia : e,
      big: raw['x'] == 1 && e.isNotEmpty,
    );
  }
}

/// the fokia reaction, as this app keeps it and as an older one shows it
const kFokia = '\u{1F9AD}';

// a queued reaction held for its big effect: the emoji, then this. it never
// leaves the phone as it is ([ReactionFrame.toWire] splits it)
const _bigMark = '\u0001x';

/// what a reaction queues as: the emoji, marked when held
String reactBody(String emoji, {bool big = false}) =>
    big && emoji.isNotEmpty ? '$emoji$_bigMark' : emoji;

/// a queued body as its emoji and whether it was held
(String, bool) reactBodyParts(String body) => body.endsWith(_bigMark)
    ? (body.substring(0, body.length - _bigMark.length), true)
    : (body, false);

/// the ranges a message of ours goes with, by its uid and the words it
/// goes with: set by the app, so a retry from the outbox carries them too.
/// null in tests and tools
Future<List<FormatSpan>?> Function(String msgUid, String text)? formatForWire;

// a vote on a poll. choices are option numbers; none takes the vote back.
// seq only goes up for one voter on one poll: the highest one held wins.
class VoteFrame {
  final String pollUid;
  final List<Object?> choices;
  final int seq;
  const VoteFrame({
    required this.pollUid,
    required this.choices,
    required this.seq,
  });
}

// the creator closed a poll. carries the votes as the creator had them, so
// every phone shows the same final result.
class PollCloseFrame {
  final String pollUid;
  final Object? finalVotes;
  const PollCloseFrame({required this.pollUid, this.finalVotes});
}

class PinFrame {
  final String targetUid;
  final bool pinned;
  const PinFrame({required this.targetUid, required this.pinned});
}

// a third person's card, vouched for by the sender: what a group invite
// carries plus the introducer's note. no nickname ever rides here.
class IntroFrame {
  final String haloId;
  final String onion;
  final String xPub;
  final String? edPub;
  final int? avatar;
  final String? fc; // their first-contact address, if the sender has one
  final String? note;
  const IntroFrame({
    required this.haloId,
    required this.onion,
    required this.xPub,
    this.edPub,
    this.avatar,
    this.fc,
    this.note,
  });
}

class SenderInfo {
  final String haloId;
  final String edPub;
  final String onion;
  final String xPub;
  final int? avatar;
  // their own @name, a hint only: a request shows it once the registry
  // answers it for this very key (request_name.dart)
  final String? handle;
  const SenderInfo({
    required this.haloId,
    required this.edPub,
    required this.onion,
    required this.xPub,
    this.avatar,
    this.handle,
  });
}

class EditFrame {
  final String targetUid;
  final String newText;
  const EditFrame({required this.targetUid, required this.newText});
}

// first-contact messages carry a nonce so sha256(body + nonce) starts with
// powBits zero bits: about 2s to grind, milliseconds to verify. it hashes the
// envelope, not a transport event, so it survives a transport swap.
const int powBits = 20;

int _leadingZeroBits(List<int> hash) {
  var bits = 0;
  for (final b in hash) {
    if (b == 0) {
      bits += 8;
      continue;
    }
    var v = b;
    while (v & 0x80 == 0) {
      bits++;
      v <<= 1;
    }
    break;
  }
  return bits;
}

// runs on the caller's isolate: wrap it in compute() to keep the ui smooth
int grindPow(String seed, int bits) => grindPowFast(seed, bits);

bool verifyPow(String seed, int nonce, int bits) {
  final h = sha256.convert(utf8.encode('$seed$nonce')).bytes;
  return _leadingZeroBits(h) >= bits;
}

Future<String> wrapMessage(
  String plain, {
  SenderInfo? sender,
  int? burnSeconds,
  String? msgUid,
  ReactionFrame? reaction,
  EditFrame? edit,
  String? replyTo,
  String? groupId,
  GroupControl? groupControl,
  String? imageB64,
  String? unsend,
  ClearFrame? clear,
  PinFrame? pin,
  String? fileB64,
  String? fileName,
  bool voice = false,
  bool voiceDisguised = false,
  Map<String, String>? preview,
  String? mediaId,
  int? chunkIndex,
  int? chunkTotal,
  bool pvImg = false,
  List<String>? roster,
  List<Map<String, String>>? rosterParticipants,
  int? powNonce,
  int? powBitsUsed,
  String? deliveredUid,
  String? supporterBadge,
  bool secure = false,
  IntroFrame? intro,
  NeedFrame? need,
  bool canResend = false,
  Map<String, Object>? poll,
  VoteFrame? vote,
  PollCloseFrame? pollClose,
  String? sticker,
  int? supportMarker,
  bool endNotice = false,
  GroupShotsWord? groupShots,
  // the admin's: the version of the group's photo it holds, 0 never sent
  int? groupPhotoVer,
  bool shotsNudge = false,
  AlbumTag? album,
  // a spoiler photo, on every slice too
  bool spoiler = false,
  // a gif's picture, on every slice too: it shows no share
  bool gif = false,
  // when it was written: a retry, a resend or a slice passes the time the
  // row was written, anything else is written now
  int? writtenAt,
  // the file's place on the files service, in place of its bytes
  DropFrame? drop,
  // sent without sound: the far side posts it quietly
  bool silent = false,
  // what a zip holds, with the file's place on the files service
  ZipGlance? zipGlance,
  // a frame that asks for their caps list
  bool capsAsk = false,
}) async {
  final body = <String, dynamic>{'m': plain};
  body['w'] = writtenAt ?? DateTime.now().millisecondsSinceEpoch;
  if (capsAsk) body[kCapsAskWire] = 1;
  body[kOpusWire] = 1;
  if (drop != null) body[kDropWire] = drop.toWire();
  if (sticker != null) body['st'] = sticker;
  if (supportMarker != null) body['sp'] = supportMarker;
  if (endNotice) body['ge'] = 1;
  if (shotsNudge) body['gu'] = 1;
  if (poll != null) body['pl'] = poll;
  if (vote != null) {
    body['vt'] = {'u': vote.pollUid, 'c': vote.choices, 's': vote.seq};
  }
  if (pollClose != null) {
    body['pc'] = {'u': pollClose.pollUid, 'f': pollClose.finalVotes};
  }
  if (msgUid != null) body['u'] = msgUid;
  if (reaction != null) {
    final (emoji, big) = reactBodyParts(reaction.emoji);
    body['r'] = ReactionFrame(
      targetUid: reaction.targetUid,
      emoji: emoji,
      big: big || reaction.big,
    ).toWire();
  }
  // a message's formatting beside its plain words: an older kryfo reads past
  // it. only on the message itself, never on a frame about another
  final fmLook = formatForWire;
  if (msgUid != null &&
      fmLook != null &&
      plain.isNotEmpty &&
      reaction == null &&
      edit == null &&
      unsend == null &&
      clear == null) {
    final fm = spansToWire(await fmLook(msgUid, plain) ?? const []);
    if (fm != null) body[kFormatWire] = fm;
  }
  if (pin != null) {
    body['pn'] = {'u': pin.targetUid, 'p': pin.pinned ? 1 : 0};
  }
  if (edit != null) {
    body['ed'] = {'u': edit.targetUid, 'm': edit.newText};
  }
  if (intro != null) {
    final card = <String, dynamic>{
      'h': intro.haloId,
      'o': intro.onion,
      'x': intro.xPub,
    };
    if (intro.edPub != null) card['e'] = intro.edPub;
    if (intro.avatar != null) card['av'] = intro.avatar;
    if (intro.fc != null && intro.fc!.isNotEmpty) card['fc'] = intro.fc;
    if (intro.note != null && intro.note!.isNotEmpty) card['n'] = intro.note;
    body['in'] = card;
  }
  if (replyTo != null) body['q'] = replyTo;
  if (imageB64 != null) body['i'] = imageB64;
  if (unsend != null) body['un'] = unsend;
  // kClearWire
  if (clear != null) body['cl'] = clear.toWire();
  if (deliveredUid != null) body['dr'] = deliveredUid;
  if (need != null) body['nd'] = need.toJson();
  if (canResend) body['cr'] = 1;
  if (fileB64 != null) body['f'] = fileB64;
  if (fileName != null) body['fn'] = fileName;
  if (voice) body['vo'] = 1;
  if (voiceDisguised) body['vd'] = 1;
  if (preview != null && preview.isNotEmpty) body['pv'] = preview;
  if (mediaId != null) body['mid'] = mediaId;
  if (chunkIndex != null) body['ci'] = chunkIndex;
  if (chunkTotal != null) body['ct'] = chunkTotal;
  if (pvImg) body['pi'] = 1;
  if (roster != null) body['rs'] = roster;
  if (rosterParticipants != null) body['rp'] = rosterParticipants;
  if (groupShots != null) body['gs'] = groupShots.toWire();
  if (groupPhotoVer != null && groupPhotoVer > 0) {
    // kGroupPhotoVerWire
    body['gpv'] = groupPhotoVer;
  }
  if (powNonce != null) body['pw'] = powNonce;
  if (powBitsUsed != null) body['pb'] = powBitsUsed;
  if (supporterBadge != null) body['bg'] = supporterBadge;
  if (secure) body['sc'] = 1;
  if (album != null) body[album.wireKey] = album.toWire();
  if (spoiler) body['sv'] = 1;
  if (zipGlance != null) body[kZipGlanceWire] = zipGlance.toWire();
  if (gif) body['gf'] = 1;
  // kSilentWire
  if (silent) body['sl'] = 1;

  if (sender != null) {
    body['h'] = sender.haloId;
    if (sender.avatar != null) body['av'] = sender.avatar;
    // 1:1 only: a group's members are not asked who you are
    final hint = groupId == null ? handleHint(sender.handle) : null;
    if (hint != null) body[kHandleHintWire] = hint;
    body['e'] = sender.edPub;
    body['o'] = sender.onion;
    body['x'] = sender.xPub;
  }
  if (burnSeconds != null && burnSeconds > 0) {
    body['b'] = burnSeconds;
  }
  if (groupId != null) {
    body['g'] = groupId;
    // what this phone understands, inside the group's encryption. a room
    // frame loses it again (roomFrame)
    body['cp'] = myGroupCaps;
  }
  if (groupControl != null) body['gc'] = groupControl.toWire();
  return '$_envelopePrefix${jsonEncode(body)}';
}

UnwrappedMessage unwrapMessage(String wrapped) {
  if (!wrapped.startsWith(_envelopePrefix)) {
    return UnwrappedMessage(unmarked(wrapped), powText: wrapped);
  }
  try {
    final sent =
        jsonDecode(wrapped.substring(_envelopePrefix.length))
            as Map<String, dynamic>;
    // every word in it without direction controls (bidi_safe.dart), the
    // images and files as they came
    final json =
        unmarkedJson(sent, skip: const {'i', 'f'}) as Map<String, dynamic>;
    ReactionFrame? reaction;
    final rRaw = json['r'];
    if (rRaw is Map) reaction = ReactionFrame.fromWire(rRaw);
    PinFrame? pin;
    final pnRaw = json['pn'];
    if (pnRaw is Map) {
      pin = PinFrame(
        targetUid: (pnRaw['u'] as String?) ?? '',
        pinned: (pnRaw['p'] as int? ?? 0) == 1,
      );
    }
    EditFrame? edit;
    final edRaw = json['ed'];
    if (edRaw is Map) {
      edit = EditFrame(
        targetUid: (edRaw['u'] as String?) ?? '',
        newText: (edRaw['m'] as String?) ?? '',
      );
    }
    IntroFrame? intro;
    final inRaw = json['in'];
    if (inRaw is Map) {
      final h = inRaw['h'] as String?;
      final o = inRaw['o'] as String?;
      final x = inRaw['x'] as String?;
      // a card without keys is nothing we could ever message. drop it here so
      // the receiver never sees a half card.
      if (h != null && h.isNotEmpty && o != null && x != null && x.isNotEmpty) {
        intro = IntroFrame(
          haloId: h,
          onion: o,
          xPub: x,
          edPub: inRaw['e'] as String?,
          avatar: (inRaw['av'] as num?)?.toInt(),
          fc: inRaw['fc'] as String?,
          note: inRaw['n'] as String?,
        );
      }
    }
    VoteFrame? vote;
    final vtRaw = json['vt'];
    if (vtRaw is Map &&
        vtRaw['u'] is String &&
        vtRaw['c'] is List &&
        vtRaw['s'] is num) {
      vote = VoteFrame(
        pollUid: vtRaw['u'] as String,
        choices: vtRaw['c'] as List,
        seq: (vtRaw['s'] as num).toInt(),
      );
    }
    PollCloseFrame? pollClose;
    final pcRaw = json['pc'];
    if (pcRaw is Map && pcRaw['u'] is String) {
      pollClose = PollCloseFrame(
        pollUid: pcRaw['u'] as String,
        finalVotes: pcRaw['f'],
      );
    }
    final gc = GroupControl.fromWire(json['gc']);
    Map<String, String>? preview;
    final pvRaw = json['pv'];
    if (pvRaw is Map) {
      preview = pvRaw.map((k, v) => MapEntry(k.toString(), v.toString()));
    }
    final words = (json['m'] as String?) ?? '';
    final rawWords = sent['m'] is String ? sent['m'] as String : words;
    return UnwrappedMessage(
      words,
      // checked against the words as sent, then moved to the words as kept
      format: spansAfterRemoval(
        spansFromWire(json[kFormatWire], rawWords),
        rawWords,
        words,
      ),
      powText: sent['m'] as String?,
      senderHaloId: json['h'] as String?,
      senderAvatar: (json['av'] as num?)?.toInt(),
      senderHandle: handleHint(json[kHandleHintWire]),
      senderEdPub: json['e'] as String?,
      senderOnion: json['o'] as String?,
      senderXPub: json['x'] as String?,
      burnSeconds: (json['b'] as num?)?.toInt(),
      msgUid: json['u'] as String?,
      reaction: reaction,
      pin: pin,
      edit: edit,
      intro: intro,
      replyTo: json['q'] as String?,
      groupId: json['g'] as String?,
      groupControl: gc,
      imageB64: json['i'] as String?,
      unsend: json['un'] as String?,
      clear: ClearFrame.fromWire(json[kClearWire]),
      deliveredUid: json['dr'] as String?,
      need: NeedFrame.fromJson(json['nd']),
      canResend: json['cr'] == 1,
      secure: json['sc'] == 1,
      fileB64: json['f'] as String?,
      fileName: json['fn'] as String?,
      voice: json['vo'] == 1,
      voiceDisguised: json['vd'] == 1,
      preview: preview,
      mediaId: json['mid'] as String?,
      chunkIndex: (json['ci'] as num?)?.toInt(),
      chunkTotal: (json['ct'] as num?)?.toInt(),
      pvImg: json['pi'] == 1,
      roster: (json['rs'] as List?)?.map((e) => e.toString()).toList(),
      powNonce: (json['pw'] as num?)?.toInt(),
      supporterBadge: json['bg'] as String?,
      powBitsUsed: (json['pb'] as num?)?.toInt(),
      rosterParticipants: (json['rp'] as List?)
          ?.map(
            (e) =>
                (e as Map).map((k, v) => MapEntry(k.toString(), v.toString())),
          )
          .toList(),
      poll: json['pl'],
      vote: vote,
      pollClose: pollClose,
      // the raw value: one with direction controls in it is no sticker
      sticker: StickerWire.parse(sent['st'])?.value,
      supportMarker: switch (json['sp']) {
        final num n => n.toInt(),
        _ => null,
      },
      shots: ShotsWord.fromWire(json[kShotsWire]),
      groupShots: GroupShotsWord.fromWire(json[kGroupShotsWire]),
      groupPhotoVer: switch (json[kGroupPhotoVerWire]) {
        final int v when v > 0 => v,
        _ => null,
      },
      shotsNudge: json[kGroupNudgeWire] == 1,
      album:
          AlbumTag.fromWire(json['al']) ??
          AlbumTag.fromWire(json[kFileSetWire], files: true),
      spoiler: json['sv'] == 1,
      zipGlance: ZipGlance.fromWire(json[kZipGlanceWire]),
      gif: json['gf'] == 1,
      silent: json[kSilentWire] == 1,
      writtenAt: switch (json['w']) {
        final num n when n.isFinite && n > 0 => n.toInt(),
        _ => null,
      },
      endNotice: json['ge'] == 1,
      playsOpus: json[kOpusWire] == 1,
      typing: json[kTypingWire] == 1,
      capsAsk: json[kCapsAskWire] == 1,
      recording: json[kTypingWire] == 1
          ? recordingFromWire(json[kRecordingWire])
          : null,
      caps: capsFromWire(json[kCapsWire]),
      drop: DropFrame.fromWire(sent[kDropWire]),
      protoGen: switch (json['pg']) {
        final int n => n,
        _ => null,
      },
      addrSeed: switch (json['as']) {
        final String s => s,
        _ => null,
      },
      faceSig: switch (json['fs']) {
        final String s => s,
        _ => null,
      },
      pqRestart: switch (json[kPqRestartWire]) {
        final String s when s.length <= kPqRestartMost => s,
        _ => null,
      },
      photo: PhotoFrame.fromWire(sent[kPhotoWire]),
      name: NameFrame.fromWire(sent[kNameWire]),
    );
  } catch (e) {
    dlog(
      'unwrap-fail $e raw=${wrapped.substring(0, wrapped.length < 80 ? wrapped.length : 80)}',
    );
    return UnwrappedMessage(unmarked(wrapped), powText: wrapped);
  }
}
