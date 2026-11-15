// SPDX-License-Identifier: GPL-3.0-or-later
// documents and audio on the send lane: the kind told by the bytes, the
// cleaner for it run on our own copy, and its answer checked by reading the
// clean file again. a clean that fails, or a file that still reads as
// anything after, is refused: the caller asks before it goes as it is
import 'dart:io';
import 'dart:typed_data';

import '../meta/byte_source.dart';
import '../meta/file_source.dart';
import 'audio_clean.dart';
import 'doc_kinds.dart';
import 'office_clean.dart';
import 'pdf_clean.dart';
import 'zip_pack.dart';

export 'doc_kinds.dart' show DocKind, DocTrace, DocFail, docKindOf;

/// the one entry for every kind: bytes in, pieces out. pure, so it can run
/// in an isolate here and in the parse helper later
DocCut cleanDoc(DocKind kind, ByteSource src) => switch (kind) {
  DocKind.pdf => cleanPdf(src),
  DocKind.ooxml => cleanOoxml(src),
  DocKind.odf => cleanOdf(src),
  DocKind.mpeg => cleanMpeg(src),
  DocKind.flac => cleanFlac(src),
  DocKind.ogg => cleanOgg(src),
  DocKind.wav => cleanWav(src),
  DocKind.uncleanable => DocCut.no(DocFail.unreadable),
};

/// the kind of what [src] holds, by its first bytes and, for a zip, the
/// names in its directory. null: not a kind this lane cleans
DocKind? docKindOfSource(ByteSource src, String name) {
  if (src.length < 4) return null;
  final head = src.read(0, src.length < 4096 ? src.length : 4096);
  List<String>? names;
  if (head[0] == 0x50 && head[1] == 0x4b) {
    try {
      names = [for (final e in ZipIn.open(src).entries) e.name];
    } catch (_) {
      // a zip we cannot read through: the cleaner would refuse it too
      names = const [];
    }
  }
  return docKindOf(head, name, zipNames: names);
}

/// [path]'s kind, or null
DocKind? docKindOfFile(String path, String name) {
  final s = FileSource.open(path);
  try {
    return docKindOfSource(s, name);
  } catch (_) {
    return null;
  } finally {
    s.close();
  }
}

/// [cut]'s file read again: it must clean to nothing more, and a pdf must
/// keep its pages. [before] is the file as it was
bool docReadsClean(DocKind kind, ByteSource before, Uint8List after) {
  try {
    if (kind == DocKind.pdf) {
      final was = pdfPageCount(before.read(0, before.length));
      final now = pdfPageCount(after);
      return was != null && now == was && !pdfHasMeta(after);
    }
    final again = cleanDoc(kind, MemorySource(after));
    return again.ok && again.removed.isEmpty;
  } catch (_) {
    return false;
  }
}

class DocCleaned {
  final bool ok;
  final Set<DocTrace> removed;
  final DocFail? fail;
  const DocCleaned(this.ok, this.removed, this.fail);
}

/// the most a clean that is checked in memory may be: above it the check
/// reads the written file instead
const _checkInMemory = 64 << 20;

/// [path] cleaned in place as [kind]: the clean file is written next to
/// it, checked, and moved over it. runs where it is called (an isolate)
DocCleaned cleanDocFileSync(String path, DocKind kind) {
  final tmp = '$path.clean';
  FileSource? src;
  try {
    src = FileSource.open(path);
    final cut = cleanDoc(kind, src);
    final out = cut.out;
    if (out == null) return DocCleaned(false, const {}, cut.fail);
    final raf = File(tmp).openSync(mode: FileMode.write);
    try {
      out.writeTo(src, raf);
      raf.flushSync();
    } finally {
      raf.closeSync();
    }
    final Uint8List written;
    if (out.length <= _checkInMemory || kind == DocKind.pdf) {
      written = File(tmp).readAsBytesSync();
    } else {
      written = Uint8List(0);
    }
    final ok = written.isNotEmpty
        ? docReadsClean(kind, src, written)
        : _readsCleanOnDisk(kind, tmp);
    src.close();
    src = null;
    if (!ok) {
      _gone(tmp);
      return const DocCleaned(false, {}, DocFail.unreadable);
    }
    File(tmp).renameSync(path);
    return DocCleaned(true, cut.removed, null);
  } on FileSystemException {
    _gone(tmp);
    rethrow;
  } catch (_) {
    _gone(tmp);
    return const DocCleaned(false, {}, DocFail.unreadable);
  } finally {
    src?.close();
  }
}

bool _readsCleanOnDisk(DocKind kind, String path) {
  final s = FileSource.open(path);
  try {
    final again = cleanDoc(kind, s);
    return again.ok && again.removed.isEmpty;
  } catch (_) {
    return false;
  } finally {
    s.close();
  }
}

void _gone(String p) {
  try {
    final f = File(p);
    if (f.existsSync()) f.deleteSync();
  } catch (_) {}
}
