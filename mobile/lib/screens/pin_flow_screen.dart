// SPDX-License-Identifier: GPL-3.0-or-later
// setting up an extra pin step by step: what it does, the current pin, the
// new pin twice. the words change above the pad; the pad stays where it is.
// hidden chats go on from there: the forget page, the vault made, the chats
// to hide, a backup that holds them. after a restore that brought hidden
// chats it asks for their new pin, and the app pin first if there is none.
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart' hide LockState;
import 'package:flutter/services.dart';

import '../contact_name.dart';
import '../backup.dart' show sealRestoredHidden;
import '../desktop/desktop_mode.dart' show onDesktop;
import '../l10n/l10n.dart';
import '../last_backup.dart' show loadLastBackup;
import '../lock_state.dart';
import '../main.dart'
    show appState, session, linkedRole, AppStateVault, AppStateSession;
import '../pass_rules.dart';
import '../pin_shield.dart';
import '../theme.dart';
import '../widgets/fit_column.dart';
import '../widgets/halo_buttons.dart';
import '../widgets/motion.dart' show haloRoute;
import '../widgets/pass_pad.dart';
import '../widgets/pin_pad.dart';
import '../widgets/press_scale.dart';
import '../widgets/swap.dart';
import '../wipe.dart';
import 'backup_screen.dart';
import 'hide_picker.dart';
import '../wide/read_width.dart' show DeskPage;

enum PinFlow { wipe, decoy, vault }

enum _Step {
  intro,
  check,
  appChoose,
  appConfirm,
  choose,
  confirm,
  forget,
  making,
  pick,
  backup,
  done,
}

// what App lock and its flows reach of the app: the app's own, or stand-ins
// in the tests
class PinsHost {
  const PinsHost();

  Listenable get changes => appState;
  // a linked device has neither: they are its phone's
  bool get decoyAndVault => !linkedRole;
  bool get hasDecoy => appState.hasDecoy;
  Future<bool> setDecoyPin(String pin) => appState.setDecoyPin(pin);
  Future<void> removeDecoy() => appState.removeDecoy();
  Future<bool> createVault(String pin) => appState.createVault(pin);
  Future<int> hideChats({
    List<String> people = const [],
    List<String> groups = const [],
  }) => appState.hideChats(people: people, groups: groups);
  Future<void> vaultSetupDone() => appState.vaultSetupDone();
  Future<void> removeVault() => appState.removeVault();
  Future<void> destroyVault() => appState.destroyVault();

  // what can be hidden: the groups and chats on show that are not hidden
  // already. rooms, requests and blocked people stay where they are
  List<HideChoice> hideable() => [
    for (final g in appState.groups)
      if (g.expiresAt == null && !session.isHidden(g.groupId))
        HideChoice(
          id: g.groupId,
          name: g.name,
          group: true,
          members: g.memberCount,
        ),
    for (final c in appState.contacts)
      if (!c.blocked && !session.isHidden(c.haloId))
        HideChoice(
          id: c.haloId,
          name: contactName(c.haloId, c.nickname).main,
          avatar: c.avatar,
        ),
  ];

  // the backup offered once the chats are hidden holds them
  Future<void> backup(BuildContext context) => Navigator.of(
    context,
  ).push(haloRoute(const BackupScreen(withHiddenChats: true)));

  // whether this side ever handed a backup out. a linked device makes
  // none, and one that cannot tell asks nothing
  Future<bool> backedUp() async {
    if (linkedRole) return true;
    try {
      return await loadLastBackup(session.container) != null;
    } catch (_) {
      return true;
    }
  }

  // the backup, from the line that offers one before a pin is set
  Future<void> backupFirst(BuildContext context) =>
      Navigator.of(context).push(haloRoute(const BackupScreen()));

  // hidden chats a restore brought, sealed under the pin just chosen
  Future<bool> sealRestored(LockState lock, String pin) =>
      sealRestoredHidden(lock, pin);
}

class PinFlowScreen extends StatefulWidget {
  const PinFlowScreen({
    super.key,
    required this.flow,
    this.skipIntro = false,
    this.restoring = false,
    this.lock,
    this.host = const PinsHost(),
  });
  final PinFlow flow;
  // a change of an existing pin: they have read it all once already
  final bool skipIntro;
  // hidden chats a restore brought: their new pin, with no way back out,
  // since their key waits only in memory
  final bool restoring;
  // the app's own lock when null
  final LockState? lock;
  final PinsHost host;
  @override
  State<PinFlowScreen> createState() => _PinFlowScreenState();
}

class _PinFlowScreenState extends State<PinFlowScreen>
    with SingleTickerProviderStateMixin, PinShield {
  late _Step _step = widget.skipIntro ? _Step.check : _Step.intro;
  String _pin = '';
  String _first = '';
  // the hidden chats pin being changed, as the check took it
  String _old = '';
  // the forget page was read: a pin in use sends them back to choosing only
  bool _understood = false;
  String? _error;
  bool _busy = false;
  // forward or back, for the direction the next page comes in from
  bool _forward = true;
  // letters for a hidden chats passphrase: on the check, where a vault's own
  // phrase is taken, and on a vault's choose and confirm. every page opens
  // on digits but confirm, which keeps what choose used
  bool _letters = false;
  late final AnimationController _shake;
  // no backup yet: the intro offers one, once, softly
  bool _noBackup = false;

  LockState get _lock => widget.lock ?? lockState;
  bool get _wipe => widget.flow == PinFlow.wipe;
  bool get _vault => widget.flow == PinFlow.vault;
  // a new pin for the hidden chats already there, from inside them
  bool get _changing => _vault && widget.skipIntro;
  // hidden chats a restore brought, waiting for their pin
  bool get _restoring => _vault && widget.restoring;
  // no app lock yet: its pin comes first. a lock turned off in the decoy
  // counts as none, as it does everywhere else there
  late final bool _needsLock = _restoring && !_lock.lockOn;
  // the flow that made a new vault, whose key goes however it ends
  bool get _setup => _vault && !widget.skipIntro && !widget.restoring;
  Color get _tint => _wipe
      ? HaloColors.rose
      : _vault
      ? HaloColors.violet
      : HaloColors.amber;
  // a hidden chats pin takes six digits. the pin that lets them in takes
  // what any pin does
  int get _min => _vault && (_step == _Step.choose || _step == _Step.confirm)
      ? (_letters ? kPassMin : kVaultPinMin)
      : kPinMin;
  bool get _lettersHere =>
      _step == _Step.check ||
      (_vault && (_step == _Step.choose || _step == _Step.confirm));
  // the phrase being chosen, as the engine will read it
  bool get _choosingPhrase =>
      _letters && _vault && (_step == _Step.choose || _step == _Step.confirm);
  bool get _still => MediaQuery.of(context).disableAnimations;

  @override
  void initState() {
    super.initState();
    _shake = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    if (!widget.skipIntro && !widget.restoring) unawaited(_readBackup());
  }

  Future<void> _readBackup() async {
    final made = await widget.host.backedUp();
    if (mounted && made == _noBackup) setState(() => _noBackup = !made);
  }

  Future<void> _backupFirst() async {
    if (_busy) return;
    HapticFeedback.selectionClick();
    await widget.host.backupFirst(context);
    if (mounted) await _readBackup();
  }

  @override
  void dispose() {
    _shake.dispose();
    // the new vault's key goes however the flow ends
    if (_setup) unawaited(widget.host.vaultSetupDone());
    super.dispose();
  }

  void _go(_Step s, {bool forward = true}) {
    setState(() {
      _forward = forward;
      _letters =
          _letters && _vault && (s == _Step.choose || s == _Step.confirm);
      _step = s;
      _pin = '';
      _error = null;
    });
    if (s == _Step.done && _setup) unawaited(widget.host.vaultSetupDone());
  }

  Future<void> _fail(String why) async {
    HapticFeedback.heavyImpact();
    setState(() => _error = why);
    if (!_still) await _shake.forward(from: 0);
    if (mounted) setState(() => _pin = '');
  }

  // the new pin did not take: back to choosing it, saying why
  Future<void> _again(String why, {_Step to = _Step.choose}) async {
    await _fail(why);
    if (!mounted) return;
    _go(to, forward: false);
    setState(() => _error = why);
  }

  void _onDigit(String d) {
    if (_busy || _pin.length >= kPinMax) return;
    setState(() {
      _pin += d;
      _error = null;
    });
  }

  void _back() {
    if (_busy || _pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  // a phrase under the minimum: the reason, where the hint was
  void _short() {
    if (_busy) return;
    HapticFeedback.heavyImpact();
    setState(() => _error = l10n.lockWordsTooShortAtLeast(kPassMin));
    if (!_still) _shake.forward(from: 0);
  }

  void _onText(String t) {
    if (_busy) return;
    setState(() {
      _pin = t;
      _error = null;
    });
  }

  Future<void> _submit() async {
    if (_busy || passLength(_pin) < _min) return;
    setState(() => _busy = true);
    try {
      switch (_step) {
        case _Step.check:
          final r = await _lock.confirmPin(_pin, changesVault: _changing);
          if (r == PinResult.panic) {
            await wipeHalo();
            return;
          }
          if (r != PinResult.normal) {
            await _fail(
              r == PinResult.throttled
                  ? tooManyTriesLine(_lock.throttleLeft)
                  : r == PinResult.unavailable
                  ? keyNoteLine(_lock)
                  : l10n.lockNotIt,
            );
            return;
          }
          if (_changing) _old = _pin;
          HapticFeedback.selectionClick();
          _go(_Step.choose);
        case _Step.appChoose:
          _first = _pin;
          HapticFeedback.selectionClick();
          _go(_Step.appConfirm);
        case _Step.appConfirm:
          if (passFold(_pin) != passFold(_first)) {
            await _again(
              l10n.panicSetupThoseWereDifferentFrom,
              to: _Step.appChoose,
            );
            return;
          }
          if (!await _lock.setupPin(_pin)) {
            await _again(pinNotTakenLine(_lock), to: _Step.appChoose);
            return;
          }
          _first = '';
          HapticFeedback.mediumImpact();
          _go(_Step.choose);
        case _Step.choose:
          _first = _pin;
          HapticFeedback.selectionClick();
          _go(_Step.confirm);
        case _Step.confirm:
          if (passFold(_pin) != passFold(_first)) {
            await _again(l10n.panicSetupThoseWereDifferentFrom);
            return;
          }
          if (_vault) {
            await _vaultPin();
            return;
          }
          final ok = _wipe
              ? await _lock.setupPanicPin(_pin)
              : _lock.inDecoy
              ? await _lock.setupDecoyPin(_pin)
              : await widget.host.setDecoyPin(_pin);
          if (!ok) {
            await _again(pinNotTakenLine(_lock));
            return;
          }
          HapticFeedback.mediumImpact();
          _go(_Step.done);
        case _Step.intro:
        case _Step.forget:
        case _Step.making:
        case _Step.pick:
        case _Step.backup:
        case _Step.done:
          break;
      }
    } catch (e) {
      await _again(
        e is PinKeyBusy ? l10n.lockKeyBusy : l10n.flowNotSet,
        to: _step == _Step.appConfirm ? _Step.appChoose : _Step.choose,
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // the hidden chats pin, confirmed. a change seals the same key under it;
  // a setup says what forgetting it means, once, before anything is made
  Future<void> _vaultPin() async {
    if (_changing) {
      if (!await _lock.rewrapVaultPin(_old, _first)) {
        await _again(pinNotTakenLine(_lock));
        return;
      }
      _old = '';
      _first = '';
      HapticFeedback.mediumImpact();
      _go(_Step.done);
      return;
    }
    if (_understood) {
      await _make();
      return;
    }
    HapticFeedback.mediumImpact();
    _go(_Step.forget);
  }

  // any old vault goes and the new one is made, or the one a restore
  // brought is sealed. a pin already in use shows only here, once the old
  // one is gone: back to choosing another
  Future<void> _make() async {
    _go(_Step.making);
    setState(() => _busy = true);
    try {
      final ok = _restoring
          ? await widget.host.sealRestored(_lock, _first)
          : await widget.host.createVault(_first);
      if (!mounted) return;
      if (!ok) {
        await _rechoose(pinNotTakenLine(_lock));
        return;
      }
      _first = '';
      HapticFeedback.lightImpact();
      _go(_restoring ? _Step.done : _Step.pick);
    } catch (e) {
      if (mounted) {
        await _rechoose(e is PinKeyBusy ? l10n.lockKeyBusy : l10n.flowNotSet);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _rechoose(String why) async {
    HapticFeedback.heavyImpact();
    _go(_Step.choose, forward: false);
    setState(() => _error = why);
    if (!_still) await _shake.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final still = _still;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // a new page comes in from the side reading goes towards
    final from = (_forward ? 1.0 : -1.0) * (rtl ? -1 : 1);
    return PopScope(
      canPop: !_busy && !_restoring,
      child: Scaffold(
        backgroundColor: HaloColors.ink,
        appBar: AppBar(
          backgroundColor: HaloColors.ink,
          elevation: 0,
          automaticallyImplyLeading: !_restoring,
          // the page scrolls under it on a small screen: no tint comes in
          scrolledUnderElevation: 0,
          iconTheme: IconThemeData(color: HaloColors.text2),
        ),
        body: DeskPage(
          child: SafeArea(
            child: AnimatedSwitcher(
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 240),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, a) {
                final entering = child.key == ValueKey(_step);
                return FadeTransition(
                  opacity: a,
                  child: SlideTransition(
                    position: Tween(
                      begin: Offset((entering ? 0.18 : -0.18) * from, 0),
                      end: Offset.zero,
                    ).animate(a),
                    child: child,
                  ),
                );
              },
              child: KeyedSubtree(key: ValueKey(_step), child: _page()),
            ),
          ),
        ),
      ),
    );
  }

  Widget _page() => switch (_step) {
    _Step.intro => _intro(),
    _Step.forget => _forget(),
    _Step.making => _making(),
    _Step.pick => HidePicker(
      chats: widget.host.hideable(),
      line: l10n.flowVaultPickLine,
      onBusy: (b) => setState(() => _busy = b),
      onHide: (people, groups) =>
          widget.host.hideChats(people: people, groups: groups),
      // nothing hidden yet: a backup would hold nothing of it
      onDone: (n) => _go(n > 0 ? _Step.backup : _Step.done),
    ),
    _Step.backup => _backupOffer(),
    _Step.done => _done(),
    _ => _pad(),
  };

  Widget _intro() {
    final lines = switch (widget.flow) {
      PinFlow.wipe => [
        (Icons.delete_sweep_outlined, l10n.flowWipe1Shown),
        (Icons.layers_clear_outlined, l10n.flowWipe2),
        (Icons.gavel_outlined, l10n.flowLawShown),
      ],
      PinFlow.decoy => [
        (Icons.inbox_outlined, l10n.flowDecoy1),
        if (_lock.bioSupported) (Icons.fingerprint, l10n.flowDecoyFinger),
        (Icons.dialpad_outlined, l10n.flowDecoyDigits),
        (Icons.notifications_off_outlined, l10n.flowDecoyShadeShown),
        (Icons.gavel_outlined, l10n.flowLawShown),
      ],
      PinFlow.vault when _restoring => [
        (Icons.visibility_off_outlined, l10n.restoreChooseHiddenPin),
        if (_needsLock)
          (Icons.lock_outline_rounded, l10n.restoreHiddenLockFirst),
        (Icons.gavel_outlined, l10n.flowLawShown),
      ],
      PinFlow.vault => [
        (Icons.visibility_off_outlined, l10n.flowVault1),
        (Icons.notifications_off_outlined, l10n.flowVault2),
        // no finger on a computer
        if (!onDesktop) (Icons.fingerprint, l10n.flowVaultFinger),
        (Icons.dialpad_outlined, l10n.flowVaultDigits),
        (Icons.autorenew_rounded, l10n.flowVaultReplaceShown),
        (Icons.gavel_outlined, l10n.flowLawShown),
      ],
    };
    return FitColumn(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: _tint.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(
            switch (widget.flow) {
              PinFlow.wipe => Icons.local_fire_department_outlined,
              PinFlow.decoy => Icons.theater_comedy_outlined,
              PinFlow.vault => Icons.visibility_off_outlined,
            },
            color: _tint,
            size: 28,
          ),
        ),
        const SizedBox(height: 18),
        Text(switch (widget.flow) {
          PinFlow.wipe => l10n.flowWipeTitle,
          PinFlow.decoy => l10n.flowDecoyTitle,
          PinFlow.vault => l10n.flowVaultTitle,
        }, style: HaloType.serif(size: 30, color: HaloColors.text)),
        const SizedBox(height: 18),
        for (final (icon, line) in lines) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(icon, size: 18, color: _tint),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  line,
                  style: HaloType.sans(
                    size: 14,
                    color: HaloColors.text,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
        ],
        const Spacer(),
        if (_noBackup)
          Semantics(
            button: true,
            child: PressScale(
              onTap: _backupFirst,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  l10n.flowBackupFirst,
                  key: const ValueKey('backupFirst'),
                  textAlign: TextAlign.center,
                  style: HaloType.sans(size: 14, color: HaloColors.amberText),
                ),
              ),
            ),
          ),
        const SizedBox(height: 12),
        _button(l10n.commonContinue, () {
          HapticFeedback.selectionClick();
          _go(
            !_restoring
                ? _Step.check
                : _needsLock
                ? _Step.appChoose
                : _Step.choose,
          );
        }),
      ],
    );
  }

  Widget _pad() {
    final title = switch (_step) {
      _Step.check => l10n.flowEnterYourPin,
      _Step.appChoose => l10n.lockSetupSetAPin,
      _Step.confirm || _Step.appConfirm => l10n.panicSetupOnceMore,
      _ => switch (widget.flow) {
        PinFlow.wipe => l10n.flowWipeChoose,
        PinFlow.decoy => l10n.flowDecoyChoose,
        PinFlow.vault => l10n.flowVaultChoose,
      },
    };
    final line = switch (_step) {
      _Step.check =>
        _changing ? l10n.flowEnterHiddenPinLine : l10n.flowEnterYourPinLine,
      // six digits suggested, so the two pins look alike
      _Step.appChoose => l10n.flowVaultDigits,
      _Step.confirm when _choosingPhrase => l10n.flowVaultPassAgain,
      _Step.confirm || _Step.appConfirm => l10n.panicSetupTheSameFourDigits,
      _ when _choosingPhrase => l10n.flowVaultPassLineShown,
      _ => switch (widget.flow) {
        PinFlow.wipe => l10n.pinsWipeLineShown,
        PinFlow.decoy => l10n.flowDecoyDigits,
        PinFlow.vault => l10n.flowVaultChooseLine,
      },
    };
    // making a decoy or the first pin takes a few seconds: the line says
    // so. hidden chats are made on a page of their own
    final making =
        _busy &&
        ((_step == _Step.confirm && !_vault) || _step == _Step.appConfirm);
    final app =
        _step == _Step.check ||
        _step == _Step.appChoose ||
        _step == _Step.appConfirm;
    return FitColumn(
      children: [
        const Spacer(flex: 2),
        Text(
          title,
          textAlign: TextAlign.center,
          style: HaloType.serif(size: 30, color: HaloColors.text),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          // a refusal rises in over the hint, and the hint back over it
          child: RiseSwap(
            alignment: Alignment.center,
            // an error is heard as it appears
            child: Semantics(
              key: ValueKey(
                making
                    ? ('making', '')
                    : _error != null
                    ? ('error', _error!)
                    : ('line', line),
              ),
              liveRegion: _error != null,
              child: Text(
                making ? l10n.newGroupCreating : _error ?? line,
                textAlign: TextAlign.center,
                style: HaloType.sans(
                  size: 13,
                  color: _error != null ? HaloColors.roseText : HaloColors.text,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        PinDots(
          filled: passLength(_pin),
          color: app ? HaloColors.amber : _tint,
          wrong: _error != null,
          shake: _shake,
          min: _min.clamp(kPinMin, kPinMax),
          letters: _letters,
        ),
        // how strong the phrase being chosen is
        if (_choosingPhrase && _step == _Step.choose) ...[
          const SizedBox(height: 18),
          PassStrength(text: _pin),
        ],
        const Spacer(flex: 3),
        if (_lettersHere)
          PassPad(
            letters: _letters,
            onLetters: (v) => setState(() {
              _letters = v;
              _pin = '';
              _error = null;
            }),
            onDigit: _onDigit,
            onBack: _back,
            onText: _onText,
            text: _pin,
            onEnter: _submit,
            canEnter: passLength(_pin) >= _min,
            enabled: !_busy,
            onShort: _choosingPhrase ? _short : null,
          )
        else
          PinPad(
            onDigit: _onDigit,
            onBack: _back,
            onEnter: _submit,
            canEnter: _pin.length >= _min,
            enabled: !_busy,
          ),
        if (!_lettersHere) const SizedBox(height: kPassKeyRoom),
        const SizedBox(height: 12),
      ],
    );
  }

  // what forgetting the hidden chats pin means, large, with one way on
  Widget _forget() => FitColumn(
    padding: const EdgeInsets.fromLTRB(28, 8, 28, 20),
    children: [
      const Spacer(flex: 2),
      _Badge(icon: Icons.key_outlined, tint: HaloColors.rose),
      const SizedBox(height: 22),
      Text(
        l10n.flowVaultForgetTitle,
        textAlign: TextAlign.center,
        style: HaloType.serif(size: 30, color: HaloColors.text),
      ),
      const SizedBox(height: 16),
      Text(
        l10n.flowVaultForget,
        textAlign: TextAlign.center,
        style: HaloType.serif(size: 21, color: HaloColors.text, height: 1.4),
      ),
      const Spacer(flex: 3),
      _button(l10n.flowVaultForgetOk, () {
        if (_busy) return;
        _understood = true;
        unawaited(_make());
      }),
    ],
  );

  Widget _making() => FitColumn(
    padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
    children: [
      const Spacer(flex: 2),
      _Working(tint: _tint),
      const SizedBox(height: 22),
      Text(
        l10n.newGroupCreating,
        textAlign: TextAlign.center,
        style: HaloType.serif(size: 24, color: HaloColors.text),
      ),
      const Spacer(flex: 3),
    ],
  );

  // the backup comes after the picking, so it holds the chats just hidden
  Widget _backupOffer() => FitColumn(
    padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
    children: [
      const Spacer(flex: 2),
      _Badge(icon: Icons.save_alt_rounded, tint: HaloColors.amber),
      const SizedBox(height: 22),
      Text(
        l10n.flowVaultBackupTitle,
        textAlign: TextAlign.center,
        style: HaloType.serif(size: 28, color: HaloColors.text),
      ),
      const SizedBox(height: 10),
      Text(
        l10n.flowVaultBackupLine,
        textAlign: TextAlign.center,
        style: HaloType.sans(size: 14, color: HaloColors.text, height: 1.45),
      ),
      const Spacer(flex: 3),
      _button(l10n.flowVaultBackupNow, () async {
        if (_busy) return;
        _busy = true;
        try {
          await widget.host.backup(context);
        } finally {
          _busy = false;
        }
        if (mounted) _go(_Step.done);
      }),
      const SizedBox(height: 6),
      _quiet(l10n.flowVaultNotNow, () => _go(_Step.done)),
    ],
  );

  Widget _done() {
    final still = _still;
    final (title, line) = switch (widget.flow) {
      PinFlow.wipe => (l10n.flowWipeDone, l10n.flowWipeDoneLine),
      PinFlow.decoy => (l10n.flowDecoyDone, l10n.flowDecoyDoneLine),
      PinFlow.vault when _changing => (
        l10n.flowVaultChanged,
        l10n.flowVaultChangedLine,
      ),
      PinFlow.vault => (l10n.flowVaultDone, l10n.flowVaultDoneLine),
    };
    return FitColumn(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      children: [
        const Spacer(flex: 2),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0.6, end: 1),
          duration: still ? Duration.zero : const Duration(milliseconds: 280),
          curve: Curves.easeOutBack,
          builder: (context, v, child) =>
              Transform.scale(scale: v, child: child),
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: _tint.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.check_rounded, color: _tint, size: 36),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          title,
          textAlign: TextAlign.center,
          style: HaloType.serif(size: 28, color: HaloColors.text),
        ),
        const SizedBox(height: 10),
        Text(
          line,
          textAlign: TextAlign.center,
          style: HaloType.sans(size: 14, color: HaloColors.text, height: 1.45),
        ),
        const Spacer(flex: 3),
        _button(l10n.commonDone, () => Navigator.of(context).pop(true)),
      ],
    );
  }

  Widget _button(String label, VoidCallback onTap) =>
      HaloPrimaryButton(label: label, onTap: onTap);

  Widget _quiet(String label, VoidCallback onTap) => Semantics(
    button: true,
    child: PressScale(
      onTap: onTap,
      child: Container(
        height: 46,
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(
          label,
          style: HaloType.sans(size: 14, color: HaloColors.text),
        ),
      ),
    ),
  );
}

// an icon in a soft round of its colour, heading a page
class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.tint});
  final IconData icon;
  final Color tint;

  @override
  Widget build(BuildContext context) => Container(
    width: 72,
    height: 72,
    decoration: BoxDecoration(
      color: tint.withValues(alpha: 0.14),
      shape: BoxShape.circle,
    ),
    child: Icon(icon, color: tint, size: 34),
  );
}

// an arc going round the hidden chats glyph while the vault is made. still
// with reduced motion: the words say it is working
class _Working extends StatefulWidget {
  const _Working({required this.tint});
  final Color tint;

  @override
  State<_Working> createState() => _WorkingState();
}

class _WorkingState extends State<_Working>
    with SingleTickerProviderStateMixin {
  late final AnimationController _turn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _turn.stop();
    } else if (!_turn.isAnimating) {
      _turn.repeat();
    }
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 88,
    height: 88,
    child: Stack(
      alignment: Alignment.center,
      children: [
        _Badge(icon: Icons.visibility_off_outlined, tint: widget.tint),
        RotationTransition(
          turns: _turn,
          child: CustomPaint(
            size: const Size.square(88),
            painter: _Arc(widget.tint, HaloColors.line),
          ),
        ),
      ],
    ),
  );
}

class _Arc extends CustomPainter {
  _Arc(this.tint, this.track);
  final Color tint;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(1.5, 1.5, size.width - 3, size.height - 3);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, p..color = track);
    canvas.drawArc(r, -math.pi / 2, math.pi * 0.55, false, p..color = tint);
  }

  @override
  bool shouldRepaint(_Arc old) => old.tint != tint || old.track != track;
}
