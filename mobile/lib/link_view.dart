// SPDX-License-Identifier: GPL-3.0-or-later
// the one reading of the connection that the home pill and the tor sheet
// both show. each takes its words, colour and route picture from here, so
// the two cannot say different things
import 'dart:async';

import 'package:flutter/foundation.dart';

import 'l10n/l10n.dart';
import 'l10n/numbers.dart' show percent;
import 'pill_grace.dart';
import 'widgets/motion.dart' show GraphHold, TorStatus;

/// how long a bare connecting may stand before it says how far tor is
const pillPatience = Duration(seconds: 30);

/// how long relay mode's relay may fail before the pill says so, the
/// spell after which the engine reads an onion route down
const kRelayDownAfter = Duration(seconds: 20);

/// how long a bounce while no relay answers keeps reading as the wait it
/// is part of. the engine's own rescue bounces a deaf route several times,
/// and a guard tor leaves keeps it starting for up to two minutes
const kBounceHold = Duration(minutes: 2);

enum LinkKind {
  /// no network
  offline,

  /// tor stopped on purpose, between check-ins
  off,

  /// tor starting, early on
  connecting,

  /// tor starting for a while: how far it is
  climbing,

  /// tor's route is up and no relay has answered through it. at the start,
  /// before any relay ever did, that is still connecting (LinkView.starting)
  relayWait,

  /// a relay answered through tor, or did a moment ago. at the start,
  /// until its new messages are in, it says so (LinkView.fetching)
  ready,

  /// relay mode, its relay answering
  relay,

  /// relay mode, its relay not answering
  relayDown,

  /// fast mode
  fast,
}

@immutable
class LinkView {
  const LinkView({
    required this.kind,
    required this.status,
    required this.pct,
    this.held = false,
    this.recheckAt,
    this.starting = false,
    this.fetching = false,
    this.serversDown = false,
    this.torNeeded = false,
  });

  final LinkKind kind;

  /// fast, in hidden chats that need tor, and tor did not come in its grace
  final bool torNeeded;

  /// tor's own status, as the engine said it
  final TorStatus status;
  final int pct;

  /// ready only through the grace of a short drop
  final bool held;

  /// when the reading changes by time alone, null when it does not
  final DateTime? recheckAt;

  /// no relay has answered through tor yet in this process: a route up and
  /// no relay is the start still connecting, not a relay gone quiet
  final bool starting;

  /// ready, and the start's new messages still coming in
  final bool fetching;

  /// a relay wait in which tor carries everything else: our servers are
  /// the ones not answering
  final bool serversDown;

  /// the pill's words
  String get text => switch (kind) {
    LinkKind.offline => l10n.appOffline,
    LinkKind.off => l10n.appTorOff,
    LinkKind.connecting => l10n.appStartingTor,
    LinkKind.climbing => l10n.appStartingTorPct(percent(pct / 100)),
    LinkKind.relayWait =>
      starting
          ? l10n.appConnecting2
          : serversDown
          ? l10n.appServersNotAnswering
          : l10n.appWaitingForARelay,
    LinkKind.ready =>
      fetching && !held ? l10n.appGettingNewMessages : l10n.appTorReady,
    // relay is the fast route now: our two servers
    // fast is up, but what is open needs tor and it has not come
    LinkKind.relay when torNeeded => l10n.torNeedsTrying,
    LinkKind.relay => l10n.modesFastConnected,
    LinkKind.relayDown => l10n.appServersNotAnswering,
    LinkKind.fast when torNeeded => l10n.torNeedsTrying,
    LinkKind.fast => l10n.modesFastConnected,
  };

  /// a shorter phrase for the same state, for a language whose words do not
  /// fit the header at the smallest size (pill_fit.dart)
  String? get shortText => null;

  /// what a screen reader hears, once per change of kind: a climbing
  /// percent is not a new state
  String get spoken => kind == LinkKind.climbing ? l10n.appStartingTor : text;

  /// the sheet's line: the pill's words, and for a ready route whether our
  /// address is still on its way. nothing waits for it. a ready held through
  /// a drop says only the pill's words: nothing sends meanwhile
  String get line {
    if (kind == LinkKind.off) return l10n.appTorIsOff;
    if (kind != LinkKind.ready || held || fetching) return text;
    return switch (status) {
      TorStatus.reachable => l10n.appConnectedRoutedThrough3,
      TorStatus.publishing ||
      TorStatus.bootstrapped => l10n.appReadyToChatAddressFinishing,
      _ => l10n.appTorReady,
    };
  }

  /// the sheet's line as a screen reader hears it
  String get spokenLine => kind == LinkKind.climbing ? spoken : line;

  /// the sheet's explanation under its line, null when nothing needs one
  String? get detail => switch (kind) {
    LinkKind.off => l10n.appTorIsOffTurn,
    LinkKind.offline => l10n.onboardingKryfoBuildsAPrivateRouteBefore,
    LinkKind.relayWait => l10n.appTorNoRelayYet,
    // ready means ready: the address finishing needs no words of its own
    LinkKind.ready when status == TorStatus.reachable || !held => null,
    _ => l10n.appTheFirstConnectionTakes,
  };

  /// another send mode is a way out of anything but no network
  bool get offerModes => detail != null && kind != LinkKind.offline;

  GraphHold get graph => switch (kind) {
    LinkKind.offline => GraphHold.offline,
    LinkKind.relayWait => GraphHold.relay,
    _ => GraphHold.none,
  };

  /// messages go out through the route: the picture shows ready while our
  /// address is still being published. a ready held through a drop does not
  bool get graphCarries => kind == LinkKind.ready && !held;

  /// the stage the route picture shows. a ready held through a bounce
  /// keeps the route up rather than starting it over
  TorStatus get graphStatus =>
      kind == LinkKind.ready && status.index < TorStatus.bootstrapped.index
      ? TorStatus.bootstrapped
      : status;

  /// the route the send mode uses carries, or did a moment ago: what every
  /// screen that says connected means
  bool get connected =>
      kind == LinkKind.ready || kind == LinkKind.relay || kind == LinkKind.fast;

  /// a chat's line over its composer while the route is not up: its long
  /// words only while tor is still coming up, the pill's otherwise (tor up
  /// and the first relay on its way is no first connect). null while
  /// connected
  String? get chatLine => connected
      ? null
      : kind == LinkKind.connecting || kind == LinkKind.climbing
      ? l10n.chatBuildingAPrivateRoute
      : text;

  /// what a send that failed says while the route is not up, null while
  /// connected
  String? get sendLine => connected
      ? null
      : pulsing
      ? l10n.chatStillConnectingToTor
      : text;

  /// the dot pulses only while the route is still coming up: tor starting,
  /// or the start's first relay still on its way
  bool get pulsing =>
      kind == LinkKind.connecting ||
      kind == LinkKind.climbing ||
      (kind == LinkKind.relayWait && starting);

  @override
  bool operator ==(Object other) =>
      other is LinkView &&
      other.kind == kind &&
      other.status == status &&
      other.pct == pct &&
      other.held == held &&
      other.starting == starting &&
      other.fetching == fetching &&
      other.serversDown == serversDown &&
      other.torNeeded == torNeeded;

  @override
  int get hashCode => Object.hash(
    kind,
    status,
    pct,
    held,
    starting,
    fetching,
    serversDown,
    torNeeded,
  );

  @override
  String toString() =>
      'LinkView($kind, $status, $pct%, held: $held, starting: $starting, '
      'fetching: $fetching)';
}

/// whether a send that did not go reads as failed: with no network, or with
/// the route down and not on its way. while tor is still coming up, a
/// message typed meanwhile waits for it and reads as sending
bool sendReadsBlocked({
  required bool online,
  required bool torReady,
  required LinkView link,
}) => !online || (!torReady && !link.pulsing);

/// the reading for one moment. [usable] is the engine's verdict that a relay
/// answered through tor (AppState.torUsable), [usableAt] when the status
/// poll last saw it, [tryingSince] when tor began trying, [relayDownSince]
/// when relay mode's relay stopped answering, [everUsable] whether a relay
/// ever answered through tor in this process, [caught] whether the start's
/// new messages are in
LinkView linkViewOf({
  required String mode,
  required TorStatus status,
  required int pct,
  required bool online,
  required bool usable,
  required DateTime? usableAt,
  required DateTime? tryingSince,
  required DateTime? relayDownSince,
  required DateTime now,
  bool everUsable = true,
  bool caught = true,
  DateTime? bouncedAt,
  bool relaysDown = false,
  bool torNeeded = false,
}) {
  LinkView v(LinkKind k, {bool held = false, DateTime? at}) => LinkView(
    kind: k,
    torNeeded: torNeeded,
    status: status,
    pct: pct,
    held: held,
    recheckAt: at,
    starting: !everUsable,
    fetching: !caught,
    serversDown: relaysDown && k == LinkKind.relayWait,
  );
  final off = status == TorStatus.off;
  // offline is offline in every mode, but tor stopped on purpose says so
  if (!online && !(mode == 'private' && off)) return v(LinkKind.offline);
  if (mode == 'balanced') {
    final since = relayDownSince;
    if (since == null) return v(LinkKind.relay);
    final at = since.add(kRelayDownAfter);
    return now.isBefore(at) ? v(LinkKind.relay, at: at) : v(LinkKind.relayDown);
  }
  if (mode == 'fast') return v(LinkKind.relay);
  if (off) return v(LinkKind.off);
  if (usable) return v(LinkKind.ready);
  final grace = pillGraceEnds(
    usable: usable,
    usableAt: usableAt,
    status: status,
    online: online,
    now: now,
  );
  if (grace != null) return v(LinkKind.ready, held: true, at: grace);
  // tor up and nothing through: exactly that, at once. only a start still
  // climbing waits a while before it shows a percent
  if (status != TorStatus.starting) return v(LinkKind.relayWait);
  // a bounce in the middle of that wait is part of it: no flap to
  // starting and back on every rescue the engine makes
  final hold = bouncedAt?.add(kBounceHold);
  if (everUsable && hold != null && now.isBefore(hold)) {
    return v(LinkKind.relayWait, at: hold);
  }
  // with no clock started there is nothing to count from
  final until = tryingSince?.add(pillPatience);
  if (until == null || now.isBefore(until)) {
    return v(LinkKind.connecting, at: until);
  }
  return v(LinkKind.climbing);
}

/// one timer for the moment a reading changes by time alone
class LinkClock {
  Timer? _t;
  DateTime? _for;

  void arm(DateTime? at, VoidCallback fire) {
    if (at == _for && (_t?.isActive ?? false)) return;
    cancel();
    if (at == null) return;
    _for = at;
    final left = at.difference(DateTime.now());
    _t = Timer(
      left.isNegative ? Duration.zero : left + const Duration(milliseconds: 50),
      () {
        _for = null;
        fire();
      },
    );
  }

  void cancel() {
    _t?.cancel();
    _t = null;
    _for = null;
  }
}
