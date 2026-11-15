// SPDX-License-Identifier: GPL-3.0-or-later
// the document and audio cleaner on real files: office files written by
// word, excel, powerpoint and libreoffice, pdfs from real apps, songs and
// recordings. the files live outside the repo ($KRYFO_CORPUS/doc-corpus,
// private); unset, this skips. each one must clean and read clean after,
// or be one of the refusals listed below
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/clean_media.dart' show copyForSend, ReadyCopyAsk;
import 'package:kryfo/doc_clean/doc_clean.dart';
import 'package:kryfo/meta/byte_source.dart';
import 'package:kryfo/mp4_strip.dart';

// a refusal is right for these, and only these: broken on purpose
// (mutagen's and pdf.js's bug files)
const _refusedOk = <String, DocFail>{
  'ooming-header.flac': DocFail.unreadable,
  '106-short-picture-block-size.flac': DocFail.unreadable,
  'pdfjs-bug1020226.pdf': DocFail.unreadable,
};

void main() {
  final root = Platform.environment['KRYFO_CORPUS'];
  final dir = root == null ? null : Directory('$root/doc-corpus');
  final out = Platform.environment['KRYFO_DOC_OUT'];
  test(
    'every real document and song cleans and reads clean after',
    () {
      final lines = <String>[];
      var cleaned = 0;
      for (final f in dir!.listSync(recursive: true).whereType<File>()) {
        final name = f.uri.pathSegments.last;
        final bytes = f.readAsBytesSync();
        final src = MemorySource(bytes);
        final kind = docKindOfSource(src, name);
        if (kind == null) {
          if (RegExp(r'\.(m4a|m4b)$').hasMatch(name)) {
            // an m4a goes through the video cleaner (clean_media.dart)
            final t = File('${Directory.systemTemp.path}/m4a_$name')
              ..writeAsBytesSync(bytes);
            final had = mp4MetadataCountSync(t.path);
            final ok =
                stripMp4Sync(t.path) == true &&
                mp4MetadataCountSync(t.path) == 0;
            lines.add('${ok ? 'ok   ' : 'no    '}$name m4a had=$had');
            if (out != null && ok) t.copySync('$out/$name');
            t.deleteSync();
            continue;
          }
          lines.add('skip  $name');
          continue;
        }
        final cut = cleanDoc(kind, src);
        if (!cut.ok) {
          lines.add('no    $name ${kind.name} ${cut.fail?.name}');
          final want = _refusedOk[name];
          expect(
            want == cut.fail,
            isTrue,
            reason: '$name refused: ${cut.fail}',
          );
          continue;
        }
        final clean = cut.out!.toBytes(src);
        final reads = docReadsClean(kind, src, clean);
        lines.add(
          '${reads ? 'ok   ' : 'DIRTY'} $name ${kind.name} '
          '${bytes.length}->${clean.length} '
          '${cut.removed.map((t) => t.name).join(',')}',
        );
        if (out != null) {
          File('$out/$name').writeAsBytesSync(clean);
        }
        if (reads) cleaned++;
      }
      // ignore: avoid_print
      print(lines.join('\n'));
      expect(lines.where((l) => l.startsWith('DIRTY')), isEmpty);
      expect(cleaned, greaterThan(0));
    },
    skip: dir == null || !dir.existsSync() ? 'no corpus' : false,
    timeout: const Timeout(Duration(minutes: 5)),
  );

  test(
    'a song in an mp4 goes through the whole send lane clean',
    () async {
      final tmp = Directory.systemTemp.createTempSync('m4a');
      try {
        for (final f in dir!.listSync(recursive: true).whereType<File>()) {
          final name = f.uri.pathSegments.last;
          if (!RegExp(r'\.(m4a|m4b)$').hasMatch(name)) continue;
          final r = await copyForSend(
            f.path,
            '${tmp.path}/out',
            name: name,
            cache: tmp,
          );
          if (r.path == null) {
            // one the mp4 walk cannot take (nero chapters) never goes
            // unclean: asked about, or refused as a video
            expect(r.asks || r.video, isTrue, reason: name);
            continue;
          }
          // one with a plain iso brand is walked as a video: clean all the same
          expect(mp4MetadataCountSync(r.path!), 0, reason: name);
          File(r.path!).deleteSync();
        }
      } finally {
        tmp.deleteSync(recursive: true);
      }
    },
    skip: dir == null || !dir.existsSync() ? 'no corpus' : false,
  );
}
