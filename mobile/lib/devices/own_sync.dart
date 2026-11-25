// SPDX-License-Identifier: GPL-3.0-or-later
// own-device sync: what one device of mine
// does reaches my others, on the own device sessions alone. 'oc' is a frame
// I sent, as sent, filed in its chat as mine; 'os' a state op (read, a
// burn clock lit, delete for me, clear, a contact's or a group's rows, a
// chat gone, my profile), each with a counter of its device's so a late
// one never undoes a newer; 'of' (phone only) a contact's frame that could
// not reach my devices; 'ob' a device's daily word after a person unlocked
// it; 'oa' (to the phone only) a device's answer in the developer's inbox,
// which the phone sends as its own; 'oq' (to the phone only) a device's ask
// to add someone (own_ask.dart), which the phone alone does. each is
// answered by a receipt and sent again until it comes. none is
// ever taken from a contact's session, from a hidden chat or in the decoy,
// and nothing here runs with the switch off
import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart' show sha256;
import 'package:sqflite_sqlcipher/sqflite.dart';

import '../device_sessions.dart' show kOwnDevices;
import '../message_envelope.dart' show kEnvelopePrefix;
import 'device_send.dart';
import 'device_state.dart';
import 'own_ask.dart';
import 'own_device_store.dart'
    show ownDeletesCounted, ownManyDeletes, ownPhoneFresh;

/// the own words
const kOwnWords = {'oc', 'os', 'of', 'ob', 'oa', 'oq'};

/// the most a frame inside an own copy or a forward may be, in characters:
/// a slice of a file is about 22k, and the copy's wrap must still fit the
/// largest seal
const kOwnFrameMost = 28 * 1024;

/// the most one state op may be, as json
const kOwnOpMost = 16 * 1024;

/// how often a linked device tells its phone it is in use
const kOwnBeatEvery = Duration(days: 1);

/// the most uids one delete or one lit op may name
const kOwnUidsMost = 256;

/// the state ops, and the order each is kept in: a 'st' op is a chat's
/// rows or its end, the newest of a device wins
const kOwnOps = {
  'read': 'read',
  'lit': '',
  'del': '',
  'clear': 'clear',
  'contact': 'st',
  'gone': 'st',
  'group': 'st',
  'ungroup': 'st',
  'profile': 'st',
  // the phone's word that it did not send an answer of a device's
  'answer': '',
  // the phone's word on a device's ask
  'asked': '',
  // a piece of a group's photo set on the phone, or its removal
  'gph': '',
};

/// the ops that end a chat on my other devices: kept until each device
/// answers or is removed, never let go for their age
const kOwnEndOps = {'gone', 'ungroup'};

/// whether a linked device's delete or clear of a whole chat, and its
/// block, reach the phone too. off: they stay on that device, and only the
/// phone's go to the others (a stolen computer cannot end chats on the
/// phone); single deletes and burn clocks go both ways either way
const kOwnChatEndsBothWays = false;

/// the ops a linked device may send its phone: never a contact or a group
/// it made up, never my profile
const kOwnOpsFromDevice = {
  'read',
  'lit',
  'del',
  'contact',
  if (kOwnChatEndsBothWays) ...['clear', 'gone'],
};

/// the ops of a linked device my phone passes on to my other devices
const kOwnPassOn = {'read', 'lit', 'del'};

/// a chat as own frames name it: 'p:' and a contact's kryfo id, or 'g:'
/// and a group's id
typedef OwnChat = ({String id, bool group});

String ownChatName(OwnChat c) => '${c.group ? 'g' : 'p'}:${c.id}';

/// note to self as own frames name it: each device's own notes, kept in
/// step with my others ('p:_notes_self_', a name no contact can have)
const OwnChat kOwnNotes = (id: '_notes_self_', group: false);

/// whether [c] is note to self
bool isOwnNotes(OwnChat c) => !c.group && c.id == kOwnNotes.id;

/// the ops a note to self takes: one note deleted, all of them cleared
const kOwnNoteOps = {'del', 'clear'};

final _chatShape = RegExp(r'^[pg]:[A-Za-z0-9_.:\-]{1,128}$');

/// the chat [c] names; null for anything else
OwnChat? ownChatOf(Object? c) {
  if (c is! String || !_chatShape.hasMatch(c)) return null;
  return (id: c.substring(2), group: c.startsWith('g:'));
}

/// whether an own frame [plain] (oc, os or of) is about [chat]: a hide
/// drops the ones still waiting unsealed (vault_life)
bool ownFrameNames(String plain, OwnChat chat) {
  if (!plain.startsWith(kEnvelopePrefix)) return false;
  final Object? j;
  try {
    j = jsonDecode(plain.substring(kEnvelopePrefix.length));
  } catch (_) {
    return false;
  }
  if (j is! Map) return false;
  final name = ownChatName(chat);
  for (final k in const ['oc', 'os']) {
    final b = j[k];
    if (b is Map && b['c'] == name) return true;
  }
  final of = j['of'];
  if (of is! Map || of['f'] is! String) return false;
  final f = of['f'] as String;
  Object? g;
  if (f.startsWith(kEnvelopePrefix)) {
    try {
      final b = jsonDecode(f.substring(kEnvelopePrefix.length));
      if (b is Map) g = b['g'];
    } catch (_) {}
  }
  final inGroup = g is String && g.isNotEmpty;
  return chat.group ? g == chat.id : !inGroup && of['h'] == chat.id;
}

/// the note an own copy [plain] carries: its uid (a sliced one's media id),
/// null for any other own frame. a note gone here drops the copies of it
/// still waiting unsealed (notes_own_app.dart)
String? ownNoteUidOf(String plain) {
  Object? body(String s) {
    if (!s.startsWith(kEnvelopePrefix)) return null;
    try {
      return jsonDecode(s.substring(kEnvelopePrefix.length));
    } catch (_) {
      return null;
    }
  }

  final j = body(plain);
  if (j is! Map) return null;
  final oc = j['oc'];
  if (oc is! Map || oc['c'] != ownChatName(kOwnNotes)) return null;
  final f = oc['f'];
  final b = f is String ? body(f) : null;
  if (b is! Map) return null;
  // an edit's copy is of the note it changes
  final ed = b['ed'];
  final u = ed is Map ? ed['u'] : b['mid'] ?? b['u'];
  return u is String && u.isNotEmpty ? u : null;
}

/// the messages a frame [frame] carries or speaks of: its uid, a sliced
/// one's media id, and the uid an edit, a reaction, a pin, a vote or a poll
/// close names. a take-back names none: it still has to go
Set<String> frameMessageUids(String frame) {
  if (!frame.startsWith(kEnvelopePrefix)) return const {};
  final Object? b;
  try {
    b = jsonDecode(frame.substring(kEnvelopePrefix.length));
  } catch (_) {
    return const {};
  }
  if (b is! Map || b.containsKey('un')) return const {};
  return {
    for (final v in [
      b['u'],
      b['mid'],
      for (final k in const ['ed', 'r', 'pn', 'vt', 'pc'])
        if (b[k] is Map) (b[k] as Map)['u'],
    ])
      if (v is String && v.isNotEmpty) v,
  };
}

/// the chat an own copy, a passed-on frame or an answer [plain] (oc, of
/// or oa) is of, as ownChatName names it, and the messages it carries or
/// speaks of; whether it is a linked device's group copy its phone passes
/// on to members (n).
/// null for any other own frame: an op, a beat, a receipt
({String chat, Set<String> uids, bool passOn})? ownFrameMessages(String plain) {
  if (!plain.startsWith(kEnvelopePrefix)) return null;
  final Object? j;
  try {
    j = jsonDecode(plain.substring(kEnvelopePrefix.length));
  } catch (_) {
    return null;
  }
  if (j is! Map) return null;
  final oc = j['oc'];
  if (oc is Map && oc['c'] is String && oc['f'] is String) {
    final n = oc['n'];
    return (
      chat: oc['c'] as String,
      uids: frameMessageUids(oc['f'] as String),
      passOn: n is List && n.isNotEmpty,
    );
  }
  final of = j['of'];
  if (of is Map && of['h'] is String && of['f'] is String) {
    final f = of['f'] as String;
    Object? g;
    if (f.startsWith(kEnvelopePrefix)) {
      try {
        final b = jsonDecode(f.substring(kEnvelopePrefix.length));
        if (b is Map) g = b['g'];
      } catch (_) {}
    }
    final chat = g is String && g.isNotEmpty
        ? ownChatName((id: g, group: true))
        : ownChatName((id: of['h'] as String, group: false));
    return (chat: chat, uids: frameMessageUids(f), passOn: false);
  }
  // an answer handed to my phone, still waiting here
  final oa = j['oa'];
  if (oa is Map && oa['c'] is String && oa['f'] is String) {
    return (
      chat: oa['c'] as String,
      uids: frameMessageUids(oa['f'] as String),
      passOn: false,
    );
  }
  return null;
}

/// whether a frame [plain] waiting for a contact's device is of group
/// [groupId]: a hide drops the ones still unsealed (vault_life)
bool frameOfGroup(String plain, String groupId) {
  if (!plain.startsWith(kEnvelopePrefix)) return false;
  try {
    final j = jsonDecode(plain.substring(kEnvelopePrefix.length));
    return j is Map && j['g'] == groupId;
  } catch (_) {
    return false;
  }
}

/// what the person did on a chat here, told by the session (session.dart)
/// for my other devices: set by the app once own sync runs
void Function(String kind, OwnChat chat, Map<String, Object?> a)? ownNoted;

/// a device of mine on identity [ident]: its id and key on my list
typedef OwnPeer = ({int id, String key, int reg});

/// what the app does with an own frame. each answers whether it took it;
/// one it did not take (a chat not here, hidden or with screenshots
/// blocked) is still answered, and never comes again
abstract class OwnApply {
  /// a frame I sent from another device, filed in [chat] as mine. in a
  /// group, [notReached] are the members that device could not reach: the
  /// phone passes it on to them
  Future<bool> copy(
    int ident,
    OwnChat chat,
    String frame, {
    List<String> notReached,
  });

  /// a frame [sender] sent my phone, that could not reach my devices.
  /// [inbox]: the chat's place in the developer's inbox there
  Future<bool> forward(
    int ident,
    String sender,
    String frame,
    int came, {
    Map<String, dynamic>? inbox,
  });

  /// a state op of another device of mine
  Future<bool> op(
    int ident,
    OwnChat? chat,
    String kind,
    Map<String, dynamic> a,
  );

  /// my device [device] said it is in use, at [at] by this clock
  Future<void> heard(int ident, int device, String key, int at);

  /// on my phone: [from]'s answer [frame] in [chat] of the developer's
  /// inbox, for my phone to send as its own
  Future<bool> answer(int ident, OwnPeer from, OwnChat chat, String frame);

  /// on my phone: [from] asks for someone to be added
  Future<bool> ask(int ident, OwnPeer from, OwnAsk ask);
}

class OwnSync {
  OwnSync({
    required this.state,
    required this.db,
    required this.send,
    required this.me,
    required this.apply,
    int Function()? clock,
  }) : _clock = clock ?? (() => DateTime.now().millisecondsSinceEpoch);

  final DeviceState state;

  /// the everyday container: my list, the counters, the order kept
  final Future<Database> Function() db;
  final DeviceSend send;

  /// this device on my identity [ident]
  final Future<DevMe?> Function(int ident) me;
  final OwnApply apply;
  final int Function() _clock;

  /// my other devices on [ident]'s list, as the engine holds it
  Future<List<OwnPeer>> others(int ident) async {
    final m = await me(ident);
    if (m == null) return const [];
    final Map<String, dynamic> j;
    try {
      j = await state.call(await db(), 'current', {'ident': ident});
    } on DevRefused {
      return const [];
    }
    // a linked device that has not heard its phone lately: the phone alone
    final fresh = m.device == 1 || await ownPhoneFresh(await db(), _clock());
    return [
      for (final e in (j['devices'] as List? ?? const []))
        if (e is Map && e['id'] is int && e['key'] is String)
          if (e['id'] != m.device && (fresh || e['id'] == 1))
            (
              id: e['id'] as int,
              key: e['key'] as String,
              reg: (e['reg'] as num?)?.toInt() ?? 0,
            ),
    ];
  }

  // ---- sending ----

  /// a state op to every other device of mine. false when there is none.
  /// [only]: to that device of mine alone, when it is still on my list
  Future<bool> op(
    int ident,
    String kind,
    OwnChat? chat,
    Map<String, Object?> a, {
    OwnPeer? only,
    OwnPeer? except,
  }) async {
    if (!linkedDevicesOn || !kOwnOps.containsKey(kind)) return false;
    final m = await me(ident);
    if (m == null) return false;
    if (m.device != 1 && !kOwnOpsFromDevice.contains(kind)) return false;
    final to = [
      for (final p in await others(ident))
        if ((only == null || (p.id == only.id && p.key == only.key)) &&
            (except == null || p.id != except.id || p.key != except.key))
          p,
    ];
    if (to.isEmpty) return false;
    final n = await _next(ident);
    final body = {
      'n': n,
      'k': kind,
      if (chat != null) 'c': ownChatName(chat),
      ...a,
    };
    if (jsonEncode(body).length > kOwnOpMost) return false;
    final frame =
        '$kEnvelopePrefix${jsonEncode({'u': 'os:${m.device}:$n', 'os': body})}';
    await _toAll(m, to, frame, keep: kOwnEndOps.contains(kind));
    return true;
  }

  /// my own [frame] in [chat], to every other device of mine: one copy of
  /// a group's frame, whichever members it went to. [notReached], in a
  /// group, the members this device could not reach. [only]: to that
  /// device of mine alone, when it is still on my list
  Future<bool> copy(
    int ident,
    OwnChat chat,
    String frame, {
    List<String> notReached = const [],
    OwnPeer? only,
  }) async {
    if (!linkedDevicesOn || frame.length > kOwnFrameMost) return false;
    final m = await me(ident);
    if (m == null) return false;
    final to = [
      for (final p in await others(ident))
        if (only == null || (p.id == only.id && p.key == only.key)) p,
    ];
    if (to.isEmpty) return false;
    final oc = {
      'i': ident,
      'c': ownChatName(chat),
      'f': frame,
      if (chat.group && notReached.isNotEmpty) 'n': notReached,
    };
    await _toAll(
      m,
      to,
      '$kEnvelopePrefix${jsonEncode({'u': 'oc:${_hash(frame)}', 'oc': oc})}',
    );
    return true;
  }

  /// [frame] from [sender], which my phone took at [came], to each of my
  /// linked devices: phone only. [inbox]: its chat's place in the
  /// developer's inbox, so a device files it before it lands
  Future<bool> forward(
    int ident,
    String sender,
    String frame,
    int came, {
    Map<String, Object?>? inbox,
  }) async {
    if (!linkedDevicesOn || frame.length > kOwnFrameMost) return false;
    final m = await me(ident);
    if (m == null || m.device != 1) return false;
    final to = await others(ident);
    if (to.isEmpty) return false;
    await _toAll(
      m,
      to,
      '$kEnvelopePrefix${jsonEncode({
        'u': 'of:${_hash('$sender\n$frame')}',
        'of': {'h': sender, 't': came, 'f': frame, 'sp': ?inbox},
      })}',
    );
    return true;
  }

  /// a linked device's [frame] in [chat] to its phone, which sends it as
  /// its own (the developer's inbox): device only, to the phone alone
  Future<bool> answer(int ident, OwnChat chat, String frame) async {
    if (!linkedDevicesOn || chat.group || frame.length > kOwnFrameMost) {
      return false;
    }
    final m = await me(ident);
    if (m == null || m.device == 1) return false;
    final phone = [
      for (final p in await others(ident))
        if (p.id == 1) p,
    ];
    if (phone.isEmpty) return false;
    final c = ownChatName(chat);
    await _toAll(
      m,
      phone,
      '$kEnvelopePrefix${jsonEncode({
        'u': 'oa:${_hash('$c\n$frame')}',
        'oa': {'c': c, 'f': frame},
      })}',
    );
    return true;
  }

  /// a linked device's ask to its phone: device only, to the phone alone,
  /// and only when the engine says this device may ask (on my list with
  /// its phone, nothing held)
  Future<bool> ask(int ident, OwnAsk ask) async {
    if (!linkedDevicesOn ||
        !kOwnAskKinds.contains(ask.kind) ||
        ask.text.trim().isEmpty ||
        ask.text.length > kOwnAskTextMost) {
      return false;
    }
    final m = await me(ident);
    if (m == null || m.device == 1) return false;
    final Map<String, dynamic> j;
    try {
      j = await state.call(await db(), 'own_ask', {'ident': ident});
    } on DevRefused {
      return false;
    }
    final asked = [
      for (final e in (j['devices'] as List? ?? const []))
        if (e is Map && e['id'] == 1 && e['key'] is String) e['key'] as String,
    ];
    // the phone as my list names it, and as the engine does
    final phone = [
      for (final p in await others(ident))
        if (p.id == 1 && asked.contains(p.key)) p,
    ];
    if (phone.isEmpty) return false;
    await _toAll(
      m,
      phone,
      '$kEnvelopePrefix${jsonEncode({'u': ownAskUid(ask), 'oq': ownAskBody(ask)})}',
    );
    return true;
  }

  /// on my phone: whether [from] is a device whose ask it answers, by the
  /// engine's word: on my signed list, on that key, not one being removed
  Future<bool> asker(int ident, OwnPeer from) async {
    if (!linkedDevicesOn) return false;
    final m = await me(ident);
    if (m == null || m.device != 1 || from.id == 1) return false;
    try {
      await state.call(await db(), 'own_asked', {
        'ident': ident,
        'device': from.id,
        'key': from.key,
      });
      return true;
    } on DevRefused {
      return false;
    }
  }

  /// a linked device's word to its phone that a person uses it: at most
  /// once a [kOwnBeatEvery], after an unlock, or now when [now] (its first
  /// start on a version that shows the developer's inbox, [mark] telling
  /// such words of one day apart). it says the device takes the inbox's
  /// waiting chats, and that it asks its phone to add people. true when
  /// one went
  Future<bool> beat(int ident, {bool now = false, String mark = 'n'}) async {
    if (!linkedDevicesOn) return false;
    final m = await me(ident);
    if (m == null || m.device == 1) return false;
    final d = await db();
    final at = _clock();
    final last = int.tryParse(await _meta(d, 'own_beat:$ident') ?? '') ?? 0;
    if (!now && last <= at && at - last < kOwnBeatEvery.inMilliseconds) {
      return false;
    }
    final phone = [
      for (final p in await others(ident))
        if (p.id == 1) p,
    ];
    if (phone.isEmpty) return false;
    await _putMeta(d, 'own_beat:$ident', '$at');
    final day = at ~/ Duration.millisecondsPerDay;
    await _toAll(
      m,
      phone,
      '$kEnvelopePrefix${jsonEncode({
        'u': 'ob:${m.device}:$day${now ? ':$mark' : ''}',
        'ob': {'t': at, 'in': 1, 'aq': 1},
      })}',
    );
    return true;
  }

  Future<void> _toAll(
    DevMe m,
    List<OwnPeer> to,
    String frame, {
    bool keep = false,
  }) async {
    for (final p in to) {
      await send.toOne(
        ident: m.ident,
        identity: devHex(m.identity),
        device: p.id,
        addr: kOwnDevices,
        pin: p.key,
        reg: p.reg,
        frame: frame,
        own: true,
        receipt: true,
        keep: keep,
      );
    }
  }

  /// on my phone: whether every other device of mine on [ident] said it
  /// shows the developer's inbox. an older one would show a waiting chat
  /// as a request
  Future<bool> devicesTakeInbox(int ident) async {
    final d = await db();
    for (final p in await others(ident)) {
      if (await _meta(d, _inboxMeta(ident, p)) != '1') return false;
    }
    return true;
  }

  String _inboxMeta(int ident, OwnPeer p) =>
      'own_inbox_dev:$ident/${p.id}/${p.key}';

  /// on my phone: whether my device [p] said it asks its phone to add
  /// people (a version that does)
  Future<bool> deviceAsks(int ident, OwnPeer p) async =>
      await _meta(await db(), ownAsksDevMeta(ident, p.id, p.key)) == '1';

  String _asksMeta(int ident, OwnPeer p) => ownAsksDevMeta(ident, p.id, p.key);

  // ---- taking ----

  /// the own words of a frame from my device [from] on its own session
  /// (device_receive.dart's own door): taken, answered, and each kept in
  /// order. a receipt of mine back ends that copy
  Future<void> take(DevMe m, OwnPeer from, Map<String, dynamic> j) async {
    if (!linkedDevicesOn) return;
    final dr = j['dr'];
    if (dr is String && _ownUid(dr)) {
      await send.receipt(m.ident, devHex(m.identity), from.id, dr);
    }
    final u = j['u'];
    if (u is! String || !_ownUid(u)) return;
    try {
      await _taken(m, from, u, j);
    } finally {
      // answered even when it was not taken, so it never comes again
      await send.toOne(
        ident: m.ident,
        identity: devHex(m.identity),
        device: from.id,
        addr: kOwnDevices,
        pin: from.key,
        reg: from.reg,
        frame: '$kEnvelopePrefix${jsonEncode({'dr': u})}',
        own: true,
      );
    }
  }

  Future<bool> _taken(
    DevMe m,
    OwnPeer from,
    String u,
    Map<String, dynamic> j,
  ) async {
    final oc = j['oc'];
    if (oc is Map && u.startsWith('oc:')) {
      final chat = ownChatOf(oc['c']);
      final f = oc['f'];
      if (chat == null || f is! String || f.length > kOwnFrameMost) {
        return false;
      }
      if (!f.startsWith(kEnvelopePrefix) || 'oc:${_hash(f)}' != u) return false;
      final n = oc['n'];
      return apply.copy(
        m.ident,
        chat,
        f,
        notReached: [
          if (chat.group && n is List)
            for (final x in n.take(1024))
              if (x is String && x.length <= 128) x,
        ],
      );
    }
    final of = j['of'];
    if (of is Map && u.startsWith('of:')) {
      // only my phone passes a contact's frames on
      if (from.id != 1 || m.device == 1) return false;
      final h = of['h'], f = of['f'], t = of['t'];
      if (h is! String || h.isEmpty || h.length > 128) return false;
      if (f is! String || f.length > kOwnFrameMost) return false;
      if (!f.startsWith(kEnvelopePrefix) || 'of:${_hash('$h\n$f')}' != u) {
        return false;
      }
      final now = _clock();
      final came = t is int && t > 0 && t <= now ? t : now;
      final sp = of['sp'];
      return apply.forward(
        m.ident,
        h,
        f,
        came,
        inbox: sp is Map ? sp.cast<String, dynamic>() : null,
      );
    }
    final os = j['os'];
    if (os is Map && u.startsWith('os:')) {
      if (jsonEncode(os).length > kOwnOpMost) return false;
      final k = os['k'], n = os['n'];
      if (k is! String || n is! int || !kOwnOps.containsKey(k)) return false;
      if (u != 'os:${from.id}:$n') return false;
      // a linked device asks its phone only what a device may
      if (m.device == 1 && !kOwnOpsFromDevice.contains(k)) return false;
      // and a device takes state from its phone alone
      if (m.device != 1 && from.id != 1) return false;
      final chat = ownChatOf(os['c']);
      if (os.containsKey('c') && chat == null) return false;
      final order = kOwnOps[k]!;
      if (order.isNotEmpty &&
          !await _inOrder(
            m,
            from,
            chat == null ? '-' : ownChatName(chat),
            order,
            n,
          )) {
        return false;
      }
      // a device deletes on my phone only so much an hour: past it the
      // phone keeps its rows, passes nothing on, and says so
      if (k == 'del' && m.device == 1) {
        final u = os['u'];
        final n = u is List ? min(u.length, kOwnUidsMost) : 0;
        final d = await db();
        final at = _clock();
        if (!await ownDeletesCounted(d, (id: from.id, key: from.key), n, at)) {
          await ownManyDeletes(d, m.ident, (id: from.id, key: from.key), at);
          return false;
        }
      }
      final took = await apply.op(m.ident, chat, k, os.cast<String, dynamic>());
      // my phone passes a device's read, burn clock or delete on to my
      // other devices: they take state from the phone alone. in the decoy
      // the rows wait in dev_out until the everyday side opens
      if (took && m.device == 1 && kOwnPassOn.contains(k)) {
        final a = <String, Object?>{
          for (final e in os.entries)
            if (e.key != 'n' && e.key != 'k' && e.key != 'c')
              e.key as String: e.value,
        };
        await op(m.ident, k, chat, a, except: from);
      }
      return took;
    }
    final oa = j['oa'];
    if (oa is Map && u.startsWith('oa:')) {
      // only my phone sends a device's answer, and only a device hands one
      if (m.device != 1 || from.id == 1) return false;
      final chat = ownChatOf(oa['c']);
      final f = oa['f'];
      if (chat == null || chat.group) return false;
      if (f is! String || f.length > kOwnFrameMost) return false;
      if (!f.startsWith(kEnvelopePrefix) ||
          'oa:${_hash('${oa['c']}\n$f')}' != u) {
        return false;
      }
      return apply.answer(m.ident, from, chat, f);
    }
    final oq = j['oq'];
    if (oq is Map && u.startsWith('oq:')) {
      // only my phone adds, and only a device asks
      if (m.device != 1 || from.id == 1) return false;
      final ask = ownAskOf(oq, u);
      if (ask == null) return false;
      // a device my list no longer names, or names on another key, asks
      // nothing
      if (!await asker(m.ident, from)) return false;
      return apply.ask(m.ident, from, ask);
    }
    final ob = j['ob'];
    if (ob is Map && u.startsWith('ob:')) {
      if (m.device != 1 || from.id == 1) return false;
      // a device that shows the developer's inbox says so
      if (ob['in'] == 1) {
        await _putMeta(await db(), _inboxMeta(m.ident, from), '1');
      }
      // and one that asks its phone to add people
      if (ob['aq'] == 1) {
        await _putMeta(await db(), _asksMeta(m.ident, from), '1');
      }
      await apply.heard(m.ident, from.id, from.key, _clock());
      return true;
    }
    return false;
  }

  // a state op of [from]'s, newer than the last one of its kind it sent
  // for [chat]: kept in frame_order under the device's key, so a new key on
  // the id starts again and a late copy never undoes a newer op
  Future<bool> _inOrder(
    DevMe m,
    OwnPeer from,
    String chat,
    String order,
    int n,
  ) async {
    final d = await db();
    final sender = 'own:${m.ident}/${from.id}/${from.key}';
    final key = 'os:$chat';
    return d.transaction((t) async {
      final r = await t.query(
        'frame_order',
        columns: ['w'],
        where: 'msg_uid = ? AND sender = ? AND kind = ?',
        whereArgs: [key, sender, order],
        limit: 1,
      );
      if (r.isNotEmpty && (r.first['w'] as int) >= n) return false;
      await t.insert('frame_order', {
        'msg_uid': key,
        'sender': sender,
        'kind': order,
        'w': n,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return true;
    });
  }

  // this device's next op counter on [ident], kept before the op goes:
  // never one twice, also across a restart
  Future<int> _next(int ident) async {
    final d = await db();
    return d.transaction((t) async {
      final k = 'own_n:$ident';
      final n = (int.tryParse(await _meta(t, k) ?? '') ?? 0) + 1;
      await _putMeta(t, k, '$n');
      return n;
    });
  }
}

bool _ownUid(String u) =>
    u.length <= 96 &&
    (u.startsWith('oc:') ||
        u.startsWith('os:') ||
        u.startsWith('of:') ||
        u.startsWith('ob:') ||
        u.startsWith('oa:') ||
        u.startsWith('oq:'));

/// on my phone, signal_meta: '1' once my device [id] on [key] said it asks
/// its phone to add people
String ownAsksDevMeta(int ident, int id, String key) =>
    'own_asks_dev:$ident/$id/$key';

/// the hash an own frame's uid carries
String ownHash(String s) =>
    devHex(sha256.convert(utf8.encode(s)).bytes.sublist(0, 16));

String _hash(String s) => ownHash(s);

Future<String?> _meta(DatabaseExecutor d, String k) async {
  final r = await d.query(
    'signal_meta',
    columns: ['v'],
    where: 'k = ?',
    whereArgs: [k],
    limit: 1,
  );
  return r.isEmpty ? null : r.first['v'] as String?;
}

Future<void> _putMeta(DatabaseExecutor d, String k, String v) => d.insert(
  'signal_meta',
  {'k': k, 'v': v},
  conflictAlgorithm: ConflictAlgorithm.replace,
);

/// a chat's rows as an own op carries them, for the digest that tells
/// whether they moved
String ownDigest(Object? rows) =>
    devHex(sha256.convert(utf8.encode(jsonEncode(rows))).bytes.sublist(0, 16));
