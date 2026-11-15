// SPDX-License-Identifier: GPL-3.0-or-later
// word, excel and powerpoint files (docx, xlsx, pptx) and their open
// document cousins (odt, ods, odp) are zips of xml. what names the author
// or the machine sits in a few known places: the document properties, the
// comment and change authors, revision ids, the template path, the printer,
// a preview of the first page, and the photos pasted in. each is replaced
// in the text where it stands, the rest of the xml is left byte for byte,
// so the file opens as before. a part with a doctype is refused: entities
// could hide a name from these rules, and no office file needs one
import 'dart:convert';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

import '../image_strip.dart' show PictureKind, pictureKind, stripPictureBytes;
import '../meta/byte_source.dart';
import 'doc_kinds.dart';
import 'doc_out.dart';
import 'zip_pack.dart';

const _who = 'Author';
const _whoShort = 'A';
// what a comment or change date reads after: the zip epoch
const _when = '1980-01-01T00:00:00Z';

DocCut cleanOoxml(ByteSource src) => _guard(() => _Office(src, false).run(0));
DocCut cleanOdf(ByteSource src) => _guard(() => _Office(src, true).run(0));

DocCut _guard(DocCut Function() f) {
  try {
    return f();
  } on DocRefused catch (e) {
    return DocCut.no(e.why);
  } on RangeError {
    return DocCut.no(DocFail.unreadable);
  } on FormatException {
    return DocCut.no(DocFail.unreadable);
  }
}

final _xmlName = RegExp(r'\.(xml|rels|vml)$', caseSensitive: false);
final _printer = RegExp(r'printerSettings\d*\.bin$', caseSensitive: false);
final _nested = RegExp(
  r'\.(docx|docm|xlsx|xlsm|pptx|pptm)$',
  caseSensitive: false,
);

class _Office {
  final ByteSource src;
  final bool odf;
  final Set<DocTrace> removed = {};
  _Office(this.src, this.odf);

  DocCut run(int depth) {
    final zip = ZipIn.open(src);
    final names = {for (final e in zip.entries) e.name};
    if (odf) {
      if (names.contains('META-INF/documentsignatures.xml') ||
          names.contains('META-INF/macrosignatures.xml')) {
        throw const DocRefused(DocFail.signed);
      }
    } else if (names.any((n) => n.startsWith('_xmlsignatures/'))) {
      throw const DocRefused(DocFail.signed);
    }
    final drop = <String>{};
    // the properties by their usual names too: a generator that leaves one
    // out of _rels/.rels still writes it, and readers still show it
    final core = {'docProps/core.xml'},
        app = {'docProps/app.xml'},
        custom = {'docProps/custom.xml'};
    if (odf) {
      final man = zip.find('META-INF/manifest.xml');
      if (man != null && _text(zip.read(man)).contains('encryption-data')) {
        throw const DocRefused(DocFail.locked);
      }
      for (final n in names) {
        if (n.startsWith('Thumbnails/')) drop.add(n);
      }
    } else {
      final rels = zip.find('_rels/.rels');
      if (rels == null) throw const DocRefused();
      for (final r in _relsOf(_text(zip.read(rels)))) {
        final t = _relTarget('_rels/.rels', r.target);
        if (r.type.endsWith('/metadata/core-properties')) core.add(t);
        if (r.type.endsWith('/extended-properties')) app.add(t);
        if (r.type.endsWith('/custom-properties')) custom.add(t);
        if (r.type.endsWith('/metadata/thumbnail')) drop.add(t);
      }
    }
    drop.removeWhere((n) => !names.contains(n));
    if (drop.isNotEmpty) removed.add(DocTrace.preview);
    if (!odf) {
      // a sensitivity label names the organisation (its tenant id) and when
      // it was set; powerpoint's revision info its editing clients. both go
      // with their rels and content types
      for (final (n, t) in const [
        ('docMetadata/LabelInfo.xml', DocTrace.other),
        ('ppt/revisionInfo.xml', DocTrace.history),
      ]) {
        if (names.contains(n)) {
          drop.add(n);
          removed.add(t);
        }
      }
    }

    final out = DocOut();
    final z = ZipOut(out);
    for (final e in zip.entries) {
      final n = e.name;
      if (drop.contains(n)) continue;
      if (n.endsWith('/') && e.size == 0) {
        z.copy(e);
        continue;
      }
      Uint8List? fresh;
      if (odf && n == 'mimetype') {
        z.copy(e);
        continue;
      }
      if (!odf && core.contains(n)) {
        fresh = _bytes(_core(_text(zip.read(e))));
      } else if (!odf && app.contains(n)) {
        fresh = _bytes(_app(_text(zip.read(e))));
      } else if (!odf && custom.contains(n)) {
        fresh = _bytes(_custom(_text(zip.read(e))));
      } else if (odf && n == 'meta.xml') {
        fresh = _bytes(_odfMeta(_text(zip.read(e))));
      } else if (_xmlName.hasMatch(n)) {
        final was = _text(zip.read(e));
        final now = odf ? _odfPart(n, was, drop) : _ooxmlPart(n, was, drop);
        if (now != was) fresh = _bytes(now);
      } else if (_printer.hasMatch(n)) {
        fresh = _printerBlank(zip.read(e));
      } else if (_isTiffName(n)) {
        // a tiff keeps its camera, its software and where it was taken, and
        // there is no tiff cleaner yet: the user is asked
        throw const DocRefused();
      } else if (_isPictureName(n)) {
        fresh = _picture(zip.read(e));
      } else if (!odf && depth == 0 && _nested.hasMatch(n)) {
        // a workbook pasted into a document carries its own author
        final inner = _Office(MemorySource(zip.read(e)), false);
        final cut = inner.run(depth + 1);
        removed.addAll(cut.removed);
        fresh = cut.out!.toBytes(inner.src);
      }
      if (fresh == null) {
        z.copy(e);
      } else {
        z.put(n, fresh);
      }
    }
    z.finish();
    return DocCut.ok(out, removed);
  }

  // ---- ooxml

  String _core(String x) {
    final keep = StringBuffer();
    for (final tag in [
      'dc:title',
      'dc:subject',
      'cp:keywords',
      'dc:description',
      'cp:category',
    ]) {
      final m = _element(x, tag);
      if (m == null) continue;
      if (tag == 'dc:title' && _pathLike(_inner(m))) {
        removed.add(DocTrace.paths);
        continue;
      }
      keep.write(m);
    }
    if (_filled(x, 'dc:creator') ||
        _filled(x, 'cp:lastModifiedBy') ||
        _filled(x, 'cp:contentStatus')) {
      removed.add(DocTrace.names);
    }
    if (_filled(x, 'dcterms:created') ||
        _filled(x, 'dcterms:modified') ||
        _filled(x, 'cp:lastPrinted')) {
      removed.add(DocTrace.dates);
    }
    if (_filled(x, 'cp:revision') ||
        _filled(x, 'dc:identifier') ||
        _filled(x, 'cp:version')) {
      removed.add(DocTrace.history);
    }
    return '$_decl\n<cp:coreProperties '
        'xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" '
        'xmlns:dc="http://purl.org/dc/elements/1.1/" '
        'xmlns:dcterms="http://purl.org/dc/terms/" '
        'xmlns:dcmitype="http://purl.org/dc/dcmitype/" '
        'xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">'
        '$keep</cp:coreProperties>';
  }

  String _app(String x) {
    if (_filled(x, 'Company') || _filled(x, 'Manager')) {
      removed.add(DocTrace.names);
    }
    if (_filled(x, 'Application') ||
        _filled(x, 'AppVersion') ||
        _filled(x, 'Template')) {
      removed.add(DocTrace.app);
    }
    if (_filled(x, 'TotalTime')) removed.add(DocTrace.history);
    if (_filled(x, 'HyperlinkBase')) removed.add(DocTrace.paths);
    return '$_decl\n<Properties '
        'xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties" '
        'xmlns:vt="http://schemas.openxmlformats.org/officeDocument/2006/docPropsVTypes"/>';
  }

  String _custom(String x) {
    if (x.contains('<property')) removed.add(DocTrace.other);
    return '$_decl\n<Properties '
        'xmlns="http://schemas.openxmlformats.org/officeDocument/2006/custom-properties" '
        'xmlns:vt="http://schemas.openxmlformats.org/officeDocument/2006/docPropsVTypes"/>';
  }

  String _ooxmlPart(String name, String x, Set<String> drop) {
    var s = x;
    // who wrote a comment, made a change, owns a person entry
    s = _attr(s, const ['w:author', 'w15:author'], _who, DocTrace.names);
    s = _attr(s, const ['w:initials'], _whoShort, DocTrace.names);
    s = _attr(
      s,
      const ['w:date', 'w16du:dateUtc', 'dT', 'dt'],
      _when,
      DocTrace.dates,
    );
    // word's revision session ids tie the file to the machine's edits
    s = _dropAttr(
      s,
      // one space before it, not a run: \s+ in front is quadratic on a
      // long run of spaces
      RegExp(
        r'\sw:rsid[A-Za-z]*\s*=\s*(?:"[^"]*"|'
        "'[^']*')",
      ),
      DocTrace.history,
    );
    s = _dropAll(s, 'w:rsids', DocTrace.history);
    // where a person signs in (an email, an account id)
    s = _dropElement(s, RegExp(r'<w15:presenceInfo\b[^>]*/>'), DocTrace.names);
    // older word wrote the inserted picture's full path, the user's folder
    // name in it, as its description
    s = s.replaceAllMapped(RegExp(r'(\sdescr\s*=\s*)"([^"]*)"'), (m) {
      if (!_filePath(m.group(2)!)) return m.group(0)!;
      removed.add(DocTrace.paths);
      return '${m.group(1)}""';
    });
    // one id per document, the same in every copy made from it
    if (name == 'word/settings.xml') {
      s = _dropAll(s, 'w14:docId', DocTrace.history);
      s = _dropAll(s, 'w15:docId', DocTrace.history);
    }
    s = _dropElement(
      s,
      RegExp(r'<w:attachedTemplate\b[^>]*/>'),
      DocTrace.paths,
    );
    // excel's people and powerpoint's comment authors: a name, an account
    final people =
        name.startsWith('xl/persons/') ||
        (name.startsWith('ppt/') &&
            (name.contains('commentAuthors') || name.endsWith('authors.xml')));
    if (people) {
      s = _attr(s, const ['displayName'], _who, DocTrace.names);
      s = _attr(s, const ['userId'], _who, DocTrace.names);
      s = _attr(s, const ['providerId'], 'None', DocTrace.names);
    }
    if (name.startsWith('xl/')) {
      s = _text1(s, 'author', _who, DocTrace.names);
      // the folder the workbook was saved in
      s = _dropElement(
        s,
        RegExp(
          r'<mc:AlternateContent\b[^>]*>\s*<mc:Choice\b[^>]*>\s*<x15ac:absPath\b[^>]*/>\s*</mc:Choice>\s*</mc:AlternateContent>',
        ),
        DocTrace.paths,
      );
      s = _dropElement(s, RegExp(r'<x15ac:absPath\b[^>]*/>'), DocTrace.paths);
      s = _dropElement(
        s,
        RegExp(r'<xr:revisionPtr\b[^>]*/>'),
        DocTrace.history,
      );
      s = _attr(s, const ['userName'], _who, DocTrace.names);
    }
    if (name.startsWith('ppt/')) {
      if (people) {
        s = _attr(s, const ['name'], _who, DocTrace.names);
        s = _attr(s, const ['initials'], _whoShort, DocTrace.names);
      }
      s = _attr(s, const ['created'], _when, DocTrace.dates);
    }
    if (name.endsWith('.rels')) {
      // the template a document was made from, by its path on the machine
      s = _editAll(s, 'Relationship', (el, head) {
        if (head.contains('attachedTemplate')) {
          removed.add(DocTrace.paths);
          return '';
        }
        final t = RegExp(
          r'\sTarget\s*=\s*"([^"]*)"',
        ).firstMatch(head)?.group(1);
        if (t != null && drop.contains(_relTarget(name, t))) return '';
        return null;
      });
    }
    if (name == '[Content_Types].xml') {
      s = _editAll(s, 'Override', (el, head) {
        for (final d in drop) {
          if (head.contains('PartName="/$d"')) return '';
        }
        return null;
      });
    }
    return s;
  }

  // ---- open document

  String _odfMeta(String x) {
    final open = RegExp(r'<office:document-meta\b[^>]*>').firstMatch(x);
    if (open == null) throw const DocRefused();
    final keep = StringBuffer();
    for (final tag in [
      'dc:title',
      'dc:subject',
      'dc:description',
      'meta:keyword',
      'dc:language',
    ]) {
      for (final m in _elements(x, tag)) {
        if (tag == 'dc:title' && _pathLike(_inner(m))) {
          removed.add(DocTrace.paths);
          continue;
        }
        keep.write(m);
      }
    }
    if (_filled(x, 'dc:creator') ||
        _filled(x, 'meta:initial-creator') ||
        _filled(x, 'meta:printed-by')) {
      removed.add(DocTrace.names);
    }
    if (_filled(x, 'dc:date') ||
        _filled(x, 'meta:creation-date') ||
        _filled(x, 'meta:print-date')) {
      removed.add(DocTrace.dates);
    }
    if (_filled(x, 'meta:generator')) removed.add(DocTrace.app);
    if (_filled(x, 'meta:editing-cycles') ||
        _filled(x, 'meta:editing-duration')) {
      removed.add(DocTrace.history);
    }
    if (x.contains('<meta:user-defined')) removed.add(DocTrace.other);
    if (x.contains('<meta:template')) removed.add(DocTrace.paths);
    return '$_decl\n${open.group(0)}<office:meta>$keep</office:meta>'
        '</office:document-meta>';
  }

  String _odfPart(String name, String x, Set<String> drop) {
    var s = x;
    // comments and tracked changes
    s = _text1(s, 'dc:creator', _who, DocTrace.names);
    s = _text1(s, 'meta:creator-initials', _whoShort, DocTrace.names);
    s = _text1(s, 'dc:date', _when, DocTrace.dates);
    s = _dropAttr(
      s,
      RegExp(r'\sofficeooo:(?:paragraph-)?rsid\s*=\s*"[^"]*"'),
      DocTrace.history,
    );
    if (name == 'settings.xml') {
      for (final item in const [
        'PrinterName',
        'PrinterSetup',
        'PrinterPaperFromSetup',
      ]) {
        s = _configBlank(s, item);
      }
      for (final item in const ['Rsid', 'RsidRoot']) {
        s = _editAll(s, 'config:config-item', (el, head) {
          if (el.length == head.length) return null;
          if (!head.contains('config:name="$item"')) return null;
          final v = el.substring(head.length, el.length - _configClose.length);
          if (!RegExp(r'^\d+$').hasMatch(v)) return null;
          if (v != '0') removed.add(DocTrace.history);
          return '${head}0$_configClose';
        });
      }
    }
    if (name == 'META-INF/manifest.xml') {
      s = _editAll(s, 'manifest:file-entry', (el, head) {
        for (final d in drop) {
          if (head.contains('manifest:full-path="$d"')) return '';
        }
        return null;
      });
    }
    return s;
  }

  String _configBlank(String s, String item) =>
      _editAll(s, 'config:config-item', (el, head) {
        if (el.length == head.length) return null;
        if (!head.contains('config:name="$item"')) return null;
        final v = el.substring(head.length, el.length - _configClose.length);
        if (v.contains('<') || v.trim().isEmpty) return null;
        removed.add(DocTrace.app);
        return '$head$_configClose';
      });

  /// every [tag] element dropped
  String _dropAll(String s, String tag, DocTrace t) =>
      _editAll(s, tag, (el, head) {
        removed.add(t);
        return '';
      });

  // ---- shared

  /// [names]="..." set to [to] wherever they stand
  String _attr(String s, List<String> names, String to, DocTrace t) {
    for (final a in names) {
      s = s.replaceAllMapped(
        RegExp('(\\s${RegExp.escape(a)}\\s*=\\s*)(?:"([^"]*)"|\'([^\']*)\')'),
        (m) {
          final v = m.group(2) ?? m.group(3) ?? '';
          if (v == to || v.isEmpty) return m.group(0)!;
          removed.add(t);
          return '${m.group(1)}"$to"';
        },
      );
    }
    return s;
  }

  String _dropAttr(String s, RegExp re, DocTrace t) =>
      s.replaceAllMapped(re, (m) {
        removed.add(t);
        return '';
      });

  String _dropElement(String s, RegExp re, DocTrace t) =>
      s.replaceAllMapped(re, (m) {
        removed.add(t);
        return '';
      });

  /// the text of every [tag] element set to [to]
  String _text1(
    String s,
    String tag,
    String to,
    DocTrace t,
  ) => s.replaceAllMapped(
    RegExp(
      '(<${RegExp.escape(tag)}(?:\\s[^>]*)?>)([^<]*)(</${RegExp.escape(tag)}>)',
    ),
    (m) {
      final v = m.group(2)!;
      if (v == to || v.trim().isEmpty) return m.group(0)!;
      removed.add(t);
      return '${m.group(1)}$to${m.group(3)}';
    },
  );

  Uint8List _printerBlank(Uint8List b) {
    // a devmode starts with the printer's name, 32 utf-16 characters
    final out = Uint8List.fromList(b);
    final end = out.length < 64 ? out.length : 64;
    var had = false;
    for (var i = 0; i < end; i++) {
      if (out[i] != 0) had = true;
      out[i] = 0;
    }
    if (had) removed.add(DocTrace.app);
    return out;
  }

  Uint8List? _picture(Uint8List b) {
    if (pictureKind(b) == PictureKind.other) return null;
    final c = stripPictureBytes(b);
    if (c == null) throw const DocRefused();
    if (identical(c, b) || _same(c, b)) return null;
    removed.add(DocTrace.photoDetails);
    return c;
  }
}

const _decl = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';

bool _isTiffName(String n) =>
    RegExp(r'\.tiff?$', caseSensitive: false).hasMatch(n);

bool _isPictureName(String n) => RegExp(
  r'\.(jpe?g|png|webp|gif|heic|heif|avif)$',
  caseSensitive: false,
).hasMatch(n);

bool _same(Uint8List a, Uint8List b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

String _text(Uint8List b) {
  if (b.length >= 2 &&
      ((b[0] == 0xfe && b[1] == 0xff) || (b[0] == 0xff && b[1] == 0xfe))) {
    throw const DocRefused(); // utf-16 xml: not written by any office app we know
  }
  final s = utf8.decode(b);
  if (s.contains('<!DOCTYPE') || s.contains('<!ENTITY')) {
    throw const DocRefused();
  }
  _wellTagged(s);
  return s;
}

Uint8List _bytes(String s) => Uint8List.fromList(utf8.encode(s));

String? _element(String x, String tag) {
  final e = _elements(x, tag);
  return e.isEmpty ? null : e.first;
}

Iterable<String> _elements(String x, String tag) =>
    _spans(x, tag).map((e) => x.substring(e.$1, e.$3));

const _configClose = '</config:config-item>';

// the walks below are linear: _text refuses a part where a tag runs into
// the next one, and each element is found by indexOf, its start tag, then
// its close. the regexes left read at most to the end of the tag they
// start in

/// refuses [s] where a '<' comes before the last one's '>' (outside
/// comments and cdata): no office app writes that
void _wellTagged(String s) {
  var i = s.indexOf('<');
  while (i >= 0) {
    if (s.startsWith('<!--', i)) {
      final e = s.indexOf('-->', i + 4);
      if (e < 0) throw const DocRefused();
      i = s.indexOf('<', e + 3);
      continue;
    }
    if (s.startsWith('<![CDATA[', i)) {
      final e = s.indexOf(']]>', i + 9);
      if (e < 0) throw const DocRefused();
      i = s.indexOf('<', e + 3);
      continue;
    }
    final next = s.indexOf('<', i + 1);
    final close = s.indexOf('>', i + 1);
    if (close < 0 || (next >= 0 && next < close)) throw const DocRefused();
    i = next;
  }
}

/// where the tag that starts before [from] ends ('>' outside quotes), or
/// -1 when a '<' comes first
int _tagEnd(String s, int from) {
  var q = 0;
  for (var k = from; k < s.length; k++) {
    final c = s.codeUnitAt(k);
    if (c == 0x3c) return -1;
    if (q != 0) {
      if (c == q) q = 0;
    } else if (c == 0x22 || c == 0x27) {
      q = c;
    } else if (c == 0x3e) {
      return k;
    }
  }
  return -1;
}

bool _nameEnds(int c) =>
    c == 0x20 || c == 0x09 || c == 0x0a || c == 0x0d || c == 0x2f || c == 0x3e;

/// every [tag] element in [s]: its start, the end of its start tag, its
/// end. one with no close ends the walk (none after it closes either)
Iterable<(int, int, int)> _spans(String s, String tag) sync* {
  final open = '<$tag';
  final close = '</$tag>';
  var i = s.indexOf(open);
  while (i >= 0) {
    final after = i + open.length;
    if (after >= s.length || !_nameEnds(s.codeUnitAt(after))) {
      i = s.indexOf(open, after);
      continue;
    }
    final gt = _tagEnd(s, after);
    if (gt < 0) throw const DocRefused();
    if (s.codeUnitAt(gt - 1) == 0x2f) {
      yield (i, gt + 1, gt + 1);
      i = s.indexOf(open, gt + 1);
      continue;
    }
    final c = s.indexOf(close, gt + 1);
    if (c < 0) return;
    yield (i, gt + 1, c + close.length);
    i = s.indexOf(open, c + close.length);
  }
}

/// every [tag] element replaced by what [f] gives for it (the element and
/// its start tag), or kept where it gives null
String _editAll(
  String s,
  String tag,
  String? Function(String el, String head) f,
) {
  StringBuffer? out;
  var last = 0;
  for (final (a, h, e) in _spans(s, tag)) {
    final r = f(s.substring(a, e), s.substring(a, h));
    if (r == null) continue;
    (out ??= StringBuffer())
      ..write(s.substring(last, a))
      ..write(r);
    last = e;
  }
  if (out == null) return s;
  out.write(s.substring(last));
  return out.toString();
}

String _inner(String el) {
  final a = el.indexOf('>');
  final b = el.lastIndexOf('</');
  if (a < 0 || b <= a) return '';
  return el.substring(a + 1, b);
}

bool _filled(String x, String tag) => _elements(
  x,
  tag,
).any((e) => _inner(e).replaceAll(RegExp(r'<[^>]*>'), '').trim().isNotEmpty);

bool _pathLike(String v) =>
    v.contains('\\') ||
    v.contains('/') ||
    RegExp(
      r'\.(docx?|xlsx?|pptx?|od[tsp]|pdf|rtf|txt)\s*$',
      caseSensitive: false,
    ).hasMatch(v);

/// the part a relationship in [rels] points at: from the package root
/// when it starts with '/', else from the folder above the rels' _rels/
String _relTarget(String rels, String target) {
  if (target.startsWith('/')) return p.posix.normalize(target.substring(1));
  final at = rels.lastIndexOf('_rels/');
  final base = at < 0 ? '' : rels.substring(0, at);
  return p.posix.normalize('$base$target');
}

/// a file's place on a computer or a phone, not a word with a slash in it
bool _filePath(String v) => RegExp(
  r'^\s*(?:[A-Za-z]:[\\/]|\\\\|file:|/(?:Users|home|private|var|tmp|Volumes|mnt|media|storage|sdcard|data)/)',
  caseSensitive: false,
).hasMatch(v);

class _Rel {
  final String type;
  final String target;
  const _Rel(this.type, this.target);
}

Iterable<_Rel> _relsOf(String x) sync* {
  for (final m in RegExp(r'<Relationship\b[^>]*/?>').allMatches(x)) {
    final el = m.group(0)!;
    final type = RegExp(r'\sType="([^"]*)"').firstMatch(el)?.group(1);
    final target = RegExp(r'\sTarget="([^"]*)"').firstMatch(el)?.group(1);
    if (type != null && target != null) yield _Rel(type, target);
  }
}
