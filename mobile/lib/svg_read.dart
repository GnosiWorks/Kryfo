// SPDX-License-Identifier: GPL-3.0-or-later
// an svg picture read for kryfo's own viewer, by kryfo's own reader: its
// shapes, paths, groups, colours, gradients and clips, drawn as plain
// geometry. nothing in it runs or is fetched: no script, no foreignObject,
// no picture inside it (an <image> is left out, data: or not), no link
// followed, no font loaded, and a <use> only reaches into the file itself.
// a doctype or an entity refuses the whole file, so nothing expands. caps
// on bytes, elements, depth, uses and path pieces bound the work whatever
// the file says; past one, what was read so far is what is drawn. what it
// leaves out (text, masks, patterns, filters) makes it a simple form,
// which the viewer says
library;

import 'dart:math' as math;
import 'dart:typed_data';

/// the most an svg file may be for the reader
const kSvgMostBytes = 4 << 20;

/// the most elements it reads, and draws after uses are followed
const kSvgElementsMost = 60000;
const kSvgDrawsMost = 100000;

/// how deep elements may nest, and uses inside uses
const kSvgDepthMost = 64;
const kSvgUseDepthMost = 6;

/// the most path pieces, all paths together
const kSvgPiecesMost = 600000;

/// the most steps of reading styles and clips, all together
const kSvgStepsMost = 4000000;

/// the most layers (a group's opacity), and how many times over the whole
/// picture its shapes may cover it, together
const kSvgLayersMost = 48;
const kSvgCoverMost = 100.0;

/// the most an attribute other than a path's may be, and a style sheet
const kSvgAttrMost = 4096;
const kSvgStyleMost = 256 << 10;

/// the most rules a style sheet keeps
const kSvgRulesMost = 400;

/// the size a picture without one is taken to have
const kSvgDefaultW = 300.0;
const kSvgDefaultH = 150.0;

/// why a file is not read at all
class SvgRefused implements Exception {
  final String why;
  const SvgRefused(this.why);
  @override
  String toString() => 'SvgRefused($why)';
}

// ---- what comes out: plain data, sent across isolates

/// a path's pieces: verbs and their points
class SvgPath {
  // 0 move, 1 line, 2 cubic, 3 quad, 4 close
  final Uint8List verbs;
  final Float32List pts;
  const SvgPath(this.verbs, this.pts);
  bool get isEmpty => verbs.isEmpty;
}

class SvgGradient {
  final bool radial;
  // linear: x1 y1 x2 y2. radial: cx cy r fx fy
  final List<double> geo;
  final List<double> offsets;
  final List<int> colors;
  // 0 pad, 1 reflect, 2 repeat
  final int spread;
  // in the shape's box (0..1) or in its own user space
  final bool boxUnits;
  // its own transform, column major 3x2: a b c d e f
  final List<double> m;
  const SvgGradient({
    required this.radial,
    required this.geo,
    required this.offsets,
    required this.colors,
    required this.spread,
    required this.boxUnits,
    required this.m,
  });
}

/// a colour (argb) or a gradient
class SvgPaint {
  final int? color;
  final SvgGradient? gradient;
  const SvgPaint.color(int this.color) : gradient = null;
  const SvgPaint.gradient(SvgGradient this.gradient) : color = null;
}

sealed class SvgOp {
  const SvgOp();
}

class SvgSave extends SvgOp {
  const SvgSave();
}

/// a group drawn at its opacity: a layer of its own, ended by a restore
class SvgLayer extends SvgOp {
  final double alpha;
  const SvgLayer(this.alpha);
}

class SvgRestore extends SvgOp {
  const SvgRestore();
}

class SvgClip extends SvgOp {
  final SvgPath path;
  final List<double> m;
  final bool evenOdd;
  const SvgClip(this.path, this.m, this.evenOdd);
}

class SvgDraw extends SvgOp {
  final SvgPath path;
  // the transform to the picture's own space, a b c d e f
  final List<double> m;
  final SvgPaint? fill;
  final double fillAlpha;
  final bool evenOdd;
  final SvgPaint? stroke;
  final double strokeAlpha;
  final double strokeWidth;
  // 0 butt, 1 round, 2 square
  final int cap;
  // 0 miter, 1 round, 2 bevel
  final int join;
  final double miter;
  const SvgDraw({
    required this.path,
    required this.m,
    required this.fill,
    required this.fillAlpha,
    required this.evenOdd,
    required this.stroke,
    required this.strokeAlpha,
    required this.strokeWidth,
    required this.cap,
    required this.join,
    required this.miter,
  });
}

class SvgArt {
  // its size, and the view box mapped onto it
  final double width;
  final double height;
  final List<double> m;
  final List<SvgOp> ops;
  // something in it was left out: it shows in a simple form
  final bool simple;
  const SvgArt({
    required this.width,
    required this.height,
    required this.m,
    required this.ops,
    required this.simple,
  });
  bool get blank => !ops.any((o) => o is SvgDraw);
}

// ---- xml, kept small: elements, attributes, text inside <style>

class _El {
  final String name;
  final Map<String, String> at;
  final List<_El> kids = [];
  final StringBuffer text = StringBuffer();
  _El? parent;
  _El(this.name, this.at);
  late final Set<String> classes = (at['class'] ?? '')
      .split(RegExp(r'\s+'))
      .where((c) => c.isNotEmpty)
      .toSet();
}

const _ents = {'lt': '<', 'gt': '>', 'amp': '&', 'quot': '"', 'apos': "'"};

String _unescape(String s) {
  if (!s.contains('&')) return s;
  return s.replaceAllMapped(
    RegExp(r'&(#x[0-9a-fA-F]{1,6}|#[0-9]{1,7}|[a-zA-Z]{2,4});'),
    (m) {
      final e = m[1]!;
      if (e.startsWith('#x')) {
        final c = int.tryParse(e.substring(2), radix: 16);
        return c == null || c > 0x10FFFF ? '' : String.fromCharCode(c);
      }
      if (e.startsWith('#')) {
        final c = int.tryParse(e.substring(1));
        return c == null || c > 0x10FFFF ? '' : String.fromCharCode(c);
      }
      return _ents[e] ?? '';
    },
  );
}

bool _nameChar(int c) =>
    (c >= 0x61 && c <= 0x7A) ||
    (c >= 0x41 && c <= 0x5A) ||
    (c >= 0x30 && c <= 0x39) ||
    c == 0x3A ||
    c == 0x2D ||
    c == 0x5F ||
    c == 0x2E ||
    c > 0x7F;

bool _ws(int c) => c == 0x20 || c == 0x0A || c == 0x0D || c == 0x09;

/// the svg element of [src], read as a tree. refuses a doctype or an
/// entity, and a file past the caps of bytes or elements
_El _parseXml(String src) {
  if (src.length > kSvgMostBytes) throw const SvgRefused('size');
  final root = _El('#doc', const {});
  var cur = root;
  var depth = 0;
  var count = 0;
  var i = 0;
  final n = src.length;
  while (i < n) {
    final lt = src.indexOf('<', i);
    if (lt < 0) {
      cur.text.write(src.substring(i));
      break;
    }
    if (lt > i && cur.name == 'style' && cur.text.length < kSvgStyleMost) {
      cur.text.write(src.substring(i, lt));
    }
    i = lt;
    if (src.startsWith('<!--', i)) {
      final e = src.indexOf('-->', i + 4);
      i = e < 0 ? n : e + 3;
      continue;
    }
    if (src.startsWith('<![CDATA[', i)) {
      final e = src.indexOf(']]>', i + 9);
      final t = src.substring(i + 9, e < 0 ? n : e);
      if (cur.name == 'style' && cur.text.length < kSvgStyleMost) {
        cur.text.write(t);
      }
      i = e < 0 ? n : e + 3;
      continue;
    }
    if (src.startsWith('<!', i)) {
      // a doctype can define entities that grow without end: none is read
      throw const SvgRefused('doctype');
    }
    if (src.startsWith('<?', i)) {
      final e = src.indexOf('?>', i + 2);
      i = e < 0 ? n : e + 2;
      continue;
    }
    if (src.startsWith('</', i)) {
      final e = src.indexOf('>', i + 2);
      if (e < 0) break;
      final name = src.substring(i + 2, e).trim();
      // up to the element it closes; a stray close is let be
      var c = cur;
      while (c.parent != null && c.name != _local(name)) {
        c = c.parent!;
      }
      if (c.parent != null) {
        cur = c.parent!;
        depth = 0;
        for (var p = cur; p.parent != null; p = p.parent!) {
          depth++;
        }
      }
      i = e + 1;
      continue;
    }
    // an element
    var j = i + 1;
    while (j < n && _nameChar(src.codeUnitAt(j))) {
      j++;
    }
    final name = src.substring(i + 1, j);
    if (name.isEmpty) {
      i++;
      continue;
    }
    final at = <String, String>{};
    var selfClose = false;
    while (j < n) {
      while (j < n && _ws(src.codeUnitAt(j))) {
        j++;
      }
      if (j >= n) break;
      final c = src.codeUnitAt(j);
      if (c == 0x3E) {
        j++;
        break;
      }
      if (c == 0x2F && j + 1 < n && src.codeUnitAt(j + 1) == 0x3E) {
        selfClose = true;
        j += 2;
        break;
      }
      final ks = j;
      while (j < n && _nameChar(src.codeUnitAt(j))) {
        j++;
      }
      if (j == ks) {
        j++;
        continue;
      }
      final key = src.substring(ks, j);
      while (j < n && _ws(src.codeUnitAt(j))) {
        j++;
      }
      if (j < n && src.codeUnitAt(j) == 0x3D) {
        j++;
        while (j < n && _ws(src.codeUnitAt(j))) {
          j++;
        }
        if (j < n && (src.codeUnitAt(j) == 0x22 || src.codeUnitAt(j) == 0x27)) {
          final q = src[j];
          final e = src.indexOf(q, j + 1);
          if (e < 0) {
            j = n;
            break;
          }
          // a path's data and points may be long; nothing else
          if (at.length < 200 &&
              (e - j <= kSvgAttrMost || key == 'd' || key == 'points')) {
            at[key] = _unescape(src.substring(j + 1, e));
          }
          j = e + 1;
        }
      }
    }
    if (++count > kSvgElementsMost) throw const SvgRefused('elements');
    if (depth >= kSvgDepthMost) throw const SvgRefused('depth');
    final el = _El(_local(name), at)..parent = cur;
    cur.kids.add(el);
    if (!selfClose) {
      cur = el;
      depth++;
    }
    i = j;
  }
  for (final k in root.kids) {
    if (k.name == 'svg') return k;
  }
  throw const SvgRefused('no svg');
}

// an element's name without the svg prefix. one of another namespace
// (inkscape:, sodipodi:, rdf:) keeps its prefix and is never drawn
String _local(String name) {
  final c = name.indexOf(':');
  if (c < 0) return name;
  final pre = name.substring(0, c);
  return pre == 'svg' ? name.substring(c + 1) : name;
}

// ---- numbers, lengths, colours, transforms

final _numRe = RegExp(r'[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?');

double? _num(String? s) {
  if (s == null) return null;
  final m = _numRe.firstMatch(s.trim());
  if (m == null || m.start != 0) return null;
  final v = double.tryParse(m[0]!);
  return v == null || !v.isFinite ? null : v;
}

/// a length in px; [of] is what 100% is
double? _len(String? s, {double of = 0}) {
  if (s == null) return null;
  final t = s.trim();
  final v = _num(t);
  if (v == null) return null;
  final unit = t
      .substring(_numRe.firstMatch(t)![0]!.length)
      .trim()
      .toLowerCase();
  final px = switch (unit) {
    '' || 'px' => v,
    'pt' => v * 4 / 3,
    'pc' => v * 16,
    'mm' => v * 96 / 25.4,
    'cm' => v * 96 / 2.54,
    'in' => v * 96,
    'em' => v * 16,
    'ex' => v * 8,
    '%' => v * of / 100,
    _ => v,
  };
  return px.isFinite ? px : null;
}

List<double> _nums(String s, {int most = 1 << 20}) {
  final out = <double>[];
  for (final m in _numRe.allMatches(s)) {
    final v = double.tryParse(m[0]!);
    if (v != null && v.isFinite) out.add(v);
    if (out.length >= most) break;
  }
  return out;
}

// a b c d e f
typedef _M = List<double>;
const _M _id = [1, 0, 0, 1, 0, 0];

_M _mul(_M p, _M q) => [
  p[0] * q[0] + p[2] * q[1],
  p[1] * q[0] + p[3] * q[1],
  p[0] * q[2] + p[2] * q[3],
  p[1] * q[2] + p[3] * q[3],
  p[0] * q[4] + p[2] * q[5] + p[4],
  p[1] * q[4] + p[3] * q[5] + p[5],
];

final _tfRe = RegExp(
  r'(matrix|translate|scale|rotate|skewX|skewY)\s*\(([^)]*)\)',
);

_M _transform(String? s) {
  if (s == null || s.isEmpty) return _id;
  var m = _id;
  for (final t in _tfRe.allMatches(s)) {
    final a = _nums(t[2]!, most: 6);
    final _M x = switch (t[1]) {
      'matrix' when a.length == 6 => a,
      'translate' when a.isNotEmpty => [
        1,
        0,
        0,
        1,
        a[0],
        a.length > 1 ? a[1] : 0,
      ],
      'scale' when a.isNotEmpty => [
        a[0],
        0,
        0,
        a.length > 1 ? a[1] : a[0],
        0,
        0,
      ],
      'rotate' when a.isNotEmpty => () {
        final r = a[0] * math.pi / 180;
        final c = math.cos(r), s = math.sin(r);
        final rot = <double>[c, s, -s, c, 0, 0];
        if (a.length < 3) return rot;
        return _mul(_mul([1, 0, 0, 1, a[1], a[2]], rot), [
          1,
          0,
          0,
          1,
          -a[1],
          -a[2],
        ]);
      }(),
      'skewX' when a.isNotEmpty => [
        1,
        0,
        math.tan(a[0] * math.pi / 180),
        1,
        0,
        0,
      ],
      'skewY' when a.isNotEmpty => [
        1,
        math.tan(a[0] * math.pi / 180),
        0,
        1,
        0,
        0,
      ],
      _ => _id,
    };
    if (!x.every((v) => v.isFinite)) return _id;
    m = _mul(m, x);
  }
  return m;
}

int? _color(String? s, int current) {
  if (s == null) return null;
  final t = s.trim().toLowerCase();
  if (t.isEmpty || t == 'none' || t == 'transparent') return null;
  if (t == 'currentcolor') return current;
  if (t.startsWith('#')) {
    final h = t.substring(1);
    if (!RegExp(r'^[0-9a-f]+$').hasMatch(h)) return null;
    String two(String c) => '$c$c';
    final full = switch (h.length) {
      3 => 'ff${two(h[0])}${two(h[1])}${two(h[2])}',
      4 => '${two(h[3])}${two(h[0])}${two(h[1])}${two(h[2])}',
      6 => 'ff$h',
      8 => '${h.substring(6)}${h.substring(0, 6)}',
      _ => null,
    };
    return full == null ? null : int.parse(full, radix: 16);
  }
  final fn = RegExp(r'^(rgba?|hsla?)\((.*)\)$').firstMatch(t);
  if (fn != null) {
    final parts = fn[2]!
        .split(RegExp(r'[\s,/]+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.length < 3) return null;
    double ch(String p, double whole) =>
        p.endsWith('%') ? (_num(p) ?? 0) * whole / 100 : (_num(p) ?? 0);
    double alpha() => parts.length > 3 ? ch(parts[3], 1).clamp(0, 1) : 1;
    int r, g, b;
    if (fn[1]!.startsWith('rgb')) {
      r = ch(parts[0], 255).round().clamp(0, 255);
      g = ch(parts[1], 255).round().clamp(0, 255);
      b = ch(parts[2], 255).round().clamp(0, 255);
    } else {
      final hh = ((_num(parts[0]) ?? 0) % 360) / 360;
      final ss = ch(parts[1], 1).clamp(0.0, 1.0);
      final ll = ch(parts[2], 1).clamp(0.0, 1.0);
      double hue(double p, double q, double t) {
        if (t < 0) t += 1;
        if (t > 1) t -= 1;
        if (t < 1 / 6) return p + (q - p) * 6 * t;
        if (t < 1 / 2) return q;
        if (t < 2 / 3) return p + (q - p) * (2 / 3 - t) * 6;
        return p;
      }

      final q = ll < 0.5 ? ll * (1 + ss) : ll + ss - ll * ss;
      final p = 2 * ll - q;
      r = (hue(p, q, hh + 1 / 3) * 255).round();
      g = (hue(p, q, hh) * 255).round();
      b = (hue(p, q, hh - 1 / 3) * 255).round();
    }
    final a = (alpha() * 255).round();
    return (a << 24) | (r << 16) | (g << 8) | b;
  }
  final v = _named[t];
  return v == null ? null : 0xFF000000 | v;
}

// ---- styles: attributes, a <style> sheet of plain selectors, style=""

const _inherited = {
  'fill',
  'stroke',
  'stroke-width',
  'stroke-linecap',
  'stroke-linejoin',
  'stroke-miterlimit',
  'fill-opacity',
  'stroke-opacity',
  'fill-rule',
  'clip-rule',
  'visibility',
  'color',
};

const _own = {
  'opacity',
  'display',
  'clip-path',
  'mask',
  'filter',
  'stop-color',
  'stop-opacity',
};

class _Rule {
  final String? tag;
  final String? cls;
  final String? id;
  final int weight;
  final int order;
  final Map<String, String> decl;
  _Rule(this.tag, this.cls, this.id, this.weight, this.order, this.decl);
  bool matches(_El e) {
    if (tag != null && tag != e.name) return false;
    if (id != null && e.at['id'] != id) return false;
    if (cls != null && !e.classes.contains(cls)) return false;
    return true;
  }
}

Map<String, String> _decls(String s) {
  final out = <String, String>{};
  for (final part in s.split(';')) {
    final c = part.indexOf(':');
    if (c <= 0) continue;
    final k = part.substring(0, c).trim().toLowerCase();
    var v = part.substring(c + 1).trim();
    if (v.endsWith('!important')) v = v.substring(0, v.length - 10).trim();
    if (k.isNotEmpty && v.isNotEmpty) out[k] = v;
  }
  return out;
}

final _selRe = RegExp(r'^([a-zA-Z][\w-]*)?(?:\.([\w-]+))?(?:#([\w-]+))?$');
final _idSel = RegExp(r'^#[\w-]+$');

// a style sheet read in one pass: comments and @rules skipped, each rule's
// selectors and declarations kept. no pattern runs over the whole of it
List<_Rule> _sheet(String css) {
  final text = css.length > kSvgStyleMost
      ? css.substring(0, kSvgStyleMost)
      : css;
  final rules = <_Rule>[];
  var order = 0;
  var i = 0;
  final n = text.length;
  final sel = StringBuffer();
  while (i < n && rules.length < kSvgRulesMost) {
    if (text.startsWith('/*', i)) {
      final e = text.indexOf('*/', i + 2);
      if (e < 0) break;
      i = e + 2;
      continue;
    }
    final c = text.codeUnitAt(i);
    if (c == 0x40 && sel.toString().trim().isEmpty) {
      // an @rule: up to its ; or past its block. none is read: an @import
      // is never fetched, a @font-face never loaded
      var depth = 0;
      while (i < n) {
        final d = text.codeUnitAt(i);
        if (d == 0x3B && depth == 0) break;
        if (d == 0x7B) depth++;
        if (d == 0x7D) {
          depth--;
          if (depth <= 0) break;
        }
        i++;
      }
      i++;
      sel.clear();
      continue;
    }
    if (c == 0x7B) {
      final e = text.indexOf('}', i + 1);
      if (e < 0) break;
      final decl = _decls(text.substring(i + 1, e));
      if (decl.isNotEmpty) {
        for (final one in sel.toString().split(',')) {
          final r = _ruleOf(one.trim(), decl, order++);
          if (r != null) rules.add(r);
        }
      }
      sel.clear();
      i = e + 1;
      continue;
    }
    if (c == 0x7D) {
      sel.clear();
      i++;
      continue;
    }
    if (sel.length < 512) sel.writeCharCode(c);
    i++;
  }
  rules.sort(
    (a, b) => a.weight != b.weight ? a.weight - b.weight : a.order - b.order,
  );
  return rules;
}

_Rule? _ruleOf(String s, Map<String, String> decl, int order) {
  if (s.isEmpty || s.length > 120) return null;
  final m = _selRe.firstMatch(s);
  final String? tag, cls, id;
  if (m != null) {
    tag = m[1];
    cls = m[2];
    id = m[3];
  } else if (_idSel.hasMatch(s)) {
    tag = null;
    cls = null;
    id = s.substring(1);
  } else {
    return null;
  }
  if (tag == null && cls == null && id == null) return null;
  final w =
      (id != null ? 100 : 0) + (cls != null ? 10 : 0) + (tag != null ? 1 : 0);
  return _Rule(tag, cls, id, w, order, decl);
}

// ---- paths

class _PathB {
  final verbs = <int>[];
  final pts = <double>[];
  int pieces = 0;
  double minX = double.infinity, minY = double.infinity;
  double maxX = -double.infinity, maxY = -double.infinity;

  void _see(double x, double y) {
    if (x < minX) minX = x;
    if (x > maxX) maxX = x;
    if (y < minY) minY = y;
    if (y > maxY) maxY = y;
  }

  void move(double x, double y) {
    verbs.add(0);
    pts
      ..add(x)
      ..add(y);
    _see(x, y);
  }

  void line(double x, double y) {
    verbs.add(1);
    pts
      ..add(x)
      ..add(y);
    _see(x, y);
  }

  void cubic(double a, double b, double c, double d, double x, double y) {
    verbs.add(2);
    pts.addAll([a, b, c, d, x, y]);
    _see(a, b);
    _see(c, d);
    _see(x, y);
  }

  void quad(double a, double b, double x, double y) {
    verbs.add(3);
    pts.addAll([a, b, x, y]);
    _see(a, b);
    _see(x, y);
  }

  void close() => verbs.add(4);

  SvgPath done() =>
      SvgPath(Uint8List.fromList(verbs), Float32List.fromList(pts));
  bool get empty => verbs.isEmpty;
}

class _Budget {
  int pieces = 0;
  int draws = 0;
  int steps = 0;
  int layers = 0;
  double cover = 0;
  bool spent = false;

  /// [n] steps more; false once the budget is spent
  bool step(int n) {
    steps += n;
    if (steps > kSvgStepsMost) spent = true;
    return !spent;
  }
}

final _cmdRe = RegExp(
  r'[MmLlHhVvCcSsQqTtAaZz]|[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?',
);

// arc flags may be written together with no space: "a10 10 0 0110 10"
List<String> _pathTokens(String d) {
  final out = <String>[];
  final flagRe = RegExp(r'[01]');
  var i = 0;
  String? cmd;
  var argi = 0;
  while (i < d.length) {
    final c = d.codeUnitAt(i);
    if (_ws(c) || c == 0x2C) {
      i++;
      continue;
    }
    if ((cmd == 'a' || cmd == 'A') && (argi % 7 == 3 || argi % 7 == 4)) {
      final m = flagRe.matchAsPrefix(d, i);
      if (m != null) {
        out.add(m[0]!);
        argi++;
        i = m.end;
        continue;
      }
    }
    final m = _cmdRe.matchAsPrefix(d, i);
    if (m == null) break;
    final t = m[0]!;
    if (RegExp(r'^[A-Za-z]$').hasMatch(t)) {
      cmd = t;
      argi = 0;
    } else {
      argi++;
    }
    out.add(t);
    i = m.end;
  }
  return out;
}

void _pathData(String d, _PathB p, _Budget b) {
  final tk = _pathTokens(d);
  var i = 0;
  var cmd = '';
  double x = 0, y = 0, sx = 0, sy = 0;
  double? cx2, cy2, qx, qy;
  bool isCmd(String t) => t.length == 1 && RegExp(r'[A-Za-z]').hasMatch(t);
  double? next() {
    if (i >= tk.length || isCmd(tk[i])) return null;
    return double.tryParse(tk[i++]);
  }

  while (i < tk.length) {
    if (b.pieces >= kSvgPiecesMost) {
      b.spent = true;
      return;
    }
    if (isCmd(tk[i])) {
      cmd = tk[i++];
    } else if (cmd.isEmpty) {
      return;
    }
    final rel = cmd == cmd.toLowerCase();
    final up = cmd.toUpperCase();
    final ox = rel ? x : 0.0, oy = rel ? y : 0.0;
    b.pieces++;
    switch (up) {
      case 'Z':
        p.close();
        x = sx;
        y = sy;
        cx2 = qx = null;
        // a z followed by numbers is an error: stop there
        if (i < tk.length && !isCmd(tk[i])) return;
        continue;
      case 'M':
        final a = next(), c = next();
        if (a == null || c == null) return;
        x = ox + a;
        y = oy + c;
        sx = x;
        sy = y;
        p.move(x, y);
        cx2 = qx = null;
        // more pairs after a move are lines
        cmd = rel ? 'l' : 'L';
      case 'L':
        final a = next(), c = next();
        if (a == null || c == null) return;
        x = ox + a;
        y = oy + c;
        p.line(x, y);
        cx2 = qx = null;
      case 'H':
        final a = next();
        if (a == null) return;
        x = ox + a;
        p.line(x, y);
        cx2 = qx = null;
      case 'V':
        final a = next();
        if (a == null) return;
        y = oy + a;
        p.line(x, y);
        cx2 = qx = null;
      case 'C':
        final v = [next(), next(), next(), next(), next(), next()];
        if (v.contains(null)) return;
        final x1 = ox + v[0]!, y1 = oy + v[1]!;
        cx2 = ox + v[2]!;
        cy2 = oy + v[3]!;
        x = ox + v[4]!;
        y = oy + v[5]!;
        p.cubic(x1, y1, cx2, cy2, x, y);
        qx = null;
      case 'S':
        final v = [next(), next(), next(), next()];
        if (v.contains(null)) return;
        final x1 = cx2 == null ? x : 2 * x - cx2;
        final y1 = cy2 == null || cx2 == null ? y : 2 * y - cy2;
        cx2 = ox + v[0]!;
        cy2 = oy + v[1]!;
        x = ox + v[2]!;
        y = oy + v[3]!;
        p.cubic(x1, y1, cx2, cy2, x, y);
        qx = null;
      case 'Q':
        final v = [next(), next(), next(), next()];
        if (v.contains(null)) return;
        qx = ox + v[0]!;
        qy = oy + v[1]!;
        x = ox + v[2]!;
        y = oy + v[3]!;
        p.quad(qx, qy, x, y);
        cx2 = null;
      case 'T':
        final v = [next(), next()];
        if (v.contains(null)) return;
        qx = qx == null ? x : 2 * x - qx;
        qy = qy == null ? y : 2 * y - qy;
        x = ox + v[0]!;
        y = oy + v[1]!;
        p.quad(qx, qy, x, y);
        cx2 = null;
      case 'A':
        final v = [next(), next(), next(), next(), next(), next(), next()];
        if (v.contains(null)) return;
        final ex = ox + v[5]!, ey = oy + v[6]!;
        _arc(p, x, y, v[0]!, v[1]!, v[2]!, v[3]! != 0, v[4]! != 0, ex, ey);
        x = ex;
        y = ey;
        cx2 = qx = null;
      default:
        return;
    }
  }
}

// an arc as cubic pieces (the svg spec's own conversion, appendix f.6)
void _arc(
  _PathB p,
  double x1,
  double y1,
  double rx,
  double ry,
  double angle,
  bool large,
  bool sweep,
  double x2,
  double y2,
) {
  if (x1 == x2 && y1 == y2) return;
  rx = rx.abs();
  ry = ry.abs();
  if (rx == 0 || ry == 0) {
    p.line(x2, y2);
    return;
  }
  final phi = angle * math.pi / 180;
  final cp = math.cos(phi), sp = math.sin(phi);
  final dx = (x1 - x2) / 2, dy = (y1 - y2) / 2;
  final x1p = cp * dx + sp * dy, y1p = -sp * dx + cp * dy;
  final lam = (x1p * x1p) / (rx * rx) + (y1p * y1p) / (ry * ry);
  if (lam > 1) {
    final s = math.sqrt(lam);
    rx *= s;
    ry *= s;
  }
  final num = rx * rx * ry * ry - rx * rx * y1p * y1p - ry * ry * x1p * x1p;
  final den = rx * rx * y1p * y1p + ry * ry * x1p * x1p;
  var co = den == 0 ? 0.0 : math.sqrt(math.max(0, num / den));
  if (large == sweep) co = -co;
  final cxp = co * rx * y1p / ry, cyp = -co * ry * x1p / rx;
  final cx = cp * cxp - sp * cyp + (x1 + x2) / 2;
  final cy = sp * cxp + cp * cyp + (y1 + y2) / 2;
  double ang(double ux, double uy, double vx, double vy) {
    final a = math.atan2(ux * vy - uy * vx, ux * vx + uy * vy);
    return a;
  }

  final t1 = ang(1, 0, (x1p - cxp) / rx, (y1p - cyp) / ry);
  var dt = ang(
    (x1p - cxp) / rx,
    (y1p - cyp) / ry,
    (-x1p - cxp) / rx,
    (-y1p - cyp) / ry,
  );
  if (!sweep && dt > 0) dt -= 2 * math.pi;
  if (sweep && dt < 0) dt += 2 * math.pi;
  final segs = (dt.abs() / (math.pi / 2)).ceil().clamp(1, 8);
  final step = dt / segs;
  final k = 4 / 3 * math.tan(step / 4);
  var t = t1;
  for (var s = 0; s < segs; s++) {
    final c1 = math.cos(t), s1 = math.sin(t);
    final c2 = math.cos(t + step), s2 = math.sin(t + step);
    double px(double ex, double ey) => cp * rx * ex - sp * ry * ey + cx;
    double py(double ex, double ey) => sp * rx * ex + cp * ry * ey + cy;
    p.cubic(
      px(c1 - k * s1, s1 + k * c1),
      py(c1 - k * s1, s1 + k * c1),
      px(c2 + k * s2, s2 - k * c2),
      py(c2 + k * s2, s2 - k * c2),
      px(c2, s2),
      py(c2, s2),
    );
    t += step;
  }
}

void _ellipse(_PathB p, double cx, double cy, double rx, double ry) {
  const k = 0.5522847498;
  p.move(cx + rx, cy);
  p.cubic(cx + rx, cy + ry * k, cx + rx * k, cy + ry, cx, cy + ry);
  p.cubic(cx - rx * k, cy + ry, cx - rx, cy + ry * k, cx - rx, cy);
  p.cubic(cx - rx, cy - ry * k, cx - rx * k, cy - ry, cx, cy - ry);
  p.cubic(cx + rx * k, cy - ry, cx + rx, cy - ry * k, cx + rx, cy);
  p.close();
}

// ---- the reader

class _Reader {
  final _El root;
  final ids = <String, _El>{};
  late final List<_Rule> rules;
  final ops = <SvgOp>[];
  final budget = _Budget();
  bool simple = false;
  double vw = kSvgDefaultW, vh = kSvgDefaultH;

  _Reader(this.root) {
    final css = StringBuffer();
    void walk(_El e) {
      final id = e.at['id'];
      if (id != null) ids.putIfAbsent(id, () => e);
      if (e.name == 'style') css.writeln(e.text);
      for (final k in e.kids) {
        walk(k);
      }
    }

    walk(root);
    rules = css.isEmpty ? const [] : _sheet(css.toString());
  }

  final _props = Map<_El, Map<String, String>>.identity();
  final _clips = Map<_El, (SvgPath, bool)>.identity();
  final _clipCost = Map<_El, double>.identity();

  // the element's own properties: attributes, then the sheet, then style="".
  // read once per element, however often it is used
  Map<String, String> props(_El e) => _props[e] ??= _propsOf(e);

  Map<String, String> _propsOf(_El e) {
    budget.step(rules.length + 1);
    final out = <String, String>{};
    for (final k in _inherited) {
      final v = e.at[k];
      if (v != null) out[k] = v;
    }
    for (final k in _own) {
      final v = e.at[k];
      if (v != null) out[k] = v;
    }
    for (final r in rules) {
      if (r.matches(e)) out.addAll(r.decl);
    }
    final st = e.at['style'];
    if (st != null) out.addAll(_decls(st));
    return out;
  }

  SvgArt read() {
    final at = root.at;
    final vb = _nums(at['viewBox'] ?? '', most: 4);
    final hasVb = vb.length == 4 && vb[2] > 0 && vb[3] > 0;
    var w = _len(at['width'], of: hasVb ? vb[2] : kSvgDefaultW);
    var h = _len(at['height'], of: hasVb ? vb[3] : kSvgDefaultH);
    if ((at['width'] ?? '').contains('%')) w = null;
    if ((at['height'] ?? '').contains('%')) h = null;
    if (hasVb) {
      vw = vb[2];
      vh = vb[3];
      if (w == null && h == null) {
        w = vb[2];
        h = vb[3];
      } else if (w == null) {
        w = h! * vb[2] / vb[3];
      } else {
        h ??= w * vb[3] / vb[2];
      }
    }
    w ??= kSvgDefaultW;
    h ??= kSvgDefaultH;
    if (!hasVb) {
      vw = w;
      vh = h;
    }
    if (!(w > 0) || !(h > 0) || !w.isFinite || !h.isFinite) {
      throw const SvgRefused('size');
    }
    var m = _id;
    if (hasVb) {
      // xMidYMid meet, unless it says none
      final par = (at['preserveAspectRatio'] ?? '').trim();
      final sx = w / vb[2], sy = h / vb[3];
      if (par.startsWith('none')) {
        m = [sx, 0, 0, sy, -vb[0] * sx, -vb[1] * sy];
      } else {
        final s = par.contains('slice') ? math.max(sx, sy) : math.min(sx, sy);
        final tx = (w - vb[2] * s) / 2, ty = (h - vb[3] * s) / 2;
        m = [s, 0, 0, s, tx - vb[0] * s, ty - vb[1] * s];
      }
    }
    final base = <String, String>{
      'fill': 'black',
      'stroke': 'none',
      'stroke-width': '1',
      'color': 'black',
    };
    group(
      root,
      _id,
      {...base, ...inheritedOf(props(root))},
      0,
      0,
      isRoot: true,
    );
    if (budget.spent) simple = true;
    return SvgArt(width: w, height: h, m: m, ops: ops, simple: simple);
  }

  Map<String, String> inheritedOf(Map<String, String> p) => {
    for (final e in p.entries)
      if (_inherited.contains(e.key) && e.value != 'inherit') e.key: e.value,
  };

  bool _hidden(Map<String, String> own, Map<String, String> inh) =>
      own['display'] == 'none' ||
      inh['visibility'] == 'hidden' ||
      inh['visibility'] == 'collapse';

  void group(
    _El g,
    _M m,
    Map<String, String> inh,
    int depth,
    int uses, {
    bool isRoot = false,
  }) {
    for (final k in g.kids) {
      if (budget.spent) return;
      element(k, m, inh, depth + 1, uses);
    }
  }

  void element(
    _El e,
    _M parentM,
    Map<String, String> parentInh,
    int depth,
    int uses,
  ) {
    if (depth > kSvgDepthMost || budget.spent) return;
    if (++budget.draws > kSvgDrawsMost) {
      budget.spent = true;
      return;
    }
    switch (e.name) {
      case 'defs' ||
          'clipPath' ||
          'linearGradient' ||
          'radialGradient' ||
          'style' ||
          'title' ||
          'desc' ||
          'metadata' ||
          'symbol' ||
          'marker' ||
          'filter':
        return;
      case 'script' ||
          'foreignObject' ||
          'iframe' ||
          'video' ||
          'audio' ||
          'canvas':
        // never run, never drawn
        if (e.name == 'foreignObject') simple = true;
        return;
      case 'text' || 'image' || 'mask' || 'pattern' || 'switch':
        simple = true;
        return;
    }
    if (e.name.contains(':')) return;
    final own = props(e);
    final inh = {...parentInh, ...inheritedOf(own)};
    if (_hidden(own, inh)) return;
    var m = _mul(parentM, _transform(e.at['transform']));
    if (own.containsKey('mask')) simple = true;
    // the opacity of a group or a use is a layer of its own
    final op = (_num(own['opacity']) ?? 1).clamp(0.0, 1.0);
    if (op == 0) return;
    final clip = _clipOf(own['clip-path'], m);
    if (budget.spent) return;
    final isGroup =
        e.name == 'g' || e.name == 'use' || e.name == 'svg' || e.name == 'a';
    // past the layers' cap a group is drawn whole, in a simple form
    final layered = op < 1 && isGroup && budget.layers < kSvgLayersMost;
    if (op < 1 && isGroup && !layered) simple = true;
    if (layered) budget.layers++;
    if (clip != null) {
      ops.add(const SvgSave());
      ops.addAll(clip);
    }
    if (layered) ops.add(SvgLayer(op));
    switch (e.name) {
      case 'g' || 'a':
        group(e, m, inh, depth, uses);
      case 'svg':
        final x = _len(e.at['x']) ?? 0, y = _len(e.at['y']) ?? 0;
        group(e, _mul(m, [1, 0, 0, 1, x, y]), inh, depth, uses);
      case 'use':
        final href = (e.at['href'] ?? e.at['xlink:href'] ?? '').trim();
        // only into the file itself, and only so deep
        if (href.startsWith('#') && uses < kSvgUseDepthMost) {
          final to = ids[href.substring(1)];
          if (to != null && !_holds(to, e)) {
            final x = _len(e.at['x']) ?? 0, y = _len(e.at['y']) ?? 0;
            final mm = _mul(m, [1, 0, 0, 1, x, y]);
            if (to.name == 'symbol') {
              group(
                to,
                mm,
                {...inh, ...inheritedOf(props(to))},
                depth,
                uses + 1,
              );
            } else {
              element(to, mm, inh, depth + 1, uses + 1);
            }
          }
        }
      default:
        shape(e, m, inh, op);
    }
    if (layered) ops.add(const SvgRestore());
    if (clip != null) ops.add(const SvgRestore());
  }

  // whether [a] is [b] or one of its parents: a use of itself
  bool _holds(_El a, _El b) {
    for (_El? p = b; p != null; p = p.parent) {
      if (identical(p, a)) return true;
    }
    return false;
  }

  List<SvgOp>? _clipOf(String? v, _M m) {
    if (v == null) return null;
    final id = RegExp(r'url\(\s*#([^)\s]+)\s*\)').firstMatch(v)?[1];
    if (id == null) return null;
    final c = ids[id];
    if (c == null || c.name != 'clipPath') return null;
    if (++budget.draws > kSvgDrawsMost) {
      budget.spent = true;
      return null;
    }
    final cm = _mul(m, _transform(c.at['transform']));
    // read once per clip, however often it is used
    final (path, evenOdd) = _clips[c] ??= _clipPathOf(c);
    // a clip of many pieces costs the raster as much as covering the
    // picture many times over: each use is counted so
    final cost = _clipCost[c] ??= 1 + path.verbs.length / 200;
    budget.cover += cost;
    if (budget.cover > kSvgCoverMost) {
      budget.spent = true;
      return null;
    }
    // a clip with nothing in it hides all
    return [SvgClip(path, cm, evenOdd)];
  }

  (SvgPath, bool) _clipPathOf(_El c) {
    final p = _PathB();
    var evenOdd = false;
    for (final k in c.kids) {
      if (!budget.step(1)) break;
      final kp = props(k);
      final km = _transform(k.at['transform']);
      final one = _PathB();
      _geometry(k, one, budget);
      if (one.empty) continue;
      if (kp['clip-rule'] == 'evenodd') evenOdd = true;
      // each piece taken into the clip's space
      final v = one.done();
      var j = 0;
      for (final verb in v.verbs) {
        final n = switch (verb) {
          0 || 1 => 2,
          2 => 6,
          3 => 4,
          _ => 0,
        };
        final pts = <double>[];
        for (var q = 0; q < n; q += 2) {
          final x = v.pts[j + q], y = v.pts[j + q + 1];
          pts
            ..add(km[0] * x + km[2] * y + km[4])
            ..add(km[1] * x + km[3] * y + km[5]);
        }
        j += n;
        switch (verb) {
          case 0:
            p.move(pts[0], pts[1]);
          case 1:
            p.line(pts[0], pts[1]);
          case 2:
            p.cubic(pts[0], pts[1], pts[2], pts[3], pts[4], pts[5]);
          case 3:
            p.quad(pts[0], pts[1], pts[2], pts[3]);
          default:
            p.close();
        }
      }
    }
    return (p.done(), evenOdd);
  }

  void _geometry(_El e, _PathB p, _Budget b) {
    double l(String k, [double of = 0]) => _len(e.at[k], of: of) ?? 0;
    switch (e.name) {
      case 'path':
        _pathData(e.at['d'] ?? '', p, b);
      case 'rect':
        final x = l('x', vw),
            y = l('y', vh),
            w = l('width', vw),
            h = l('height', vh);
        if (w <= 0 || h <= 0) return;
        var rx = _len(e.at['rx'], of: vw), ry = _len(e.at['ry'], of: vh);
        rx ??= ry;
        ry ??= rx;
        rx = (rx ?? 0).clamp(0, w / 2);
        ry = (ry ?? 0).clamp(0, h / 2);
        b.pieces += 8;
        if (rx == 0 || ry == 0) {
          p.move(x, y);
          p.line(x + w, y);
          p.line(x + w, y + h);
          p.line(x, y + h);
          p.close();
        } else {
          const k = 0.5522847498;
          p.move(x + rx, y);
          p.line(x + w - rx, y);
          p.cubic(
            x + w - rx + rx * k,
            y,
            x + w,
            y + ry - ry * k,
            x + w,
            y + ry,
          );
          p.line(x + w, y + h - ry);
          p.cubic(
            x + w,
            y + h - ry + ry * k,
            x + w - rx + rx * k,
            y + h,
            x + w - rx,
            y + h,
          );
          p.line(x + rx, y + h);
          p.cubic(
            x + rx - rx * k,
            y + h,
            x,
            y + h - ry + ry * k,
            x,
            y + h - ry,
          );
          p.line(x, y + ry);
          p.cubic(x, y + ry - ry * k, x + rx - rx * k, y, x + rx, y);
          p.close();
        }
      case 'circle':
        final r = l('r', math.sqrt((vw * vw + vh * vh) / 2));
        if (r <= 0) return;
        b.pieces += 5;
        _ellipse(p, l('cx', vw), l('cy', vh), r, r);
      case 'ellipse':
        final rx = l('rx', vw), ry = l('ry', vh);
        if (rx <= 0 || ry <= 0) return;
        b.pieces += 5;
        _ellipse(p, l('cx', vw), l('cy', vh), rx, ry);
      case 'line':
        b.pieces += 2;
        p.move(l('x1', vw), l('y1', vh));
        p.line(l('x2', vw), l('y2', vh));
      case 'polyline' || 'polygon':
        final v = _nums(
          e.at['points'] ?? '',
          most: (kSvgPiecesMost - b.pieces) * 2,
        );
        if (v.length < 4) return;
        b.pieces += v.length ~/ 2;
        p.move(v[0], v[1]);
        for (var i = 2; i + 1 < v.length; i += 2) {
          p.line(v[i], v[i + 1]);
        }
        if (e.name == 'polygon') p.close();
    }
    if (b.pieces >= kSvgPiecesMost) b.spent = true;
  }

  void shape(_El e, _M m, Map<String, String> inh, double op) {
    final p = _PathB();
    _geometry(e, p, budget);
    if (p.empty) return;
    final current = _color(inh['color'], 0xFF000000) ?? 0xFF000000;
    final box = (p.minX, p.minY, p.maxX - p.minX, p.maxY - p.minY);
    final fill = _paint(inh['fill'], current, box);
    final stroke = _paint(inh['stroke'], current, box);
    final sw =
        _len(inh['stroke-width'], of: math.sqrt((vw * vw + vh * vh) / 2)) ?? 1;
    if (fill == null && (stroke == null || sw <= 0)) return;
    if (e.name == 'line' || e.name == 'polyline') {
      // an open line has no inside to fill
      if (stroke == null) return;
    }
    // how much of the picture it covers, as the raster will draw it: a
    // file of many full size shapes stops at its cap
    if (!_covers(
      p,
      m,
      sw,
      shaded: fill?.gradient != null || stroke?.gradient != null,
    )) {
      return;
    }
    final fa = ((_num(inh['fill-opacity']) ?? 1) * op).clamp(0.0, 1.0);
    final sa = ((_num(inh['stroke-opacity']) ?? 1) * op).clamp(0.0, 1.0);
    ops.add(
      SvgDraw(
        path: p.done(),
        m: m,
        fill: e.name == 'line' || e.name == 'polyline' ? null : fill,
        fillAlpha: fa,
        evenOdd: inh['fill-rule'] == 'evenodd',
        stroke: sw > 0 ? stroke : null,
        strokeAlpha: sa,
        strokeWidth: sw,
        cap: switch (inh['stroke-linecap']) {
          'round' => 1,
          'square' => 2,
          _ => 0,
        },
        join: switch (inh['stroke-linejoin']) {
          'round' => 1,
          'bevel' => 2,
          _ => 0,
        },
        miter: (_num(inh['stroke-miterlimit']) ?? 4).clamp(1, 100),
      ),
    );
  }

  bool _covers(_PathB p, _M m, double sw, {bool shaded = false}) {
    final pad = sw / 2;
    final xs = <double>[], ys = <double>[];
    for (final (x, y) in [
      (p.minX - pad, p.minY - pad),
      (p.maxX + pad, p.minY - pad),
      (p.minX - pad, p.maxY + pad),
      (p.maxX + pad, p.maxY + pad),
    ]) {
      xs.add(m[0] * x + m[2] * y + m[4]);
      ys.add(m[1] * x + m[3] * y + m[5]);
    }
    double lo(List<double> v) => v.reduce(math.min);
    double hi(List<double> v) => v.reduce(math.max);
    final w = (hi(xs).clamp(0.0, vw) - lo(xs).clamp(0.0, vw));
    final h = (hi(ys).clamp(0.0, vh) - lo(ys).clamp(0.0, vh));
    final share = vw * vh <= 0 ? 1.0 : (w * h / (vw * vh));
    if (!share.isFinite) return false;
    // a gradient costs the raster about twice a flat colour
    budget.cover += share.clamp(0.0, 1.0) * (shaded ? 2 : 1);
    if (budget.cover > kSvgCoverMost) {
      budget.spent = true;
      return false;
    }
    return true;
  }

  SvgPaint? _paint(
    String? v,
    int current,
    (double, double, double, double) box,
  ) {
    if (v == null) return null;
    final t = v.trim();
    final url = RegExp(
      r'^url\(\s*["\x27]?#([^)"\x27\s]+)["\x27]?\s*\)\s*(.*)$',
    ).firstMatch(t);
    if (url != null) {
      final g = _gradient(url[1]!, current);
      if (g != null) return SvgPaint.gradient(g);
      // a pattern, or nothing there: the fallback colour after it
      final el = ids[url[1]!];
      if (el != null && el.name == 'pattern') simple = true;
      final c = _color(url[2], current);
      return c == null ? null : SvgPaint.color(c);
    }
    final c = _color(t, current);
    return c == null ? null : SvgPaint.color(c);
  }

  SvgGradient? _gradient(String id, int current) {
    final chain = <_El>[];
    var e = ids[id];
    while (e != null && chain.length < 8 && !chain.contains(e)) {
      if (e.name != 'linearGradient' && e.name != 'radialGradient') return null;
      chain.add(e);
      final href = (e.at['href'] ?? e.at['xlink:href'] ?? '').trim();
      e = href.startsWith('#') ? ids[href.substring(1)] : null;
    }
    if (chain.isEmpty) return null;
    String? attr(String k) {
      for (final c in chain) {
        final v = c.at[k];
        if (v != null) return v;
      }
      return null;
    }

    final stopsEl = chain.firstWhere(
      (c) => c.kids.any((k) => k.name == 'stop'),
      orElse: () => chain.first,
    );
    final offsets = <double>[];
    final colors = <int>[];
    var last = 0.0;
    for (final s in stopsEl.kids) {
      if (s.name != 'stop') continue;
      final p = props(s);
      final ot = s.at['offset'] ?? '0';
      var o = _num(ot) ?? 0;
      if (ot.trim().endsWith('%')) o /= 100;
      o = o.clamp(last, 1.0);
      last = o;
      final c = _color(p['stop-color'] ?? 'black', current) ?? 0;
      final a =
          ((_num(p['stop-opacity']) ?? 1).clamp(0.0, 1.0) * ((c >> 24) & 0xFF))
              .round();
      offsets.add(o);
      colors.add((a << 24) | (c & 0xFFFFFF));
      if (offsets.length >= 64) break;
    }
    if (offsets.isEmpty) return null;
    if (offsets.length == 1) {
      offsets.add(1);
      colors.add(colors.first);
    }
    final radial = chain.first.name == 'radialGradient';
    final boxUnits = attr('gradientUnits') != 'userSpaceOnUse';
    double g(String k, double dflt, double of) {
      final v = attr(k);
      if (v == null) return dflt;
      final t = v.trim();
      final n = _num(t) ?? dflt;
      if (t.endsWith('%')) return boxUnits ? n / 100 : n * of / 100;
      return boxUnits ? n : (_len(t, of: of) ?? dflt);
    }

    final List<double> geo;
    if (radial) {
      final cx = g('cx', boxUnits ? 0.5 : vw / 2, vw);
      final cy = g('cy', boxUnits ? 0.5 : vh / 2, vh);
      final r = g(
        'r',
        boxUnits ? 0.5 : math.sqrt((vw * vw + vh * vh) / 2) / 2,
        math.sqrt((vw * vw + vh * vh) / 2),
      );
      geo = [cx, cy, r, g('fx', cx, vw), g('fy', cy, vh)];
    } else {
      geo = [
        g('x1', 0, vw),
        g('y1', 0, vh),
        g('x2', boxUnits ? 1 : vw, vw),
        g('y2', 0, vh),
      ];
    }
    return SvgGradient(
      radial: radial,
      geo: geo,
      offsets: offsets,
      colors: colors,
      spread: switch (attr('spreadMethod')) {
        'reflect' => 1,
        'repeat' => 2,
        _ => 0,
      },
      boxUnits: boxUnits,
      m: _transform(attr('gradientTransform')),
    );
  }
}

/// [src] read as an svg picture. throws [SvgRefused] for a file it will not
/// read at all
SvgArt readSvg(String src) {
  final root = _parseXml(src);
  return _Reader(root).read();
}

// the css colour names
final Map<String, int> _named = () {
  const s =
      'aliceblue f0f8ff antiquewhite faebd7 aqua 00ffff aquamarine 7fffd4 azure f0ffff '
      'beige f5f5dc bisque ffe4c4 black 000000 blanchedalmond ffebcd blue 0000ff '
      'blueviolet 8a2be2 brown a52a2a burlywood deb887 cadetblue 5f9ea0 chartreuse 7fff00 '
      'chocolate d2691e coral ff7f50 cornflowerblue 6495ed cornsilk fff8dc crimson dc143c '
      'cyan 00ffff darkblue 00008b darkcyan 008b8b darkgoldenrod b8860b darkgray a9a9a9 '
      'darkgreen 006400 darkgrey a9a9a9 darkkhaki bdb76b darkmagenta 8b008b '
      'darkolivegreen 556b2f darkorange ff8c00 darkorchid 9932cc darkred 8b0000 '
      'darksalmon e9967a darkseagreen 8fbc8f darkslateblue 483d8b darkslategray 2f4f4f '
      'darkslategrey 2f4f4f darkturquoise 00ced1 darkviolet 9400d3 deeppink ff1493 '
      'deepskyblue 00bfff dimgray 696969 dimgrey 696969 dodgerblue 1e90ff firebrick b22222 '
      'floralwhite fffaf0 forestgreen 228b22 fuchsia ff00ff gainsboro dcdcdc ghostwhite f8f8ff '
      'gold ffd700 goldenrod daa520 gray 808080 grey 808080 green 008000 greenyellow adff2f '
      'honeydew f0fff0 hotpink ff69b4 indianred cd5c5c indigo 4b0082 ivory fffff0 khaki f0e68c '
      'lavender e6e6fa lavenderblush fff0f5 lawngreen 7cfc00 lemonchiffon fffacd '
      'lightblue add8e6 lightcoral f08080 lightcyan e0ffff lightgoldenrodyellow fafad2 '
      'lightgray d3d3d3 lightgreen 90ee90 lightgrey d3d3d3 lightpink ffb6c1 lightsalmon ffa07a '
      'lightseagreen 20b2aa lightskyblue 87cefa lightslategray 778899 lightslategrey 778899 '
      'lightsteelblue b0c4de lightyellow ffffe0 lime 00ff00 limegreen 32cd32 linen faf0e6 '
      'magenta ff00ff maroon 800000 mediumaquamarine 66cdaa mediumblue 0000cd '
      'mediumorchid ba55d3 mediumpurple 9370db mediumseagreen 3cb371 mediumslateblue 7b68ee '
      'mediumspringgreen 00fa9a mediumturquoise 48d1cc mediumvioletred c71585 '
      'midnightblue 191970 mintcream f5fffa mistyrose ffe4e1 moccasin ffe4b5 navajowhite ffdead '
      'navy 000080 oldlace fdf5e6 olive 808000 olivedrab 6b8e23 orange ffa500 orangered ff4500 '
      'orchid da70d6 palegoldenrod eee8aa palegreen 98fb98 paleturquoise afeeee '
      'palevioletred db7093 papayawhip ffefd5 peachpuff ffdab9 peru cd853f pink ffc0cb '
      'plum dda0dd powderblue b0e0e6 purple 800080 rebeccapurple 663399 red ff0000 '
      'rosybrown bc8f8f royalblue 4169e1 saddlebrown 8b4513 salmon fa8072 sandybrown f4a460 '
      'seagreen 2e8b57 seashell fff5ee sienna a0522d silver c0c0c0 skyblue 87ceeb '
      'slateblue 6a5acd slategray 708090 slategrey 708090 snow fffafa springgreen 00ff7f '
      'steelblue 4682b4 tan d2b48c teal 008080 thistle d8bfd8 tomato ff6347 turquoise 40e0d0 '
      'violet ee82ee wheat f5deb3 white ffffff whitesmoke f5f5f5 yellow ffff00 '
      'yellowgreen 9acd32';
  final p = s.split(' ');
  return {
    for (var i = 0; i + 1 < p.length; i += 2)
      p[i]: int.parse(p[i + 1], radix: 16),
  };
}();
