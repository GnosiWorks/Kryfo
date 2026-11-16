// SPDX-License-Identifier: GPL-3.0-or-later
// the document and audio kinds the send lane cleans, what a clean takes off
// and why one can be refused. one cleaner per kind behind one call
// (cleanDoc), bytes in and pieces out, so the lot can move into the parse
// helper without a change here
import 'dart:typed_data';

import '../meta/byte_source.dart';
import 'doc_out.dart';

/// [uncleanable]: a document or a song this lane knows by its bytes but
/// has no cleaner for (binary excel, aiff, old and locked office files):
/// refused, so the user is asked
enum DocKind { pdf, ooxml, odf, mpeg, flac, ogg, wav, uncleanable }

/// what came off, as the toast names it
enum DocTrace {
  // author, last editor, comment and change authors, company, manager
  names,
  // created, saved, printed, comment and change dates
  dates,
  // the app, its version, the printer, the device or encoder
  app,
  // revision ids, old versions, edit time, document ids
  history,
  // template and folder paths
  paths,
  // the small preview picture of the first page
  preview,
  // title, artist, album, cover, comments of a song
  tags,
  // where and on what an embedded photo was taken
  photoDetails,
  // custom properties and the like: whatever an app or a person put there
  other,
}

enum DocFail {
  // the kind's own lock: a key we do not have
  locked,
  // a signature the clean would break
  signed,
  // bigger than a clean reads
  tooBig,
  // not read through, or a part we do not take
  unreadable,
}

class DocCut {
  final DocOut? out;
  final Set<DocTrace> removed;
  final DocFail? fail;
  const DocCut._(this.out, this.removed, this.fail);
  factory DocCut.ok(DocOut out, Set<DocTrace> removed) =>
      DocCut._(out, removed, null);
  factory DocCut.no(DocFail why) => DocCut._(null, const {}, why);
  bool get ok => out != null;
}

/// a refusal thrown from deep in a cleaner
class DocRefused implements Exception {
  final DocFail why;
  const DocRefused([this.why = DocFail.unreadable]);
  @override
  String toString() => 'refused $why';
}

/// the most a document cleaner reads. audio is walked in place, its sound
/// copied as a range, but an ogg is read page by page
const kDocMostBytes = 200 << 20;
const kOggMostBytes = 200 << 20;

/// zip parts (docx, xlsx, ods...): limits on what is unpacked
const kZipMostEntries = 20000;
const kZipMostPart = 48 << 20;
const kZipMostTotal = 160 << 20;

/// the kind by its first bytes, its name and, for a zip, its entry names.
/// null: not one the lane cleans
DocKind? docKindOf(Uint8List head, String name, {List<String>? zipNames}) {
  final n = name.toLowerCase();
  bool at(int i, String s) {
    if (head.length < i + s.length) return false;
    for (var k = 0; k < s.length; k++) {
      if (head[i + k] != s.codeUnitAt(k)) return false;
    }
    return true;
  }

  if (_pdfStart(head) >= 0) return DocKind.pdf;
  if (at(0, 'PK\x03\x04')) {
    final z = zipNames;
    if (z == null) return null;
    // an app is never a document, whatever else its zip holds
    if (z.contains('AndroidManifest.xml') || z.contains('classes.dex')) {
      return null;
    }
    if (z.isEmpty) {
      // a zip not read through, named as a document: its clean refuses it
      if (RegExp(r'\.(docx|docm|xlsx|xlsm|pptx|pptm)$').hasMatch(n)) {
        return DocKind.ooxml;
      }
      if (RegExp(r'\.(odt|ods|odp|odg)$').hasMatch(n)) return DocKind.odf;
      return null;
    }
    if (at(30, 'mimetype') &&
        at(38, 'application/vnd.oasis.opendocument.') &&
        z.contains('content.xml')) {
      return DocKind.odf;
    }
    if (z.contains('[Content_Types].xml') &&
        (z.contains('word/document.xml') ||
            z.contains('xl/workbook.xml') ||
            z.contains('ppt/presentation.xml'))) {
      return DocKind.ooxml;
    }
    // an office package with no part we clean (binary excel, visio...):
    // its properties name the author all the same
    if (z.contains('[Content_Types].xml') &&
        z.any((e) => e.startsWith('docProps/'))) {
      return DocKind.uncleanable;
    }
    return null;
  }
  if (at(0, 'fLaC')) return DocKind.flac;
  if (at(0, 'OggS')) return DocKind.ogg;
  if (at(0, 'RIFF') && at(8, 'WAVE')) return DocKind.wav;
  if (at(0, 'ID3')) {
    // an id3 tag in front of a flac happens: the walk looks past it
    return n.endsWith('.flac') ? DocKind.flac : DocKind.mpeg;
  }
  final mpegName =
      n.endsWith('.mp3') || n.endsWith('.mp2') || n.endsWith('.aac');
  if (mpegName &&
      head.length > 1 &&
      head[0] == 0xff &&
      head[1] & 0xe0 == 0xe0) {
    return DocKind.mpeg;
  }
  // an mp3 by any name: its frames, one after another. a tag at its end
  // only (id3v1, ape) leaves nothing at the front to tell it by
  if (_mpegFrames(head)) return DocKind.mpeg;
  // an ole file: word, excel and powerpoint before 2007, and any office
  // file with a password. its summary names the author and last editor
  if (head.length >= 8 &&
      head[0] == 0xd0 &&
      head[1] == 0xcf &&
      head[2] == 0x11 &&
      head[3] == 0xe0 &&
      head[4] == 0xa1 &&
      head[5] == 0xb1 &&
      head[6] == 0x1a &&
      head[7] == 0xe1) {
    // outlook mails and windows installers go as they are, nothing asked
    if (n.endsWith('.msg') || n.endsWith('.msi')) return null;
    return DocKind.uncleanable;
  }
  // aiff keeps names, authors and id3 in chunks of its own
  if (at(0, 'FORM') && (at(8, 'AIFF') || at(8, 'AIFC'))) {
    return DocKind.uncleanable;
  }
  return null;
}

const _br1 = [
  32,
  64,
  96,
  128,
  160,
  192,
  224,
  256,
  288,
  320,
  352,
  384,
  416,
  448,
];
const _br12 = [32, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320, 384];
const _br13 = [32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320];
const _br21 = [32, 48, 56, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256];
const _br22 = [8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160];

/// the length of the mpeg audio or adts frame whose header is at [i], or 0
int _frameAt(Uint8List h, int i) {
  if (i + 6 > h.length || h[i] != 0xff || h[i + 1] & 0xe0 != 0xe0) return 0;
  final b1 = h[i + 1], b2 = h[i + 2];
  if (b1 & 0xf6 == 0xf0) {
    // adts (aac): its own length field
    final n = (h[i + 3] & 3) << 11 | h[i + 4] << 3 | h[i + 5] >> 5;
    return n >= 7 ? n : 0;
  }
  final ver = b1 >> 3 & 3, layer = b1 >> 1 & 3;
  final bi = b2 >> 4, si = b2 >> 2 & 3, pad = b2 >> 1 & 1;
  if (ver == 1 || layer == 0 || bi == 0 || bi == 15 || si == 3) return 0;
  final v1 = ver == 3;
  final br =
      (v1
          ? (layer == 3
                ? _br1
                : layer == 2
                ? _br12
                : _br13)
          : (layer == 3 ? _br21 : _br22))[bi - 1] *
      1000;
  final sr = const [44100, 48000, 32000][si] >> (v1 ? 0 : (ver == 2 ? 1 : 2));
  if (layer == 3) return (12 * br ~/ sr + pad) * 4;
  if (layer == 1 && !v1) return 72 * br ~/ sr + pad;
  return 144 * br ~/ sr + pad;
}

/// frames that follow one another from the start: three, or two when the
/// third starts past what was read
bool _mpegFrames(Uint8List h) {
  var at = 0, n = 0;
  while (n < 3) {
    final len = _frameAt(h, at);
    if (len == 0) return n >= 2 && at + 6 > h.length;
    n++;
    at += len;
  }
  return true;
}

int _pdfStart(Uint8List head) {
  // readers take a pdf whose header is in the first kilobyte
  final end = head.length < 1024 ? head.length : 1024;
  for (var i = 0; i + 5 <= end; i++) {
    if (head[i] == 0x25 &&
        head[i + 1] == 0x50 &&
        head[i + 2] == 0x44 &&
        head[i + 3] == 0x46 &&
        head[i + 4] == 0x2d) {
      return i;
    }
  }
  return -1;
}

typedef DocCleanFn = DocCut Function(ByteSource src);

/// a source that reads its whole file into memory, refused above [most]
Uint8List readAllOf(ByteSource src, int most) {
  if (src.length > most) throw const DocRefused(DocFail.tooBig);
  return src.read(0, src.length);
}
