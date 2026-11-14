// SPDX-License-Identifier: GPL-3.0-or-later
// the document and audio kinds the send lane cleans, what a clean takes off
// and why one can be refused. one cleaner per kind behind one call
// (cleanDoc), bytes in and pieces out, so the lot can move into the parse
// helper without a change here
import 'dart:typed_data';

import '../meta/byte_source.dart';
import 'doc_out.dart';

enum DocKind { pdf, ooxml, odf, mpeg, flac, ogg, wav }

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
  return null;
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
