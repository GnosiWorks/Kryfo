// SPDX-License-Identifier: GPL-3.0-or-later
// the composer's + and the sheet that rises out of it: timed messages on
// top, then what can go into the chat. one for chats and groups
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../desktop/desktop_mode.dart' show onDesktop;
import '../l10n/l10n.dart';
import '../theme.dart';
import 'burn_sheet.dart' show burnShort;
import 'motion.dart' show motionStill;
import 'poll_card.dart' show pollGlyph;
import 'press_scale.dart';
import 'stroke_icon.dart';

const _spring = Cubic(0.34, 1.32, 0.64, 1);
const _house = Cubic(0.2, 0.9, 0.25, 1);
const _foldCurve = Cubic(0.2, 0.8, 0.2, 1);

const plusGlyph = ['M12 5v14', 'M5 12h14'];
const _xGlyph = ['M6.5 6.5l11 11', 'M17.5 6.5l-11 11'];
const plusFileGlyph = [
  'M14 3H7.5A2.5 2.5 0 0 0 5 5.5v13A2.5 2.5 0 0 0 7.5 21h9a2.5 2.5 0 0 0 2.5-2.5V8z',
  'M14 3v5h5',
];
final _photosGlyph = [
  'M7 3.5h10.5A3 3 0 0 1 20.5 6.5V17',
  'M5.5 7h9A2.5 2.5 0 0 1 17 9.5v9a2.5 2.5 0 0 1-2.5 2.5h-9A2.5 2.5 0 0 1 3 18.5v-9A2.5 2.5 0 0 1 5.5 7z',
  'M3.5 17.5l3.6-3.4 2.6 2.4 2.4-2 4.4 3.8',
  svgCircle(12.2, 10.9, 1.2),
];
final _introGlyph = [
  svgCircle(9, 8.5, 3.2),
  'M3.5 19.5a5.5 5.5 0 0 1 11 0',
  svgCircle(17.2, 9.6, 2.5),
  'M16.4 14.6a4.4 4.4 0 0 1 4.6 4.9',
];
const _chevGlyph = ['M9.5 6l6 6-6 6'];

/// what the sheet can hold under its timer row
enum PlusKind { photos, file, poll, introduce }

/// the tiles a chat gets, in order. files are a tab of the photos sheet,
/// one place for them; a computer has its file button in the bar too. a
/// poll is a group's, an introduction a chat's. [media] off: a request
/// still waiting sends words alone
List<PlusKind> plusKinds({
  required bool group,
  required bool desktop,
  bool media = true,
  bool introduce = true,
}) => [
  if (media) PlusKind.photos,
  if (group) PlusKind.poll else if (introduce) PlusKind.introduce,
];

class PlusTile {
  final PlusKind kind;
  final VoidCallback onTap;
  // shown, and a tap says why not yet
  final bool waits;
  final String? waitsLine;
  const PlusTile(this.kind, this.onTap, {this.waits = false, this.waitsLine});

  String get label => switch (kind) {
    PlusKind.photos => l10n.plusPhotos,
    PlusKind.file => l10n.plusFile,
    PlusKind.poll => l10n.pollAttach,
    PlusKind.introduce => l10n.plusIntroduce,
  };

  Color get tint => switch (kind) {
    PlusKind.photos => HaloColors.rose,
    PlusKind.file => HaloColors.amber,
    PlusKind.poll => HaloColors.green,
    PlusKind.introduce => HaloColors.violet,
  };

  List<String> get glyph => switch (kind) {
    PlusKind.photos => _photosGlyph,
    PlusKind.file => plusFileGlyph,
    PlusKind.poll => pollGlyph,
    PlusKind.introduce => _introGlyph,
  };
}

/// marks the composer's box: the sheet sits over its top edge and the
/// thread above it dims
class PlusBar extends StatefulWidget {
  final Widget child;
  const PlusBar({super.key, required this.child});

  @override
  State<PlusBar> createState() => PlusBarState();
}

class PlusBarState extends State<PlusBar> {
  @override
  Widget build(BuildContext context) => widget.child;
}

/// the bar button beside the +: it folds away while there are words in
/// the field and the field takes its width
class FoldWhileTyping extends StatefulWidget {
  final TextEditingController controller;
  final Widget child;
  const FoldWhileTyping({
    super.key,
    required this.controller,
    required this.child,
  });

  @override
  State<FoldWhileTyping> createState() => _FoldWhileTypingState();
}

class _FoldWhileTypingState extends State<FoldWhileTyping>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
    value: _typing ? 1 : 0,
  );
  late bool _was = _typing;

  bool get _typing => widget.controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onText);
  }

  @override
  void didUpdateWidget(FoldWhileTyping old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      old.controller.removeListener(_onText);
      widget.controller.addListener(_onText);
      _onText();
    }
  }

  void _onText() {
    final now = _typing;
    if (now == _was) return;
    _was = now;
    _c.duration = Duration(milliseconds: motionStill(context) ? 150 : 200);
    now ? _c.forward() : _c.reverse();
    setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onText);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return IgnorePointer(
      ignoring: _was,
      child: ExcludeSemantics(
        excluding: _was,
        child: AnimatedBuilder(
          animation: _c,
          child: widget.child,
          builder: (context, child) {
            final v = _c.value;
            // no movement asked for: a fade, and the width goes in one step
            final w = still
                ? (v >= 1 ? 0.0 : 1.0)
                : 1 - _foldCurve.transform(v);
            final o = still ? 1 - v : (1 - v / 0.8).clamp(0.0, 1.0);
            return ClipRect(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: w,
                heightFactor: 1,
                child: Opacity(opacity: o, child: child),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// the + at the bar's start. a tap opens the sheet and turns it into an
/// x, a hold opens the timer. amber with a flame mark while a timer is on
class ComposerPlus extends StatefulWidget {
  final bool timerOn;
  final int secs;
  final VoidCallback onTimer;
  final List<PlusTile> Function() tiles;
  const ComposerPlus({
    super.key,
    required this.timerOn,
    required this.secs,
    required this.onTimer,
    required this.tiles,
  });

  @override
  State<ComposerPlus> createState() => _ComposerPlusState();
}

class _ComposerPlusState extends State<ComposerPlus> {
  final _link = LayerLink();
  bool _open = false;

  Future<void> _openSheet() async {
    if (_open) return;
    final me = context.findRenderObject();
    final bar = context
        .findAncestorStateOfType<PlusBarState>()
        ?.context
        .findRenderObject();
    if (me is! RenderBox || !me.hasSize) return;
    final box = bar is RenderBox && bar.hasSize ? bar : me;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final at = me.localToGlobal(Offset.zero, ancestor: box);
    // a phone's keyboard goes down; a computer gets the field back if the
    // sheet closes with nothing picked
    final had = FocusManager.instance.primaryFocus;
    had?.unfocus();
    setState(() => _open = true);
    final act = await Navigator.of(context).push(
      _PlusRoute(
        link: _link,
        at: at,
        plus: me.size,
        barWidth: box.size.width,
        rtl: rtl,
        still: motionStill(context),
        timerOn: widget.timerOn,
        secs: widget.secs,
        onTimer: widget.onTimer,
        tiles: widget.tiles(),
      ),
    );
    if (mounted) setState(() => _open = false);
    if (act == null && onDesktop && had != null && had.context != null) {
      had.requestFocus();
    }
    act?.call();
  }

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    final on = widget.timerOn;
    final ink = on ? HaloColors.onAmber : HaloColors.text2;
    final Widget mark;
    if (still) {
      mark = AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        child: StrokeIcon(
          _open ? _xGlyph : plusGlyph,
          key: ValueKey(_open),
          size: 20,
          stroke: 2,
          color: ink,
        ),
      );
    } else {
      mark = AnimatedRotation(
        turns: _open ? 0.125 : 0,
        duration: const Duration(milliseconds: 300),
        curve: _spring,
        child: StrokeIcon(plusGlyph, size: 20, stroke: 2, color: ink),
      );
    }
    return CompositedTransformTarget(
      link: _link,
      child: PressScale(
        key: const ValueKey('plus'),
        label: [
          _open ? l10n.commonClose : l10n.plusAdd,
          if (on) '${l10n.chatTimedMessages}, ${burnShort(widget.secs)}',
        ].join(', '),
        onTap: _openSheet,
        onLongPress: widget.onTimer,
        scale: 0.88,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? HaloColors.amber : HaloColors.surface3,
                boxShadow: on
                    ? [
                        BoxShadow(
                          color: HaloColors.amber.withValues(alpha: 0.45),
                          blurRadius: 12,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              alignment: Alignment.center,
              child: mark,
            ),
            PositionedDirectional(
              top: -4,
              end: -5,
              child: AnimatedOpacity(
                opacity: on ? 1 : 0,
                duration: const Duration(milliseconds: 150),
                child: AnimatedScale(
                  scale: on || still ? 1 : 0,
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 260),
                  curve: _spring,
                  child: Container(
                    key: const ValueKey('plus-flame'),
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: HaloColors.ink,
                      border: Border.all(color: HaloColors.amber, width: 1.5),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.local_fire_department_outlined,
                      size: 10,
                      color: HaloColors.amber,
                    ),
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

const _openMs = 570.0;
const _closeMs = 180.0;

class _PlusRoute extends PopupRoute<VoidCallback> {
  final LayerLink link;
  // the + inside the bar, from the bar's top left
  final Offset at;
  final Size plus;
  final double barWidth;
  final bool rtl;
  final bool still;
  final bool timerOn;
  final int secs;
  final VoidCallback onTimer;
  final List<PlusTile> tiles;
  _PlusRoute({
    required this.link,
    required this.at,
    required this.plus,
    required this.barWidth,
    required this.rtl,
    required this.still,
    required this.timerOn,
    required this.secs,
    required this.onTimer,
    required this.tiles,
  });

  @override
  Color? get barrierColor => null;
  @override
  bool get barrierDismissible => true;
  @override
  String? get barrierLabel => l10n.commonClose;
  @override
  Duration get transitionDuration =>
      Duration(milliseconds: still ? 150 : _openMs.round());
  @override
  Duration get reverseTransitionDuration =>
      Duration(milliseconds: still ? 150 : _closeMs.round());

  @override
  bool didPop(VoidCallback? result) {
    // let go while still rising: it leaves from about where it is
    final c = controller;
    if (!still && c != null && c.status == AnimationStatus.forward) {
      final o = Curves.easeOut.transform(
        (c.value * _openMs / 180).clamp(0.0, 1.0),
      );
      c.value = 1 - (1 - o) * (140 / _closeMs);
    }
    return super.didPop(result);
  }

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    final side = onDesktop ? 14.0 : 10.0;
    final width = onDesktop
        ? (barWidth - 2 * side).clamp(0.0, 340.0)
        : (barWidth - 2 * side).clamp(0.0, 360.0);
    // the + from the bar's start edge, whichever way the language runs
    final plusStart = rtl ? barWidth - at.dx - plus.width : at.dx;
    // the tail points at the +, clear of the card's tight corner
    final tail = (plusStart + plus.width / 2 - side).clamp(22.0, width - 22);
    final tall = MediaQuery.sizeOf(context).height;
    final scrim = HaloColors.isLight
        ? HaloColors.text.withValues(alpha: 0.18)
        : HaloColors.ink.withValues(alpha: 0.4);
    return Stack(
      children: [
        // the thread dims, the bar stays as it is
        Positioned(
          left: 0,
          top: 0,
          child: CompositedTransformFollower(
            link: link,
            showWhenUnlinked: false,
            targetAnchor: Alignment.topLeft,
            followerAnchor: Alignment.bottomLeft,
            offset: Offset(-at.dx, -at.dy),
            child: IgnorePointer(
              child: FadeTransition(
                opacity: animation.drive(_Scrim(still)),
                child: SizedBox(
                  width: barWidth,
                  height: tall,
                  child: ColoredBox(color: scrim),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          top: 0,
          child: CompositedTransformFollower(
            link: link,
            showWhenUnlinked: false,
            targetAnchor: Alignment.topLeft,
            followerAnchor: Alignment.bottomLeft,
            offset: Offset(
              (rtl ? barWidth - side - width : side) - at.dx,
              -at.dy - 10,
            ),
            child: Directionality(
              textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
              child: _PlusCard(
                animation: animation,
                still: still,
                width: width,
                tail: tail,
                timerOn: timerOn,
                secs: secs,
                onTimer: onTimer,
                tiles: tiles,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

// the scrim comes and goes in 200 ms whichever way the card runs
class _Scrim extends Animatable<double> {
  final bool still;
  const _Scrim(this.still);
  @override
  double transform(double t) => still ? t : (t * _openMs / 200).clamp(0.0, 1.0);
}

// a stretch of the way in, in milliseconds from the tap
double _in(double v, double from, double len, [Curve curve = Curves.linear]) =>
    curve.transform(((v * _openMs - from) / len).clamp(0.0, 1.0));

// a stretch of the way out: [v] runs from 1 to 0 over the close
double _out(double v, double len, [Curve curve = Curves.linear]) =>
    1 - curve.transform(((1 - v) * _closeMs / len).clamp(0.0, 1.0));

class _PlusCard extends StatelessWidget {
  final Animation<double> animation;
  final bool still;
  final double width;
  final double tail;
  final bool timerOn;
  final int secs;
  final VoidCallback onTimer;
  final List<PlusTile> tiles;
  const _PlusCard({
    required this.animation,
    required this.still,
    required this.width,
    required this.tail,
    required this.timerOn,
    required this.secs,
    required this.onTimer,
    required this.tiles,
  });

  bool get _leaving =>
      animation.status == AnimationStatus.reverse ||
      animation.status == AnimationStatus.dismissed;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final card = Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: width,
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 16),
          decoration: BoxDecoration(
            color: HaloColors.surface2,
            border: Border.all(color: HaloColors.line),
            borderRadius: const BorderRadiusDirectional.only(
              topStart: Radius.circular(22),
              topEnd: Radius.circular(22),
              bottomEnd: Radius.circular(22),
              bottomStart: Radius.circular(10),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x47000000),
                offset: Offset(0, 18),
                blurRadius: 40,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _timerRow(context),
              const SizedBox(height: 14),
              // rows of three, as many as there are tiles
              for (var r = 0; r * 3 < tiles.length; r++) ...[
                if (r > 0) const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = r * 3; i < r * 3 + 3; i++) ...[
                      if (i > r * 3) const SizedBox(width: 4),
                      Expanded(
                        child: i < tiles.length
                            ? _tile(context, tiles[i], i)
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
        PositionedDirectional(
          start: tail - 10,
          bottom: -9,
          child: CustomPaint(
            size: const Size(20, 10),
            painter: _Tail(HaloColors.surface2, HaloColors.line),
          ),
        ),
      ],
    );
    final scoped = Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: l10n.plusAdd,
      // the route brings no text style of its own
      child: Material(type: MaterialType.transparency, child: card),
    );
    if (still) return FadeTransition(opacity: animation, child: scoped);
    // it grows out of the +: the corner by it stays put
    final origin = Alignment((rtl ? 1 : -1) * (1 - 48 / width), 1);
    return AnimatedBuilder(
      animation: animation,
      child: scoped,
      builder: (context, child) {
        final v = animation.value;
        final o = _leaving ? _out(v, 140) : _in(v, 0, 180, Curves.easeOut);
        final p = _leaving
            ? _out(v, _closeMs, Curves.easeIn)
            : _in(v, 0, 320, _house);
        return Opacity(
          opacity: o.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 22 * (1 - p)),
            child: Transform.scale(
              scale: 0.97 + 0.03 * p,
              alignment: origin,
              child: child,
            ),
          ),
        );
      },
    );
  }

  Widget _timerRow(BuildContext context) {
    final value = timerOn ? burnShort(secs) : l10n.commonOff;
    return Semantics(
      container: true,
      button: true,
      label: '${l10n.chatTimedMessages}, $value',
      excludeSemantics: true,
      onTap: () => Navigator.of(context).pop(onTimer),
      child: PressScale(
        key: const ValueKey('plus-timer'),
        scale: 0.98,
        ring: const BorderRadius.all(Radius.circular(14)),
        onTap: () => Navigator.of(context).pop(onTimer),
        child: Container(
          constraints: const BoxConstraints(minHeight: 46),
          padding: const EdgeInsetsDirectional.only(start: 8, end: 12),
          decoration: BoxDecoration(
            color: HaloColors.surface3,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: timerOn ? HaloColors.amber : HaloColors.surface2,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.local_fire_department_outlined,
                  size: 17,
                  color: timerOn ? HaloColors.onAmber : HaloColors.text2,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(
                    l10n.chatTimedMessages,
                    style: HaloType.sans(
                      size: 14,
                      weight: FontWeight.w500,
                      color: HaloColors.text,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                value,
                maxLines: 1,
                style: HaloType.mono(
                  size: 11.5,
                  weight: FontWeight.w600,
                  color: timerOn ? HaloColors.amberText : HaloColors.text,
                ),
              ),
              const SizedBox(width: 10),
              StrokeIcon(
                _chevGlyph,
                size: 16,
                stroke: 1.9,
                color: HaloColors.text2,
                pointing: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, PlusTile t, int i) {
    void tap() {
      if (t.waits) {
        HapticFeedback.selectionClick();
        if (t.waitsLine != null) showHaloToast(context, t.waitsLine!);
        return;
      }
      Navigator.of(context).pop(t.onTap);
    }

    final c = t.tint;
    final Widget box = Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.11),
        border: Border.all(color: c.withValues(alpha: 0.34)),
        borderRadius: BorderRadius.circular(17),
      ),
      alignment: Alignment.center,
      child: StrokeIcon(t.glyph, size: 24, stroke: 1.9, color: c),
    );
    final Widget label = Text(
      t.label,
      textAlign: TextAlign.center,
      style: HaloType.sans(size: 12.5, color: HaloColors.text, height: 1.25),
    );
    final from = 70.0 + 38 * i;
    return Semantics(
      container: true,
      button: true,
      label: t.waits && t.waitsLine != null
          ? '${t.label}, ${t.waitsLine}'
          : t.label,
      excludeSemantics: true,
      onTap: tap,
      child: PressScale(
        key: ValueKey('plus-${t.kind.name}'),
        scale: 0.9,
        ring: const BorderRadius.all(Radius.circular(14)),
        onTap: tap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (still)
                Opacity(opacity: t.waits ? 0.45 : 1, child: box)
              else
                AnimatedBuilder(
                  animation: animation,
                  child: box,
                  builder: (context, child) {
                    final v = animation.value;
                    final s = _leaving
                        ? 0.3 + 0.7 * _out(v, 160, Curves.easeIn)
                        : 0.3 + 0.7 * _in(v, from, 420, _spring);
                    final o = _leaving ? _out(v, 120) : _in(v, from, 160);
                    return Opacity(
                      opacity: (o * (t.waits ? 0.45 : 1)).clamp(0.0, 1.0),
                      child: Transform.scale(scale: s, child: child),
                    );
                  },
                ),
              const SizedBox(height: 7),
              if (still)
                label
              else
                AnimatedBuilder(
                  animation: animation,
                  child: label,
                  builder: (context, child) {
                    final v = animation.value;
                    final o = _leaving ? _out(v, 120) : _in(v, from + 40, 200);
                    final y = _leaving
                        ? 0.0
                        : 4 * (1 - _in(v, from + 40, 260, _house));
                    return Opacity(
                      opacity: o.clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, y),
                        child: child,
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// the small tail under the card, its tip rounded
class _Tail extends CustomPainter {
  final Color fill;
  final Color edge;
  _Tail(this.fill, this.edge);

  @override
  void paint(Canvas canvas, Size size) {
    final mid = size.width / 2;
    // one pixel up: the card's own edge is covered where the tail joins
    final shape = Path()
      ..moveTo(0, 0)
      ..lineTo(0, 1)
      ..lineTo(mid - 2.8, size.height - 2.7)
      ..quadraticBezierTo(mid, size.height, mid + 2.8, size.height - 2.7)
      ..lineTo(size.width, 1)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(shape, Paint()..color = fill);
    final line = Path()
      ..moveTo(0, 1)
      ..lineTo(mid - 2.8, size.height - 2.7)
      ..quadraticBezierTo(mid, size.height, mid + 2.8, size.height - 2.7)
      ..lineTo(size.width, 1);
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = edge,
    );
  }

  @override
  bool shouldRepaint(_Tail old) => old.fill != fill || old.edge != edge;
}
