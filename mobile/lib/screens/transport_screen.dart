// SPDX-License-Identifier: GPL-3.0-or-later
// what the network is actually doing: state the app knows and otherwise
// never shows. a value that changes state while the page is open rises in
// over the old one
import 'dart:io';

import 'package:flutter/material.dart';
import '../dlog.dart';
import '../main.dart' hide live;
import '../miui_autostart.dart' show forceShowBackgroundPrompt;
import '../theme.dart';
import '../widgets/halo_buttons.dart';
import '../widgets/halo_rows.dart' show HaloSection;
import '../widgets/motion.dart';
import '../widgets/press_scale.dart';
import '../widgets/stagger_in.dart';
import '../widgets/swap.dart';
import '../widgets/unfold.dart';
import 'conn_check_sheet.dart' show showConnCheck;
import '../l10n/l10n.dart';
import '../l10n/dates.dart';
import '../delivery_mode.dart';
import '../seen_timers.dart';
import '../l10n/numbers.dart';
import '../desktop/desktop_mode.dart' show onDesktop;
import '../wide/read_width.dart' show DeskPage;

class TransportScreen extends StatelessWidget {
  const TransportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HaloColors.surface,
      appBar: AppBar(
        backgroundColor: HaloColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: HaloColors.text2),
        title: Text(
          l10n.transportTransport,
          style: HaloType.serif(size: 18, italic: true, color: HaloColors.text),
        ),
      ),
      body: DeskPage(
        child: ListenableBuilder(
          listenable: appState,
          builder: (context, _) {
            final tor = appState.torStatus;
            final pct = appState.bootstrapPct;
            final contacts = appState.contacts.length;
            final tx = engine.transportState();
            final relays = (tx['relays'] as List?) ?? const [];
            // the session's own traffic: a decoy's is none
            final shown = appState.shownTraffic(tx);
            final subs = shown.subs;
            final rx = shown.secsSinceRecv;
            final sx = shown.secsSinceSend;
            final uploads = tx['hsdir_uploads'] as int? ?? 0;
            final pubFor = tx['publishing_secs'] as int? ?? -1;
            // a bounce zeroes the uploads, but this tor's onion stays up
            final published = tx['published_once'] == true;
            // the engine's own words for how tor gets out: codes, never a
            // line or an address. a decoy sees automatic and the phase
            final bs = appState.bridgeStatus;
            final decoy = appState.inDecoyView;

            // laid out whole: a lazy list builds the staying alive block at
            // another height on each bounce, and the end never rests
            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    8,
                    20,
                    40 + MediaQuery.paddingOf(context).bottom,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: staggerAll([
                        Text(
                          l10n.transportNothingHereLeavesTheShown,
                          style: HaloType.mono(
                            size: 12,
                            color: HaloColors.text,
                          ),
                        ),

                        HaloSection(l10n.transportStayingAlive, flush: true),
                        const _Alive(),

                        HaloSection(l10n.appTor, flush: true),
                        _Line(
                          l10n.transportStatus,
                          _torWord(tor),
                          _torTint(tor),
                        ),
                        // always in the list, so the rows under it keep their place
                        Unfold(
                          open: tor == TorStatus.starting,
                          child: _Line(
                            l10n.transportBootstrap,
                            percent(pct / 100),
                            HaloColors.amberText,
                          ),
                        ),
                        // the test the outbox and the chats send by: a network too
                        _Line(
                          l10n.transportCanSend,
                          appState.linkUp
                              ? l10n.commonYes
                              : l10n.transportNotYet,
                          appState.linkUp
                              ? HaloColors.greenText
                              : HaloColors.roseText,
                        ),
                        _Line(
                          l10n.transportBridgeMode,
                          decoy ? 'auto' : _code(bs.mode),
                          HaloColors.violetText,
                        ),
                        _Line(
                          l10n.transportBridgePhase,
                          _code(bs.phase),
                          HaloColors.violetText,
                        ),
                        if (!decoy) ...[
                          _Line(
                            l10n.transportBridgeMethod,
                            _code(bs.method),
                            HaloColors.violetText,
                          ),
                          _Line(
                            l10n.transportBridgeError,
                            _code(bs.errorCode),
                            bs.errorCode.isEmpty
                                ? HaloColors.greenText
                                : HaloColors.amberText,
                          ),
                        ],

                        HaloSection(l10n.transportNetwork, flush: true),
                        _Line(
                          l10n.transportConnectivity,
                          appState.online
                              ? l10n.transportOnline
                              : l10n.transportOffline,
                          appState.online
                              ? HaloColors.greenText
                              : HaloColors.roseText,
                        ),
                        _Line(
                          l10n.transportQueuedToSend,
                          '${appState.queued}',
                          appState.queued == 0
                              ? HaloColors.text
                              : HaloColors.amberText,
                        ),

                        _Line(
                          l10n.transportOnionPublished,

                          uploads > 0
                              ? l10n.transportYes(whole(uploads))
                              : published
                              ? l10n.commonYes
                              : pubFor > 0
                              ? l10n.transportTryingS(whole(pubFor))
                              : l10n.transportNotYet,

                          uploads > 0 || published
                              ? HaloColors.greenText
                              : HaloColors.roseText,
                        ),

                        HaloSection(l10n.transportRelays, flush: true),

                        for (final r in relays)
                          _Line(
                            _relayLabel(r['url'] as String? ?? ''),

                            r['benched'] == true
                                ? l10n.transportBenchedS(r['bench_for_s'])
                                : (r['fails'] as int? ?? 0) > 0
                                ? l10n.transportFails(r['fails'] as int)
                                : l10n.transportOk,

                            r['benched'] == true
                                ? HaloColors.roseText
                                : (r['fails'] as int? ?? 0) > 0
                                ? HaloColors.amberText
                                : HaloColors.greenText,
                          ),

                        HaloSection(l10n.transportTraffic, flush: true),

                        _Line(
                          l10n.transportRelaySubscriptions,

                          '$subs',

                          subs == 0 ? HaloColors.roseText : HaloColors.text,
                        ),

                        _Line(
                          l10n.transportLastSent,
                          sx < 0
                              ? l10n.transportNever
                              : l10n.transportSAgo(whole(sx)),
                          HaloColors.text,
                        ),

                        _Line(
                          l10n.transportLastReceived,
                          rx < 0
                              ? l10n.transportNever
                              : l10n.transportSAgo2(whole(rx)),
                          HaloColors.text,
                        ),

                        HaloSection(l10n.transportContacts, flush: true),
                        // no contacts, no relay subscriptions: nothing arrives
                        _Line(
                          l10n.transportKnown,
                          '$contacts',
                          contacts == 0 ? HaloColors.roseText : HaloColors.text,
                        ),
                        Unfold(
                          open: contacts == 0,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                              l10n.transportWithNoContactsTheShown,
                              style: HaloType.mono(
                                size: 11.5,
                                color: HaloColors.roseText,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),
                        HaloGhostButton(
                          label: l10n.connCheckTitle,
                          onTap: () => showConnCheck(context),
                        ),
                        const SizedBox(height: 10),
                        const _Flush(),
                      ]),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

String _torWord(TorStatus t) => switch (t) {
  TorStatus.off => l10n.transportOff,
  TorStatus.starting => l10n.transportStarting,
  TorStatus.bootstrapped => l10n.transportBootstrapped,
  TorStatus.publishing => l10n.transportPublishingAddress,
  TorStatus.reachable => l10n.transportReachable,
};

Color _torTint(TorStatus t) => switch (t) {
  TorStatus.off => HaloColors.roseText,
  TorStatus.starting => HaloColors.amberText,
  TorStatus.bootstrapped => HaloColors.amberText,
  TorStatus.publishing => HaloColors.amberText,
  TorStatus.reachable => HaloColors.greenText,
};

// our own relay is a 56 character onion. nobody reads that off a
// screen and it does not fit, so name it instead.
String _relayLabel(String url) {
  final bare = url.replaceFirst(RegExp(r'^wss?://'), '');
  if (bare.contains('.onion')) return l10n.transportOurRelayOnion;
  return bare;
}

String _code(String c) => c.isEmpty ? '-' : c;

/// the engine's latest bounces, newest first: when (unix seconds) and why
@visibleForTesting
List<({int at, String why})> bounceNotes(Map<String, dynamic> tx) {
  final raw = tx['bounces'];
  if (raw is! List) return const [];
  return [
    for (final b in raw)
      if (b is Map && b['at'] is int && b['why'] is String)
        (at: b['at'] as int, why: b['why'] as String),
  ];
}

/// the engine's code for why tor reconnected, in the person's language
@visibleForTesting
String bounceWhy(String code) => switch (code) {
  'network' => l10n.transportWhyNetwork,
  'hand' => l10n.transportWhyHand,
  'relays' => l10n.transportWhyRelays,
  'stall' => l10n.transportWhyStall,
  'tor_off' => l10n.transportWhyTorOff,
  'dialer' => l10n.transportWhyDialer,
  'onion' => l10n.transportWhyOnion,
  'bridges' => l10n.transportWhyBridges,
  'auto' => l10n.transportWhyAuto,
  'offline' => l10n.transportWhyOffline,
  'circuits' => l10n.transportWhyCircuits,
  _ => l10n.transportWhyOther,
};

/// a time today, with the day when it was another day
@visibleForTesting
String bounceWhen(DateTime at, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final today = at.year == n.year && at.month == n.month && at.day == n.day;
  return today ? hourMinute(at) : dayMonthTime(at);
}

/// "4 · Network change 3 · New circuits 1", the most first, or null for none
@visibleForTesting
String? bounceTotals(Map<String, dynamic> tx) {
  final raw = tx['bounce_counts'];
  if (raw is! Map) return null;
  final kinds = [
    for (final e in raw.entries)
      if (e.key is String && e.value is int && (e.value as int) > 0)
        (why: e.key as String, n: e.value as int),
  ]..sort((a, b) => b.n != a.n ? b.n - a.n : a.why.compareTo(b.why));
  if (kinds.isEmpty) return null;
  final all = kinds.fold<int>(0, (s, k) => s + k.n);
  return [
    whole(all),
    for (final k in kinds) '${bounceWhy(k.why)} ${whole(k.n)}',
  ].join(' · ');
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, this.tint, {this.indent = false});
  final String label;
  final String value;
  final Color tint;
  final bool indent;
  @override
  Widget build(BuildContext context) {
    // a long value, or any value at a large font, goes under its label
    // rather than off the side, as on a settings row
    final stacked =
        value.length > 16 || MediaQuery.textScalerOf(context).scale(13) > 17;
    final start = EdgeInsetsDirectional.only(start: indent ? 15.6 : 0);
    // a value that changes state rises in; a count or a time that moves on
    // is updated in place
    Widget shown(AlignmentGeometry at, TextAlign align) => RiseSwap(
      alignment: at,
      child: Text(
        value,
        key: ValueKey(tint),
        textAlign: align,
        style: HaloType.mono(size: 13, color: tint, weight: FontWeight.w600),
      ),
    );
    if (stacked) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Padding(
          padding: start,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                label,
                style: HaloType.mono(size: 13, color: HaloColors.text),
              ),
              const SizedBox(height: 3),
              shown(AlignmentDirectional.centerStart, TextAlign.start),
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Padding(
              padding: start,
              child: Text(
                label,
                style: HaloType.mono(size: 13, color: HaloColors.text),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // short by the rule above, so the label gets the rest
          shown(AlignmentDirectional.centerEnd, TextAlign.end),
        ],
      ),
    );
  }
}

// sends what is queued now, and says how it went
class _Flush extends StatefulWidget {
  const _Flush();
  @override
  State<_Flush> createState() => _FlushState();
}

class _FlushState extends State<_Flush> {
  bool _busy = false;

  Future<void> _go() async {
    setState(() => _busy = true);
    try {
      await appState.flushOutboxNow();
    } catch (e) {
      // what is still queued is said below either way
      dlog('transport: flush (${e.runtimeType})');
    }
    if (!mounted) return;
    setState(() => _busy = false);
    final left = appState.queued;
    showHaloToast(
      context,
      left == 0
          ? l10n.transportNothingLeftWaiting
          : l10n.transportStillWaiting(whole(left)),
    );
  }

  @override
  Widget build(BuildContext context) => HaloGhostButton(
    label: _busy ? l10n.transportSending : l10n.transportSendAnythingWaitingNow,
    onTap: _busy ? null : _go,
  );
}

// the lines that tell asleep from killed from listening. listening is the
// heartbeat the relay drain writes; a gap means the phone slept through it
// or the process was gone. the exemption is the thing that lets it stay
// awake at all, and it is tappable because it is usually the fix.
class _Alive extends StatefulWidget {
  const _Alive();
  @override
  State<_Alive> createState() => _AliveState();
}

class _AliveState extends State<_Alive> {
  bool? _exempt;
  int? _uptimeMs;
  Map<String, dynamic>? _exit;
  Map<String, dynamic> _mem = const {};
  // re-read while the screen is in view, or the numbers go stale
  final _timers = SeenTimers();

  @override
  void initState() {
    super.initState();
    _load();
    _timers.every(const Duration(seconds: 5), _load);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timers.watch(context);
  }

  @override
  void dispose() {
    _timers.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    // the 15-minute job writes its record from another isolate, which this
    // process never sees. without this the rows below can be a day old and
    // look current.
    await appState.refreshFromDisk();
    final exempt = await appState.isBatteryExempt();
    final up = appState.shownUptime(await appState.processUptimeMs());
    final exit = await appState.lastExit();
    final mem = engine.memStats();
    if (!mounted) return;
    setState(() {
      _exempt = exempt;
      _uptimeMs = up;
      _exit = exit;
      _mem = mem;
    });
  }

  static String _ago(int ms) {
    if (ms <= 0) return l10n.transportNever2;
    final d = DateTime.now().difference(
      DateTime.fromMillisecondsSinceEpoch(ms),
    );
    if (d.inSeconds < 90) return l10n.transportJustNow;
    if (d.inMinutes < 60) return l10n.transportMAgo(whole(d.inMinutes));
    if (d.inHours < 48) return l10n.transportHAgo(whole(d.inHours));
    return l10n.transportDAgo(whole(d.inDays));
  }

  static String _span(int ms) {
    final d = Duration(milliseconds: ms);
    if (d.inMinutes < 60) return l10n.transportM(whole(d.inMinutes));
    if (d.inHours < 48) {
      return l10n.transportHM(whole(d.inHours), whole(d.inMinutes % 60));
    }
    return l10n.transportD(whole(d.inDays));
  }

  static String _mb(num? b) =>
      b == null ? '?' : l10n.transportMb(whole((b / 1048576).round()));

  @override
  Widget build(BuildContext context) {
    final listen = appState.lastListenAt;
    final gap = DateTime.now().millisecondsSinceEpoch - listen;
    final listening = listen > 0 && gap < 90000;
    final exit = _exit;
    final exitAt = exit?['at'] as int?;
    final rss = ProcessInfo.currentRss;
    final ctrl = appState.shownTor(engine.transportState());
    final reconnect = appState.shownReconnect(
      engine.lastReconnect(),
      engine.transportState(),
    );
    return Column(
      children: [
        _Line(
          l10n.transportListening,
          listening
              ? l10n.transportYesCheckedJustNow
              : l10n.transportNoLast(_ago(listen)),
          listening ? HaloColors.greenText : HaloColors.roseText,
        ),
        _Line(
          l10n.transportLastMessageIn,
          // on its own line the word starts the value
          appState.lastDrainAt <= 0
              ? l10n.transportNever
              : _ago(appState.lastDrainAt),
          HaloColors.text,
        ),
        // a computer has no battery exemption to ask for
        if (!onDesktop)
          PressScale(
            scale: 0.98,
            onTap: _exempt == false
                ? () async {
                    await forceShowBackgroundPrompt(context);
                    _load();
                  }
                : null,
            child: _Line(
              l10n.transportBatteryExemption,
              _exempt == null
                  ? l10n.transportUnknown
                  : _exempt!
                  ? l10n.transportExempt
                  : l10n.transportNotExemptTapTo,
              _exempt == null
                  ? HaloColors.text
                  : _exempt!
                  ? HaloColors.greenText
                  : HaloColors.roseText,
            ),
          ),
        // in place from the start, so the rows under them do not shift
        Unfold(
          open: _uptimeMs != null,
          child: _Line(
            l10n.transportProcessUp,
            _uptimeMs == null ? '' : _span(_uptimeMs!),
            HaloColors.text,
          ),
        ),
        Unfold(
          open: exit != null,
          child: exit == null
              ? const SizedBox(width: double.infinity)
              : _Line(
                  l10n.transportLastStop,
                  '${lastStopWord(exit['code'] as String?)} · ${exitAt == null ? '' : _ago(exitAt)}',
                  (exit['reason'] as int?) == 2
                      ? HaloColors.roseText
                      : HaloColors.text,
                ),
        ),
        _Line(
          l10n.transportMemory,
          l10n.transportEngine(_mb(rss), _mb(_mem['heapAlloc'] as num?)),
          HaloColors.text,
        ),
        const SizedBox(height: 14),
        // the night, read back: how the last message travelled, how often
        // the fifteen-minute job knocked, and every stretch with no
        // heartbeat. together they say whether a late message was waiting
        // at the relay, and whether the phone slept or the process died
        _Line(l10n.transportLastRelayArrival, _travel(), HaloColors.text),
        _Line(
          l10n.transportLastCheckIn,
          appState.lastCheckHow.isEmpty
              ? l10n.transportNoneYet
              : '${checkInLine(appState.lastCheckHow)} · ${_ago(appState.lastCheckTriedAt > 0 ? appState.lastCheckTriedAt : appState.lastCheckAt)}',
          checkInOk(appState.lastCheckHow)
              ? HaloColors.greenText
              : appState.lastCheckHow.isEmpty
              ? HaloColors.warm
              : HaloColors.roseText,
        ),
        _Line(
          l10n.transportLastTorReconnect,
          reconnect.isEmpty ? l10n.transportNoneYet : reconnect,
          reconnect.startsWith('ok')
              ? HaloColors.greenText
              : reconnect.isEmpty
              ? HaloColors.warm
              : HaloColors.roseText,
        ),
        // who took how long on the last catch-up. a relay marked dropped hit
        // the engine's 30s cap and its backfill was given up on; it keeps its
        // live subscription and asks again next time.
        _Line(
          l10n.transportCatchUpByRelay,
          appState.lastCheckRelays.isEmpty
              ? l10n.transportNoneYet
              : catchupLine(appState.lastCheckRelays),
          catchupDropped(appState.lastCheckRelays)
              ? HaloColors.roseText
              : appState.lastCheckRelays.isEmpty
              ? HaloColors.warm
              : HaloColors.text2,
        ),
        // dials climbs when a control socket had to be replaced, timeouts
        // when tor stopped answering one. both flat is a healthy tor; either
        // one climbing means the control port is wedging.
        _Line(
          l10n.transportControlPort,
          l10n.transportDialsTimeouts(
            (ctrl['ctrl_dials'] as int?) ?? 0,
            (ctrl['ctrl_timeouts'] as int?) ?? 0,
          ),
          ((ctrl['ctrl_timeouts'] as int?) ?? 0) > 0
              ? HaloColors.roseText
              : HaloColors.text,
        ),
        // every bounce and every set of new circuits this process made,
        // by why, then the latest few. a release build logs nothing, so
        // how often tor drops is read here
        _Line(
          l10n.transportReconnects,
          bounceTotals(ctrl) ?? l10n.transportNone,
          HaloColors.text,
        ),
        for (final b in bounceNotes(ctrl).take(5))
          _Line(
            bounceWhen(DateTime.fromMillisecondsSinceEpoch(b.at * 1000)),
            bounceWhy(b.why),
            HaloColors.text,
            indent: true,
          ),
        _Line(
          l10n.transportJobRuns,
          appState.jobRuns == 0
              ? l10n.transportNoneYet
              : l10n.transportLast(
                  whole(appState.jobRuns),
                  _ago(appState.lastJobAt),
                ),
          appState.jobRuns == 0 ? HaloColors.text2 : HaloColors.text,
        ),
        _Line(
          l10n.transportQuietStretches,
          appState.gaps.isEmpty
              ? l10n.transportNone
              : '${appState.gaps.length}',
          appState.gaps.isEmpty ? HaloColors.greenText : HaloColors.roseText,
        ),
        for (final g in appState.gaps.reversed.take(8)) _gapLine(g),
        if (appState.gaps.isNotEmpty || appState.jobRuns > 0)
          PressScale(
            scale: 0.97,
            onTap: () async {
              await appState.clearHeartbeatHistory();
              if (mounted) setState(() {});
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                l10n.transportClearThisRecord,
                style: HaloType.mono(size: 11, color: HaloColors.text),
              ),
            ),
          ),
      ],
    );
  }

  // when the newest relay event reached this phone. the wrap's own stamp
  // is jittered by hours on purpose, so no travel time is claimed from it:
  // set this against when the message was sent and the quiet stretches
  // above, and a late one shows as a long gap ending at this time
  String _travel() {
    final recv = appState.shownRelayIn(_mem);
    if (recv <= 0) return l10n.transportNothingYetThisProcess;
    final when = DateTime.fromMillisecondsSinceEpoch(recv * 1000);
    return '${hourMinute(when)} · ${_ago(recv * 1000)}';
  }

  Widget _gapLine(String g) {
    final parts = g.split('-');
    if (parts.length != 2) return const SizedBox.shrink();
    final from = DateTime.fromMillisecondsSinceEpoch(
      int.tryParse(parts[0]) ?? 0,
    );
    final to = DateTime.fromMillisecondsSinceEpoch(int.tryParse(parts[1]) ?? 0);
    String t(DateTime d) => hourMinute(d);
    final mins = to.difference(from).inMinutes;
    final len = mins < 60
        ? l10n.transportM2(whole(mins))
        : l10n.transportHM2(whole(mins ~/ 60), whole(mins % 60));
    return _Line(
      l10n.transportTo(t(from), t(to)),
      len,
      HaloColors.text,
      indent: true,
    );
  }
}

// the platform's code for why the process last stopped, in words
@visibleForTesting
String lastStopWord(String? code) => switch (code) {
  'killed' => l10n.transportStopKilled,
  'low_memory' => l10n.transportStopLowMemory,
  'crashed' => l10n.transportStopCrashed,
  'not_responding' => l10n.transportStopNotResponding,
  'by_you' => l10n.transportStopByYou,
  'by_phone' => l10n.transportStopByPhone,
  'by_security_app' => l10n.transportStopBySecurityApp,
  'updated' => l10n.transportStopUpdated,
  'by_system' => l10n.transportStopBySystem,
  'too_much' => l10n.transportStopTooMuch,
  'permission' => l10n.transportStopPermission,
  'closed_itself' => l10n.transportStopClosedItself,
  _ => l10n.transportStopOther,
};
