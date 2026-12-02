// SPDX-License-Identifier: GPL-3.0-or-later
// the tray at the foot of the sending sheet: every pick as a card in the
// order chosen, a cross that takes one out, a hold that renames a file, a
// spoiler on a photo, the total and an honest guess of the time it takes
// over tor. cards slide in as they are picked and the rest close up when
// one goes; with reduced motion they simply appear and go
import '../desktop/desktop_mode.dart' show onDesktop;
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../file_kind.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../theme.dart';
import '../open_file.dart' show videoLength;
import '../transfers.dart' show torTimeLine;
import 'file_badge.dart';
import 'file_bubble.dart' show fileNameDir;
import 'halo_hero.dart';
import 'media_bubbles.dart' show fileTooBigLine, humanFileSize;
import 'motion.dart' show motionStill;
import 'photo_viewer.dart' show openPhoto, photoHeroTag;
import 'pictures_gate.dart' show PicturesGate;
import 'press_scale.dart';

/// the house spring with its damping at critical: it settles as fast as
/// the house one, with no swing past the end a card could show
class CalmSpring extends Curve {
  const CalmSpring();
  // how far along the critically damped spring the curve ends
  static const _a = 6.8;
  static final _end = 1 - (1 + _a) * math.exp(-_a);

  @override
  double transformInternal(double t) =>
      (1 - (1 + _a * t) * math.exp(-_a * t)) / _end;
}

const kCalmSpring = CalmSpring();

/// one card of the tray
class TrayCard {
  final Object key;
  final String name;
  final int size;
  // a photo or a video that goes as one: its picture on the card
  final bool photo;
  final bool video;
  final String path;
  final bool spoiler;
  // past what one file may be
  final bool tooBig;
  // a video's frame and length, once read
  final Uint8List? still;
  final Duration? length;
  // [size] is what it goes at, smaller than the file picked
  final bool smaller;
  const TrayCard({
    required this.key,
    required this.name,
    required this.size,
    required this.path,
    this.photo = false,
    this.video = false,
    this.spoiler = false,
    this.tooBig = false,
    this.still,
    this.length,
    this.smaller = false,
  });
}

class SendTray extends StatefulWidget {
  /// how long the cards take to lift off when they are sent
  static const liftTime = Duration(milliseconds: 260);

  final List<TrayCard> cards;
  // sent: the cards rise and fade toward the chat as the sheet goes
  final bool lifting;
  // the most one file may be, for the line under the send
  final int most;
  final void Function(Object key) onRemove;
  final void Function(Object key) onRename;
  // null: no phone on the other end blurs a spoiler, so none is offered
  final void Function(Object key)? onSpoiler;
  // every card's file is a kind the send lane cleans, as its bytes said
  final bool everyCleaned;
  // the size of one that will not go, for its line in place of the limit
  final int? over;
  // a computer sends its videos as they are, and says so
  final bool deskVideos;
  const SendTray({
    this.over,
    this.deskVideos = false,
    super.key,
    required this.cards,
    this.everyCleaned = false,
    required this.most,
    required this.onRemove,
    required this.onRename,
    required this.onSpoiler,
    this.lifting = false,
  });

  @override
  State<SendTray> createState() => _SendTrayState();
}

class _SendTrayState extends State<SendTray> {
  // cards on their way out, still drawn while they close up
  final Map<Object, TrayCard> _leaving = {};
  // where each card that left stood, so it closes up in its place
  final Map<Object, int> _leftAt = {};
  @override
  void didUpdateWidget(SendTray old) {
    super.didUpdateWidget(old);
    final now = {for (final c in widget.cards) c.key};
    for (final (i, c) in old.cards.indexed) {
      if (!now.contains(c.key) && !_leaving.containsKey(c.key)) {
        _leaving[c.key] = c;
        _leftAt[c.key] = i;
      }
    }
    // a card picked again comes back as new
    _leaving.removeWhere((k, _) => now.contains(k));
  }

  void _gone(Object key) {
    if (!mounted) return;
    setState(() {
      _leaving.remove(key);
      _leftAt.remove(key);
    });
  }

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    final drawn = <(TrayCard, bool)>[for (final c in widget.cards) (c, false)];
    if (!still) {
      for (final e in _leaving.entries) {
        drawn.insert((_leftAt[e.key] ?? drawn.length).clamp(0, drawn.length), (
          e.value,
          true,
        ));
      }
    }
    var total = 0;
    for (final c in widget.cards) {
      total += c.size;
    }
    final n = widget.cards.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: l10n.trayToSend(n, whole(n)),
                style: HaloType.sans(
                  size: 14,
                  weight: FontWeight.w600,
                  color: HaloColors.text,
                ),
              ),
              TextSpan(
                text: widget.cards.any((c) => c.smaller)
                    ? ' · ${l10n.photoQualityAbout(humanFileSize(total))}'
                    : ' · ${humanFileSize(total)}',
                style: HaloType.mono(size: 11, color: HaloColors.text),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 112,
          child: AnimatedSlide(
            offset: widget.lifting ? const Offset(0, -1.6) : Offset.zero,
            duration: SendTray.liftTime,
            curve: Curves.easeInCubic,
            child: AnimatedScale(
              scale: widget.lifting ? 0.92 : 1,
              duration: SendTray.liftTime,
              curve: Curves.easeInCubic,
              child: AnimatedOpacity(
                opacity: widget.lifting ? 0 : 1,
                duration: SendTray.liftTime,
                curve: const Interval(0.45, 1, curve: Curves.easeIn),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  children: [
                    for (final (c, leaving) in drawn)
                      _Slot(
                        key: ValueKey(c.key),
                        leaving: leaving,
                        onGone: () => _gone(c.key),
                        child: _Card(
                          card: c,
                          onRemove: leaving
                              ? null
                              : () {
                                  HapticFeedback.lightImpact();
                                  widget.onRemove(c.key);
                                },
                          onRename: leaving || c.photo || c.video
                              ? null
                              : () => widget.onRename(c.key),
                          // a picked photo opens full size before it goes
                          onOpen: leaving || !c.photo
                              ? null
                              : () => openPhoto(
                                  context,
                                  c.path,
                                  tag: trayPhotoTag(c.path),
                                  radius: 14,
                                ),
                          onSpoiler:
                              leaving || !c.photo || widget.onSpoiler == null
                              ? null
                              : () {
                                  HapticFeedback.selectionClick();
                                  widget.onSpoiler!(c.key);
                                },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        AnimatedSwitcher(
          duration: still ? Duration.zero : const Duration(milliseconds: 180),
          layoutBuilder: (now, before) => Stack(
            alignment: AlignmentDirectional.topStart,
            children: [...before, ?now],
          ),
          child: Text(
            widget.everyCleaned ? l10n.trayHint : l10n.trayHintSome,
            key: ValueKey(widget.everyCleaned),
            style: HaloType.sans(size: 12.5, color: HaloColors.text),
          ),
        ),
        const SizedBox(height: 4),
        // the size and the limit, said whole before send: one that will
        // not go says why, in the rose of its card
        AnimatedSwitcher(
          duration: still ? Duration.zero : const Duration(milliseconds: 180),
          layoutBuilder: (now, before) => Stack(
            alignment: AlignmentDirectional.topStart,
            children: [...before, ?now],
          ),
          child: widget.over != null
              ? Text(
                  fileTooBigLine(widget.over!, widget.most),
                  key: const ValueKey('over'),
                  style: HaloType.sans(size: 12.5, color: HaloColors.roseText),
                )
              : Text(
                  '${torTimeLine(total)} · ${l10n.trayMost(humanFileSize(widget.most))}',
                  key: const ValueKey('most'),
                  style: HaloType.mono(size: 10.5, color: HaloColors.text),
                ),
        ),
        if (widget.deskVideos) ...[
          const SizedBox(height: 4),
          Text(
            l10n.trayVideoDeskLine,
            style: HaloType.sans(size: 12.5, color: HaloColors.text),
          ),
        ],
      ],
    );
  }
}

/// a card's place in the row: it opens to its width as it comes, and closes
/// up as it goes so the rest slide over
class _Slot extends StatefulWidget {
  final Widget child;
  final bool leaving;
  final VoidCallback onGone;
  const _Slot({
    super.key,
    required this.child,
    required this.leaving,
    required this.onGone,
  });

  @override
  State<_Slot> createState() => _SlotState();
}

class _SlotState extends State<_Slot> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
    reverseDuration: const Duration(milliseconds: 200),
  );

  @override
  void initState() {
    super.initState();
    if (widget.leaving) {
      _c.value = 1;
      _leave();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.leaving && _c.value == 0 && !_c.isAnimating) {
      if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
        _c.value = 1;
      } else {
        _c.forward();
      }
    }
  }

  @override
  void didUpdateWidget(_Slot old) {
    super.didUpdateWidget(old);
    if (widget.leaving && !old.leaving) _leave();
  }

  void _leave() {
    _c.reverse().whenComplete(() {
      if (mounted) widget.onGone();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(
      parent: _c,
      curve: kCalmSpring,
      reverseCurve: Curves.easeInCubic,
    );
    return SizeTransition(
      sizeFactor: curve,
      axis: Axis.horizontal,
      axisAlignment: -1,
      child: FadeTransition(
        opacity: _c,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.12),
            end: Offset.zero,
          ).animate(curve),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// the hero a tray photo and the viewer share
Object trayPhotoTag(String path) => photoHeroTag(path, 'tray');

// a card's size: what it goes at, a guess when a video is made smaller
// (the tray's line says "about"). one past the limit says its size in
// rose; the line under the tray says the rest
String _sizeLine(TrayCard c) => humanFileSize(c.size);

/// a video's card: its frame, a play mark, its length, and its size below
class _VideoFace extends StatelessWidget {
  final TrayCard card;
  final TextScaler scaler;
  final String shown;
  const _VideoFace({
    required this.card,
    required this.scaler,
    required this.shown,
  });

  @override
  Widget build(BuildContext context) {
    final c = card;
    final len = c.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Stack(
            fit: StackFit.expand,
            children: [
              PicturesGate(
                shut: ColoredBox(color: HaloColors.surface3),
                child: Image.memory(
                  c.still!,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  cacheWidth: 200,
                ),
              ),
              Center(
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
              if (len != null && len > Duration.zero)
                PositionedDirectional(
                  end: 6,
                  bottom: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      videoLength(len),
                      textScaler: scaler,
                      style: HaloType.mono(size: 9.5, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 5, 8, 6),
          child: Text(
            _sizeLine(c),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textScaler: scaler,
            semanticsLabel: '$shown, ${_sizeLine(c)}',
            style: HaloType.mono(
              size: 10,
              color: c.tooBig ? HaloColors.roseText : HaloColors.text,
            ),
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  final TrayCard card;
  final VoidCallback? onRemove;
  final VoidCallback? onRename;
  final VoidCallback? onSpoiler;
  final VoidCallback? onOpen;
  const _Card({
    required this.card,
    required this.onRemove,
    required this.onRename,
    required this.onSpoiler,
    this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final c = card;
    final facts = FileFacts(kindOfName(c.name), extOf(safeFileName(c.name)));
    final shown = safeFileName(c.name, facts: facts);
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
    final Widget face;
    if (c.photo) {
      face = Stack(
        fit: StackFit.expand,
        children: [
          // a spoiler is blurred here as it will be in the chat
          TweenAnimationBuilder<double>(
            tween: Tween(end: c.spoiler ? 1 : 0),
            duration: motionStill(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            builder: (_, v, img) => v == 0
                ? img!
                : ImageFiltered(
                    imageFilter: ui.ImageFilter.blur(
                      sigmaX: 12 * v,
                      sigmaY: 12 * v,
                      tileMode: TileMode.decal,
                    ),
                    child: img,
                  ),
            child: HaloHero(
              tag: trayPhotoTag(c.path),
              child: PicturesGate(
                shut: ColoredBox(color: HaloColors.surface3),
                child: Image.file(
                  File(c.path),
                  cacheWidth: 200,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) =>
                      ColoredBox(color: HaloColors.surface3),
                ),
              ),
            ),
          ),
          if (c.spoiler)
            ColoredBox(color: HaloColors.ink.withValues(alpha: 0.3)),
          if (onSpoiler != null)
            PositionedDirectional(
              start: 8,
              bottom: 8,
              child: _SpoilerChip(on: c.spoiler, onTap: onSpoiler),
            ),
        ],
      );
    } else if (c.video && c.still != null) {
      face = _VideoFace(card: c, scaler: scaler, shown: shown);
    } else {
      face = Padding(
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FileBadge(facts: facts, size: 38),
            const SizedBox(height: 8),
            Expanded(
              child: Text(
                shown,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textDirection: fileNameDir(shown),
                textScaler: scaler,
                style: HaloType.sans(
                  size: 12,
                  weight: FontWeight.w500,
                  color: HaloColors.text,
                ).copyWith(height: 1.25),
              ),
            ),
            Text(
              _sizeLine(c),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textScaler: scaler,
              style: HaloType.mono(
                size: 10,
                color: c.tooBig ? HaloColors.roseText : HaloColors.text,
              ),
            ),
          ],
        ),
      );
    }
    return Semantics(
      container: true,
      label: [shown, humanFileSize(c.size)].join(', '),
      hint: onOpen != null
          ? l10n.photoView
          : onRename == null
          ? null
          : l10n.trayRenameHint,
      onLongPress: onRename,
      onTap: onOpen,
      child: GestureDetector(
        onTap: onOpen,
        onLongPress: onRename == null
            ? null
            : () {
                HapticFeedback.selectionClick();
                onRename!();
              },
        onSecondaryTap: onDesktop ? onRename : null,
        child: Container(
          width: 96,
          height: 112,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: HaloColors.surface2,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: c.tooBig ? HaloColors.rose : HaloColors.line2,
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              face,
              PositionedDirectional(
                top: 6,
                end: 6,
                child: Semantics(
                  container: true,
                  button: true,
                  label: l10n.trayRemove(shown),
                  excludeSemantics: true,
                  child: PressScale(
                    scale: 0.85,
                    haptic: false,
                    onTap: onRemove,
                    child: Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: c.photo
                            ? const Color(0xBF12100D)
                            : HaloColors.surface3,
                      ),
                      child: Icon(
                        Icons.close_rounded,
                        size: 14,
                        color: c.photo
                            ? const Color(0xFFF5F1EA)
                            : HaloColors.text,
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

class _SpoilerChip extends StatelessWidget {
  final bool on;
  final VoidCallback? onTap;
  const _SpoilerChip({required this.on, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return Semantics(
      container: true,
      button: true,
      toggled: on,
      label: l10n.traySpoiler,
      excludeSemantics: true,
      child: PressScale(
        scale: 0.92,
        haptic: false,
        onTap: onTap,
        child: AnimatedContainer(
          duration: still ? Duration.zero : const Duration(milliseconds: 180),
          height: 24,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: on ? HaloColors.amber : const Color(0xBF12100D),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                on ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                size: 12,
                color: on ? HaloColors.onAmber : const Color(0xFFF5F1EA),
              ),
              const SizedBox(width: 4),
              Text(
                l10n.traySpoiler,
                textScaler: TextScaler.noScaling,
                style: HaloType.sans(
                  size: 11,
                  weight: FontWeight.w600,
                  color: on ? HaloColors.onAmber : const Color(0xFFF5F1EA),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
