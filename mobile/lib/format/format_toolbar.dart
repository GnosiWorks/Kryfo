// SPDX-License-Identifier: GPL-3.0-or-later
// the formatting bar: select words in the composer and it docks 8 px above
// it, the width of the composer. it never takes the phone's own selection
// menu's place, which stays where the phone puts it. it rises 8 px from
// 0.98 with a fade on the house spring and goes in 120 ms, 4 px down. a
// button presses to 0.9 and fills amber while its style is on. the link
// button turns the bar into an address field with ✓ and ✕. on a computer
// the keys follow Telegram Desktop. the first time the composer takes the
// focus, a tip over it says how (FormatTip): once per identity
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/motion.dart';
import '../widgets/once_told.dart';
import 'format_controller.dart';
import 'format_spans.dart';

/// put anywhere near the composer: it draws nothing itself. while words
/// are selected in the field [focusNode] belongs to, the bar floats 8 px
/// above that field, 8 px in from the screen's edges, and follows it as the
/// keyboard moves it
class FormatBarAnchor extends StatefulWidget {
  final FormatController controller;
  final FocusNode focusNode;

  /// false where something else sits over the composer, the developer
  /// chat's note: no first-time tip there
  final bool tip;
  const FormatBarAnchor({
    super.key,
    required this.controller,
    required this.focusNode,
    this.tip = true,
  });

  @override
  State<FormatBarAnchor> createState() => _FormatBarAnchorState();
}

class _FormatBarAnchorState extends State<FormatBarAnchor>
    with TickerProviderStateMixin {
  OverlayEntry? _entry;
  // the first-time tip: in on the house spring, out in 160 ms, by itself
  // after 6 s
  OverlayEntry? _tip;
  late final AnimationController _tipShow;
  Timer? _tipTimer;
  // made in initState: a lazy one would first be made in dispose
  late final AnimationController _show;
  bool _linking = false;
  // what was selected when the link field opened
  TextSelection? _held;

  FormatController get _c => widget.controller;

  @override
  void initState() {
    super.initState();
    _show = AnimationController(
      vsync: this,
      duration: kHouseTime,
      reverseDuration: const Duration(milliseconds: 120),
    );
    _tipShow = AnimationController(
      vsync: this,
      duration: kHouseTime,
      reverseDuration: const Duration(milliseconds: 160),
    );
    _c.addListener(_changed);
    widget.focusNode.addListener(_changed);
    HardwareKeyboard.instance.addHandler(_key);
    OnceTold.warm(kFormatTipTold);
  }

  @override
  void didUpdateWidget(FormatBarAnchor old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      old.controller.removeListener(_changed);
      widget.controller.addListener(_changed);
    }
    if (old.focusNode != widget.focusNode) {
      old.focusNode.removeListener(_changed);
      widget.focusNode.addListener(_changed);
    }
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_key);
    _c.removeListener(_changed);
    widget.focusNode.removeListener(_changed);
    _entry?.remove();
    _entry = null;
    _tipTimer?.cancel();
    _tip?.remove();
    _tip = null;
    _tipShow.dispose();
    _show.dispose();
    super.dispose();
  }

  bool get _wanted {
    if (_linking) return true;
    if (!widget.focusNode.hasFocus) return false;
    final s = _c.selection;
    return s.isValid && !s.isCollapsed;
  }

  void _changed() {
    if (!mounted) return;
    final want = _wanted;
    // the tip and the bar never show together: words selected, the bar wins
    if (want) {
      _tipBye();
    } else if (widget.tip &&
        widget.focusNode.hasFocus &&
        _tip == null &&
        !OnceTold.told(kFormatTipTold)) {
      _tipIn();
    }
    if (want && _entry == null) {
      final o = Overlay.maybeOf(context);
      if (o == null) return;
      _entry = OverlayEntry(
        builder: (_) =>
            Material(type: MaterialType.transparency, child: _floating()),
      );
      o.insert(_entry!);
      _show.forward(from: 0);
    } else if (!want && _entry != null) {
      if (_show.status != AnimationStatus.reverse) {
        _show.reverse().whenComplete(() {
          if (mounted && !_wanted) {
            _entry?.remove();
            _entry = null;
          }
        });
      }
    } else if (want && _show.status == AnimationStatus.reverse) {
      _show.forward();
    }
    _entry?.markNeedsBuild();
  }

  void _tipIn() {
    final o = Overlay.maybeOf(context);
    if (o == null) return;
    OnceTold.tell(kFormatTipTold);
    _tip = OverlayEntry(
      builder: (_) => Material(
        type: MaterialType.transparency,
        child: _Follow(
          field: _field,
          side: 12,
          child: Builder(
            builder: (context) {
              final still = motionStill(context);
              return AnimatedBuilder(
                animation: _tipShow,
                builder: (_, child) {
                  final going = _tipShow.status == AnimationStatus.reverse;
                  final t = going || still
                      ? _tipShow.value
                      : kHouseCurve.transform(_tipShow.value);
                  final dy = still || going ? 0.0 : 8 * (1 - t);
                  return Opacity(
                    opacity: t.clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(0, dy),
                      child: child,
                    ),
                  );
                },
                child: FormatTip(onDone: _tipBye),
              );
            },
          ),
        ),
      ),
    );
    o.insert(_tip!);
    final still = motionStill(context);
    _tipShow.duration = still ? const Duration(milliseconds: 120) : kHouseTime;
    _tipShow.forward(from: 0);
    _tipTimer = Timer(const Duration(seconds: 6), _tipBye);
  }

  void _tipBye() {
    _tipTimer?.cancel();
    _tipTimer = null;
    final tip = _tip;
    if (tip == null || _tipShow.status == AnimationStatus.reverse) return;
    _tipShow.reverse().whenComplete(() {
      if (identical(_tip, tip)) {
        tip.remove();
        _tip = null;
      }
    });
  }

  void _do(String type) {
    HapticFeedback.selectionClick();
    if (type == Fmt.link) {
      if (_c.linkAt() != null) {
        _c.toggle(Fmt.link);
        return;
      }
      if (_c.selection.isCollapsed) return;
      _linking = true;
      _held = _c.selection;
      _entry?.markNeedsBuild();
      return;
    }
    _c.toggle(type);
  }

  void _linkDone(String? url) {
    final held = _held;
    _linking = false;
    _held = null;
    widget.focusNode.requestFocus();
    if (held != null) _c.selection = held;
    if (url != null && held != null) _c.toggle(Fmt.link, url: url);
    _changed();
  }

  // the keys Telegram Desktop uses, while the composer has the focus
  bool _key(KeyEvent e) {
    if (e is! KeyDownEvent || !widget.focusNode.hasFocus) return false;
    final k = HardwareKeyboard.instance;
    if (!(k.isControlPressed || k.isMetaPressed) || k.isAltPressed) {
      return false;
    }
    final shift = k.isShiftPressed;
    final l = e.logicalKey;
    final String? type = switch (l) {
      LogicalKeyboardKey.keyB when !shift => Fmt.bold,
      LogicalKeyboardKey.keyI when !shift => Fmt.italic,
      LogicalKeyboardKey.keyU when !shift => Fmt.underline,
      LogicalKeyboardKey.keyK when !shift => Fmt.link,
      LogicalKeyboardKey.keyX when shift => Fmt.strike,
      LogicalKeyboardKey.keyM when shift => Fmt.code,
      LogicalKeyboardKey.keyP when shift => Fmt.spoiler,
      LogicalKeyboardKey.period when shift => Fmt.quote,
      LogicalKeyboardKey.greater when shift => Fmt.quote,
      LogicalKeyboardKey.digit8 when shift => Fmt.list,
      LogicalKeyboardKey.asterisk when shift => Fmt.list,
      _ => null,
    };
    if (type == null) return false;
    // a style needs words selected; a quote or a list takes the caret's line
    if (_c.selection.isCollapsed && Fmt.inline.contains(type)) return false;
    _do(type);
    return true;
  }

  Rect? _field() {
    final c = widget.focusNode.context;
    final box = c?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Widget _floating() => _Follow(
    field: _field,
    child: Builder(
      builder: (context) {
        final still = motionStill(context);
        return AnimatedBuilder(
          animation: _show,
          builder: (_, child) {
            final going = _show.status == AnimationStatus.reverse;
            final t = going
                ? Curves.easeIn.transform(_show.value)
                : kHouseCurve.transform(_show.value);
            final dy = still ? 0.0 : (going ? 4 * (1 - t) : 8 * (1 - t));
            final s = still || going ? 1.0 : 0.98 + 0.02 * t;
            return Opacity(
              opacity: _show.value.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, dy),
                child: Transform.scale(scale: s, child: child),
              ),
            );
          },
          child: FormatBar(
            controller: _c,
            linking: _linking,
            onTap: _do,
            onLink: _linkDone,
          ),
        );
      },
    ),
  );

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

// the bar's place: over the field, a frame at a time while it shows
class _Follow extends StatefulWidget {
  final Rect? Function() field;
  final Widget child;
  // in from the screen's edges
  final double side;
  const _Follow({required this.field, required this.child, this.side = 8});

  @override
  State<_Follow> createState() => _FollowState();
}

class _FollowState extends State<_Follow> with WidgetsBindingObserver {
  // the keyboard moving the composer changes the window's metrics: the
  // place is read again once that frame is laid out. no ticker, so a
  // screen with the bar up still settles
  Rect? _at;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _read());
  }

  @override
  void didChangeMetrics() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _read());
  }

  void _read() {
    if (!mounted) return;
    final r = widget.field();
    if (r != _at) setState(() => _at = r);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.field() ?? _at;
    if (r == null) return const SizedBox.shrink();
    final overlay = context.findAncestorRenderObjectOfType<RenderBox>();
    final top = overlay == null || !overlay.hasSize
        ? r.top
        : overlay.globalToLocal(r.topLeft).dy;
    // 8 px above the composer's row, which stands about 6 px round its field
    return LayoutBuilder(
      builder: (context, box) => Stack(
        children: [
          Positioned(
            left: widget.side,
            right: widget.side,
            bottom: box.maxHeight - top + 14,
            child: widget.child,
          ),
        ],
      ),
    );
  }
}

/// the first-time tip over the composer: "select text to format it, or
/// type" and three samples in mono amber, with "got it"
class FormatTip extends StatelessWidget {
  final VoidCallback onDone;
  const FormatTip({super.key, required this.onDone});

  @override
  Widget build(BuildContext context) {
    final words = HaloType.sans(size: 12.5, color: HaloColors.text);
    final code = HaloType.mono(size: 11.5, color: HaloColors.amberText);
    final samples = l10n.fmtTipSamples.split(' ').where((w) => w.isNotEmpty);
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: HaloColors.surface2,
          border: Border.all(color: HaloColors.line2, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: words,
                  children: [
                    TextSpan(text: l10n.fmtTipLead),
                    for (final w in samples) ...[
                      const TextSpan(text: ' '),
                      TextSpan(text: w, style: code),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Semantics(
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onDone,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Text(l10n.homeMergedGotIt, style: words),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// the bar's buttons, in the board's order
const kFormatButtons = [
  Fmt.bold,
  Fmt.italic,
  Fmt.underline,
  Fmt.strike,
  Fmt.code,
  Fmt.spoiler,
  Fmt.link,
  Fmt.quote,
  Fmt.list,
];

String formatName(String type) => switch (type) {
  Fmt.bold => l10n.fmtBold,
  Fmt.italic => l10n.fmtItalic,
  Fmt.underline => l10n.fmtUnderline,
  Fmt.strike => l10n.fmtStrike,
  Fmt.code => l10n.fmtCode,
  Fmt.spoiler => l10n.fmtSpoiler,
  Fmt.link => l10n.fmtLink,
  Fmt.quote => l10n.fmtQuote,
  Fmt.list => l10n.fmtList,
  _ => type,
};

class FormatBar extends StatelessWidget {
  final FormatController controller;
  final bool linking;
  final void Function(String type) onTap;
  final void Function(String? url) onLink;
  const FormatBar({
    super.key,
    required this.controller,
    required this.linking,
    required this.onTap,
    required this.onLink,
  });

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return Semantics(
      container: true,
      label: l10n.fmtBarLabel,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: HaloColors.surface2,
            border: Border.all(color: HaloColors.line2, width: 1),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: AnimatedSwitcher(
            duration: Duration(milliseconds: still ? 120 : 300),
            reverseDuration: const Duration(milliseconds: 120),
            switchInCurve: still ? Curves.easeOut : kHouseCurve,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, a) {
              final fade = FadeTransition(opacity: a, child: child);
              if (still) return fade;
              final isField = child.key == const ValueKey('link field');
              return isField
                  ? ScaleTransition(
                      scale: Tween(begin: 0.9, end: 1.0).animate(a),
                      alignment: AlignmentDirectional.centerStart.resolve(
                        Directionality.of(context),
                      ),
                      child: fade,
                    )
                  : SlideTransition(
                      position: Tween(
                        begin: const Offset(-0.03, 0),
                        end: Offset.zero,
                      ).animate(a),
                      child: fade,
                    );
            },
            child: linking
                ? _LinkField(key: const ValueKey('link field'), onDone: onLink)
                : ListenableBuilder(
                    key: const ValueKey('buttons'),
                    listenable: controller,
                    builder: (context, _) => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final t in kFormatButtons) ...[
                            if (t == Fmt.link)
                              Container(
                                width: 1,
                                height: 22,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),
                                color: HaloColors.line2,
                              ),
                            _FmtButton(
                              type: t,
                              on: controller.isOn(t),
                              onTap: () => onTap(t),
                            ),
                            const SizedBox(width: 2),
                          ],
                        ],
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _FmtButton extends StatefulWidget {
  final String type;
  final bool on;
  final VoidCallback onTap;
  const _FmtButton({required this.type, required this.on, required this.onTap});

  @override
  State<_FmtButton> createState() => _FmtButtonState();
}

class _FmtButtonState extends State<_FmtButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    final fg = widget.on ? HaloColors.onAmber : HaloColors.text;
    return Semantics(
      button: true,
      toggled: widget.on,
      label: formatName(widget.type),
      excludeSemantics: true,
      onTap: widget.onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) {
          setState(() => _down = false);
          widget.onTap();
        },
        child: AnimatedScale(
          scale: _down ? 0.9 : 1,
          duration: still ? Duration.zero : const Duration(milliseconds: 80),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: widget.on ? HaloColors.amber : Colors.transparent,
              borderRadius: BorderRadius.circular(11),
            ),
            alignment: Alignment.center,
            child: _icon(widget.type, fg),
          ),
        ),
      ),
    );
  }

  static Widget _icon(String type, Color c) {
    TextStyle s({FontWeight w = FontWeight.w600}) =>
        HaloType.sans(size: 16, weight: w, color: c);
    return switch (type) {
      Fmt.bold => Text('B', style: s(w: FontWeight.w800)),
      Fmt.italic => Text(
        'I',
        style: HaloType.serif(
          size: 18,
          color: c,
        ).copyWith(fontStyle: FontStyle.italic),
      ),
      Fmt.underline => Text(
        'U',
        style: s().copyWith(
          decoration: TextDecoration.underline,
          decorationColor: c,
        ),
      ),
      Fmt.strike => Text(
        'S',
        style: s().copyWith(
          decoration: TextDecoration.lineThrough,
          decorationColor: c,
        ),
      ),
      Fmt.code => Text(
        '</>',
        style: HaloType.mono(size: 12.5, color: c, weight: FontWeight.w600),
      ),
      Fmt.spoiler => Icon(Icons.blur_on_rounded, size: 19, color: c),
      Fmt.link => Icon(Icons.link_rounded, size: 19, color: c),
      Fmt.quote => Icon(Icons.format_quote_rounded, size: 19, color: c),
      Fmt.list => Icon(Icons.format_list_bulleted_rounded, size: 19, color: c),
      _ => const SizedBox.shrink(),
    };
  }
}

// the address field the link button opens: ✕ and ✓ at its ends. an
// address without a scheme gets https; one that is not a web address
// shakes
class _LinkField extends StatefulWidget {
  final void Function(String? url) onDone;
  const _LinkField({super.key, required this.onDone});

  @override
  State<_LinkField> createState() => _LinkFieldState();
}

class _LinkFieldState extends State<_LinkField>
    with SingleTickerProviderStateMixin {
  final _t = TextEditingController();
  final _f = FocusNode();
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _f.requestFocus();
    });
  }

  @override
  void dispose() {
    _t.dispose();
    _f.dispose();
    _shake.dispose();
    super.dispose();
  }

  void _go() {
    if (_t.text.trim().isEmpty) return widget.onDone(null);
    final url = linkUrlTyped(_t.text);
    if (url == null) {
      HapticFeedback.lightImpact();
      if (!motionStill(context)) _shake.forward(from: 0);
      return;
    }
    widget.onDone(url);
  }

  @override
  Widget build(BuildContext context) {
    Widget end(
      IconData i,
      String label,
      VoidCallback tap, {
      bool primary = false,
    }) => Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: tap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: tap,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: primary ? HaloColors.amber : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            i,
            size: 19,
            color: primary ? HaloColors.onAmber : HaloColors.text,
          ),
        ),
      ),
    );
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            widget.onDone(null),
      },
      child: Row(
        children: [
          end(
            Icons.close_rounded,
            l10n.fmtLinkCancel,
            () => widget.onDone(null),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: AnimatedBuilder(
              animation: _shake,
              builder: (_, child) {
                final v = _shake.value;
                final dx = v == 0
                    ? 0.0
                    : 6 *
                          (v < 0.33
                              ? -v / 0.33
                              : v < 0.66
                              ? (v - 0.5) / 0.16
                              : (1 - v) / 0.34);
                return Transform.translate(offset: Offset(dx, 0), child: child);
              },
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: HaloColors.ink,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: HaloColors.amber, width: 1.5),
                ),
                alignment: AlignmentDirectional.centerStart,
                child: TextField(
                  controller: _t,
                  focusNode: _f,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.done,
                  autocorrect: false,
                  enableSuggestions: false,
                  enableIMEPersonalizedLearning: false,
                  onSubmitted: (_) => _go(),
                  style: HaloType.sans(size: 14, color: HaloColors.text),
                  cursorColor: HaloColors.amber,
                  decoration: InputDecoration.collapsed(
                    hintText: l10n.fmtLinkHint,
                    hintStyle: HaloType.sans(size: 14, color: HaloColors.text),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          end(Icons.check_rounded, l10n.fmtLinkAdd, _go, primary: true),
        ],
      ),
    );
  }
}
