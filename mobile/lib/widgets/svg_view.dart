// SPDX-License-Identifier: GPL-3.0-or-later
// an svg picture shown inside kryfo: read by kryfo's own reader off the ui
// isolate (svg_read.dart), drawn as plain geometry onto a picture of a
// capped size, on paper, as a page is: a dark drawing on a clear ground
// stays in view in the dark theme. the viewer zooms it; the bubble shows
// a glance for a file from someone known or opened by hand. drawn pictures
// are dropped as the lock goes up
import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show compute, visibleForTesting;
import 'package:flutter/material.dart';

import '../file_kind.dart';
import '../file_save.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../picture_lock.dart' show picturesShut;
import '../svg_read.dart';
import '../theme.dart';
import 'file_actions.dart';
import 'file_viewer_parts.dart';
import 'media_bubbles.dart' show humanFileSize;
import 'motion.dart' show motionStill;
import 'text_viewer.dart' show FileCalmLine;

/// the most pixels a drawn svg takes, viewer and glance alike
const kSvgPixelsMost = 4200000;

/// the paper an svg is drawn on
const kSvgPaper = Color(0xFFF6F3EE);

/// how long a picture may take to read and draw before the page says it
/// cannot
const kSvgReadMost = Duration(seconds: 8);

/// svgs the person opened in the viewer this run: their picture may show
/// in the bubble whoever sent them
final Set<String> svgOpenedByHand = {};

// glances that could not be drawn this run: not read again on every scroll
final Set<String> _noGlance = {};

/// what an svg file read as: its drawing, or why it is not drawn
typedef SvgRead = ({SvgArt? art, bool refused});

SvgRead _readApart(String src) {
  try {
    final a = readSvg(src);
    return (art: a, refused: false);
  } catch (_) {
    return (art: null, refused: true);
  }
}

/// [path] read as an svg, off the ui isolate. tests put their own in
Future<SvgRead> Function(String path) readSvgFile = (path) async {
  final f = File(path);
  try {
    if (await f.length() > kSvgMostBytes) return (art: null, refused: true);
    // read as the app reads it, through the seal where there is one
    final b = await f.readAsBytes();
    final src = utf8.decode(b, allowMalformed: true);
    b.fillRange(0, b.length, 0);
    return await compute(_readApart, src);
  } catch (_) {
    return (art: null, refused: true);
  }
};

Float64List _m4(List<double> m) => Float64List.fromList([
  m[0], m[1], 0, 0, //
  m[2], m[3], 0, 0, //
  0, 0, 1, 0, //
  m[4], m[5], 0, 1, //
]);

ui.Path _pathOf(SvgPath p, {bool evenOdd = false}) {
  final out = ui.Path()
    ..fillType = evenOdd ? ui.PathFillType.evenOdd : ui.PathFillType.nonZero;
  final v = p.pts;
  var j = 0;
  for (final verb in p.verbs) {
    switch (verb) {
      case 0:
        out.moveTo(v[j], v[j + 1]);
        j += 2;
      case 1:
        out.lineTo(v[j], v[j + 1]);
        j += 2;
      case 2:
        out.cubicTo(v[j], v[j + 1], v[j + 2], v[j + 3], v[j + 4], v[j + 5]);
        j += 6;
      case 3:
        out.quadraticBezierTo(v[j], v[j + 1], v[j + 2], v[j + 3]);
        j += 4;
      default:
        out.close();
    }
  }
  return out;
}

Paint? _paintOf(SvgPaint? p, double alpha, Rect box) {
  if (p == null || alpha <= 0) return null;
  final paint = Paint()..isAntiAlias = true;
  final c = p.color;
  if (c != null) {
    final base = Color(c);
    paint.color = base.withValues(alpha: base.a * alpha);
    return paint;
  }
  final g = p.gradient!;
  var m = g.m;
  if (g.boxUnits) {
    if (box.width <= 0 || box.height <= 0) return null;
    final bm = [box.width, 0.0, 0.0, box.height, box.left, box.top];
    m = [
      bm[0] * m[0] + bm[2] * m[1],
      bm[1] * m[0] + bm[3] * m[1],
      bm[0] * m[2] + bm[2] * m[3],
      bm[1] * m[2] + bm[3] * m[3],
      bm[0] * m[4] + bm[2] * m[5] + bm[4],
      bm[1] * m[4] + bm[3] * m[5] + bm[5],
    ];
  }
  if (!m.every((v) => v.isFinite)) return null;
  final colors = [
    for (final c in g.colors) Color(c).withValues(alpha: Color(c).a * alpha),
  ];
  final mode = switch (g.spread) {
    1 => TileMode.mirror,
    2 => TileMode.repeated,
    _ => TileMode.clamp,
  };
  try {
    paint.shader = g.radial
        ? ui.Gradient.radial(
            Offset(g.geo[0], g.geo[1]),
            g.geo[2] <= 0 ? 0.0001 : g.geo[2],
            colors,
            g.offsets,
            mode,
            _m4(m),
            Offset(g.geo[3], g.geo[4]),
          )
        : ui.Gradient.linear(
            Offset(g.geo[0], g.geo[1]),
            Offset(g.geo[2], g.geo[3]),
            colors,
            g.offsets,
            mode,
            _m4(m),
          );
  } catch (_) {
    paint.color = colors.last;
  }
  return paint;
}

/// [art] painted onto [c], at its own size
void paintSvgArt(Canvas c, SvgArt art) {
  c.save();
  c.transform(_m4(art.m));
  var saves = 0;
  for (final op in art.ops) {
    switch (op) {
      case SvgSave():
        c.save();
        saves++;
      case SvgLayer(:final alpha):
        c.saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, alpha));
        saves++;
      case SvgRestore():
        if (saves > 0) {
          c.restore();
          saves--;
        }
      case SvgClip(:final path, :final m, :final evenOdd):
        c.clipPath(_pathOf(path, evenOdd: evenOdd).transform(_m4(m)));
      case SvgDraw():
        final p = _pathOf(op.path, evenOdd: op.evenOdd);
        final box = p.getBounds();
        c.save();
        c.transform(_m4(op.m));
        final f = _paintOf(op.fill, op.fillAlpha, box);
        if (f != null) c.drawPath(p, f);
        final s = _paintOf(op.stroke, op.strokeAlpha, box);
        if (s != null) {
          s
            ..style = PaintingStyle.stroke
            ..strokeWidth = op.strokeWidth
            ..strokeCap = switch (op.cap) {
              1 => StrokeCap.round,
              2 => StrokeCap.square,
              _ => StrokeCap.butt,
            }
            ..strokeJoin = switch (op.join) {
              1 => StrokeJoin.round,
              2 => StrokeJoin.bevel,
              _ => StrokeJoin.miter,
            }
            ..strokeMiterLimit = op.miter;
          c.drawPath(p, s);
        }
        c.restore();
    }
  }
  while (saves-- > 0) {
    c.restore();
  }
  c.restore();
}

/// the size [art] is drawn at for a long edge of [edge] pixels, within
/// [kSvgPixelsMost] whatever its own size says
Size svgDrawSize(SvgArt art, double edge) {
  final w = art.width, h = art.height;
  final s = edge / math.max(w, h);
  var dw = math.max(1.0, w * s), dh = math.max(1.0, h * s);
  if (dw * dh > kSvgPixelsMost) {
    final k = math.sqrt(kSvgPixelsMost / (dw * dh));
    dw = math.max(1.0, dw * k);
    dh = math.max(1.0, dh * k);
  }
  return Size(dw.floorToDouble(), dh.floorToDouble());
}

/// [art] drawn as a picture [edge] pixels on its long side, on paper
Future<ui.Image> drawSvgArt(SvgArt art, double edge) {
  final size = svgDrawSize(art, edge);
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  c.drawRect(Offset.zero & size, Paint()..color = kSvgPaper);
  c.scale(size.width / art.width, size.height / art.height);
  c.clipRect(Rect.fromLTWH(0, 0, art.width, art.height));
  paintSvgArt(c, art);
  final pic = rec.endRecording();
  try {
    return pic.toImage(size.width.toInt(), size.height.toInt());
  } finally {
    pic.dispose();
  }
}

// ---- glances in the chat

class _Glance {
  final ui.Image image;
  final SvgArt art;
  _Glance(this.image, this.art);
}

final LinkedHashMap<String, _Glance> _glances = LinkedHashMap();
final Map<String, Future<_Glance?>> _going = {};
bool _hooked = false;

void _hook() {
  if (_hooked) return;
  _hooked = true;
  picturesShut.addListener(() {
    if (picturesShut.value) forgetSvgGlances();
  });
}

/// the lock is going up: no drawn svg stays
void forgetSvgGlances() {
  for (final g in _glances.values) {
    g.image.dispose();
  }
  _glances.clear();
  _going.clear();
  _noGlance.clear();
}

Future<_Glance?> _glanceOf(String path, double edge) {
  _hook();
  final have = _glances[path];
  if (have != null) return Future.value(have);
  if (_noGlance.contains(path)) return Future.value(null);
  return _going[path] ??= () async {
    try {
      final r = await readSvgFile(path).timeout(kSvgReadMost);
      final art = r.art;
      if (art == null || art.blank) _noGlance.add(path);
      if (art == null || art.blank || picturesShut.value) return null;
      final img = await drawSvgArt(art, edge).timeout(kSvgReadMost);
      if (picturesShut.value) {
        img.dispose();
        return null;
      }
      final g = _Glance(img, art);
      _glances[path] = g;
      while (_glances.length > 24) {
        _glances.remove(_glances.keys.first)!.image.dispose();
      }
      return g;
    } catch (_) {
      _noGlance.add(path);
      return null;
    } finally {
      _going.remove(path);
    }
  }();
}

@visibleForTesting
void resetSvgGlancesForTest() => forgetSvgGlances();

/// an svg's glance in its bubble: the picture on its paper, at the row's
/// width. nothing at all when it cannot be drawn
class SvgGlance extends StatefulWidget {
  final String path;
  final double width;
  const SvgGlance({super.key, required this.path, this.width = 236});

  @override
  State<SvgGlance> createState() => _SvgGlanceState();
}

class _SvgGlanceState extends State<SvgGlance> {
  _Glance? _g;
  bool _none = false;

  @override
  void initState() {
    super.initState();
    _g = _glances[widget.path];
    if (_g == null) _load();
    picturesShut.addListener(_lock);
  }

  @override
  void dispose() {
    picturesShut.removeListener(_lock);
    super.dispose();
  }

  void _lock() {
    if (!mounted) return;
    if (picturesShut.value) {
      setState(() => _g = null);
    } else if (_g == null && !_none) {
      _load();
    }
  }

  Future<void> _load() async {
    final dpr =
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;
    final g = await _glanceOf(widget.path, widget.width * dpr);
    if (!mounted) return;
    setState(() {
      _g = g;
      _none = g == null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final g = _g;
    final still = motionStill(context);
    final h = g == null
        ? 120.0
        : (widget.width * g.art.height / g.art.width).clamp(60.0, 200.0);
    if (_none) return const SizedBox.shrink();
    return AnimatedSwitcher(
      duration: still ? Duration.zero : const Duration(milliseconds: 220),
      child: Container(
        key: ValueKey(g != null),
        width: widget.width,
        height: h,
        color: kSvgPaper,
        padding: const EdgeInsets.all(10),
        child: g == null ? null : RawImage(image: g.image, fit: BoxFit.contain),
      ),
    );
  }
}

// ---- the viewer

Future<void> openSvgFile(
  BuildContext context, {
  required String path,
  required String? name,
  required FileFacts facts,
  bool kept = false,
  String? from,
  Object? heroTag,
}) => openFileViewer(
  context,
  secure: kept,
  (_) => SvgViewer(
    path: path,
    name: name,
    facts: facts,
    kept: kept,
    from: from,
    heroTag: heroTag,
  ),
);

class SvgViewer extends StatefulWidget {
  final String path;
  final String? name;
  final FileFacts facts;
  final bool kept;
  final String? from;
  final Object? heroTag;
  const SvgViewer({
    super.key,
    required this.path,
    required this.name,
    required this.facts,
    this.kept = false,
    this.from,
    this.heroTag,
  });

  @override
  State<SvgViewer> createState() => SvgViewerState();
}

class SvgViewerState extends State<SvgViewer> {
  SvgArt? _art;
  ui.Image? _image;
  bool _failed = false;
  int? _size;

  @visibleForTesting
  SvgArt? get art => _art;

  @override
  void initState() {
    super.initState();
    svgOpenedByHand.add(widget.path);
    picturesShut.addListener(_lock);
    _read();
  }

  @override
  void dispose() {
    picturesShut.removeListener(_lock);
    _image?.dispose();
    super.dispose();
  }

  void _lock() {
    if (picturesShut.value) {
      if (mounted) {
        setState(() {
          _image?.dispose();
          _image = null;
          _art = null;
        });
      }
    } else {
      _read();
    }
  }

  Future<void> _read() async {
    int? size;
    try {
      size = await File(widget.path).length();
    } catch (_) {}
    SvgArt? art;
    ui.Image? img;
    try {
      // a file that takes too long says so, as a broken one does
      art = (await readSvgFile(widget.path).timeout(kSvgReadMost)).art;
      if (art != null && !art.blank && !picturesShut.value) {
        // sharp past the screen's long edge, so a zoom still reads
        final view = WidgetsBinding.instance.platformDispatcher.views.first;
        final edge = math.max(
          view.physicalSize.width,
          view.physicalSize.height,
        );
        img = await drawSvgArt(
          art,
          math.min(edge * 1.5, 3072),
        ).timeout(kSvgReadMost);
      }
    } catch (_) {
      img = null;
    }
    if (!mounted || picturesShut.value) {
      img?.dispose();
      return;
    }
    setState(() {
      _size = size;
      _art = art;
      _image?.dispose();
      _image = img;
      _failed = img == null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final facts = widget.facts;
    final shown = safeFileName(widget.name, facts: facts);
    final art = _art;
    final sub = [
      if (widget.from != null) l10n.fileFrom(widget.from!),
      if (art != null && !_failed)
        '${whole(art.width.round())} × ${whole(art.height.round())}',
      if (_size != null) humanFileSize(_size!),
    ].join(' · ');
    final kept = widget.kept;
    return ColoredBox(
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
            ),
            Expanded(child: _body(context)),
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
    );
  }

  Widget _body(BuildContext context) {
    if (_failed) {
      return FileCalmLine(l10n.filePictureNotHere, icon: Icons.image_outlined);
    }
    final img = _image;
    final art = _art;
    final still = motionStill(context);
    return AnimatedSwitcher(
      duration: still ? Duration.zero : const Duration(milliseconds: 220),
      child: img == null || art == null
          ? const SizedBox.expand(key: ValueKey('none'))
          : Column(
              key: const ValueKey('art'),
              children: [
                Expanded(
                  child: InteractiveViewer(
                    maxScale: 8,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: AspectRatio(
                          aspectRatio: art.width / art.height,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: kSvgPaper,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Semantics(
                                image: true,
                                label: safeFileName(
                                  widget.name,
                                  facts: widget.facts,
                                ),
                                child: RawImage(
                                  image: img,
                                  fit: BoxFit.contain,
                                  filterQuality: FilterQuality.medium,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (art.simple)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Icon(
                            Icons.auto_awesome_outlined,
                            size: 15,
                            color: HaloColors.amber,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.fileSvgSimple,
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
              ],
            ),
    );
  }
}
