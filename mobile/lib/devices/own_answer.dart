// SPDX-License-Identifier: GPL-3.0-or-later
// what a linked device may hand its phone to send ('oa', own_sync.dart):
// text with a reply, a link's title or a timer, a reaction, an edit, a
// take-back, a clear for both; and, to a phone that takes them (ownMediaOf), a picture, a
// gif, a sticker or a file, whole or in slices. never a voice note, a
// file on the files service, a poll, an introduction or a group word. the
// phone reads it again with its own words around it, so nothing of the
// computer's sender, proof of work or caps goes on
import 'dart:convert';

import '../album.dart' show AlbumTag, kFileSetWire;
import '../clear_chat.dart' show ClearFrame, kClearWire;
import '../message_envelope.dart' show kEnvelopePrefix;
import '../stickers/sticker_wire.dart' show StickerWire;
import '../voice_format.dart' show kOpusWire;

/// the most answers one computer hands the phone in an hour
const kOwnAnswersAnHour = 120;

/// the words an answer carries to the phone
const kAnswerKept = {'u', 'm', 'q', 'pv', 'b', 'r', 'ed', 'un', kClearWire};

/// the words a send puts on that the phone puts on again as its own, or
/// that an answer never needs
const kAnswerDropped = {
  'w', 'h', 'e', 'o', 'x', 'av', 'bg', 'pw', 'pb', 'cp', 'sc', kOpusWire, //
};

/// the clocks an answer may carry: the composer's from an hour up, so a
/// computer's answer never vanishes before anyone saw it
const kAnswerBurns = [3600, 86400];

/// how long an answer waits for the phone's copy before the chat says the
/// phone sends it: tor alone takes seconds
const kAnswerPhoneLate = Duration(seconds: 30);

final _uidShape = RegExp(r'^[A-Za-z0-9_\-]{1,64}$');

enum AnswerKind { text, reaction, edit, takeBack, clear }

/// an answer as the phone sends it. [uid]: the message's own for a text,
/// the one it speaks of for the rest
typedef OwnAnswer = ({
  AnswerKind kind,
  String uid,
  String text,
  String? reply,
  Map<String, String>? preview,
  int? burn,
});

/// [frame] read as an answer; null for anything else
OwnAnswer? ownAnswerOf(String frame) {
  if (!frame.startsWith(kEnvelopePrefix)) return null;
  final Object? j;
  try {
    j = jsonDecode(frame.substring(kEnvelopePrefix.length));
  } catch (_) {
    return null;
  }
  if (j is! Map) return null;
  for (final k in j.keys) {
    if (!kAnswerKept.contains(k) && !kAnswerDropped.contains(k)) return null;
  }
  final controls = [
    for (final k in const ['r', 'ed', 'un', kClearWire])
      if (j.containsKey(k)) k,
  ];
  if (controls.length > 1) return null;
  final m = j['m'];
  if (m != null && m is! String) return null;
  String? uidOf(Object? u) => u is String && _uidShape.hasMatch(u) ? u : null;

  if (controls.isNotEmpty) {
    // a word on a message says nothing of its own
    if ((m as String? ?? '').isNotEmpty) return null;
    for (final k in const ['u', 'q', 'pv', 'b']) {
      if (j.containsKey(k)) return null;
    }
  }
  switch (controls.firstOrNull) {
    case 'r':
      final r = j['r'];
      if (r is! Map || r.keys.any((k) => k != 'u' && k != 'e')) return null;
      final u = uidOf(r['u']), e = r['e'];
      if (u == null || e is! String || e.length > 32) return null;
      return _answer(AnswerKind.reaction, u, e);
    case 'ed':
      final ed = j['ed'];
      if (ed is! Map || ed.keys.any((k) => k != 'u' && k != 'm')) return null;
      final u = uidOf(ed['u']), t = ed['m'];
      if (u == null || t is! String || t.trim().isEmpty) return null;
      return _answer(AnswerKind.edit, u, t);
    case 'un':
      final u = uidOf(j['un']);
      return u == null ? null : _answer(AnswerKind.takeBack, u, '');
    case kClearWire:
      // the phone clears by its own rows: only the clear's id comes
      final c = ClearFrame.fromWire(j[kClearWire]);
      return c == null ? null : _answer(AnswerKind.clear, c.id, '');
  }
  final u = uidOf(j['u']);
  if (u == null || m is! String || m.trim().isEmpty) return null;
  final q = j['q'];
  if (q != null && uidOf(q) == null) return null;
  final b = j['b'];
  if (b != null && !kAnswerBurns.contains(b)) return null;
  Map<String, String>? preview;
  final pv = j['pv'];
  if (pv != null) {
    // a link's address and title, no picture
    if (pv is! Map) return null;
    preview = {};
    for (final e in pv.entries) {
      final k = e.key, v = e.value;
      if (k is! String || !const {'url', 'title', 'by'}.contains(k)) {
        return null;
      }
      if (v is! String || v.length > 2048) return null;
      preview[k] = v;
    }
  }
  return (
    kind: AnswerKind.text,
    uid: u,
    text: m,
    reply: q as String?,
    preview: preview,
    burn: b as int?,
  );
}

OwnAnswer _answer(AnswerKind kind, String uid, String text) =>
    (kind: kind, uid: uid, text: text, reply: null, preview: null, burn: null);

/// the most a picture handed to the phone may be: the gif cap
const kAnswerPictureBytes = 8 * 1024 * 1024;

/// the most a file handed to the phone may be: what goes as slices
const kAnswerFileBytes = 15 * 1024 * 1024;

// the bytes of one slice (media_send.dart _sliceBytes)
const _sliceBytes = 12288;

/// the most slices of a picture or a file handed to the phone
const kAnswerPictureSlices =
    (kAnswerPictureBytes + _sliceBytes - 1) ~/ _sliceBytes;
const kAnswerFileSlices = (kAnswerFileBytes + _sliceBytes - 1) ~/ _sliceBytes;

/// the words a media answer carries to the phone, beside kAnswerKept's
/// u, m, q and b
const kMediaKept = {
  'u', 'm', 'q', 'b', 'i', 'f', 'fn', 'mid', 'ci', 'ct', 'cr', 'al', //
  kFileSetWire, 'sv', 'gf', 'sc', 'st',
};

enum MediaKind { picture, file, sticker }

/// a picture, a file or a sticker as the phone sends it, or one slice of
/// it. [uid] the message's; [slice] the base64 of this piece (none for a
/// sticker); [index] and [total] its place, 0 of 1 for one whole
typedef OwnMedia = ({
  MediaKind kind,
  String uid,
  String caption,
  String? reply,
  int? burn,
  String? slice,
  int index,
  int total,
  String? fileName,
  AlbumTag? album,
  bool spoiler,
  bool gif,
  bool secure,
  String? sticker,
});

final _leafBad = RegExp(r'[/\\\x00-\x1f]');

/// [frame] read as a media answer; null for anything else
OwnMedia? ownMediaOf(String frame) {
  if (!frame.startsWith(kEnvelopePrefix)) return null;
  final Object? j;
  try {
    j = jsonDecode(frame.substring(kEnvelopePrefix.length));
  } catch (_) {
    return null;
  }
  if (j is! Map) return null;
  for (final k in j.keys) {
    if (!kMediaKept.contains(k) && !kAnswerDropped.contains(k)) return null;
  }
  final u = j['u'];
  if (u is! String || !_uidShape.hasMatch(u)) return null;
  final m = j['m'] ?? '';
  if (m is! String || m.length > 8192) return null;
  final q = j['q'];
  if (q != null && (q is! String || !_uidShape.hasMatch(q))) return null;
  final b = j['b'];
  if (b != null && !kAnswerBurns.contains(b)) return null;
  final img = j['i'], file = j['f'], st = j['st'];
  final bytesWords = [img, file].whereType<String>().length;
  if (bytesWords != [img, file].where((x) => x != null).length) return null;
  final sliced =
      j.containsKey('mid') || j.containsKey('ci') || j.containsKey('ct');
  if (st != null) {
    // a sticker is a word, never bytes, never slices, never an album
    if (bytesWords > 0 || sliced || j.containsKey('fn')) return null;
    if (j.containsKey('al') || j.containsKey(kFileSetWire)) return null;
    final w = StickerWire.parse(st);
    if (w == null) return null;
    return _media(MediaKind.sticker, u, m, q, b, sticker: w.value);
  }
  if (bytesWords != 1) return null;
  final fn = j['fn'];
  final isFile = file != null;
  if (isFile != (fn != null)) return null;
  if (fn != null) {
    if (fn is! String || fn.isEmpty || fn.length > 255) return null;
    if (_leafBad.hasMatch(fn) || fn == '.' || fn == '..') return null;
  }
  var index = 0, total = 1;
  if (sliced) {
    final mid = j['mid'], ci = j['ci'], ct = j['ct'];
    if (mid != u || ci is! int || ct is! int) return null;
    final most = isFile ? kAnswerFileSlices : kAnswerPictureSlices;
    if (ct < 1 || ct > most || ci < 0 || ci >= ct) return null;
    index = ci;
    total = ct;
  }
  final slice = (isFile ? file : img) as String;
  // a slice is at most 16384 characters of base64 (media_send.dart)
  if (slice.isEmpty || slice.length > 16384) return null;
  final cr = j['cr'];
  if (cr != null && cr != 1) return null;
  AlbumTag? album;
  for (final k in ['al', kFileSetWire]) {
    if (!j.containsKey(k)) continue;
    if (album != null) return null;
    album = AlbumTag.fromWire(j[k], files: k == kFileSetWire);
    if (album == null) return null;
  }
  for (final k in const ['sv', 'gf', 'sc']) {
    if (j.containsKey(k) && j[k] != 1) return null;
  }
  return (
    kind: isFile ? MediaKind.file : MediaKind.picture,
    uid: u,
    caption: m,
    reply: q as String?,
    burn: b as int?,
    slice: slice,
    index: index,
    total: total,
    fileName: fn as String?,
    album: album,
    spoiler: j['sv'] == 1,
    gif: j['gf'] == 1,
    secure: j['sc'] == 1,
    sticker: null,
  );
}

OwnMedia _media(
  MediaKind kind,
  String uid,
  String caption,
  Object? reply,
  Object? burn, {
  String? sticker,
}) => (
  kind: kind,
  uid: uid,
  caption: caption,
  reply: reply as String?,
  burn: burn as int?,
  slice: null,
  index: 0,
  total: 1,
  fileName: null,
  album: null,
  spoiler: false,
  gif: false,
  secure: false,
  sticker: sticker,
);
