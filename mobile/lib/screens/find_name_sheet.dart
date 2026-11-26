// SPDX-License-Identifier: GPL-3.0-or-later
// find by @name: one field, and once the typing rests the one name typed is
// looked up, exactly. nothing is browsed: a name nobody holds says so, and a
// name that is not listed is found all the same when it is typed in full
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../find_name.dart';
import '../handle_search.dart';
import '../l10n/l10n.dart';
import '../main.dart' hide live;
import '../theme.dart';
import '../widgets/ease_size.dart';
import '../widgets/halo_bar.dart';
import '../widgets/notice_banner.dart';
import '../widgets/press_scale.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/swap.dart' show RiseSwap;
import 'search_screen.dart' show PersonSeal;

class FindNameSheet extends StatefulWidget {
  // what the field starts with, for the pictures
  final String initial;
  const FindNameSheet({super.key, this.initial = ''});
  @override
  State<FindNameSheet> createState() => _FindNameSheetState();
}

class _FindNameSheetState extends State<FindNameSheet>
    with SingleTickerProviderStateMixin {
  late final _ctrl = TextEditingController(text: widget.initial);
  final _focus = FocusNode();
  Timer? _wait;
  // the name the shown answer is for
  String? _asked;
  bool _busy = false;
  PublicHandle? _who;
  PeopleError _err = PeopleError.none;
  bool _torUp = appState.registryReady;
  bool _adding = false;
  String? _why;
  late final AnimationController _shake;

  @override
  void initState() {
    super.initState();
    _shake = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _ctrl.addListener(_changed);
    _focus.addListener(_repaint);
    appState.addListener(_torMoved);
    if (exactName(widget.initial) != null) {
      _wait = Timer(kFindNameWait, _ask);
    }
  }

  void _repaint() {
    if (mounted) setState(() {});
  }

  // tor back: the name it could not ask for is asked now
  void _torMoved() {
    final up = appState.registryReady;
    if (up == _torUp || !mounted) return;
    setState(() => _torUp = up);
    if (up && _err == PeopleError.offline && !_busy) _ask();
  }

  @override
  void dispose() {
    _wait?.cancel();
    appState.removeListener(_torMoved);
    _ctrl.dispose();
    _focus.dispose();
    _shake.dispose();
    super.dispose();
  }

  void _changed() {
    _wait?.cancel();
    final h = exactName(_ctrl.text);
    if (h != null && h != _asked) _wait = Timer(kFindNameWait, _ask);
    setState(() => _why = null);
  }

  Future<void> _ask() async {
    final h = exactName(_ctrl.text);
    if (h == null) return;
    // tor not up on private: nothing goes out, nor another way
    if (!appState.registryReady) {
      setState(() {
        _torUp = false;
        _asked = h;
        _busy = false;
        _who = null;
        _err = PeopleError.offline;
      });
      return;
    }
    setState(() {
      _asked = h;
      _busy = true;
      _who = null;
      _err = PeopleError.none;
    });
    final r = await lookupNameExact(h);
    // typed on meanwhile: this answer is for a name no longer there
    if (!mounted || _asked != h || exactName(_ctrl.text) != h) return;
    setState(() {
      _busy = false;
      _who = r.who;
      _err = r.error;
    });
  }

  Future<void> _add() async {
    final who = _who;
    if (_adding || who == null) return;
    HapticFeedback.lightImpact();
    setState(() {
      _adding = true;
      _why = null;
    });
    final (line, added) = await handleHaloUriAdded('@${who.handle}');
    if (!mounted) return;
    if (added) {
      Navigator.of(context).pop(line);
      return;
    }
    HapticFeedback.heavyImpact();
    setState(() {
      _adding = false;
      _why = line;
    });
    if (!MediaQuery.disableAnimationsOf(context)) _shake.forward(from: 0);
  }

  Widget _line(String text, {Key? key}) => Padding(
    key: key,
    padding: const EdgeInsets.fromLTRB(4, 14, 4, 0),
    child: SizedBox(
      width: double.infinity,
      child: Text(
        text,
        style: HaloType.sans(size: 13.5, color: HaloColors.text, height: 1.4),
      ),
    ),
  );

  Widget _answer() {
    final t = _ctrl.text;
    final h = exactName(t);
    if (t.trim().isEmpty || t.trim() == '@') {
      return const SizedBox(key: ValueKey('empty'), width: double.infinity);
    }
    if (tooShortToAsk(t)) {
      return _line(l10n.findNameShort, key: const ValueKey('short'));
    }
    if (h == null) {
      return _line(l10n.searchPeopleNone, key: const ValueKey('bad'));
    }
    if (_asked != h || _busy) {
      return const Padding(
        key: ValueKey('busy'),
        padding: EdgeInsets.fromLTRB(40, 22, 40, 6),
        child: HaloBar(value: null, height: 3),
      );
    }
    if (_err == PeopleError.offline && !_torUp) {
      return Padding(
        key: const ValueKey('tor'),
        padding: const EdgeInsets.only(top: 12),
        child: NoticeBanner(
          glyph: NoticeGlyph.link,
          text: l10n.handleSearchNeedsTor,
          color: HaloColors.warn,
          textColor: HaloColors.warnText,
          margin: EdgeInsets.zero,
        ),
      );
    }
    if (_err != PeopleError.none) {
      return _line(switch (_err) {
        PeopleError.busy => l10n.searchPeopleBusy,
        PeopleError.offline => l10n.searchPeopleOffline,
        _ => l10n.searchPeopleUnreachable,
      }, key: ValueKey('err$_err'));
    }
    final who = _who;
    if (who == null) {
      return _line(
        l10n.handleNobodyHasClaimed(ltr('@$h')),
        key: const ValueKey('nobody'),
      );
    }
    return Column(
      key: ValueKey('who${who.handle}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
          decoration: BoxDecoration(
            color: HaloColors.surface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: HaloColors.line, width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  PersonSeal(handle: who.handle, size: 46),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ltr('@${who.handle}'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: HaloType.sans(
                            size: 16,
                            weight: FontWeight.w600,
                            color: HaloColors.text,
                          ),
                        ),
                        if (who.fp.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Text(
                            l10n.peopleFingerprint(who.fp.replaceAll(' ', ' ')),
                            style: HaloType.mono(
                              size: 11,
                              color: HaloColors.text,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              if (who.fp.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  l10n.peopleFingerprintLine,
                  style: HaloType.sans(size: 11.5, color: HaloColors.text),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        AnimatedBuilder(
          animation: _shake,
          builder: (_, child) => Transform.translate(
            offset: Offset(
              math.sin(_shake.value * math.pi * 6) * 9 * (1 - _shake.value),
              0,
            ),
            child: child,
          ),
          child: PressScale(
            onTap: _adding ? null : _add,
            label: _adding ? l10n.peopleAdding : l10n.peopleAdd,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _adding ? HaloColors.amberSoft : HaloColors.amber,
                borderRadius: BorderRadius.circular(14),
              ),
              child: RiseSwap(
                alignment: Alignment.center,
                child: Text(
                  _adding ? l10n.peopleAdding : l10n.peopleAdd,
                  key: ValueKey(_adding),
                  style: HaloType.sans(
                    size: 15,
                    weight: FontWeight.w600,
                    color: _adding ? HaloColors.amberText : HaloColors.onAmber,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_why != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Semantics(
              liveRegion: true,
              child: Text(
                _why!,
                textAlign: TextAlign.center,
                style: HaloType.sans(
                  size: 13,
                  weight: FontWeight.w500,
                  color: HaloColors.roseText,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final d = still ? Duration.zero : const Duration(milliseconds: 200);
    final lit = _focus.hasFocus;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 18),
            Text(
              l10n.findNameRow,
              style: HaloType.serif(
                size: 22,
                italic: true,
                color: HaloColors.text,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.findNameRowLine,
              style: HaloType.sans(size: 12.5, color: HaloColors.text),
            ),
            const SizedBox(height: 16),
            // a name reads left to right in every language
            Directionality(
              textDirection: TextDirection.ltr,
              child: AnimatedContainer(
                duration: d,
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: HaloColors.surface3,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: lit
                        ? HaloColors.amber.withValues(alpha: 0.7)
                        : HaloColors.line,
                    width: lit ? 1 : 0.5,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      '@',
                      style: HaloType.mono(
                        size: 16,
                        weight: FontWeight.w600,
                        color: HaloColors.amberText,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Expanded(
                      child: TextField(
                        key: const ValueKey('findNameField'),
                        controller: _ctrl,
                        focusNode: _focus,
                        autofocus: true,
                        autocorrect: false,
                        enableSuggestions: false,
                        enableIMEPersonalizedLearning: false,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) {
                          _wait?.cancel();
                          _ask();
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[A-Za-z0-9_@]'),
                          ),
                          LengthLimitingTextInputFormatter(21),
                        ],
                        style: HaloType.mono(size: 16, color: HaloColors.text),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: l10n.findNameHint,
                          hintStyle: HaloType.mono(
                            size: 16,
                            color: HaloColors.text3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            EaseSize(
              duration: const Duration(milliseconds: 240),
              child: AnimatedSwitcher(
                duration: d,
                switchInCurve: Curves.easeOutCubic,
                child: _answer(),
              ),
            ),
            // fast asks the registry straight: the tor line is private's
            if (appState.sendMode == 'private')
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 16, 4, 0),
                child: Text(
                  l10n.searchPeopleLine,
                  style: HaloType.mono(size: 9.5, color: HaloColors.text),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
