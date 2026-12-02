// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer's start check in the app (link_check.dart): held from
// the moment its role is read, before the home paints, until its phone's
// pair was read to the bottom and opened. the chats show meanwhile, what
// is sent waits. a removal found wipes it, a list that still names it
// lets everything held go. on a phone nothing here runs

part of '../main.dart';

// a removal taken: nothing more leaves while the wipe runs
bool _linkRemoved = false;

// the device state loaded (or failed to): the check reads nothing before
bool _devicesBooted = false;

bool _linkCheckRunning = false;

// the relay polls a drain waits on, each completed once its pass is done
final _afterPoll = <Completer<void>>[];

/// nothing of this linked computer leaves: its start check is not done,
/// or its phone removed it
bool get linkSendsHeld => linkCheck.value != null || _linkRemoved;

// the engine's own hold: what it sends again by itself goes nowhere either
@visibleForTesting
void Function(bool on) engineSendHold = (on) => engine.sendHold(on);

// a removal taken: held here and in the engine, for good
void _linkRemovedNow() {
  _linkRemoved = true;
  engineSendHold(true);
}

// the check that runs now, for the banner's retry
LinkCheck? _linkCheckNow;

// this start's asks of my phone, by id, and whether it said yes to one
final _stillAsks = <String>{};
bool _phoneSaidStill = false;
PhoneAsker<DevLast>? _stillAsker;

// my phone's pair not walked since this, while the check runs
DateTime? _pairUnwalkedSince;
DateTime? _pairListenedAt;
DateTime? _rebootedAt;

// the gate as last traced, so a trace line comes only when it moves
String? _gateSaid;

/// a pair not walked this long is listened on again
const kLinkListenAgain = Duration(minutes: 5);

@visibleForTesting
void linkCheckResetForTest() {
  linkCheck.value = null;
  _linkRemoved = false;
  _devicesBooted = false;
  _linkCheckRunning = false;
  _afterPoll.clear();
  _linkCheckNow = null;
  _stillAsks.clear();
  _phoneSaidStill = false;
  _stillAsker = null;
  _pairUnwalkedSince = null;
  _pairListenedAt = null;
  _rebootedAt = null;
  _gateSaid = null;
}

/// the banner's retry: checking again from the start, the phone's pair
/// listened on again and the phone asked again at once
void linkCheckRetry() {
  final c = _linkCheckNow;
  if (c == null || linkCheck.value == null) return;
  _stillAsker?.retry();
  _rebootedAt = null;
  _pairListenedAt = null;
  _pairUnwalkedSince = DateTime.fromMillisecondsSinceEpoch(0);
  _gateTrace('retry');
  c.retry();
  // the history copy waits out its own gap no longer either
  deviceCopyWake();
}

/// my phone's word on an ask of this start: true when it was one. a yes
/// counts once the list held here is as new as the one the phone named
Future<bool> _stillAnswered(String id, String outcome, String? who) async {
  if (!_stillAsks.contains(id)) return false;
  if (outcome != kAskOk) {
    _gateTrace('phone said $outcome');
    return true;
  }
  final named = who != null && who.startsWith('v')
      ? int.tryParse(who.substring(1))
      : null;
  final held = await ownListVersion(await live.open(), kMainIdent);
  if (named == null || held == null || held < named) {
    _gateTrace('phone said yes, its list is newer');
    return true;
  }
  _phoneSaidStill = true;
  _stillAsker?.answered = true;
  _gateTrace('phone said yes');
  return true;
}

// a step of the check into the desktop trace (KRYFO_TRACE=1), once each
// time it changes: no message, key or address, only the gate
void _gateTrace(String gate) {
  if (gate == _gateSaid) return;
  _gateSaid = gate;
  desk_trace.trace('link check: $gate');
}

@visibleForTesting
Future<bool> stillAnsweredForTest(String id, String outcome, [String? who]) =>
    _stillAnswered(id, outcome, who);

@visibleForTesting
Set<String> get stillAsksForTest => _stillAsks;

@visibleForTesting
bool get phoneSaidStillForTest => _phoneSaidStill;

@visibleForTesting
set devicesBootedForTest(bool on) => _devicesBooted = on;

@visibleForTesting
bool get linkRemovedForTest => _linkRemoved;

/// a linked device's end, as a removal or its own check brings it
@visibleForTesting
Future<void> linkedEndsForTest(LinkedEnd why) => _linkedEnds(why);

/// the role read as the boot starts, before the home paints: a linked
/// computer is held from here on, and its check starts
Future<void> _linkHoldAtStart() async {
  if (!linkedDevicesOn) return;
  try {
    _linkedRole = await linkedRoleOf(await live.open());
  } catch (e) {
    // read again before tor and by the device state; checked from there
    dlog('linked: role not read at the start (${e.runtimeType})');
    return;
  }
  _linkCheckStart();
  // who it is in its groups, before any chat shows
  await _ownPhoneIdRead();
}

// the check, once per process, on a linked computer only
void _linkCheckStart() {
  if (!linkedRole || _linkCheckRunning) return;
  _linkCheckRunning = true;
  linkCheck.value ??= LinkCheckStage.checking;
  engineSendHold(true);
  final c = _linkCheckNow = _linkCheckOf();
  unawaited(c.run());
}

LinkCheck _linkCheckOf() => LinkCheck(
  stage: linkCheck,
  standing: () async => _devicesBooted ? await _linkedStanding() : null,
  caught: _phonePairCaught,
  drained: _relayDrained,
  removed: _linkedEnds,
  confirmed: () {
    dlog('linked: still on my phone\'s list');
    _gateTrace(_phoneSaidStill ? 'confirmed by the phone' : 'confirmed');
    if (!_linkRemoved) engineSendHold(false);
    appState._resumeEveryday();
    appState.notifyListeners();
  },
  over: () => haloWiping || deviceUnlinked.value != null,
  online: () => appState.online,
  routeUp: () => appState.linkUp,
  vouched: () async => _phoneSaidStill,
  heal: _linkHeal,
);

// a turn that could not tell: a device state that did not load is loaded
// again, my phone's pair not walked for a while is listened on again, and
// my phone is asked whether its list still names this computer. each keeps
// its own pace; this runs every such turn
Future<void> _linkHeal() async {
  if (!linkedRole || _linkRemoved || haloWiping) return;
  if (!_devicesBooted) {
    _gateTrace('devices not loaded yet');
    return;
  }
  if (_deviceReceive == null || _deviceSend == null) {
    final now = DateTime.now();
    final at = _rebootedAt;
    if (at != null && now.difference(at) < kLinkHealEvery) return;
    _rebootedAt = now;
    _gateTrace('device state again');
    await bootDevices();
    return;
  }
  await _listenPairAgain();
  final asker = _stillAsker ??= PhoneAsker<DevLast>(
    seal: _sealStill,
    hand: (last) async {
      final send = _deviceSend;
      if (send == null) return false;
      final went = await send.handLast(kMainIdent, last, via: _CheckAskWire());
      _gateTrace(went ? 'phone asked' : 'ask not taken');
      return went;
    },
    routeUp: () => appState.linkUp,
  );
  await asker.tick();
}

Future<void> _listenPairAgain() async {
  final args = await _phonePairArgs();
  final now = DateTime.now();
  final unwalked = [
    for (final a in args)
      if (engine.addrCaught(kMainIdent, a) != '1') a,
  ];
  if (unwalked.isEmpty) {
    _pairUnwalkedSince = null;
    return;
  }
  final since = _pairUnwalkedSince ??= now;
  final last = _pairListenedAt ?? since;
  if (now.difference(last) < kLinkListenAgain) return;
  _pairListenedAt = now;
  _gateTrace('pair listened again (${unwalked.length})');
  for (final a in unwalked) {
    engine.deviceListenBg(kMainIdent, a);
  }
}

// a new ask, sealed on my phone's session: a fresh id each time, as the
// phone answers an id once
Future<DevLast?> _sealStill() async {
  final send = _deviceSend, ds = _deviceState;
  if (send == null || ds == null) return null;
  final ask = (id: newAskId(), kind: kAskStill, text: '-', at: askClock());
  final last = await _sealToPhone(
    send,
    ds,
    '$kEnvelopePrefix${jsonEncode({'u': ownAskUid(ask), 'oq': ownAskBody(ask)})}',
  );
  if (last != null) _stillAsks.add(ask.id);
  return last;
}

/// the check as the app runs it, for a test's stand-ins
@visibleForTesting
LinkCheck linkCheckForTest({
  Future<LinkCaught> Function()? caught,
  Future<bool> Function()? drained,
  DateTime Function()? clock,
  Future<void> Function(Duration)? wait,
  bool Function()? online,
  bool Function()? routeUp,
}) {
  final c = _linkCheckOf();
  return LinkCheck(
    stage: c.stage,
    standing: c.standing,
    caught: caught ?? c.caught,
    drained: drained ?? c.drained,
    removed: c.removed,
    confirmed: c.confirmed,
    over: c.over,
    online: online ?? c.online,
    routeUp: routeUp ?? c.routeUp,
    clock: clock,
    wait: wait,
  );
}

// the pair my phone writes to this device on: its opener address, which
// its last word to a removed device may take, and the seeded one when a
// seed is held. listenAll listens on the same
Future<List<String>> _phonePairArgs() async {
  final m = await _devMeOf(kMainIdent);
  if (m == null || m.device == 1) return const [];
  final identity = devHex(m.identity);
  final pair = '${identity.substring(2)}/1/${m.device}';
  final s = await (await live.open()).query(
    'pairs',
    columns: ['seed'],
    where: 'ident = ? AND peer = ? AND their_device = 1 AND my_device = ?',
    whereArgs: [kMainIdent, identity, m.device],
    limit: 1,
  );
  final seed = s.isEmpty ? null : s.first['seed'];
  return [
    pair,
    if (seed is List<int> && seed.length == 32) '$pair.${devHex(seed)}',
  ];
}

Future<LinkCaught> _phonePairCaught() async {
  if (!_devicesBooted || _deviceReceive == null) return LinkCaught.none;
  final args = await _phonePairArgs();
  // the device state is in but names no pair: the check cannot tell, and
  // says so
  if (args.isEmpty) throw StateError('no phone pair');
  final got = [for (final a in args) engine.addrCaught(kMainIdent, a)];
  _gateTrace(
    'pair ${[for (final g in got) g.startsWith('error') ? 'error' : g].join('/')}',
  );
  // the engine cannot name the pair: said, and tried again
  final err = got.where((g) => g.startsWith('error')).firstOrNull;
  if (err != null) throw StateError('pair: $err');
  if (got.every((g) => g == '1')) return LinkCaught.all;
  if (got.every((g) => g == '1' || g == 'p')) return LinkCaught.some;
  return LinkCaught.none;
}

// two full passes of the relay poll that began after this: the first
// takes what the walk left in the inbox, the second what a walk still
// ending held back a moment longer
Future<bool> _relayDrained() async {
  for (var i = 0; i < 2; i++) {
    final c = Completer<void>();
    _afterPoll.add(c);
    try {
      await c.future.timeout(const Duration(seconds: 15));
    } on TimeoutException {
      _afterPoll.remove(c);
      _gateTrace('relay poll late');
      return false;
    }
  }
  return true;
}

// a relay poll begins: the drains waiting on it
List<Completer<void>> _pollBegins() {
  final w = [..._afterPoll];
  _afterPoll.clear();
  return w;
}

void _pollEnds(List<Completer<void>> w) {
  for (final c in w) {
    if (!c.isCompleted) c.complete();
  }
}

/// a test's relay poll pass
@visibleForTesting
void relayPollPassForTest() => _pollEnds(_pollBegins());
