// SPDX-License-Identifier: GPL-3.0-or-later
// songs and recordings: the sound is kept byte for byte, the tags around it
// go. mp3 and aac streams lose their id3 (v1 and v2), ape and lyrics tags,
// flac its comments, pictures and app blocks, ogg (vorbis, opus) its
// comment packet, wav everything but its format and its samples (bext and
// ixml name the recorder, list info the artist). an encoder's own name in
// a stream header (lame, libopus) names a library, never a device, and
// stays: the player needs it for gapless playback
import 'dart:typed_data';

import '../meta/byte_source.dart';
import 'doc_kinds.dart';
import 'doc_out.dart';

DocCut cleanMpeg(ByteSource src) => _guard(() => _mpeg(src));
DocCut cleanFlac(ByteSource src) => _guard(() => _flac(src));
DocCut cleanOgg(ByteSource src) => _guard(() => _ogg(src));
DocCut cleanWav(ByteSource src) => _guard(() => _wav(src));

DocCut _guard(DocCut Function() f) {
  try {
    return f();
  } on DocRefused catch (e) {
    return DocCut.no(e.why);
  } on RangeError {
    return DocCut.no(DocFail.unreadable);
  }
}

// ---- id3, ape, lyrics: around an mpeg stream (and in front of a flac)

int _syncsafe(Uint8List b, int i) =>
    (b[i] & 0x7f) << 21 |
    (b[i + 1] & 0x7f) << 14 |
    (b[i + 2] & 0x7f) << 7 |
    (b[i + 3] & 0x7f);

/// where the sound starts: past every id3v2 tag at the front
int _pastId3(ByteSource s, Set<DocTrace> removed) {
  var at = 0;
  for (var k = 0; k < 16 && at + 10 <= s.length; k++) {
    final h = s.read(at, 10);
    if (!(h[0] == 0x49 && h[1] == 0x44 && h[2] == 0x33)) break;
    if (h[3] == 0xff ||
        h[4] == 0xff ||
        h.sublist(6).any((b) => b & 0x80 != 0)) {
      throw const DocRefused();
    }
    final footer = h[5] & 0x10 != 0 ? 10 : 0;
    at += 10 + _syncsafe(h, 6) + footer;
    if (at > s.length) throw const DocRefused();
    removed.add(DocTrace.tags);
  }
  return at;
}

/// where the sound ends: before id3v1, ape, lyrics3 and a trailing id3v2
int _beforeTail(ByteSource s, int start, Set<DocTrace> removed) {
  var end = s.length;
  for (var k = 0; k < 8; k++) {
    if (end - start >= 128) {
      final t = s.read(end - 128, 3);
      if (t[0] == 0x54 && t[1] == 0x41 && t[2] == 0x47) {
        // 'TAG', and the 227 byte 'TAG+' in front of it now and then
        end -= 128;
        if (end - start >= 227) {
          final x = s.read(end - 227, 4);
          if (x[0] == 0x54 && x[1] == 0x41 && x[2] == 0x47 && x[3] == 0x2b) {
            end -= 227;
          }
        }
        removed.add(DocTrace.tags);
        continue;
      }
    }
    if (end - start >= 32) {
      final f = s.read(end - 32, 32);
      if (String.fromCharCodes(f.sublist(0, 8)) == 'APETAGEX') {
        final size = f[12] | f[13] << 8 | f[14] << 16 | f[15] << 24;
        final hasHeader = f[23] & 0x80 != 0;
        final total = size + (hasHeader ? 32 : 0);
        if (size < 32 || total > end - start) throw const DocRefused();
        end -= total;
        removed.add(DocTrace.tags);
        continue;
      }
    }
    if (end - start >= 15) {
      final l = s.read(end - 15, 15);
      final tail = String.fromCharCodes(l.sublist(6));
      if (tail == 'LYRICS200') {
        final size = int.tryParse(String.fromCharCodes(l.sublist(0, 6)));
        if (size == null || size + 15 > end - start) throw const DocRefused();
        end -= size + 15;
        removed.add(DocTrace.tags);
        continue;
      }
    }
    if (end - start >= 10) {
      final f = s.read(end - 10, 10);
      if (f[0] == 0x33 && f[1] == 0x44 && f[2] == 0x49) {
        // '3DI': an id3v2.4 footer, its tag ends the file
        final size = _syncsafe(f, 6) + 20;
        if (size > end - start) throw const DocRefused();
        end -= size;
        removed.add(DocTrace.tags);
        continue;
      }
    }
    break;
  }
  return end;
}

DocCut _mpeg(ByteSource s) {
  final removed = <DocTrace>{};
  final start = _pastId3(s, removed);
  final end = _beforeTail(s, start, removed);
  if (end - start < 4) throw const DocRefused();
  final h = s.read(start, 2);
  // the first frame starts right there, or this is no stream we know
  if (!(h[0] == 0xff && h[1] & 0xe0 == 0xe0)) throw const DocRefused();
  final out = DocOut()..copy(start, end);
  return DocCut.ok(out, removed);
}

// ---- flac

const _keepVendor = [
  'reference libFLAC',
  'Xiph.Org libVorbis',
  'libopus',
  'Lavf',
  'Lavc',
];

Uint8List _vendorOnlyComment(String vendor) {
  final v = _keepVendor.any(vendor.startsWith) ? vendor.codeUnits : <int>[];
  final w = Bw()
    ..u32le(v.length)
    ..bytes(v)
    ..u32le(0);
  return w.take();
}

DocCut _flac(ByteSource s) {
  final removed = <DocTrace>{};
  final start = _pastId3(s, removed);
  final m = s.read(start, 4);
  if (String.fromCharCodes(m) != 'fLaC') throw const DocRefused();
  var at = start + 4;
  final keep = <(int, Uint8List)>[]; // type, body
  var last = false;
  var n = 0;
  while (!last) {
    if (++n > 4096) throw const DocRefused();
    final h = s.read(at, 4);
    last = h[0] & 0x80 != 0;
    final type = h[0] & 0x7f;
    final len = h[1] << 16 | h[2] << 8 | h[3];
    if (at + 4 + len > s.length) throw const DocRefused();
    final body = s.read(at + 4, len);
    switch (type) {
      case 0: // streaminfo
      case 3: // seektable
      case 5: // cue sheet
        keep.add((type, body));
      case 4: // vorbis comment
        final vlen = body.length >= 4 ? u32le(body, 0) : -1;
        if (vlen < 0 || 4 + vlen + 4 > body.length) throw const DocRefused();
        final vendor = String.fromCharCodes(body.sublist(4, 4 + vlen));
        final count = u32le(body, 4 + vlen);
        final fresh = _vendorOnlyComment(vendor);
        if (count > 0) removed.add(DocTrace.tags);
        if (fresh.length != body.length) removed.add(DocTrace.app);
        keep.add((4, fresh));
      case 6: // picture
        removed.add(DocTrace.tags);
      case 1: // padding
        break;
      case 2: // an app's own block
        removed.add(DocTrace.app);
      default:
        if (type == 127) throw const DocRefused();
        removed.add(DocTrace.tags);
    }
    at += 4 + len;
  }
  if (keep.isEmpty || keep.first.$1 != 0) throw const DocRefused();
  final h = Bw()..ascii('fLaC');
  for (var i = 0; i < keep.length; i++) {
    final (type, body) = keep[i];
    h.u8((i == keep.length - 1 ? 0x80 : 0) | type);
    h.u8(body.length >> 16);
    h.u8(body.length >> 8);
    h.u8(body.length);
    h.bytes(body);
  }
  final end = _beforeTail(s, at, removed);
  final out = DocOut()
    ..add(h.take())
    ..copy(at, end);
  return DocCut.ok(out, removed);
}

// ---- ogg (vorbis and opus): one stream, its pages renumbered

class _Page {
  final int flags;
  final int granule;
  final int serial;
  final int seq;
  final List<int> lacing;
  final int bodyAt;
  final int bodyLen;
  final int at;
  final int len;
  const _Page(
    this.flags,
    this.granule,
    this.serial,
    this.seq,
    this.lacing,
    this.bodyAt,
    this.bodyLen,
    this.at,
    this.len,
  );
}

_Page _pageAt(ByteSource s, int at) {
  final h = s.read(at, 27);
  if (String.fromCharCodes(h.sublist(0, 4)) != 'OggS' || h[4] != 0) {
    throw const DocRefused();
  }
  final segs = h[26];
  final lacing = s.read(at + 27, segs);
  var body = 0;
  for (final l in lacing) {
    body += l;
  }
  final bd = ByteData.sublistView(h);
  final p = _Page(
    h[5],
    bd.getInt64(6, Endian.little),
    bd.getUint32(14, Endian.little),
    bd.getUint32(18, Endian.little),
    lacing,
    at + 27 + segs,
    body,
    at,
    27 + segs + body,
  );
  if (p.bodyAt + body > s.length) throw const DocRefused();
  return p;
}

Uint8List _pageBytes({
  required int flags,
  required int granule,
  required int serial,
  required int seq,
  required List<int> lacing,
  required List<int> body,
}) {
  final h = ByteData(27);
  h.setUint32(0, 0x4f676753); // 'OggS'
  h.setUint8(4, 0);
  h.setUint8(5, flags);
  h.setInt64(6, granule, Endian.little);
  h.setUint32(14, serial, Endian.little);
  h.setUint32(18, seq, Endian.little);
  h.setUint32(22, 0, Endian.little);
  h.setUint8(26, lacing.length);
  final b = BytesBuilder()
    ..add(h.buffer.asUint8List())
    ..add(lacing)
    ..add(body);
  final page = b.takeBytes();
  final crc = _oggCrc(page);
  page[22] = crc;
  page[23] = crc >> 8;
  page[24] = crc >> 16;
  page[25] = crc >> 24;
  return page;
}

final Uint32List _oggTable = () {
  final t = Uint32List(256);
  for (var i = 0; i < 256; i++) {
    var r = i << 24;
    for (var k = 0; k < 8; k++) {
      r = (r & 0x80000000) != 0 ? ((r << 1) ^ 0x04c11db7) : (r << 1);
    }
    t[i] = r & 0xffffffff;
  }
  return t;
}();

int _oggCrc(List<int> d) {
  var c = 0;
  for (final b in d) {
    c = ((c << 8) & 0xffffffff) ^ _oggTable[((c >> 24) & 0xff) ^ b];
  }
  return c;
}

DocCut _ogg(ByteSource s) {
  if (s.length > kOggMostBytes) throw const DocRefused(DocFail.tooBig);
  final removed = <DocTrace>{};
  // the header packets, put together from the first pages
  final packets = <List<int>>[];
  var cur = <int>[];
  var at = 0;
  int? serial;
  var want = 0; // header packets: 3 for vorbis, 2 for opus
  var headerEnd = 0;
  var pages = 0;
  while (true) {
    if (++pages > 1024) throw const DocRefused();
    final p = _pageAt(s, at);
    serial ??= p.serial;
    if (p.serial != serial) throw const DocRefused(); // more than one stream
    final body = s.read(p.bodyAt, p.bodyLen);
    var off = 0;
    for (final l in p.lacing) {
      cur.addAll(body.sublist(off, off + l));
      off += l;
      if (l < 255) {
        packets.add(cur);
        cur = <int>[];
        if (packets.length == 1) {
          final f = packets.first;
          if (f.length >= 7 &&
              f[0] == 1 &&
              String.fromCharCodes(f.sublist(1, 7)) == 'vorbis') {
            want = 3;
          } else if (f.length >= 8 &&
              String.fromCharCodes(f.sublist(0, 8)) == 'OpusHead') {
            want = 2;
          } else {
            throw const DocRefused(); // speex, theora, flac in ogg
          }
        }
      }
    }
    at += p.len;
    if (want > 0 && packets.length >= want) {
      // a header packet never shares a page with sound
      if (packets.length != want || cur.isNotEmpty) throw const DocRefused();
      headerEnd = at;
      break;
    }
    if (cur.length > (8 << 20)) throw const DocRefused(DocFail.tooBig);
  }
  final opus = want == 2;
  final c = packets[1];
  final Uint8List fresh;
  if (opus) {
    if (c.length < 16 || String.fromCharCodes(c.sublist(0, 8)) != 'OpusTags') {
      throw const DocRefused();
    }
    final b = Uint8List.fromList(c);
    final vlen = u32le(b, 8);
    if (12 + vlen + 4 > b.length) throw const DocRefused();
    final vendor = String.fromCharCodes(b.sublist(12, 12 + vlen));
    if (u32le(b, 12 + vlen) > 0) removed.add(DocTrace.tags);
    fresh = Uint8List.fromList([
      ...'OpusTags'.codeUnits,
      ..._vendorOnlyComment(vendor),
    ]);
  } else {
    if (c.length < 7 + 8 || c[0] != 3) throw const DocRefused();
    final b = Uint8List.fromList(c);
    final vlen = u32le(b, 7);
    if (11 + vlen + 4 > b.length) throw const DocRefused();
    final vendor = String.fromCharCodes(b.sublist(11, 11 + vlen));
    if (u32le(b, 11 + vlen) > 0) removed.add(DocTrace.tags);
    // vorbis ends its comment packet with a framing bit
    fresh = Uint8List.fromList([
      3,
      ...'vorbis'.codeUnits,
      ..._vendorOnlyComment(vendor),
      1,
    ]);
  }
  if (fresh.length != c.length && !removed.contains(DocTrace.tags)) {
    removed.add(DocTrace.app);
  }
  if (removed.isEmpty) {
    return DocCut.ok(DocOut()..copy(0, s.length), removed);
  }
  final out = DocOut();
  var seq = 0;
  // the first packet alone on its page, as both formats ask
  out.add(
    _pageBytes(
      flags: 2,
      granule: 0,
      serial: serial,
      seq: seq++,
      lacing: _lace(packets[0].length),
      body: packets[0],
    ),
  );
  // the rest of the headers, split into pages of at most 255 segments
  final rest = <List<int>>[fresh, if (!opus) packets[2]];
  final lacing = <int>[];
  final body = BytesBuilder();
  for (final p in rest) {
    lacing.addAll(_lace(p.length));
    body.add(p);
  }
  final all = body.takeBytes();
  var li = 0;
  var bi = 0;
  var cont = false;
  while (li < lacing.length) {
    final n = lacing.length - li < 255 ? lacing.length - li : 255;
    final segs = lacing.sublist(li, li + n);
    var len = 0;
    for (final l in segs) {
      len += l;
    }
    out.add(
      _pageBytes(
        flags: cont ? 1 : 0,
        granule: 0,
        serial: serial,
        seq: seq++,
        lacing: segs,
        body: all.sublist(bi, bi + len),
      ),
    );
    cont = segs.last == 255;
    li += n;
    bi += len;
  }
  // every page after: its number moves, so its crc is made again
  at = headerEnd;
  while (at < s.length) {
    final p = _pageAt(s, at);
    if (p.serial != serial) throw const DocRefused();
    out.add(
      _pageBytes(
        flags: p.flags,
        granule: p.granule,
        serial: serial,
        seq: seq++,
        lacing: p.lacing,
        body: s.read(p.bodyAt, p.bodyLen),
      ),
    );
    at += p.len;
  }
  return DocCut.ok(out, removed);
}

List<int> _lace(int len) {
  final l = <int>[];
  var n = len;
  while (n >= 255) {
    l.add(255);
    n -= 255;
  }
  l.add(n);
  return l;
}

// ---- wav

const _wavKeep = {'fmt ', 'fact', 'data'};

DocCut _wav(ByteSource s) {
  final h = s.read(0, 12);
  if (String.fromCharCodes(h.sublist(0, 4)) != 'RIFF' ||
      String.fromCharCodes(h.sublist(8, 12)) != 'WAVE') {
    throw const DocRefused();
  }
  final removed = <DocTrace>{};
  final riffEnd = 8 + u32le(h, 4);
  final end = riffEnd < s.length ? riffEnd : s.length;
  final keep = <(int, int)>[];
  var at = 12;
  var n = 0;
  var hasData = false;
  var hasFmt = false;
  while (at + 8 <= end) {
    if (++n > 10000) throw const DocRefused();
    final c = s.read(at, 8);
    final id = String.fromCharCodes(c.sublist(0, 4));
    final len = u32le(c, 4);
    var next = at + 8 + len + (len & 1);
    if (at + 8 + len > s.length) {
      // a recorder stopped before it wrote the size: the data runs to the end
      if (id != 'data') throw const DocRefused();
      next = s.length;
    }
    if (_wavKeep.contains(id)) {
      if (id == 'data') hasData = true;
      if (id == 'fmt ') hasFmt = true;
      keep.add((at, next > s.length ? s.length : next));
    } else if (id == 'LIST' || id == 'id3 ' || id == 'ID3 ' || id == 'DISP') {
      removed.add(DocTrace.tags);
    } else if (id == 'JUNK' || id == 'PAD ' || id == 'pad ' || id == 'FLLR') {
      // filler
    } else {
      // bext, ixml, _pmx, cart, umid, and the rest: who, when, on what
      removed.add(DocTrace.app);
    }
    at = next;
  }
  if (!hasData || !hasFmt) throw const DocRefused();
  if (removed.isEmpty && at >= s.length) {
    return DocCut.ok(DocOut()..copy(0, s.length), removed);
  }
  var size = 4;
  for (final (a, b) in keep) {
    size += b - a;
  }
  // an odd last chunk without its pad byte keeps its size
  final out = DocOut()
    ..add(
      (Bw()
            ..ascii('RIFF')
            ..u32le(size)
            ..ascii('WAVE'))
          .take(),
    );
  for (final (a, b) in keep) {
    out.copy(a, b);
  }
  if (end < s.length) removed.add(DocTrace.tags); // bytes after the riff
  return DocCut.ok(out, removed);
}
