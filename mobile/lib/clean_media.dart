// SPDX-License-Identifier: GPL-3.0-or-later
// the one cleaner every lane that sends or saves a file goes through: a
// picture or a video, told by its bytes (a video by its name too), cleaned
// in place on our own copy and then read again. what still reads as
// anything is refused, never passed on half clean. anything else is not
// media and is left exactly as it is. a send or a note (copyForSend) draws
// a picture the cleaner refuses again as a clean jpeg. a send also cleans
// documents and songs (doc_clean/). a picture that cannot be drawn, and a
// document or a song that cannot be cleaned, do not go unless the user
// says they may, as they are
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'doc_clean/doc_clean.dart';
import 'file_kind.dart' show bytesSayIsoAudio, bytesSayIsoVideo;
import 'image_strip.dart';
import 'meta/file_source.dart';
import 'meta/meta_reader.dart';
import 'mp4_strip.dart';
import 'shred.dart';
import 'desktop/desktop_mode.dart' show onDesktop, runIsolated;
import 'desktop/sealed_io.dart' show runSealedFor;
import 'picture_convert.dart' show cleanJpegOf, kConvertMost, kDeskConvertMost;

enum MediaClean { clean, notMedia, refused }

class MediaCleaned {
  final MediaClean how;

  /// a video, for the line a refusal shows
  final bool video;

  /// refused because the disk stopped it (full, gone), not for what the
  /// file holds: such a file never goes as it is
  final bool io;

  /// a document or a song, cleaned or refused
  final bool doc;

  /// what came off a document or a song
  final Set<DocTrace> removed;

  /// why a document or a song was refused
  final DocFail? fail;
  const MediaCleaned(
    this.how, {
    this.video = false,
    this.io = false,
    this.doc = false,
    this.removed = const {},
    this.fail,
  });
}

/// cleans [path] in place, off the ui thread. [name] is what the file was
/// called; a [raw] picture is never walked as a video. [docs]: documents
/// and songs too, as a send cleans them
Future<MediaCleaned> cleanMediaFile(
  String path, {
  String name = '',
  bool raw = false,
  bool docs = false,
}) async {
  final MediaCleaned media;
  try {
    media = await runIsolated(
      () => cleanMediaFileHere(path, name: name, raw: raw),
    );
  } catch (_) {
    return MediaCleaned(MediaClean.refused, video: videoNameNeedsStrip(name));
  }
  if (!docs || raw || media.how != MediaClean.notMedia) return media;
  // a document or a song in an isolate of its own, killed past its time:
  // a crafted file must not keep the send (and a core) busy for hours
  try {
    final limit = docCleanLimit(await File(path).length());
    return await runSealedFor(_docJob(path, name), limit);
  } catch (_) {
    // past its time, or the isolate died (out of memory on a big pdf): it
    // was on its way to the document cleaner, so it is asked about as a
    // document, never with a photo's words
    return const MediaCleaned(MediaClean.refused, doc: true);
  }
}

// made here: a closure takes its maker's whole context to the isolate
Future<MediaCleaned> Function() _docJob(String path, String name) =>
    () => cleanDocHere(path, name);

/// how long a document or a song may take to clean: 20 s, and a second
/// more for each MB. past it the clean is refused and the user asked
@visibleForTesting
Duration Function(int bytes) docCleanLimit = (bytes) =>
    Duration(seconds: 20 + (bytes >> 20));

/// the document and song part of a clean, as cleanMediaFileHere does it
/// with docs, for a file that is no picture or video. never throws
Future<MediaCleaned> cleanDocHere(String path, String name) async {
  try {
    return await _docPart(path, name);
  } on FileSystemException {
    return const MediaCleaned(MediaClean.refused, io: true, doc: true);
  } catch (_) {
    return const MediaCleaned(MediaClean.refused, doc: true);
  }
}

/// never throws: a disk that fills while zeroing, or anything else that
/// stops the clean half way, is a refusal, and the caller shreds the copy
Future<MediaCleaned> cleanMediaFileHere(
  String path, {
  String name = '',
  bool raw = false,
  bool docs = false,
}) async {
  try {
    return await _clean(path, name, raw, docs);
  } on FileSystemException {
    return MediaCleaned(
      MediaClean.refused,
      video: videoNameNeedsStrip(name),
      io: true,
    );
  } catch (_) {
    return MediaCleaned(MediaClean.refused, video: videoNameNeedsStrip(name));
  }
}

Future<MediaCleaned> _clean(
  String path,
  String name,
  bool raw,
  bool docs,
) async {
  if (!raw && (videoNameNeedsStrip(name) || await bytesSayIsoVideo(path))) {
    final ok = stripMp4Sync(path) == true && mp4MetadataCountSync(path) == 0;
    return MediaCleaned(
      ok ? MediaClean.clean : MediaClean.refused,
      video: true,
    );
  }
  if (docs && !raw && await bytesSayIsoAudio(path)) return _docPart(path, name);
  final ok = await stripPictureFile(path);
  if (ok == null) return const MediaCleaned(MediaClean.refused);
  if (!ok) {
    return docs
        ? _docPart(path, name)
        : const MediaCleaned(MediaClean.notMedia);
  }
  return MediaCleaned(readsClean(path) ? MediaClean.clean : MediaClean.refused);
}

Future<MediaCleaned> _docPart(String path, String name) async {
  if (await bytesSayIsoAudio(path)) {
    // an m4a is an mp4 with sound alone: the video cleaner walks it
    final had = mp4MetadataCountSync(path);
    final ok = stripMp4Sync(path) == true && mp4MetadataCountSync(path) == 0;
    return MediaCleaned(
      ok ? MediaClean.clean : MediaClean.refused,
      doc: true,
      removed: ok && had != null && had > 0 ? const {DocTrace.tags} : const {},
    );
  }
  return _doc(path, name);
}

MediaCleaned _doc(String path, String name) {
  final kind = docKindOfFile(path, name);
  if (kind == null) return const MediaCleaned(MediaClean.notMedia);
  final done = cleanDocFileSync(path, kind);
  return MediaCleaned(
    done.ok ? MediaClean.clean : MediaClean.refused,
    doc: true,
    removed: done.removed,
    fail: done.fail,
  );
}

/// true when the reader finds nothing beside the picture or video in [path]
bool readsClean(String path) {
  final src = FileSource.open(path);
  try {
    return readMetaStrict(src).status == MetaStatus.nothing;
  } catch (_) {
    return false;
  } finally {
    src.close();
  }
}

/// the folder in the cache that clean copies for a save or a send are made
/// in, swept at every start
const kSaveCopies = 'save_clean';

/// what a save hands out for [path]: a clean copy made under [cache], the
/// file itself when it is not a picture or a video, or null when it is one
/// and cannot be cleaned. the caller shreds [copy] once the save is done
Future<({String? path, String? copy})> cleanedForSave(
  String path,
  String? name,
  Directory cache,
) async {
  final dir = Directory('${cache.path}/$kSaveCopies/${_leaf()}');
  final copy = '${dir.path}/${_safe(name)}';
  try {
    await dir.create(recursive: true);
    await File(path).copy(copy);
    final done = await cleanMediaFile(copy, name: name ?? '');
    switch (done.how) {
      case MediaClean.clean:
        return (path: copy, copy: dir.path);
      case MediaClean.notMedia:
        await shredTree(dir.path);
        return (path: path, copy: null);
      case MediaClean.refused:
        await shredTree(dir.path);
        return (path: null, copy: null);
    }
  } catch (_) {
    // whatever stopped it, the copy does not stay behind
    try {
      await shredTree(dir.path);
    } catch (_) {}
    return (path: null, copy: null);
  }
}

final _rnd = Random.secure();

String _leaf() => [
  for (var i = 0; i < 8; i++)
    _rnd.nextInt(256).toRadixString(16).padLeft(2, '0'),
].join();

String _safe(String? name) {
  final n = (name ?? '').replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
  return n.isEmpty ? 'file' : n;
}

/// [src] copied to [dest] clean. the copy is made and cleaned in a private
/// folder under [cache] (the app's cache when null), and only a clean one,
/// or one that is no media, is moved to [dest]. any error on the way shreds
/// what was made and is a refusal, so the media folder never holds a copy
/// that was not cleaned. [copier] stands in for the copy in tests
Future<MediaCleaned> copyClean(
  String src,
  String dest, {
  String name = '',
  bool raw = false,
  bool docs = false,
  Directory? cache,
  @visibleForTesting Future<void> Function(String from, String to)? copier,
}) async {
  Directory? dir;
  var moved = false;
  final MediaCleaned done;
  try {
    final root = cache ?? await getTemporaryDirectory();
    dir = Directory('${root.path}/$kSaveCopies/${_leaf()}');
    final part = '${dir.path}/${_safe(name)}';
    await dir.create(recursive: true);
    await (copier ?? (a, b) => File(a).copy(b))(src, part);
    done = await cleanMediaFile(part, name: name, raw: raw, docs: docs);
    if (done.how == MediaClean.refused) {
      await shredTree(dir.path);
      return done;
    }
    moved = true;
    try {
      await File(part).rename(dest);
    } on FileSystemException {
      // another file system: copied over, then the private copy goes
      await File(part).copy(dest);
    }
  } catch (_) {
    try {
      if (dir != null) await shredTree(dir.path);
      if (moved && await File(dest).exists()) await shredFile(dest);
    } catch (_) {}
    return MediaCleaned(
      MediaClean.refused,
      video: videoNameNeedsStrip(name),
      io: true,
    );
  }
  // what is left in there is clean, and the start sweep takes it if this fails
  try {
    await shredTree(dir.path);
  } catch (_) {}
  return done;
}

/// a file made ready to send or keep: its copy at [path] under [name], or
/// no path when it cannot go (a video the cleaner refuses, a read that
/// fails; [video] says which). [doc]: a document or a song that could not
/// be cleaned, [photo]: a picture that could be neither cleaned nor drawn;
/// either goes only when the user says so (asItIs). [removed]: what came
/// off a document or a song, [fail] why one could not be cleaned
typedef ReadyCopy = ({
  String? path,
  String name,
  bool video,
  bool doc,
  bool photo,
  Set<DocTrace> removed,
  DocFail? fail,
});

extension ReadyCopyAsk on ReadyCopy {
  /// not made, but it may go as it is if the user says so
  bool get asks => path == null && (doc || photo);
}

ReadyCopy _ready(
  String? path,
  String name, {
  bool video = false,
  bool doc = false,
  bool photo = false,
  Set<DocTrace> removed = const {},
  DocFail? fail,
}) => (
  path: path,
  name: name,
  video: video,
  doc: doc,
  photo: photo,
  removed: removed,
  fail: fail,
);

/// [src] copied to [dest] for a send or a note, under [name]. media is
/// cleaned on our copy (copyClean). a picture the cleaner cannot clean, a
/// [raw] one first of all, is drawn again as a clean jpeg (cleanJpegOf)
/// and goes as a .jpg. a video that cannot be cleaned does not go. a
/// document or a song is cleaned too. a picture that cannot be drawn, and
/// a document or a song that cannot be cleaned, do not go unless [asItIs]:
/// the user chose to send it unchanged
Future<ReadyCopy> copyForSend(
  String src,
  String dest, {
  required String name,
  bool raw = false,
  bool asItIs = false,
  Directory? cache,
}) async {
  var io = false;
  if (asItIs) return _plainCopy(src, dest, name);
  if (!raw) {
    final done = await copyClean(
      src,
      dest,
      name: name,
      docs: true,
      cache: cache,
    );
    if (done.how != MediaClean.refused) {
      return _ready(dest, name, doc: done.doc, removed: done.removed);
    }
    if (done.video) return _ready(null, name, video: true);
    // a disk that stopped the clean is said as such, not asked about
    if (done.doc) return _ready(null, name, doc: !done.io, fail: done.fail);
    io = done.io;
  }
  final jpeg = await _drawnClean(src);
  if (jpeg != null) {
    final to = p.setExtension(dest, '.jpg');
    try {
      await File(to).writeAsBytes(jpeg, flush: true);
      return _ready(to, p.setExtension(name, '.jpg'));
    } catch (_) {
      try {
        await shredFile(to);
      } catch (_) {}
    }
  }
  // a raw one the cleaner may still clean. one it does not know would go
  // with all it holds: asked about, like any picture it cannot clean
  if (raw) {
    final done = await copyClean(
      src,
      dest,
      name: name,
      raw: true,
      cache: cache,
    );
    if (done.how == MediaClean.clean) return _ready(dest, name);
    if (done.how == MediaClean.notMedia) {
      try {
        await shredFile(dest);
      } catch (_) {
        return _ready(null, name);
      }
    }
    io = done.io;
  }
  // a clean the disk stopped is no picture the cleaner cannot read: it
  // would go with all it holds
  if (io) return _ready(null, name);
  return _ready(null, name, photo: true);
}

Future<ReadyCopy> _plainCopy(String src, String dest, String name) async {
  try {
    await File(src).copy(dest);
    return _ready(dest, name);
  } catch (_) {
    try {
      await shredFile(dest);
    } catch (_) {}
    return _ready(null, name);
  }
}

// the picture at [path] as a clean jpeg; null where it cannot be drawn
Future<Uint8List?> _drawnClean(String path) async {
  try {
    final f = File(path);
    if (await f.length() > (onDesktop ? kDeskConvertMost : kConvertMost)) {
      return null;
    }
    return await cleanJpegOf(await f.readAsBytes());
  } catch (_) {
    return null;
  }
}

/// [bytes] written to [f] as a copy made ready to send. a write that fails,
/// a full phone say, leaves no part of it behind and says false
Future<bool> writeMadeCopy(File f, Uint8List bytes) async {
  try {
    await f.writeAsBytes(bytes, flush: true);
    return true;
  } catch (_) {
    try {
      if (await f.exists()) await shredFile(f.path);
    } catch (_) {}
    return false;
  }
}
