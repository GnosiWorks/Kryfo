// SPDX-License-Identifier: GPL-3.0-or-later
// a pdf read inside kryfo: its pages one under the other, pinched or
// buttoned in and out, a pill that says where you are, small pages to jump
// by, and a search where the phone reads the words (android 15 and later).
// pages are drawn by the phone's own renderer into memory only, and the
// lock closes the document and drops every page (pdf_pages.dart)
import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../file_kind.dart';
import '../file_save.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show percent, whole;
import '../pdf_pages.dart';
import '../picture_lock.dart' show picturesShut;
import '../theme.dart';
import 'file_actions.dart';
import 'file_bubble.dart' show PdfPagesPill, pdfGlanceRect;
import 'ease_size.dart';
import 'halo_buttons.dart' show HaloGhostButton;
import 'file_viewer_parts.dart';
import 'media_bubbles.dart' show humanFileSize;
import 'motion.dart' show kHouseCurve, motionStill;

Future<void> openPdfFile(
  BuildContext context, {
  required String path,
  required String? name,
  required FileFacts facts,
  bool kept = false,
  String? from,
  Object? heroTag,
  int? size,
}) {
  // its first page in the viewer, grown out of the one its bubble shows
  final landing = GlobalKey();
  final pages = pdfGlanceNow(path)?.pages;
  return openFileViewer(
    context,
    secure: kept,
    shownAt: (tapped) => pdfGlanceRect(path, tapped),
    landing: landing,
    // on the way back the bubble's own pill is there as it shrinks
    closingMark: pages == null ? null : PdfPagesPill(pages: pages),
    (_) => PdfViewer(
      path: path,
      name: name,
      facts: facts,
      kept: kept,
      from: from,
      heroTag: heroTag,
      size: size,
      landing: landing,
    ),
  );
}

const _gap = 12.0;
const _side = 12.0;
const _most = 5.0;

/// the most memory the viewer's drawn pages take: a page at 3x on a big
/// phone is up to 16.8 mb, so about five of those. tests make it small
@visibleForTesting
int pdfPageBudget = 80 << 20;

class PdfViewer extends StatefulWidget {
  final String path;
  final String? name;
  final FileFacts facts;
  final bool kept;
  final String? from;
  final Object? heroTag;
  final int? size;
  // the first page, for the way in and out of its bubble
  final GlobalKey? landing;
  const PdfViewer({
    super.key,
    required this.path,
    required this.name,
    required this.facts,
    this.kept = false,
    this.from,
    this.heroTag,
    this.size,
    this.landing,
  });

  @override
  State<PdfViewer> createState() => PdfViewerState();
}

class PdfViewerState extends State<PdfViewer> with TickerProviderStateMixin {
  PdfDoc? _doc;
  PdfTrouble? _trouble;
  // a pdf that took the app down gets one more try from here, by hand
  bool _retried = false;
  final _zoom = TransformationController();
  late final AnimationController _ease = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  );
  Animation<Matrix4>? _to;
  // a page turned sideways: the pages slide out to one side, the next
  // slides in from the other and lands exactly where the first one was
  final _slide = ValueNotifier<double>(0);
  late final AnimationController _turn = AnimationController(vsync: this);
  int _turns = 0;
  // the page coming in beside the one going, while a turn runs, and the
  // side it comes from (1 right, -1 left)
  int? _incoming;
  double _incomingSide = 1;
  bool _rtl = false;
  // going back into the bubble: the page pill gives way to the bubble's
  bool _closing = false;

  // pages drawn, by page and how sharp: the newest few kept
  final Map<(int, int), ui.Image> _drawn = {};
  final List<(int, int)> _order = [];
  final Set<(int, int)> _asked = {};
  Future<void> _queue = Future.value();
  // the pages in view and next to it, so the queue skips what scrolled away
  Set<int> _near = {};
  int _page = 0;
  bool _pill = false;
  Timer? _pillOff;

  // the viewport and the pages laid out in it
  Size _view = Size.zero;
  List<double> _tops = const [];
  List<double> _heights = const [];
  double _total = 0;

  // the search
  bool _finding = false;
  final _words = TextEditingController();
  List<int>? _hits;
  int _hit = 0;

  @visibleForTesting
  int get page => _page;
  @visibleForTesting
  double get scale => _zoom.value.getMaxScaleOnAxis();
  @visibleForTesting
  int get pagesKept => _drawn.length;

  @override
  void initState() {
    super.initState();
    picturesShut.addListener(_lock);
    _ease.addListener(() {
      final to = _to;
      if (to != null) _zoom.value = to.value;
    });
    _zoom.addListener(_moved);
    _open();
  }

  @override
  void dispose() {
    picturesShut.removeListener(_lock);
    _pillOff?.cancel();
    _zoom.dispose();
    _ease.dispose();
    _turn.dispose();
    _slide.dispose();
    _words.dispose();
    _drop();
    unawaited(_doc?.close());
    super.dispose();
  }

  // each open's turn: one overtaken by the lock, or by a newer open,
  // closes what it gets
  int _opens = 0;

  Future<void> _open() async {
    final mine = ++_opens;
    try {
      final d = await PdfDoc.open(widget.path);
      if (!mounted || mine != _opens || picturesShut.value) {
        await d.close();
        return;
      }
      pdfOpenedByHand.add(widget.path);
      setState(() {
        _doc = d;
        _trouble = null;
      });
    } on PdfOpenFailed catch (e) {
      if (mounted && mine == _opens && !picturesShut.value) {
        setState(() => _trouble = e.why);
      }
    }
  }

  Future<void> _retry() async {
    setState(() => _retried = true);
    await pdfUnstrike(widget.path);
    if (!mounted) return;
    await _open();
  }

  // the lock: the document closes and its pages go; after it, it opens
  // again where it was
  void _lock() {
    if (picturesShut.value) {
      _opens++;
      _drop();
      final d = _doc;
      _doc = null;
      unawaited(d?.close());
      if (mounted) setState(() {});
    } else if (mounted && _doc == null) {
      _open();
    }
  }

  /// the memory the drawn pages take
  @visibleForTesting
  int get drawnBytes =>
      _drawn.values.fold(0, (n, i) => n + i.width * i.height * 4);

  void _drop() {
    for (final i in _drawn.values) {
      i.dispose();
    }
    _drawn.clear();
    _order.clear();
    _asked.clear();
  }

  // ---- layout

  void _layout(Size view) {
    final d = _doc;
    if (d == null || view == _view && _tops.length == d.pages) return;
    _view = view;
    final w = view.width - _side * 2;
    final tops = <double>[];
    final hs = <double>[];
    var y = _gap;
    for (final s in d.sizes) {
      final h = s.width <= 0 ? w * 1.414 : w * s.height / s.width;
      tops.add(y);
      hs.add(h);
      y += h + _gap;
    }
    _tops = tops;
    _heights = hs;
    // room under the last page for the zoom bar, so it never covers what
    // the page says at its foot
    _total = math.max(y + kPdfBarRoom, view.height);
  }

  /// a sideways swipe at full width turns the page: next to the left, back
  /// to the right, as a right to left language reads it the other way
  void pageBySwipe(double vx, double vy, {required bool rtl}) {
    if (scale > 1.05 || vx.abs() < 500 || vx.abs() < vy.abs() * 1.5) return;
    final forward = rtl ? vx > 0 : vx < 0;
    final to = _page + (forward ? 1 : -1);
    if (to < 0 || to >= _tops.length) return;
    HapticFeedback.selectionClick();
    _turnTo(to, vx < 0 ? -1 : 1);
  }

  // the matrix that shows page [i] at the top, as the first one opens
  Matrix4 _pageAt0(int i) {
    final s = scale;
    final t = _zoom.value.getTranslation();
    return _clamped(
      Matrix4.identity()
        ..translateByDouble(t.x, -(_tops[i] - _gap) * s, 0, 1)
        ..scaleByDouble(s, s, 1, 1),
    );
  }

  Future<void> _slideTo(double to, int ms, Curve curve) async {
    final from = _slide.value;
    _turn.duration = Duration(milliseconds: ms);
    final c = CurvedAnimation(parent: _turn, curve: curve);
    void go() => _slide.value = from + (to - from) * c.value;
    _turn.addListener(go);
    try {
      await _turn.forward(from: 0).orCancel;
    } on TickerCanceled {
      // overtaken by another turn or gone
    } finally {
      _turn.removeListener(go);
      c.dispose();
    }
  }

  // [dir]: the way the pages move on screen, -1 left, 1 right. the next
  // page is there beside this one the whole way, already drawn, and lands
  // where it stays: then the view moves to it under the finger's eye
  Future<void> _turnTo(int i, double dir) async {
    final mine = ++_turns;
    final m = _pageAt0(i);
    final w = _view.width;
    if (motionStill(context) || w <= 0) {
      _incoming = null;
      _slide.value = 0;
      _zoom.value = m;
      return;
    }
    _incoming = i;
    _incomingSide = -dir;
    await _slideTo(dir * w, 260, kHouseCurve);
    if (!mounted || mine != _turns) return;
    _incoming = null;
    _zoom.value = m;
    _slide.value = 0;
  }

  // the page a sideways drag of [x] uncovers, if there is one
  int? _neighbourFor(double x) {
    if (x == 0) return null;
    final forward = _rtl ? x > 0 : x < 0;
    final to = _page + (forward ? 1 : -1);
    return to < 0 || to >= _tops.length ? null : to;
  }

  // a sideways drag that turned nothing goes back
  void _settleSlide() {
    if (_slide.value == 0) return;
    ++_turns;
    _incoming = null;
    if (motionStill(context)) {
      _slide.value = 0;
      return;
    }
    _slideTo(0, 200, kHouseCurve);
  }

  int _pageAt(double y) {
    for (var i = _tops.length - 1; i >= 0; i--) {
      if (y >= _tops[i] - _gap / 2) return i;
    }
    return 0;
  }

  // where the view is in the pages' own space
  Rect _seen() {
    final inv = Matrix4.inverted(_zoom.value);
    final a = MatrixUtils.transformPoint(inv, Offset.zero);
    final b = MatrixUtils.transformPoint(
      inv,
      Offset(_view.width, _view.height),
    );
    return Rect.fromPoints(a, b);
  }

  void _moved() {
    if (_tops.isEmpty) return;
    final seen = _seen();
    final p = _pageAt(seen.center.dy);
    if (_closing) {
      if (p != _page) setState(() => _page = p);
      return;
    }
    if (p != _page || !_pill) {
      setState(() {
        _page = p;
        _pill = true;
      });
    }
    _pillOff?.cancel();
    _pillOff = Timer(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _pill = false);
    });
  }

  // ---- pages

  int _sharp(double scale) => scale > 2.6
      ? 3
      : scale > 1.6
      ? 2
      : 1;

  ui.Image? _imageFor(int page, int sharp) {
    final exact = _drawn[(page, sharp)];
    if (exact != null) return exact;
    _ask(page, sharp);
    // a softer one while the sharper one is drawn, never the small one
    // the strip below uses while anything sharper is there: once sharp,
    // it stays sharp
    for (var s = 3; s >= 1; s--) {
      final i = _drawn[(page, s)];
      if (i != null) return i;
    }
    // the first page as the bubble drew it, until this viewer's own is in
    if (page == 0) {
      final g = pdfGlanceNow(widget.path)?.image;
      if (g != null) return g;
    }
    return _drawn[(page, 0)];
  }

  void _ask(int page, int sharp) {
    final key = (page, sharp);
    if (_asked.contains(key) || _drawn.containsKey(key)) return;
    _asked.add(key);
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final width = sharp == 0
        ? (64 * dpr).round()
        : ((_view.width - _side * 2) * dpr * sharp).round();
    _queue = _queue.then((_) async {
      final d = _doc;
      if (!mounted || d == null || d.closed) {
        _asked.remove(key);
        return;
      }
      // scrolled away before its turn
      if (sharp > 0 && !_near.contains(page)) {
        _asked.remove(key);
        return;
      }
      final img = await d.page(page, width);
      _asked.remove(key);
      if (img == null) return;
      if (!mounted || _doc != d) {
        img.dispose();
        return;
      }
      if (sharp == 0) keepPdfThumb(widget.path, page, img);
      setState(() {
        _drawn.remove(key)?.dispose();
        _drawn[key] = img;
        _order.remove(key);
        _order.add(key);
        // the oldest pages go once the drawn ones pass the budget; the
        // newest always stays
        while (_order.length > 1 && drawnBytes > pdfPageBudget) {
          final old = _order.removeAt(0);
          _drawn.remove(old)?.dispose();
        }
      });
    });
  }

  // ---- zoom and jumps

  void _zoomTo(Matrix4 m) {
    if (motionStill(context)) {
      _zoom.value = m;
      return;
    }
    _to = Matrix4Tween(
      begin: _zoom.value,
      end: m,
    ).animate(CurvedAnimation(parent: _ease, curve: kHouseCurve));
    _ease.forward(from: 0);
  }

  /// the zoom times [k], about the middle of the view
  void zoomBy(double k) {
    final now = scale;
    final want = (now * k).clamp(1.0, _most);
    if ((want - now).abs() < 0.01) return;
    HapticFeedback.selectionClick();
    final c = Offset(_view.width / 2, _view.height / 2);
    final inv = Matrix4.inverted(_zoom.value);
    final at = MatrixUtils.transformPoint(inv, c);
    final m = Matrix4.identity()
      ..translateByDouble(c.dx, c.dy, 0, 1)
      ..scaleByDouble(want, want, 1, 1)
      ..translateByDouble(-at.dx, -at.dy, 0, 1);
    _zoomTo(_clamped(m));
  }

  // kept inside the pages: no grey beyond the first or the last
  Matrix4 _clamped(Matrix4 m) {
    final s = m.getMaxScaleOnAxis();
    final t = m.getTranslation();
    final minX = _view.width - _view.width * s;
    final minY = _view.height - _total * s;
    final x = t.x.clamp(math.min(minX, 0.0), 0.0).toDouble();
    final y = t.y.clamp(math.min(minY, 0.0), 0.0).toDouble();
    return Matrix4.identity()
      ..translateByDouble(x, y, 0, 1)
      ..scaleByDouble(s, s, 1, 1);
  }

  /// page [i] to the top of the view, at the zoom it has
  void jumpTo(int i) {
    if (i < 0 || i >= _tops.length) return;
    final s = scale;
    final t = _zoom.value.getTranslation();
    final m = Matrix4.identity()
      ..translateByDouble(t.x, -(_tops[i] - _gap) * s, 0, 1)
      ..scaleByDouble(s, s, 1, 1);
    _zoomTo(_clamped(m));
  }

  Offset? _tapAt;
  // how far a sideways drag has gone
  double _sideways = 0;
  void _doubleTap() {
    if (scale > 1.05) {
      _zoomTo(
        _clamped(
          Matrix4.identity()..translateByDouble(
            0,
            _zoom.value.getTranslation().y / scale,
            0,
            1,
          ),
        ),
      );
      return;
    }
    final c = _tapAt ?? Offset(_view.width / 2, _view.height / 2);
    final at = MatrixUtils.transformPoint(Matrix4.inverted(_zoom.value), c);
    final m = Matrix4.identity()
      ..translateByDouble(c.dx, c.dy, 0, 1)
      ..scaleByDouble(2.2, 2.2, 1, 1)
      ..translateByDouble(-at.dx, -at.dy, 0, 1);
    _zoomTo(_clamped(m));
  }

  // ---- search

  Future<void> _find() async {
    final d = _doc;
    if (d == null) return;
    final hits = await d.find(_words.text);
    if (!mounted) return;
    setState(() {
      _hits = hits;
      _hit = 0;
    });
    if (hits.isNotEmpty) jumpTo(hits.first);
  }

  void _step(int by) {
    final h = _hits;
    if (h == null || h.isEmpty) return;
    setState(() => _hit = (_hit + by) % h.length);
    jumpTo(h[_hit]);
  }

  // ---- build

  @override
  Widget build(BuildContext context) {
    final facts = widget.facts;
    final shown = safeFileName(widget.name, facts: facts);
    final d = _doc;
    final sub = [
      if (widget.from != null) l10n.fileFrom(widget.from!),
      if (widget.size != null) humanFileSize(widget.size!),
      if (d != null) l10n.filePages(d.pages, whole(d.pages)),
    ].join(' · ');
    final kept = widget.kept;
    // going back: it closes on its first page, the one its bubble shows
    return PopScope(
      onPopInvokedWithResult: (popped, _) {
        if (popped) {
          _turns++;
          _turn.stop();
          _incoming = null;
          setState(() => _closing = true);
          _slide.value = 0;
          if (_zoom.value != Matrix4.identity()) {
            _zoom.value = Matrix4.identity();
          }
        }
      },
      child: ColoredBox(
        color: HaloColors.ink,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              FileViewerHead(
                shown: shown,
                facts: facts,
                sub: sub,
                heroTag: widget.heroTag,
                actions: [
                  if (d?.canFind ?? false)
                    ViewerIconButton(
                      icon: Icons.search_rounded,
                      label: l10n.fileSearchIn,
                      on: _finding,
                      onTap: () => setState(() {
                        _finding = !_finding;
                        if (!_finding) _hits = null;
                      }),
                    ),
                ],
              ),
              EaseSize(
                duration: const Duration(milliseconds: 220),
                child: _finding
                    ? _findRow()
                    : const SizedBox(width: double.infinity),
              ),
              Expanded(child: _body(context)),
              if (d != null && d.pages > 1) _thumbs(d),
              FileViewerBar(
                onForward: canForwardFile(widget.path, widget.name, kept: kept)
                    ? () => forwardFile(context, widget.path, widget.name)
                    : null,
                onSave: kept
                    ? null
                    : () => saveReceivedFile(context, widget.path, widget.name),
                onOpenWith: openWithTap(
                  context,
                  widget.path,
                  widget.name,
                  kept: kept,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _findRow() {
    final h = _hits;
    final line = h == null
        ? null
        : h.isEmpty
        ? l10n.chatNoMatches
        : l10n.filePageOf(whole(h[_hit] + 1), whole(_doc?.pages ?? 0));
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 8, 8),
      color: HaloColors.surface,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _words,
              enableIMEPersonalizedLearning: false,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _find(),
              style: HaloType.sans(size: 14.5, color: HaloColors.text),
              cursorColor: HaloColors.amber,
              decoration: InputDecoration(
                isDense: true,
                hintText: l10n.fileSearchHint,
                hintStyle: HaloType.sans(size: 14.5, color: HaloColors.text2),
                border: InputBorder.none,
              ),
            ),
          ),
          if (line != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 4),
              child: Text(
                line,
                style: HaloType.mono(size: 11, color: HaloColors.text),
              ),
            ),
          ViewerIconButton(
            icon: Icons.keyboard_arrow_up_rounded,
            label: l10n.chatPreviousMatch,
            onTap: (h?.length ?? 0) > 1 ? () => _step(-1) : null,
          ),
          const SizedBox(width: 4),
          ViewerIconButton(
            icon: Icons.keyboard_arrow_down_rounded,
            label: l10n.chatNextMatch,
            onTap: (h?.length ?? 0) > 1 ? () => _step(1) : null,
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    final t = _trouble;
    if (t != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                t == PdfTrouble.locked
                    ? Icons.lock_outline_rounded
                    : Icons.description_outlined,
                size: 34,
                color: HaloColors.amber,
              ),
              const SizedBox(height: 12),
              Text(
                t == PdfTrouble.locked
                    ? l10n.filePdfLocked
                    : l10n.filePdfUnreadable,
                textAlign: TextAlign.center,
                style: HaloType.sans(size: 14, color: HaloColors.text),
              ),
              if (t == PdfTrouble.struck && !_retried) ...[
                const SizedBox(height: 16),
                HaloGhostButton(label: l10n.commonTryAgain, onTap: _retry),
              ],
            ],
          ),
        ),
      );
    }
    final d = _doc;
    if (d == null) {
      // still opening: the page the bubble showed stands where it will be,
      // so the viewer opens on it and only sharpens
      final g = pdfGlanceNow(widget.path);
      if (g == null) return const SizedBox.expand();
      return Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(_side, _gap, _side, 0),
          child: AspectRatio(
            aspectRatio: g.image.width / g.image.height,
            child: _PageTile(key: widget.landing, index: 0, image: g.image),
          ),
        ),
      );
    }
    return LayoutBuilder(
      builder: (context, box) {
        _layout(box.biggest);
        final s = scale;
        final sharp = _sharp(s);
        _rtl = Directionality.of(context) == TextDirection.rtl;
        final w = box.maxWidth;
        return Stack(
          children: [
            GestureDetector(
              onDoubleTapDown: (e) => _tapAt = e.localPosition,
              onDoubleTap: _doubleTap,
              // at full width a sideways swipe turns the page; up and down
              // still scroll, and once zoomed in the finger pans the page
              onHorizontalDragStart: s > 1.05 ? null : (_) => _sideways = 0,
              // the pages follow the finger, a little held at either end
              onHorizontalDragUpdate: s > 1.05
                  ? null
                  : (e) {
                      _sideways += e.delta.dx;
                      final rtl =
                          Directionality.of(context) == TextDirection.rtl;
                      final on = rtl ? _sideways > 0 : _sideways < 0;
                      final end = on ? _page >= _tops.length - 1 : _page <= 0;
                      if (_turn.isAnimating) return;
                      _slide.value = _sideways * (end ? 0.25 : 0.6);
                    },
              onHorizontalDragEnd: s > 1.05
                  ? null
                  : (e) {
                      final v = e.primaryVelocity ?? 0;
                      // a slow but long drag turns it too
                      final push = v.abs() >= 500
                          ? v
                          : _sideways.abs() > 80
                          ? _sideways.sign * 600
                          : 0.0;
                      final was = _turns;
                      pageBySwipe(
                        push,
                        0,
                        rtl: Directionality.of(context) == TextDirection.rtl,
                      );
                      if (was == _turns) _settleSlide();
                    },
              child: ValueListenableBuilder<double>(
                valueListenable: _slide,
                // the page beside this one comes in with it, a gap of
                // the viewer's own ground between them
                builder: (_, x, c) {
                  final n = _incoming ?? _neighbourFor(x);
                  final side = _incoming != null
                      ? _incomingSide
                      : (x < 0 ? 1.0 : -1.0);
                  return ClipRect(
                    child: Transform.translate(
                      offset: Offset(x, 0),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          c!,
                          if (n != null && n < _heights.length)
                            Positioned(
                              left: _side + side * w,
                              top: _gap,
                              width: w - _side * 2,
                              height: _heights[n],
                              child: IgnorePointer(
                                child: _PageTile(
                                  index: n,
                                  image: _imageFor(n, 1),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
                child: InteractiveViewer.builder(
                  transformationController: _zoom,
                  minScale: 1,
                  maxScale: _most,
                  boundaryMargin: EdgeInsets.zero,
                  onInteractionEnd: (e) {
                    final v = e.velocity.pixelsPerSecond;
                    pageBySwipe(
                      v.dx,
                      v.dy,
                      rtl: Directionality.of(context) == TextDirection.rtl,
                    );
                    setState(() {});
                  },
                  builder: (context, q) {
                    final top = math.min(
                      math.min(q.point0.y, q.point1.y),
                      math.min(q.point2.y, q.point3.y),
                    );
                    final bottom = math.max(
                      math.max(q.point0.y, q.point1.y),
                      math.max(q.point2.y, q.point3.y),
                    );
                    final pad = box.maxHeight;
                    final near = <int>{};
                    for (var i = 0; i < _tops.length; i++) {
                      if (_tops[i] + _heights[i] >= top - pad &&
                          _tops[i] <= bottom + pad) {
                        near.add(i);
                      }
                    }
                    // the pages a sideways turn brings, drawn ahead
                    for (final i in [_page - 1, _page + 1]) {
                      if (i >= 0 && i < _tops.length) near.add(i);
                    }
                    _near = near;
                    return SizedBox(
                      width: box.maxWidth,
                      height: _total,
                      child: Stack(
                        children: [
                          for (final i in near)
                            Positioned(
                              left: _side,
                              top: _tops[i],
                              width: box.maxWidth - _side * 2,
                              height: _heights[i],
                              child: _PageTile(
                                key: i == 0 ? widget.landing : null,
                                index: i,
                                image: _imageFor(i, sharp),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            // where you are, while you move
            PositionedDirectional(
              top: 10,
              start: 0,
              end: 0,
              child: IgnorePointer(
                child: Center(
                  child: AnimatedOpacity(
                    opacity: _pill && !_closing ? 1 : 0,
                    duration: still || _closing
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    child: _Pill(
                      l10n.filePageOf(whole(_page + 1), whole(d.pages)),
                    ),
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              bottom: 12,
              start: 0,
              end: 0,
              child: Center(child: _zoomBar(s)),
            ),
          ],
        );
      },
    );
  }

  bool get still => motionStill(context);

  Widget _zoomBar(double s) => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: HaloColors.surface2,
      borderRadius: BorderRadius.circular(99),
      border: Border.all(color: HaloColors.line),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.3),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ViewerIconButton(
          icon: Icons.remove_rounded,
          label: l10n.fileZoomOut,
          onTap: s > 1.01 ? () => zoomBy(1 / 1.25) : null,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            percent(s),
            style: HaloType.mono(size: 12, color: HaloColors.text),
          ),
        ),
        ViewerIconButton(
          icon: Icons.add_rounded,
          label: l10n.fileZoomIn,
          onTap: s < _most - 0.01 ? () => zoomBy(1.25) : null,
        ),
      ],
    ),
  );

  Widget _thumbs(PdfDoc d) => Container(
    height: 76,
    color: HaloColors.surface,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      itemCount: d.pages,
      itemBuilder: (_, i) {
        final s = d.sizes[i];
        final w = s.height <= 0
            ? 42.0
            : (60 * s.width / s.height).clamp(30.0, 84.0);
        final on = i == _page;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Semantics(
            button: true,
            selected: on,
            label: l10n.filePage(whole(i + 1)),
            excludeSemantics: true,
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                jumpTo(i);
              },
              child: AnimatedContainer(
                duration: still
                    ? Duration.zero
                    : const Duration(milliseconds: 180),
                width: w,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: on ? HaloColors.amber : HaloColors.line,
                    width: on ? 2 : 1,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: _thumbImage(i),
              ),
            ),
          ),
        );
      },
    ),
  );

  // its own small page, or any this viewer drew, or one kept from an
  // earlier look, or the bubble's: never a blank tile while it is drawn
  Widget _thumbImage(int i) {
    final own = _drawn[(i, 0)];
    if (own == null) _ask(i, 0);
    final img =
        own ??
        _drawn[(i, 1)] ??
        _drawn[(i, 2)] ??
        _drawn[(i, 3)] ??
        pdfThumbNow(widget.path, i) ??
        // the bubble's page stands in for any not drawn yet: never empty
        pdfGlanceNow(widget.path)?.image;
    if (img == null) return const SizedBox.expand();
    return RawImage(
      image: img,
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
    );
  }
}

/// the space kept under the last page for the zoom bar
const kPdfBarRoom = 64.0;

class _PageTile extends StatelessWidget {
  final int index;
  final ui.Image? image;
  const _PageTile({super.key, required this.index, required this.image});

  @override
  Widget build(BuildContext context) => Semantics(
    image: true,
    label: l10n.filePage(whole(index + 1)),
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: image == null
          ? const SizedBox.expand()
          : RawImage(image: image, fit: BoxFit.fill),
    ),
  );
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill(this.text);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xD112100D),
      borderRadius: BorderRadius.circular(99),
    ),
    child: Text(
      text,
      style: HaloType.mono(size: 11.5, color: const Color(0xFFF5F1EA)),
    ),
  );
}
