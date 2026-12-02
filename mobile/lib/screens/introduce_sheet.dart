// SPDX-License-Identifier: GPL-3.0-or-later
// "introduce <B> to...": pick an accepted contact, add a line if you like,
// and both get the other's card. a sheet, not a screen: one decision made
// from inside a conversation.
import '../desktop/desktop_mode.dart' show onDesktop;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../intro_budget.dart';
import '../container.dart';
import '../main.dart' show appState, session, AppStateContacts;
import '../screens/home_screen.dart' show ContactPreview;
import '../theme.dart';
import '../vouch_text.dart';
import '../widgets/contact_pick_row.dart';
import '../widgets/notice_banner.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/ease_size.dart';
import '../widgets/motion.dart' show motionStill;
import '../widgets/press_scale.dart';
import '../widgets/stagger_in.dart';
import '../l10n/l10n.dart';
import '../widgets/shift_tap_guard.dart';

const _noteMax = 40;

// the sheet hands back what to say; the toast is shown from here, after
// the sheet is gone, so the messenger never sees a half-popped scaffold.
Future<void> showIntroduceSheet(
  BuildContext context, {
  required String peerId,
  required String peerName,
}) async {
  final toast = await showHaloSheet<String>(
    context,
    scroll: true,
    builder: (_) => _IntroduceSheet(peerId: peerId, peerName: peerName),
  );
  if (toast != null && context.mounted) showHaloToast(context, toast);
}

// what an introduction of [b] and [c] says once it is sent
String introduceOutcome(({bool toFirst, bool toSecond}) r, String b, String c) {
  if (r.toFirst && r.toSecond) return l10n.introduceIntroduced(b, c);
  if (r.toFirst) return l10n.introduceGotItButCould(b, c);
  if (r.toSecond) return l10n.introduceGotItButCouldNotBe(c, b);
  return l10n.introduceCouldNotReachEither;
}

class _IntroduceSheet extends StatefulWidget {
  final String peerId;
  final String peerName;
  const _IntroduceSheet({required this.peerId, required this.peerName});
  @override
  State<_IntroduceSheet> createState() => _IntroduceSheetState();
}

class _IntroduceSheetState extends State<_IntroduceSheet> {
  final _noteCtrl = TextEditingController();
  String? _picked;
  IntroBudget? _budget;
  bool _sending = false;
  // the identity whose count this is
  late final HaloContainer _counted;

  @override
  void initState() {
    super.initState();
    _counted = session.container;
    IntroBudget.load(_counted).then((b) {
      if (mounted) setState(() => _budget = b);
    });
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  List<ContactPreview> get _others => appState.contacts
      .where((c) => c.haloId != widget.peerId && !c.blocked)
      .toList();

  int get _now => DateTime.now().millisecondsSinceEpoch;
  int get _left => _budget?.leftAt(_now) ?? 0;
  bool get _canSend =>
      _picked != null && !_sending && _budget != null && _left > 0;

  String _nameOf(String id) {
    for (final c in appState.contacts) {
      // an introduction names them as their words do, or as you named
      // them: never by an @name, which can change owner
      if (c.haloId == id) {
        final n = c.nickname?.trim();
        return n == null || n.isEmpty ? id : n;
      }
    }
    return id;
  }

  Future<void> _go() async {
    final other = _picked;
    if (other == null || !_canSend) return;
    HapticFeedback.mediumImpact();
    setState(() => _sending = true);
    final r = await appState.introduce(
      widget.peerId,
      other,
      note: _noteCtrl.text.trim(),
    );
    if (!mounted) return;
    final any = r.toFirst || r.toSecond;
    if (any) {
      final b = _budget!.recordAt(_now);
      await b.save(_now, _counted);
      if (!mounted) return;
      _budget = b;
    }
    final b = widget.peerName;
    final c = _nameOf(other);
    final said = introduceOutcome(r, b, c);
    if (any) {
      Navigator.of(context).pop(said);
    } else {
      setState(() => _sending = false);
      showHaloToast(context, said);
    }
  }

  @override
  Widget build(BuildContext context) {
    final others = _others;
    final mq = MediaQuery.of(context);
    final insets = mq.viewInsets.bottom;
    // the sheet's route takes the status bar out of its padding, so the
    // window is asked how tall that bar is
    final bar = MediaQueryData.fromView(View.of(context)).padding.top;
    // with the keyboard up it still stops below the status bar
    final maxH = math.min(
      mq.size.height * 0.82,
      mq.size.height - insets - bar - 12,
    );
    // the keyboard moves the insets every frame: the sheet rides on it
    return Padding(
      padding: EdgeInsets.only(bottom: insets),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxH),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 4),
              child: Text(
                l10n.introduceIntroduceTo(widget.peerName),
                style: HaloType.serif(size: 20, color: HaloColors.text),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                l10n.introduceBothOfThemGet,
                style: HaloType.sans(
                  size: 12,
                  color: HaloColors.text,
                  height: 1.5,
                ),
              ),
            ),
            Flexible(
              child: others.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                      child: Text(
                        l10n.introduceNoOneElseTo,
                        style: HaloType.sans(size: 13, color: HaloColors.text),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      itemCount: others.length,
                      itemBuilder: (_, i) {
                        final c = others[i];
                        return StaggerIn(
                          index: i,
                          child: ContactPickRow(
                            contact: c,
                            picked: _picked == c.haloId,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(
                                () => _picked = _picked == c.haloId
                                    ? null
                                    : c.haloId,
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
            Divider(color: HaloColors.line, height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: ShiftTapGuard(
                controller: _noteCtrl,
                child: TextField(
                  controller: _noteCtrl,
                  enableIMEPersonalizedLearning: false,
                  maxLength: _noteMax,
                  onChanged: (_) => setState(() {}),
                  // enter sends the introduction on a computer
                  onSubmitted: onDesktop ? (_) => _go() : null,
                  textCapitalization: TextCapitalization.none,
                  style: HaloType.sans(size: 14, color: HaloColors.text),
                  cursorColor: HaloColors.amber,
                  decoration: InputDecoration(
                    hintText: l10n.introduceANoteLikeMy,
                    hintStyle: HaloType.serif(
                      size: 14,
                      italic: true,
                      color: HaloColors.text3,
                    ),
                    counterText: '',
                    suffixText: _noteCtrl.text.isEmpty
                        ? null
                        : '${_noteCtrl.text.length}/$_noteMax',
                    suffixStyle: HaloType.mono(size: 9, color: HaloColors.text),
                    isDense: true,
                    filled: true,
                    fillColor: HaloColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ),
            // the one warning there is. no approval step behind it, on
            // purpose: the introducer could forward an invite by hand anyway.
            EaseSize(
              duration: const Duration(milliseconds: 220),
              child: _picked == null
                  ? const SizedBox(width: double.infinity, height: 0)
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                      child: NoticeBanner(
                        key: ValueKey(_picked),
                        glyph: NoticeGlyph.link,
                        text: shareWarning(widget.peerName, _nameOf(_picked!)),
                        color: HaloColors.warn,
                        textColor: HaloColors.warnText,
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 6),
              child: _GoButton(
                enabled: _canSend,
                sending: _sending,
                onTap: _go,
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                14 + MediaQuery.of(context).padding.bottom,
              ),
              child: Center(child: _caption()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _caption() {
    final b = _budget;
    if (b == null) return const SizedBox(height: 14);
    final String text;
    final refill = b.refillAt(_now);
    if (refill == null) {
      text = l10n.introduceOfIntroductionsLeftThis(introBudgetMax, _left);
    } else {
      final until = Duration(milliseconds: refill - _now);
      text = l10n.introduceNoIntroductionsLeftNext(refillPhrase(until));
    }
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Text(
        text,
        key: ValueKey(text),
        textAlign: TextAlign.center,
        style: HaloType.mono(
          size: 10,
          color: refill == null ? HaloColors.text : HaloColors.amberText,
        ),
      ),
    );
  }
}

// primary amber button. dims when there is nothing to send, shows a small
// spinner while the two frames are out.
class _GoButton extends StatefulWidget {
  final bool enabled;
  final bool sending;
  final VoidCallback onTap;
  const _GoButton({
    required this.enabled,
    required this.sending,
    required this.onTap,
  });
  @override
  State<_GoButton> createState() => _GoButtonState();
}

class _GoButtonState extends State<_GoButton> {
  @override
  Widget build(BuildContext context) {
    final on = widget.enabled;
    return PressScale(
      scale: 0.97,
      // the send itself gives the impact
      haptic: false,
      label: l10n.introduceIntroduce,
      onTap: on ? widget.onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: on || widget.sending ? HaloColors.amber : HaloColors.surface3,
          borderRadius: BorderRadius.circular(14),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 160),
          child: widget.sending
              ? SizedBox(
                  key: const ValueKey('sending'),
                  width: 18,
                  height: 18,
                  // held still with reduced motion, as elsewhere
                  child: CircularProgressIndicator(
                    value: motionStill(context) ? 0.3 : null,
                    strokeWidth: 2,
                    color: HaloColors.onAmber,
                  ),
                )
              : Text(
                  l10n.introduceIntroduce,
                  key: const ValueKey('go'),
                  semanticsLabel: '',
                  style: HaloType.sans(
                    size: 15,
                    weight: FontWeight.w600,
                    color: on ? HaloColors.onAmber : HaloColors.text3,
                  ),
                ),
        ),
      ),
    );
  }
}
