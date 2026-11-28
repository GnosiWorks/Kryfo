// SPDX-License-Identifier: GPL-3.0-or-later
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../wide/read_width.dart' show DeskPage;
import '../widgets/stagger_in.dart';
import '../widgets/press_scale.dart';
import '../widgets/seal_mark.dart' show VerifiedSeal;
import '../widgets/swap.dart';
import '../widgets/ease_size.dart';
import '../widgets/not_them.dart';
import '../widgets/copied_mark.dart';
import '../devchat/dev_gate.dart' show isDevId;
import '../widgets/motion.dart' show motionStill;
import '../main.dart' show session, appState, AppStateOutbox, AppStateRefresh;
import '../l10n/l10n.dart';

// safety number for a contact: 60 digits from both X25519 public keys,
// order-independent so both phones show the same number. a match on both
// ends means no one is in the middle; a name can be faked, this cannot.
String haloSafetyNumber(String myXpubHex, String peerXpubHex) {
  final a = myXpubHex.toLowerCase().trim();
  final b = peerXpubHex.toLowerCase().trim();
  final ordered = a.compareTo(b) <= 0 ? '$a:$b' : '$b:$a';
  final d1 = sha256.convert(utf8.encode(ordered)).bytes;
  final d2 = sha256.convert(d1).bytes;
  final bytes = <int>[...d1, ...d2];
  final groups = <String>[];
  for (var i = 0; i < 12; i++) {
    final o = i * 4;
    final n =
        (bytes[o] << 24) |
        (bytes[o + 1] << 16) |
        (bytes[o + 2] << 8) |
        bytes[o + 3];
    groups.add(((n & 0x7fffffff) % 100000).toString().padLeft(5, '0'));
  }
  return groups.join(' ');
}

class KeyVerificationScreen extends StatefulWidget {
  final String peerHaloId;
  final String peerName;
  final String myXpub;
  final String peerXpub;
  // what the page that opened this already knows, so it opens in the right
  // state and only a tap here animates
  final bool? initialVerified;
  // come from the compare card's "the numbers are different"
  final bool notThemOpen;
  const KeyVerificationScreen({
    super.key,
    required this.peerHaloId,
    required this.peerName,
    required this.myXpub,
    required this.peerXpub,
    this.initialVerified,
    this.notThemOpen = false,
  });

  @override
  State<KeyVerificationScreen> createState() => _KeyVerificationScreenState();
}

class _KeyVerificationScreenState extends State<KeyVerificationScreen> {
  late bool _verified = widget.initialVerified ?? false;
  // the change came from a tap here, not from reading what was stored
  bool _tapped = false;
  // the key the number on screen is made from: the one held for them now,
  // read as the page opens and again whenever something changes
  late String _key = widget.peerXpub.trim().toLowerCase();
  // their key changed while this page was open
  bool _moved = false;
  // the first read only puts the held key in place of the one passed in;
  // until it is back no number shows, so nobody compares the wrong one
  bool _read1 = false;
  // reads answer out of order: only the newest one lands
  int _reads = 0;

  @override
  void initState() {
    super.initState();
    _read();
    appState.addListener(_read);
  }

  @override
  void dispose() {
    appState.removeListener(_read);
    super.dispose();
  }

  Future<void> _read() async {
    final n = ++_reads;
    final held = await session.heldKey(widget.peerHaloId);
    final v = await session.isVerified(widget.peerHaloId);
    if (!mounted || n != _reads) return;
    // no key held is no number: the one passed in may be a card's, gone
    final key = held ?? '';
    final first = !_read1;
    if (key == _key && v == _verified && !first) return;
    setState(() {
      if (key != _key && !first) {
        _moved = true;
        _tapped = false;
      }
      _read1 = true;
      _key = key;
      _verified = v;
    });
  }

  Future<void> _toggle() async {
    final next = !_verified;
    // a mark for the number on screen, never for a key that came since. the
    // new key is already trusted and the session rebuilt on the inbound
    // message (deliver-and-warn), so the mark also ends the banner, in the
    // same write. a session teardown here would break sending.
    if (!await appState.setVerified(widget.peerHaloId, next, key: _key)) {
      await _read();
      if (mounted) showHaloToast(context, l10n.keyVerificationKeyMoved);
      return;
    }
    await appState.refreshContacts();
    if (next) HapticFeedback.mediumImpact();
    if (mounted) {
      setState(() {
        _tapped = true;
        _verified = next;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final groups = haloSafetyNumber(widget.myXpub, _key).split(' ');
    // no key from them yet: there is no number to compare
    final none = _read1 && _key.isEmpty;
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: DeskPage(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 8, 4),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: l10n.commonBack,
                      icon: Icon(
                        Icons.chevron_left,
                        color: HaloColors.text2,
                        size: 26,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Expanded(
                      child: Text(
                        l10n.keyVerificationSafetyNumber,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: HaloType.pageTitle(),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  children: [
                    StaggerIn(
                      index: 0,
                      child: Text(
                        l10n.keyVerificationWith(widget.peerName),
                        style: HaloType.sans(size: 14, color: HaloColors.text),
                      ),
                    ),
                    EaseSize(
                      child: _moved
                          ? Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: Text(
                                l10n.keyVerificationNewNumber,
                                style: HaloType.sans(
                                  size: 13.5,
                                  color: HaloColors.warnText,
                                  height: 1.45,
                                ),
                              ),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                    const SizedBox(height: 24),
                    StaggerIn(
                      index: 1,
                      // a new key is a new number: it assembles again
                      child: FadeSwap(
                        child: !_read1
                            ? const SizedBox(key: ValueKey('wait'), height: 140)
                            : none
                            ? Padding(
                                key: const ValueKey('none'),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                child: Text(
                                  l10n.keyVerificationNoKeyYet(widget.peerName),
                                  style: HaloType.sans(
                                    size: 15,
                                    color: HaloColors.text,
                                    height: 1.5,
                                  ),
                                ),
                              )
                            : SafetyNumberCard(
                                key: ValueKey(_key),
                                groups: groups,
                                verified: _verified,
                                celebrate: _tapped,
                              ),
                      ),
                    ),
                    // the number as it reads, to send over another channel
                    EaseSize(
                      child: _read1 && !none
                          ? Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Align(
                                alignment: AlignmentDirectional.centerEnd,
                                child: _CopyNumber(number: groups.join(' ')),
                              ),
                            )
                          : const SizedBox(width: double.infinity, height: 24),
                    ),
                    if (!none)
                      StaggerIn(
                        index: 4,
                        child: Text(
                          l10n.keyVerificationCompareAll(widget.peerName),
                          style: HaloType.sans(
                            size: 13,
                            color: HaloColors.text,
                            height: 1.5,
                          ),
                        ),
                      ),
                    if (!none)
                      StaggerIn(
                        index: 5,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            l10n.keyVerificationOtherChannel,
                            style: HaloType.sans(
                              size: 13,
                              color: HaloColors.text,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 28),
                    if (!none)
                      StaggerIn(
                        index: 6,
                        child: _VerifyButton(
                          verified: _verified,
                          onTap: _read1 ? _toggle : () {},
                        ),
                      ),
                    // the number they read out is another: not them. a
                    // verified number matched, and the developer is pinned
                    if (!isDevId(widget.peerHaloId))
                      StaggerIn(
                        index: 7,
                        child: EaseSize(
                          child: _read1 && !none && !_verified
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 14),
                                  child: NotThemFold(
                                    key: ValueKey('not-them-$_key'),
                                    peer: widget.peerHaloId,
                                    keyHex: _key,
                                    open: widget.notThemOpen,
                                  ),
                                )
                              : const SizedBox(width: double.infinity),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// the number, in groups of five. marked verified by a tap here, it turns
// green group by group in reading order and its card follows; read as
// verified on the way in, it is green at once. reduced motion: it only fades
class SafetyNumberCard extends StatefulWidget {
  final List<String> groups;
  final bool verified;
  // a change the person just made, worth the cascade
  final bool celebrate;
  const SafetyNumberCard({
    super.key,
    required this.groups,
    required this.verified,
    this.celebrate = false,
  });

  @override
  State<SafetyNumberCard> createState() => _SafetyNumberCardState();
}

class _SafetyNumberCardState extends State<SafetyNumberCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
    reverseDuration: const Duration(milliseconds: 220),
    value: widget.verified ? 1 : 0,
  );

  @override
  void didUpdateWidget(SafetyNumberCard old) {
    super.didUpdateWidget(old);
    if (old.verified == widget.verified) return;
    final still = MediaQuery.of(context).disableAnimations;
    if (!widget.celebrate || still) {
      _c.value = widget.verified ? 1 : 0;
    } else if (widget.verified) {
      _c.forward(from: 0);
    } else {
      _c.reverse();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final groups = widget.groups;
    final still = MediaQuery.of(context).disableAnimations;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) {
        final t = _c.value;
        // on the way back it all fades together
        final falling = _c.status == AnimationStatus.reverse;
        Color groupColor(int i) {
          final start = 0.55 * i / groups.length;
          final g = falling || still
              ? t
              : Curves.easeOut.transform(((t - start) / 0.45).clamp(0.0, 1.0));
          return Color.lerp(HaloColors.text, HaloColors.green, g)!;
        }

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          decoration: BoxDecoration(
            color: Color.lerp(
              HaloColors.surface2,
              HaloColors.greenSoft,
              0.5 * t,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Color.lerp(
                HaloColors.line,
                HaloColors.green.withValues(alpha: 0.55),
                t,
              )!,
              width: 0.5 + 0.5 * t,
            ),
          ),
          // the same order on every phone, whatever its language: two people
          // read it side by side, or one reads it out to the other. western
          // digits everywhere, so it compares equal across languages
          child: Semantics(
            label: groups.join(' '),
            textDirection: TextDirection.ltr,
            excludeSemantics: true,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Wrap(
                spacing: 18,
                runSpacing: 14,
                alignment: WrapAlignment.center,
                children: [
                  // each group lands a beat after the last, so the number
                  // assembles instead of popping in
                  for (var i = 0; i < groups.length; i++)
                    StaggerIn(
                      index: i + 2,
                      child: Text(
                        groups[i],
                        style: HaloType.mono(
                          size: 18,
                          color: groupColor(i),
                          letter: 1.0,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// copy, as the me tab's rows have it: the glyph turns to a tick for a moment
class _CopyNumber extends StatefulWidget {
  final String number;
  const _CopyNumber({required this.number});
  @override
  State<_CopyNumber> createState() => _CopyNumberState();
}

class _CopyNumberState extends State<_CopyNumber> {
  int _copies = 0;
  bool _down = false;

  void _set(bool v) {
    if (_down != v) setState(() => _down = v);
  }

  void _copy() {
    copySensitive(widget.number);
    HapticFeedback.selectionClick();
    setState(() => _copies++);
    showHaloToast(
      context,
      l10n.profileCopied(l10n.keyVerificationSafetyNumber),
    );
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      button: true,
      label: l10n.commonCopy,
      onTap: _copy,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: _copy,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: AnimatedContainer(
            duration: still
                ? Duration.zero
                : Duration(milliseconds: _down ? 60 : 220),
            curve: Curves.easeOut,
            padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 12, 6),
            decoration: BoxDecoration(
              color: HaloColors.amber.withValues(alpha: _down ? 0.07 : 0),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CopiedMark(copies: _copies),
                const SizedBox(width: 6),
                Text(
                  l10n.commonCopy,
                  style: HaloType.sans(
                    size: 13,
                    weight: FontWeight.w500,
                    color: HaloColors.text,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VerifyButton extends StatelessWidget {
  final bool verified;
  final VoidCallback onTap;
  const _VerifyButton({required this.verified, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: AnimatedContainer(
        curve: Curves.easeOut,
        duration: motionStill(context)
            ? Duration.zero
            : const Duration(milliseconds: 280),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: verified ? HaloColors.greenSoft : HaloColors.surface2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: verified
                ? HaloColors.green.withValues(alpha: 0.55)
                : HaloColors.line,
            width: 0.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _VerifyMark(verified: verified),
            const SizedBox(width: 10),
            // the new words rise in, and a long label wraps instead of
            // running off the card
            Flexible(
              child: RiseSwap(
                alignment: AlignmentDirectional.center,
                child: Text(
                  verified
                      ? l10n.keyVerificationVerified
                      : l10n.keyVerificationMarkAsVerified,
                  key: ValueKey(verified),
                  textAlign: TextAlign.center,
                  style: HaloType.sans(
                    size: 14,
                    weight: FontWeight.w500,
                    color: verified ? HaloColors.greenText : HaloColors.text,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// the shield gives way to the seal: its edge draws, then the tick. a seal
// already there when the screen opens shows whole; unmarking brings the
// shield straight back
class _VerifyMark extends StatefulWidget {
  final bool verified;
  const _VerifyMark({required this.verified});
  @override
  State<_VerifyMark> createState() => _VerifyMarkState();
}

class _VerifyMarkState extends State<_VerifyMark> {
  bool _draw = false;

  @override
  void didUpdateWidget(_VerifyMark old) {
    super.didUpdateWidget(old);
    if (widget.verified != old.verified) _draw = widget.verified;
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.verified) {
      return Icon(
        Icons.verified_user_outlined,
        size: 18,
        color: HaloColors.text2,
      );
    }
    return VerifiedSeal(
      key: const ValueKey('seal'),
      color: HaloColors.green,
      draw: _draw,
    );
  }
}
