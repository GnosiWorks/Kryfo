// SPDX-License-Identifier: GPL-3.0-or-later
// claim a public handle. the one screen that makes someone findable by
// strangers, so it says what that costs first and is off until asked for.
// claiming or deleting fades one page into the other.
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../handle_repoint.dart' show handleRefusalLine;
import '../main.dart'
    show
        appState,
        sessionQuiet,
        AppStateProfile,
        AppStateRoute,
        AppStateSession;
import 'bridge_sheets.dart' show showFriendLinesSheet;
import '../handle_claim.dart';
import '../name_offer.dart' show kNameLockLive;
import '../theme.dart';
import '../widgets/confirm_sheet.dart';
import '../widgets/copied_mark.dart';
import '../widgets/ease_size.dart';
import '../widgets/halo_bar.dart';
import '../widgets/halo_buttons.dart';
import '../widgets/halo_switch.dart';
import '../widgets/motion.dart' show motionStill;
import '../widgets/press_scale.dart';
import '../widgets/stagger_in.dart';
import '../widgets/swap.dart';
import '../widgets/tick_mark.dart';
import '../widgets/written_field.dart';
import '../l10n/l10n.dart';
import '../widgets/shift_tap_guard.dart';
import '../wide/read_width.dart' show DeskPage;

class HandleScreen extends StatefulWidget {
  const HandleScreen({super.key});
  @override
  State<HandleScreen> createState() => _HandleScreenState();
}

class _HandleScreenState extends State<HandleScreen> {
  final _ctrl = TextEditingController();
  final _bio = TextEditingController();
  late final _c = HandleClaimer(_ctrl)..addListener(_redraw);
  String? _claimed;
  // claimed on this visit: the search switch glows once so it is seen
  bool _fresh = false;

  String get _state => _c.state;
  bool get _busy => _c.busy;
  bool get _slow => _c.slow;

  void _redraw() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _claimed = appState.myHandle;
    if (_claimed != null) {
      _ctrl.text = _claimed!;
      // ask the registry whose it is, so the card below tells the truth
      appState.checkHandle().then((_) {
        // a restore whose handle was let go since: the phone forgot it
        if (mounted) setState(() => _claimed = appState.myHandle);
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _ctrl.dispose();
    _bio.dispose();
    super.dispose();
  }

  Future<void> _claim() async {
    final h = _c.typed;
    final r = await _c.claim(bio: _bio.text.trim());
    if (r == null || !mounted) return;
    if (r == 'ok') {
      HapticFeedback.mediumImpact();
      setState(() {
        _claimed = h;
        _fresh = true;
      });
      showHaloToast(context, l10n.handleYouAre(h));
    } else {
      showHaloToast(context, handleRefusalLine(r, h));
    }
  }

  // the name is on this phone and under another key at the registry.
  // nothing here can release it; all that can be done is stop claiming it.
  Future<void> _forget() async {
    await appState.setMyHandle(null);
    if (!mounted) return;
    setState(() {
      _claimed = null;
      _ctrl.clear();
    });
    _c.reset();
  }

  Future<void> _release() async {
    final h = _claimed;
    if (h == null) return;
    // the name leaves the registry and this phone stops sending it: asked
    // first. the 30 days are said once the registry keeps them
    final sure = await showConfirmSheet(
      context,
      title: l10n.handleDeleteTitle(h),
      line: kNameLockLive
          ? '${l10n.handleDeleteLine} ${l10n.handleRemoveLock(h)}'
          : l10n.handleDeleteLine,
      yes: l10n.handleDeleteYes,
    );
    if (!sure || !mounted || _claimed != h) return;
    _c.busy = true;
    _c.asking(true);
    _redraw();
    final r = sessionQuiet
        ? await HandleClaimer.unreached()
        : await appState.releaseHandle(h);
    if (!mounted) return;
    _c.busy = false;
    _c.asking(false);
    _redraw();
    if (r == 'ok') {
      setState(() {
        _claimed = null;
        _ctrl.clear();
      });
      _c.reset();
      HapticFeedback.mediumImpact();
      showHaloToast(context, l10n.handleRemoved(h));
    } else {
      HapticFeedback.heavyImpact();
      showHaloToast(context, handleRefusalLine(r, h));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HaloColors.surface,
      appBar: AppBar(
        backgroundColor: HaloColors.surface,
        elevation: 0,
        title: Text(l10n.handlePublicHandle, style: HaloType.pageTitle()),
      ),
      body: DeskPage(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            40 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            FadeSwap(
              child: KeyedSubtree(
                key: ValueKey(
                  _claimed == null
                      ? 'claim'
                      : appState.handleForeign
                      ? 'foreign'
                      : 'claimed',
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: staggerAll(_page()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _page() {
    final free = _c.free;
    if (_claimed != null && appState.handleForeign) {
      return [
        _ForeignCard(handle: _claimed!, onForget: _forget),
        const SizedBox(height: 22),
      ];
    }
    if (_claimed != null) {
      return [
        _ClaimedCard(handle: _claimed!, busy: _busy, onRelease: _release),
        HandleSlowLine(show: _busy && _slow),
        const SizedBox(height: 14),
        _ListingCard(handle: _claimed!, fresh: _fresh),
        const SizedBox(height: 22),
      ];
    }
    return [
      Text(
        l10n.handleOptionalYourThreeWords,
        style: HaloType.sans(size: 13.5, color: HaloColors.text),
      ),
      const SizedBox(height: 20),
      HandleField(
        ctrl: _ctrl,
        hint: l10n.handleHintName,
        prefix: '@',
        onChanged: _c.onTyped,
        max: 20,
      ),
      const SizedBox(height: 8),
      HandleAvailability(
        state: _state,
        slow: _slow,
        suggestion: _c.suggestion,
        onSuggestion: _c.useSuggestion,
        onBridges: appState.inDecoyView
            ? null
            : () => showFriendLinesSheet(context, hint: true),
      ),
      const SizedBox(height: 18),
      HandleField(
        ctrl: _bio,
        hint: l10n.handleALineAboutYou,
        max: 200,
        lines: 2,
      ),
      const SizedBox(height: 22),
      const _RiskBlock(),
      const SizedBox(height: 20),
      // fills once the name is free
      HaloPrimaryButton(
        label: _busy ? l10n.handleClaiming : l10n.handleClaimThisHandle,
        busy: _busy,
        onTap: free ? _claim : null,
      ),
      HandleSlowLine(show: _busy && _slow),
    ];
  }
}

// being findable is a second choice after having a handle, off until made.
// on asks for a name to show beside the handle, and says what it costs.
class _ListingCard extends StatefulWidget {
  final String handle;
  // just claimed: the card's edge glows once
  final bool fresh;
  const _ListingCard({required this.handle, this.fresh = false});
  @override
  State<_ListingCard> createState() => _ListingCardState();
}

class _ListingCardState extends State<_ListingCard>
    with SingleTickerProviderStateMixin {
  bool _busy = false;
  // up and back down over 1200 ms, after the page has faded in
  late final _glow = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  Timer? _glowWait;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.fresh || _glowWait != null || motionStill(context)) return;
    _glowWait = Timer(const Duration(milliseconds: 300), () {
      if (mounted) _glow.forward();
    });
  }

  @override
  void dispose() {
    _glowWait?.cancel();
    _glow.dispose();
    super.dispose();
  }

  Future<void> _set(bool on) async {
    var name = '';
    if (on) {
      final n = await showInputSheet(
        context,
        title: l10n.handleNameInSearch,
        line: l10n.handleNameInSearchLine,
        hint: l10n.handleNameHint,
        save: l10n.handleShowMe,
        initial: appState.handleName,
        maxLength: 40,
      );
      if (n == null || !mounted) return;
      name = n;
    }
    HapticFeedback.selectionClick();
    setState(() => _busy = true);
    final r = await appState.setHandleListing(on, name: name);
    if (!mounted) return;
    setState(() => _busy = false);
    if (r == 'ok') {
      HapticFeedback.lightImpact();
      showHaloToast(
        context,
        on ? l10n.handleSearchOn(widget.handle) : l10n.handleSearchOff,
      );
    } else {
      showHaloToast(context, handleRefusalLine(r, widget.handle));
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = appState.handleListed;
    final name = appState.handleName;
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 14, 16),
      decoration: BoxDecoration(
        color: on
            ? Color.alphaBlend(
                HaloColors.amber.withValues(alpha: 0.07),
                HaloColors.surface2,
              )
            : HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: on ? HaloColors.amber.withValues(alpha: 0.5) : HaloColors.line,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.handleShowInSearch,
                      style: HaloType.sans(
                        size: 15,
                        weight: FontWeight.w600,
                        color: HaloColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // what each side does, crossfading as it flips
                    AnimatedSwitcher(
                      duration: motionStill(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 160),
                      layoutBuilder: (cur, prev) => Stack(
                        alignment: AlignmentDirectional.topStart,
                        children: [...prev, ?cur],
                      ),
                      child: Text(
                        on ? l10n.handleListOn : l10n.handleListOff,
                        key: ValueKey(on),
                        style: HaloType.sans(
                          size: 12.5,
                          color: HaloColors.text,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 160),
                opacity: _busy ? 0.4 : 1,
                child: IgnorePointer(
                  ignoring: _busy,
                  child: ExcludeSemantics(
                    child: HaloSwitch(value: on, onChanged: _set),
                  ),
                ),
              ),
            ],
          ),
          EaseSize(
            duration: const Duration(milliseconds: 220),
            child: _busy
                ? const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: HaloBar(value: null, height: 3),
                  )
                : on && name.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      l10n.handleShownAs(name),
                      style: HaloType.mono(
                        size: 11,
                        color: HaloColors.amberText,
                      ),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
    // one switch to a screen reader: the title, its line and the name
    // shown, and the whole card takes the tap
    return MergeSemantics(
      child: Semantics(
        toggled: on,
        child: PressScale(
          scale: 0.99,
          haptic: false,
          onTap: _busy ? null : () => _set(!on),
          child: AnimatedBuilder(
            animation: _glow,
            child: card,
            builder: (_, child) {
              final g = math.sin(_glow.value * math.pi);
              final t = Curves.easeOutCubic.transform(g.clamp(0.0, 1.0));
              // one box always, so the card under it keeps its state
              return DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    if (t > 0)
                      BoxShadow(
                        color: HaloColors.amber.withValues(alpha: 0.28),
                        spreadRadius: 3 * t,
                      ),
                  ],
                ),
                child: child,
              );
            },
          ),
        ),
      ),
    );
  }
}

// the handle and its public page's link. the link copies, with a tick on
// the row that says it did
class _ClaimedCard extends StatefulWidget {
  final String handle;
  final bool busy;
  final VoidCallback onRelease;
  const _ClaimedCard({
    required this.handle,
    required this.busy,
    required this.onRelease,
  });

  @override
  State<_ClaimedCard> createState() => _ClaimedCardState();
}

class _ClaimedCardState extends State<_ClaimedCard> {
  int _copies = 0;

  @override
  Widget build(BuildContext context) {
    final url = 'https://relay.kryfo.app/@${widget.handle}';
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 6),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HaloColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_outlined, size: 16, color: HaloColors.green),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  ltr('@${widget.handle}'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: HaloType.serif(size: 20, color: HaloColors.text),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.handleAnyoneWithThisLink,
            style: HaloType.sans(size: 13, color: HaloColors.text),
          ),
          const SizedBox(height: 14),
          PressScale(
            scale: 0.98,
            onTap: () {
              copySensitive(url);
              setState(() => _copies++);
              showHaloToast(context, l10n.handleLinkCopied);
            },
            child: Container(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
              decoration: BoxDecoration(
                color: HaloColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: HaloColors.line),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      url,
                      textDirection: TextDirection.ltr,
                      style: HaloType.mono(size: 11, color: HaloColors.text),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  CopiedMark(copies: _copies),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: PressScale(
              scale: 0.97,
              onTap: widget.busy ? null : widget.onRelease,
              child: SizedBox(
                height: 44,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: RiseSwap(
                    child: Text(
                      widget.busy
                          ? l10n.handleDeleting
                          : l10n.handleDeleteThisHandle,
                      key: ValueKey(widget.busy),
                      style: HaloType.mono(
                        size: 12,
                        color: HaloColors.roseText,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// the slow line speaks of tor: said only where the registry is asked over
// it. fast asks it straight
bool get _registryOverTor => appState.sendMode == 'private';

// a registry call that is taking its time. it opens its room
// and fades in, and folds away when the answer comes
class HandleSlowLine extends StatelessWidget {
  final bool show;
  const HandleSlowLine({super.key, required this.show});

  @override
  Widget build(BuildContext context) => EaseSize(
    child: AnimatedSwitcher(
      duration: motionStill(context)
          ? Duration.zero
          : const Duration(milliseconds: 220),
      child: show && _registryOverTor
          ? Padding(
              key: const ValueKey('slow'),
              padding: const EdgeInsetsDirectional.only(top: 10, start: 2),
              child: Text(
                l10n.handleStillReaching,
                style: HaloType.sans(
                  size: 12.5,
                  color: HaloColors.text,
                  height: 1.4,
                ),
              ),
            )
          : const SizedBox(key: ValueKey('none'), width: double.infinity),
    ),
  );
}

class HandleAvailability extends StatelessWidget {
  final String state;
  // the check is taking its time
  final bool slow;
  // a free name like a taken one, and what a tap on it does
  final String? suggestion;
  final VoidCallback? onSuggestion;
  const HandleAvailability({
    super.key,
    required this.state,
    this.slow = false,
    this.suggestion,
    this.onSuggestion,
    this.onBridges,
  });

  /// under the line that tor is not up: where a bridge comes from
  final VoidCallback? onBridges;

  @override
  Widget build(BuildContext context) {
    if (state.isEmpty) return const SizedBox(height: 16);
    late final String txt;
    late final Color c;
    if (state == 'checking') {
      txt = slow && _registryOverTor
          ? l10n.handleStillReaching
          : l10n.handleChecking;
      c = HaloColors.text;
    } else if (state == 'free') {
      txt = l10n.handleAvailable;
      c = HaloColors.greenText;
    } else if (state == 'taken') {
      txt = l10n.handleAlreadyTaken;
      c = HaloColors.roseText;
    } else if (state == 'back') {
      txt = l10n.handleTakeBack;
      c = HaloColors.greenText;
    } else if (state == 'shape') {
      txt = l10n.handleNameRule;
      c = HaloColors.amberText;
    } else {
      // a fixed line, whatever the engine or the registry said: busy and
      // no tor are said as such, anything else as out of reach
      txt = handleRefusalLine(state, '');
      c = HaloColors.amberText;
    }
    // each answer rises in over the last as the name is typed; a longer
    // one makes room for itself
    final line = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 16),
      child: RiseSwap(
        // a free name gets the drawn tick before its word
        child: state == 'free'
            ? Row(
                key: ValueKey(txt),
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(child: TickMark(color: c)),
                  const SizedBox(width: 5),
                  Text(txt, style: HaloType.mono(size: 11, color: c)),
                ],
              )
            : state == kNoTor && onBridges != null
            ? Column(
                key: ValueKey('$txt/bridges'),
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(txt, style: HaloType.mono(size: 11, color: c)),
                  const SizedBox(height: 6),
                  _BridgesLink(onTap: onBridges!),
                ],
              )
            : state == 'taken' && suggestion != null
            ? Column(
                key: ValueKey('$txt/$suggestion'),
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(txt, style: HaloType.mono(size: 11, color: c)),
                  const SizedBox(height: 6),
                  _Suggestion(name: suggestion!, onTap: onSuggestion),
                ],
              )
            : Text(
                txt,
                key: ValueKey(txt),
                style: HaloType.mono(size: 11, color: c),
              ),
      ),
    );
    // reduced motion: the room without animation
    if (motionStill(context)) return line;
    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      alignment: AlignmentDirectional.topStart,
      child: line,
    );
  }
}

/// under the tor line: the paste sheet with the ways to a private bridge
class _BridgesLink extends StatelessWidget {
  const _BridgesLink({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: PressScale(
        scale: 0.97,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Container(
          key: const ValueKey('handle-bridges'),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: HaloColors.violet.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: HaloColors.violet.withValues(alpha: 0.28),
            ),
          ),
          child: Text(
            l10n.handleGetABridge,
            style: HaloType.mono(size: 11, color: HaloColors.text),
          ),
        ),
      ),
    );
  }
}

/// a free name offered under a taken one: a tap puts it in the field
class _Suggestion extends StatelessWidget {
  const _Suggestion({required this.name, this.onTap});
  final String name;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: PressScale(
        scale: 0.97,
        onTap: onTap == null
            ? null
            : () {
                HapticFeedback.selectionClick();
                onTap!();
              },
        child: Container(
          key: const ValueKey('handle-suggestion'),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: HaloColors.green.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: HaloColors.green.withValues(alpha: 0.4)),
          ),
          child: Text(
            l10n.handleSuggestFree(name),
            style: HaloType.mono(size: 11, color: HaloColors.greenText),
          ),
        ),
      ),
    );
  }
}

class _RiskBlock extends StatelessWidget {
  const _RiskBlock();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 15),
      decoration: BoxDecoration(
        color: HaloColors.amber.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: HaloColors.amber.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.handleWhatAHandleDoes,
            style: HaloType.mono(
              size: 11,
              color: HaloColors.amberText,
              weight: FontWeight.w600,
              letter: 0.1,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            l10n.handleAnyoneWhoKnowsIt,
            style: HaloType.sans(size: 12.5, color: HaloColors.text),
          ),
        ],
      ),
    );
  }
}

// lights up while it is typed in, as the add someone sheet's field does
class HandleField extends StatefulWidget {
  final TextEditingController ctrl;
  // null: no hint, the field's prefix and the page say what goes in
  final String? hint;
  final String? prefix;
  final ValueChanged<String>? onChanged;
  final int max;
  final int lines;
  const HandleField({
    super.key,
    required this.ctrl,
    this.hint,
    this.prefix,
    this.onChanged,
    this.max = 40,
    this.lines = 1,
  });

  @override
  State<HandleField> createState() => _HandleFieldState();
}

class _HandleFieldState extends State<HandleField> {
  bool _lit = false;

  @override
  Widget build(BuildContext context) {
    final ltr = widget.prefix != null;
    return Focus(
      onFocusChange: (v) => setState(() => _lit = v),
      child: AnimatedContainer(
        duration: motionStill(context)
            ? Duration.zero
            : const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _lit
                ? HaloColors.amber.withValues(alpha: 0.7)
                : HaloColors.line,
          ),
        ),
        // a handle is latin left to right, so the @ leads it in every
        // language. other text runs the way it is written
        child: WrittenDir(
          controller: widget.ctrl,
          builder: (dir) => Row(
            textDirection: ltr ? TextDirection.ltr : null,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.prefix != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 14, end: 2),
                  child: Text(
                    widget.prefix!,
                    style: HaloType.mono(size: 14, color: HaloColors.amberText),
                  ),
                ),
              Expanded(
                child: ShiftTapGuard(
                  controller: widget.ctrl,
                  child: TextField(
                    textDirection: ltr ? TextDirection.ltr : dir,
                    controller: widget.ctrl,
                    enableIMEPersonalizedLearning: false,
                    onChanged: widget.onChanged,
                    maxLength: widget.max,
                    minLines: widget.lines,
                    maxLines: widget.lines,
                    cursorColor: HaloColors.amber,
                    style: HaloType.mono(size: 14, color: HaloColors.text),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      counterText: '',
                      hintText: widget.hint,
                      hintStyle: HaloType.mono(
                        size: 14,
                        color: HaloColors.text3,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// shown in place of the claimed card when the registry holds the name
// under a key that is not this phone's
class _ForeignCard extends StatelessWidget {
  final String handle;
  final VoidCallback onForget;
  const _ForeignCard({required this.handle, required this.onForget});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: HaloColors.rose, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.handleIsNotYoursOnShown(handle),
            style: HaloType.serif(size: 19, color: HaloColors.text),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.handleTheRegistryHoldsItShown(handle),
            style: HaloType.sans(size: 13, color: HaloColors.text, height: 1.5),
          ),
          const SizedBox(height: 14),
          PressScale(
            scale: 0.97,
            onTap: onForget,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: HaloColors.line),
              ),
              child: Text(
                l10n.handleForgetItOnThisShown,
                style: HaloType.sans(
                  size: 13.5,
                  weight: FontWeight.w600,
                  color: HaloColors.text,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
