// SPDX-License-Identifier: GPL-3.0-or-later
// what a linked device asks its phone to do for it ('oq', own_sync.dart):
// add someone, from the link or the @name the person gave. the phone alone
// adds, on its own keys, through the door a link pasted there goes through;
// the device hands over the text and nothing else, and hears one word back
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart' show sha256;

/// the kinds a device may ask: someone added, or whether its phone's list
/// still names it (a start check that cannot tell otherwise), a group
/// made, a group of mine renamed, people added to one. the phone makes
/// each itself, on its own keys, and the group comes back as all do
const kAskAdd = 'add';
const kAskStill = 'still';
const kAskNewGroup = 'newgroup';
const kAskGroupName = 'gname';
const kAskGroupAdd = 'gadd';
const kOwnAskKinds = {
  kAskAdd,
  kAskStill,
  kAskNewGroup,
  kAskGroupName,
  kAskGroupAdd,
};

/// the asks about groups
const kOwnGroupAsks = {kAskNewGroup, kAskGroupName, kAskGroupAdd};

/// the longest group name an ask carries
const kGroupAskNameMost = 200;

/// the most people one group ask names
const kGroupAskMembersMost = 64;

/// the most a link or a name may be, in characters: a card with its keys
/// is a few thousand
const kOwnAskTextMost = 8192;

/// how long an ask stands: one its phone gets later does nothing
const kOwnAskFor = Duration(days: 3);

/// how long a new group's ask stands: a group the person asked for
/// yesterday is still wanted, one from last week is not
const kOwnGroupAskFor = Duration(days: 1);

/// how long a rename or an add stands: a change made later than that may
/// undo what the person did on the phone meanwhile
const kOwnGroupChangeFor = Duration(minutes: 10);

/// how long an ask of [kind] stands
Duration ownAskLife(String kind) => switch (kind) {
  kAskNewGroup => kOwnGroupAskFor,
  kAskGroupName || kAskGroupAdd => kOwnGroupChangeFor,
  _ => kOwnAskFor,
};

/// how far ahead of the phone's clock an ask may be made
const kOwnAskAhead = Duration(minutes: 10);

/// the most people one computer has its phone add in an hour
const kOwnAsksAnHour = 10;

/// the most asks kept on the phone while the decoy is open
const kOwnAsksHeldMost = 16;

/// the most asks a device keeps waiting for its phone's word
const kOwnAsksWaitMost = 16;

/// the phone's word on an ask: added, already saved, a request sent that
/// waits for them, not a link, my own invite, a name nobody claimed, the
/// registry not reached, or anything else, which is done on the phone
const kAskOk = 'ok';
const kAskHave = 'have';
const kAskSent = 'sent';
const kAskBad = 'bad';
const kAskOwn = 'own';
const kAskNobody = 'nobody';
const kAskRegistry = 'reg';
const kAskOnPhone = 'phone';

/// a group ask that would put more people in the group than it holds
const kAskFull = 'full';
const kOwnAskOutcomes = {
  kAskFull,
  kAskOk,
  kAskHave,
  kAskSent,
  kAskBad,
  kAskOwn,
  kAskNobody,
  kAskRegistry,
  kAskOnPhone,
};

final _idShape = RegExp(r'^[0-9a-f]{32}$');

/// an ask: its id, what is asked, the text it is about, when it was made
typedef OwnAsk = ({String id, String kind, String text, int at});

/// a new ask's id
String newAskId([Random? random]) {
  final r = random ?? Random.secure();
  return [
    for (var i = 0; i < 16; i++)
      r.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
}

/// the uid an ask's frame carries: it names its kind, its id and its text,
/// so none of them is swapped under it
String ownAskUid(OwnAsk a) {
  final h = sha256.convert(utf8.encode('${a.kind}\n${a.id}\n${a.text}')).bytes;
  return 'oq:${[for (final b in h.take(16)) b.toRadixString(16).padLeft(2, '0')].join()}';
}

/// an ask as its frame carries it
Map<String, Object?> ownAskBody(OwnAsk a) => {
  'k': a.kind,
  'a': a.id,
  'l': a.text,
  't': a.at,
};

/// [oq] read as an ask under the uid [u]; null for anything else
OwnAsk? ownAskOf(Object? oq, String u) {
  if (oq is! Map) return null;
  for (final k in oq.keys) {
    if (!const {'k', 'a', 'l', 't'}.contains(k)) return null;
  }
  final k = oq['k'], a = oq['a'], l = oq['l'], t = oq['t'];
  if (k is! String || !kOwnAskKinds.contains(k)) return null;
  if (a is! String || !_idShape.hasMatch(a)) return null;
  if (l is! String || l.trim().isEmpty || l.length > kOwnAskTextMost) {
    return null;
  }
  if (t is! int || t <= 0) return null;
  final ask = (id: a, kind: k, text: l, at: t);
  return ownAskUid(ask) == u ? ask : null;
}

/// whether [a] still stands at [now]: made at most its kind's life ago
/// (ownAskLife), and not ahead of this clock
bool ownAskStands(OwnAsk a, int now) =>
    a.at <= now + kOwnAskAhead.inMilliseconds &&
    now - a.at <= ownAskLife(a.kind).inMilliseconds;

/// a group ask's text: the group it is about (none for a new one), its
/// name, the people
String ownGroupAskText({String? group, String? name, List<String>? members}) =>
    jsonEncode({'g': ?group, 'n': ?name?.trim(), 'm': ?members});

/// what a group ask [a] asks: the group (null for a new one), the name and
/// the people its kind carries. null for any other ask or shape
({String? group, String? name, List<String>? members})? ownGroupAskOf(
  OwnAsk a,
) {
  if (!kOwnGroupAsks.contains(a.kind)) return null;
  final Object? j;
  try {
    j = jsonDecode(a.text);
  } catch (_) {
    return null;
  }
  if (j is! Map) return null;
  final want = switch (a.kind) {
    kAskNewGroup => const {'n', 'm'},
    kAskGroupName => const {'g', 'n'},
    _ => const {'g', 'm'},
  };
  if (j.length != want.length || !j.keys.every(want.contains)) return null;
  final g = j['g'], n = j['n'], m = j['m'];
  if (want.contains('g') && (g is! String || g.isEmpty || g.length > 128)) {
    return null;
  }
  String? name;
  if (want.contains('n')) {
    if (n is! String) return null;
    name = n.trim();
    if (name.isEmpty || name.length > kGroupAskNameMost) return null;
  }
  List<String>? members;
  if (want.contains('m')) {
    if (m is! List || m.isEmpty || m.length > kGroupAskMembersMost) {
      return null;
    }
    members = [];
    for (final x in m) {
      if (x is! String || x.isEmpty || x.length > 128) return null;
      if (members.contains(x)) return null;
      members.add(x);
    }
  }
  return (group: g as String?, name: name, members: members);
}

/// the phone's word on an ask, as its op carries it: the ask's id, the
/// outcome, and who it is about when the phone says. null for anything else
({String id, String outcome, String? who})? ownAskedOf(Map<String, dynamic> a) {
  final id = a['a'], x = a['x'], h = a['h'];
  if (id is! String || !_idShape.hasMatch(id)) return null;
  if (x is! String || !kOwnAskOutcomes.contains(x)) return null;
  if (h != null && (h is! String || h.isEmpty || h.length > 128)) return null;
  return (id: id, outcome: x, who: h as String?);
}
