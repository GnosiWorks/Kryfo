// SPDX-License-Identifier: GPL-3.0-or-later
// message requests from people not in your contacts. accept, decline or
// block on the card, or tap it to read the conversation first. an answered
// card folds away and the ones under it move up.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../back_on_top.dart' show backToPage;
import '../lock_guard.dart' show lockGuard;
import '../main.dart'
    show session, appState, AppStateArrivals, AppStateContacts, AppStateRefresh;
import '../theme.dart';
import '../widgets/breathing_ring.dart';
import '../widgets/burn_fade.dart' show FadeFold;
import '../widgets/halo_hero.dart';
import '../widgets/press_scale.dart';
import '../widgets/row_motion.dart';
import '../widgets/page_head.dart' show PageBar;
import '../widgets/stagger_in.dart';
import '../widgets/swap.dart';
import '../widgets/kryfo_avatar.dart';
import '../widgets/intro_chip.dart';
import '../vouch_text.dart';
import '../widgets/shield_note.dart';
import '../widgets/confirm_sheet.dart';
import 'chat_screen.dart';
import '../scam_shield.dart' show ShieldFlag, requestTitle;
import '../widgets/motion.dart' show haloRoute;
import '../l10n/l10n.dart';
import '../wide/read_width.dart' show DeskPage;
import '../desktop/desktop_trace.dart' show TraceSteps;

// the requests screens open in the stack: a request's tap goes back to one
// rather than stacking another
final List<_RequestsScreenState> _openRequests = [];

/// pops [nav] back to an open requests screen. false when none is open
/// there
bool backToRequests(NavigatorState nav) => backToPage(nav, [..._openRequests]);

/// the chat a request opens in, from its row. tests stand a page in
@visibleForTesting
Route<void> Function(Map<String, Object?> row) requestChatRoute = _chatRoute;

Route<void> _chatRoute(Map<String, Object?> row) {
  final id = row['halo_id'] as String;
  return haloRoute(
    ChatScreen(
      peerHaloId: id,
      peerOnion: (row['onion'] as String?) ?? '',
      peerXPub: (row['xpub'] as String?) ?? '',
      avatarSeed: id,
      avatarChoice: (row['avatar'] as num?)?.toInt(),
      nickname: row['nickname'] as String?,
    ),
  );
}

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});
  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

// who vouched for a request row, as we know them. the line is phrased
// already; the face and check belong to the first voucher.
class _Introducer {
  final String label;
  final String seed;
  final int? avatar;
  final bool verified;
  const _Introducer(this.label, this.seed, this.avatar, this.verified);
}

class _RequestsScreenState extends State<RequestsScreen> {
  // the cards drawn: the pending ones, and any answered one still folding
  late final RowSet<Map<String, Object?>> _rows = RowSet(
    keyOf: (r) => r['halo_id'] as String,
    onGone: () {
      if (mounted) setState(() {});
    },
  );
  final Map<String, String> _previews = {};
  final Map<String, _Introducer> _introducers = {};
  final Map<String, ShieldFlag> _flags = {};
  bool _loading = true;
  // the requests waiting as last read, without the folding ones
  int _pending = 0;

  @override
  void initState() {
    super.initState();
    _openRequests.add(this);
    appState.addListener(_changed);
    _load();
  }

  final _scroll = ScrollController();

  @override
  void dispose() {
    _openRequests.remove(this);
    appState.removeListener(_changed);
    _soon?.cancel();
    _rows.dispose();
    _scroll.dispose();
    super.dispose();
  }

  // a request that comes or goes while the screen is up shows here, read
  // once for a burst of changes
  Timer? _soon;

  void _changed() {
    _soon?.cancel();
    _soon = Timer(const Duration(milliseconds: 250), () {
      if (mounted) _load();
    });
  }

  // one read at a time: one asked for meanwhile runs after it
  Future<void>? _reading;
  bool _again = false;

  Future<void> _load() async {
    if (_reading case final r?) {
      _again = true;
      return r;
    }
    final run = () async {
      do {
        _again = false;
        await _read();
      } while (_again && mounted);
    }();
    _reading = run;
    try {
      await run;
    } finally {
      _reading = null;
    }
  }

  Future<void> _read() async {
    // an @name that could not be checked when it came is asked now
    unawaited(appState.checkWaitingRequestNames());
    // support chats have their own inbox
    final rows = await session.requestsInbox();
    final previews = <String, String>{};
    final introducers = <String, _Introducer>{};
    final flags = <String, ShieldFlag>{};
    for (final r in rows) {
      final id = r['halo_id'] as String;
      final flag = ShieldFlag.fromRow(await session.shownShieldFor(id));
      if (flag != null) flags[id] = flag;
      // an introduced row names the friends who vouched. only vouchers we
      // still hold as contacts come back, so a deleted one just drops off.
      final vs = await session.vouchesFor(id);
      final msgs = await session.messagesFor(id);
      if (msgs.isNotEmpty) {
        final last = msgs.last;
        final text = (last['plaintext'] as String?) ?? '';
        // a stranger's file, its caption with it, waits for the accept
        final file =
            last['media_path'] != null ||
            last['file_path'] != null ||
            last['file_name'] != null;
        previews[id] = file && vs.isEmpty
            ? l10n.requestReceiverMediaLater
            : text.isEmpty
            ? l10n.requestsSentAnAttachment
            : text;
      } else {
        previews[id] = l10n.requestsWantsToConnect;
      }
      if (vs.isNotEmpty) {
        final first = vs.first;
        introducers[id] = _Introducer(
          introducedByLine([
            for (final v in vs)
              (v['nickname'] as String?) ?? v['voucher_id'] as String,
          ]),
          first['voucher_id'] as String,
          (first['avatar'] as num?)?.toInt(),
          vs.length == 1 && (first['verified'] as int? ?? 0) == 1,
        );
      }
    }
    if (!mounted) return;
    setState(() {
      _pending = rows.length;
      if (_loading) {
        _rows.start(rows);
      } else {
        // under the lock nothing is watched: no fold, no growing
        _rows.update(rows, quiet: lockGuard.isLocked());
      }
      // a card on its way out keeps what it showed while it folds
      final now = {for (final r in rows) r['halo_id'] as String};
      final drawn = {for (final r in _rows.rows) r['halo_id'] as String};
      bool stale(String id) => now.contains(id) || !drawn.contains(id);
      _previews
        ..removeWhere((id, _) => stale(id))
        ..addAll(previews);
      _introducers
        ..removeWhere((id, _) => stale(id))
        ..addAll(introducers);
      _flags
        ..removeWhere((id, _) => stale(id))
        ..addAll(flags);
      _loading = false;
    });
  }

  Future<void> _open(Map<String, Object?> row) async {
    await Navigator.of(context).push(requestChatRoute(row));
    // coming back: the request may have been accepted/declined/blocked in-chat,
    // so refresh the list + the home pin count.
    await appState.refreshContacts();
    await _load();
  }

  // one answer per card at a time: a double tap on accept would send two
  // acks and open the held messages twice
  final Set<String> _answering = {};

  Future<void> _accept(String id) async {
    if (!_answering.add(id)) return;
    HapticFeedback.selectionClick();
    final row = _rows.rows.where((r) => r['halo_id'] == id).firstOrNull;
    // the card answers once more only after the list read again, so a tap
    // on a card still shown answers nothing twice
    final steps = TraceSteps('accept tap');
    try {
      await session.acceptRequest(id);
      steps.step('row written');
      await appState.afterAccept(id);
      steps.step('accepted');
      if (mounted) showHaloToast(context, l10n.requestsAccepted);
      await _load();
      steps.step('requests read');
    } finally {
      _answering.remove(id);
    }
    // their chat opens, in place of this screen when no one else waits.
    // not under the lock, nor once they went somewhere else
    if (row == null || !mounted || lockGuard.isLocked()) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    steps.step('chat asked');
    if (_pending == 0) {
      unawaited(Navigator.of(context).pushReplacement(requestChatRoute(row)));
      return;
    }
    await _open(row);
  }

  Future<void> _decline(String id) async {
    if (!_answering.add(id)) return;
    HapticFeedback.selectionClick();
    try {
      await appState.declineRequest(id);
      // what they send from now on is dropped, kept nowhere
      if (mounted) showHaloToast(context, l10n.requestsDeclinedNotKept);
      await appState.refreshContacts();
      await _load();
    } finally {
      _answering.remove(id);
    }
  }

  Future<void> _block(String id) async {
    final row = _rows.rows.where((r) => r['halo_id'] == id).firstOrNull;
    final ok = await showConfirmSheet(
      context,
      // the name you gave or their checked @name, as the card says it
      title: l10n.requestsBlock(
        row == null
            ? id
            : requestTitle(
                '',
                nickname: row['nickname'] as String?,
                handle: row['handle'] as String?,
              ).ifEmpty(id),
      ),
      line: l10n.requestsNothingMoreFromThem,
      yes: l10n.commonBlock,
    );
    if (!ok || !mounted || !_answering.add(id)) return;
    // the sheet says their messages go: decline drops them, block shuts
    // the door
    try {
      await appState.declineRequest(id);
      await appState.block(id);
      await session.clearUnread(id);
      await appState.refreshContacts();
      await _load();
    } finally {
      _answering.remove(id);
    }
  }

  // dismissed for good: the row stays, so the check never runs on them again
  Future<void> _dismissShield(String id) async {
    await session.dismissShield(id);
    if (mounted) setState(() => _flags.remove(id));
  }

  Widget _card(Map<String, Object?> row, int i) {
    final id = row['halo_id'] as String;
    final leaving = _rows.leaving(row);
    return IgnorePointer(
      key: ValueKey('req_$id'),
      ignoring: leaving,
      child: FadeFold(
        leaving: leaving,
        child: GrowIn(
          active: _rows.fresh(row),
          child: StaggerIn(
            index: i,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _RequestCard(
                order: i,
                haloId: id,
                title: requestTitle(
                  id,
                  nickname: row['nickname'] as String?,
                  handle: row['handle'] as String?,
                ),
                avatar: (row['avatar'] as num?)?.toInt(),
                preview: _previews[id] ?? '',
                introducer: _introducers[id],
                flag: _flags[id],
                onDismissShield: () => _dismissShield(id),
                onTap: () => _open(row),
                onAccept: () => _accept(id),
                onDecline: () => _decline(id),
                onBlock: () => _block(id),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows.rows;
    // the cards built this frame have read whether they are new
    WidgetsBinding.instance.addPostFrameCallback((_) => _rows.built());
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: DeskPage(
        child: SafeArea(
          child: Column(
            children: [
              PageBar(title: l10n.requestsRequests, controller: _scroll),
              Expanded(
                child: _loading
                    ? const SizedBox.shrink()
                    // the last card folds away, then the empty page fades in
                    : FadeSwap(
                        child: rows.isEmpty
                            ? KeyedSubtree(
                                key: const ValueKey('none'),
                                child: _empty(),
                              )
                            : ListView(
                                key: const ValueKey('cards'),
                                controller: _scroll,
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  8,
                                  16,
                                  14,
                                ),
                                children: [
                                  for (final (i, row) in rows.indexed)
                                    _card(row, i),
                                ],
                              ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _empty() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 44),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: staggerAll([
            BreathingRing(
              size: 98,
              core: 66,
              child: Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  color: HaloColors.amberSoft,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.inbox_outlined,
                  color: HaloColors.amber,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.requestsNoRequests,
              textAlign: TextAlign.center,
              style: HaloType.serif(size: 24, color: HaloColors.text),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.requestsMessagesFromPeopleYou,
              textAlign: TextAlign.center,
              style: HaloType.sans(
                size: 12.5,
                color: HaloColors.text,
                height: 1.55,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// tap opens the conversation. an introduced row carries the vouching friend
// as an amber chip.
class _RequestCard extends StatelessWidget {
  final int order;
  final String haloId;
  // requestTitle: the name you gave, their checked @name, else the words
  final String title;
  final int? avatar;
  final String preview;
  final _Introducer? introducer;
  final ShieldFlag? flag;
  final Future<void> Function()? onDismissShield;
  final VoidCallback onTap;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback onBlock;
  const _RequestCard({
    required this.order,
    required this.haloId,
    required this.title,
    this.avatar,
    required this.preview,
    this.introducer,
    this.flag,
    this.onDismissShield,
    required this.onTap,
    required this.onAccept,
    required this.onDecline,
    required this.onBlock,
  });

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      scale: 0.98,
      haptic: false,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: HaloColors.line, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HaloHero(
                  tag: 'face-$haloId',
                  child: KryfoAvatar(seed: haloId, size: 44, choice: avatar),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              style: title == haloId
                                  ? HaloType.mono(
                                      size: 12,
                                      color: HaloColors.text,
                                      weight: FontWeight.w500,
                                    )
                                  : HaloType.sans(
                                      size: 14,
                                      color: HaloColors.text,
                                      weight: FontWeight.w600,
                                    ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      // a name in their place: the three words stay, small
                      if (title != haloId && title != l10n.requestsSomeoneNew)
                        Text(
                          haloId,
                          key: ValueKey('words-$haloId'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: HaloType.mono(
                            size: 10,
                            color: HaloColors.text,
                          ),
                        ),
                      if (introducer != null) ...[
                        const SizedBox(height: 6),
                        IntroducedBy(
                          label: introducer!.label,
                          seed: introducer!.seed,
                          avatar: introducer!.avatar,
                          verified: introducer!.verified,
                          delay: Duration(milliseconds: 60 * order + 180),
                        ),
                      ],
                      // nothing at all when the shield found nothing
                      if (flag != null)
                        ShieldNote(
                          key: ValueKey('shield-$haloId'),
                          flag: flag!,
                          margin: const EdgeInsets.only(top: 7),
                          delay: Duration(milliseconds: 60 * order + 220),
                          onDismiss: onDismissShield ?? () async {},
                        ),
                      const SizedBox(height: 4),
                      Text(
                        preview,
                        style: HaloType.sans(size: 13, color: HaloColors.text),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: HaloColors.text2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // the answers span the card under the face, and wrap to a second
            // line in a longer language or a bigger font
            Wrap(
              spacing: 8,
              children: [
                _Answer(
                  label: l10n.commonAccept,
                  filled: true,
                  onTap: onAccept,
                ),
                _Answer(label: l10n.requestsDecline, onTap: onDecline),
                _Answer(
                  label: l10n.commonBlock,
                  color: HaloColors.roseText,
                  onTap: onBlock,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// one answer on a request card: amber filled for accept, quiet for the rest
class _Answer extends StatelessWidget {
  final String label;
  final bool filled;
  final Color? color;
  final VoidCallback onTap;
  const _Answer({
    required this.label,
    required this.onTap,
    this.filled = false,
    this.color,
  });
  @override
  Widget build(BuildContext context) {
    final c = color ?? (filled ? HaloColors.onAmber : HaloColors.text2);
    // the answer gives its own haptic
    return PressScale(
      onTap: onTap,
      scale: 0.94,
      haptic: false,
      // the pill drawn, a finger's height taken around it
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Container(
          constraints: const BoxConstraints(minHeight: 34),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            color: filled ? HaloColors.amber : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            border: filled ? null : Border.all(color: HaloColors.line),
          ),
          child: Text(
            label,
            style: HaloType.sans(size: 12.5, weight: FontWeight.w600, color: c),
          ),
        ),
      ),
    );
  }
}

extension on String {
  String ifEmpty(String other) => isEmpty ? other : this;
}
