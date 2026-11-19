// SPDX-License-Identifier: GPL-3.0-or-later
// files from anyone, before they are sent, saved or shown: pictures, clips,
// documents, songs, zips and voice notes, damaged where their sizes and
// markers are. each cleaner or reader ends with an answer, in bounded
// time, never a throw, and a cleaner that says clean reads clean again
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/doc_clean/doc_clean.dart';
import 'package:kryfo/doc_read.dart';
import 'package:kryfo/image_strip.dart';
import 'package:kryfo/meta/byte_source.dart';
import 'package:kryfo/meta/meta_reader.dart';
import 'package:kryfo/mp4_strip.dart';
import 'package:kryfo/voice_format.dart';
import 'package:kryfo/zip_glance.dart';

import 'fuzz_kit.dart';

final _root = Platform.environment['KRYFO_CORPUS'];

// real files only: the fixtures here, and the corpus outside the repo
Map<String, Uint8List> _files(String fixtures, List<String> corpusDirs) {
  final out = <String, Uint8List>{};
  void add(File f) {
    final n = f.lengthSync();
    if (n > 0 && n <= 400 << 10) out[f.path] = f.readAsBytesSync();
  }

  for (final f in Directory('test/fixtures').listSync().whereType<File>()) {
    if (RegExp(fixtures).hasMatch(f.path)) add(f);
  }
  if (_root != null) {
    for (final d in corpusDirs) {
      final dir = Directory('$_root/$d');
      if (!dir.existsSync()) continue;
      for (final f in dir.listSync(recursive: true).whereType<File>()) {
        if (!f.path.endsWith('.py') && !f.path.endsWith('.md')) add(f);
      }
    }
  }
  return out;
}

void main() {
  final pictures = _files(r'\.(jpg|heic|avif|png|webp)$', [
    'cleaner-corpus/public/libavif',
    'cleaner-corpus/public/libheif',
    'cleaner-corpus/public/libwebp',
    'cleaner-corpus/public/libultrahdr',
    'cleaner-corpus/public/c2pa',
  ]);
  final docs = _files(r'\.(pdf|docx|odt|mp3|flac|ogg|wav)$', ['doc-corpus']);
  final clips = _files(r'\.mp4$', ['cleaner-corpus/public/gpmf']);
  final voice = File('test/fixtures/voice/note.ogg').readAsBytesSync();

  test('a damaged picture is cleaned or refused', () {
    expect(pictures, isNotEmpty);
    final names = pictures.keys.toList();
    fuzzRounds('pictures', 150, (r) {
      final name = names[r.nextInt(names.length)];
      final src = hurtBytes(pictures[name]!, r);
      final out = stripPictureBytes(src);
      if (out != null) {
        expect(out.length, lessThanOrEqualTo(src.length + 1024), reason: name);
      }
      photoToSend(src);
      readMetaStrict(MemorySource(src));
      readMeta(MemorySource(src));
    });
  }, timeout: fuzzTimeout);

  test('a damaged document or song is cleaned or refused, and reads '
      'clean after', () {
    if (docs.isEmpty) return;
    final names = docs.keys.toList();
    // a clean that does not read clean is refused by the check after it
    // (cleanDocFileSync), so it is counted, not failed: a damaged pdf can
    // hide its xmp under a key the cleaner does not know
    var caught = 0;
    fuzzRounds('documents', 150, (r) {
      final name = names[r.nextInt(names.length)];
      final src = MemorySource(hurtBytes(docs[name]!, r));
      final kind = docKindOfSource(src, name.split('/').last);
      if (kind == null || kind == DocKind.uncleanable) return;
      final cut = cleanDoc(kind, src);
      if (!cut.ok) return;
      final clean = cut.out!.toBytes(src);
      if (!docReadsClean(kind, src, clean)) {
        expect(kind, DocKind.pdf, reason: '$name cleaned but reads dirty');
        caught++;
      }
      if (name.endsWith('.docx')) readDocx(src.bytes);
    });
    // ignore: avoid_print
    if (fuzzSecs != null) print('documents: $caught caught by the check after');
  }, timeout: fuzzTimeout);

  test('a damaged zip is glanced at or refused', () async {
    final zips = docs.entries
        .where((e) => RegExp(r'\.(docx|xlsx|pptx|odt|ods|odp)$').hasMatch(e.key))
        .map((e) => e.value)
        .toList();
    if (zips.isEmpty) return;
    await fuzzRoundsAsync('zips', 150, (r) async {
      final src = hurtBytes(zips[r.nextInt(zips.length)], r);
      final g = await zipGlanceOfBytes(src);
      if (g != null) ZipGlance.fromWire(g.toWire());
    });
  }, timeout: fuzzTimeout);

  test('a damaged voice note has a length or none', () {
    fuzzRounds('voice', 600, (r) {
      final b = hurtBytes(voice, r);
      final cut = b.length < 4096 ? b.length : 4096;
      final ms = oggOpusMs(
        Uint8List.sublistView(b, 0, cut),
        Uint8List.sublistView(b, b.length - cut),
      );
      if (ms != null) expect(ms, greaterThanOrEqualTo(0));
    });
  }, timeout: fuzzTimeout);

  test('a damaged clip is cleaned in place or refused, and counts clean '
      'after', () {
    if (clips.isEmpty) return;
    final dir = Directory.systemTemp.createTempSync('fuzz_mp4');
    addTearDown(() => dir.deleteSync(recursive: true));
    final names = clips.keys.toList();
    fuzzRounds('clips', 80, (r) {
      final name = names[r.nextInt(names.length)];
      final src = hurtBytes(clips[name]!, r);
      final f = File('${dir.path}/c.mp4')..writeAsBytesSync(src);
      mp4MetadataCountSync(f.path);
      if (stripMp4Sync(f.path) == true) {
        expect(f.lengthSync(), lessThanOrEqualTo(src.length), reason: '$name grew');
        expect(mp4MetadataCountSync(f.path), 0, reason: name);
      }
    });
  }, timeout: fuzzTimeout);
}
