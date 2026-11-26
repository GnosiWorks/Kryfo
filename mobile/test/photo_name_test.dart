// SPDX-License-Identifier: GPL-3.0-or-later
// a photo or a video in a chat is the picture alone, said as a photo or a
// video; a document keeps its name. dark and light pixel for pixel
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/file_kind.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/media_bubbles.dart';
import 'package:kryfo/widgets/preview_bleed.dart';
import 'package:kryfo/widgets/video_bubble.dart';

import 'narrow_settings.dart' show loadAppFonts;

const _photo = 'photo_3d66aa9e.jpg';
const _doc = 'Lease-draft.docx';

void main() {
  setUpAll(loadAppFonts);
  late Directory tmp;
  setUp(() => tmp = Directory.systemTemp.createTempSync('photo_name'));
  tearDown(() => tmp.deleteSync(recursive: true));

  File photo(String leaf) =>
      File('test/fixtures/photo_512.jpg').copySync('${tmp.path}/$leaf');
  File doc() =>
      File('${tmp.path}/doc')..writeAsBytesSync(List.filled(48 * 1024, 7));

  Widget bubble(bool out, Widget child) => Align(
    alignment: out
        ? AlignmentDirectional.centerEnd
        : AlignmentDirectional.centerStart,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: BubbleWidth(
        file: true,
        top: true,
        side: 14,
        above: 10,
        ground: out ? HaloColors.amber : HaloColors.bubbleIn,
        pad: const EdgeInsets.fromLTRB(14, 10, 14, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            child,
            const SizedBox(height: 4),
            Text(
              '10:42',
              style: HaloType.mono(
                size: 10,
                color: out ? HaloColors.onAmber : HaloColors.text,
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> show(WidgetTester t, List<Widget> rows) async {
    await t.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildHaloTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (ctx, child) => MediaQuery(
          data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: Scaffold(
          backgroundColor: HaloColors.ink,
          body: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: rows,
          ),
        ),
      ),
    );
    for (var i = 0; i < 120; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await t.pump();
    }
    await t.pump(const Duration(milliseconds: 500));
  }

  testWidgets('a photo shows no file name, a document does', (t) async {
    final sem = t.ensureSemantics();
    final p = photo('a');
    final d = doc();
    await t.runAsync(() async {
      await readFileFacts(p.path, _photo);
      await readFileFacts(d.path, _doc);
    });
    await show(t, [
      bubble(false, fileCard(p.path, _photo, false)),
      bubble(true, fileCard(d.path, _doc, true)),
    ]);
    expect(t.takeException(), isNull);
    // the picture framed, not the card a picture that will not draw becomes
    expect(find.byType(Image), findsWidgets);
    expect(find.byType(FileCard), findsOneWidget);
    expect(find.textContaining('photo_3d66aa9e'), findsNothing);
    // said as a photo (the time under it is read after it)
    expect(
      find.bySemanticsLabel(RegExp('^${l10n.appPhoto}\\b')),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel(RegExp('photo_3d66aa9e')), findsNothing);
    // a document keeps its name, seen and read out
    expect(find.text('Lease-draft'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('^Lease-draft\\.docx')),
      findsOneWidget,
    );
    sem.dispose();
  });

  testWidgets('a video is said as a video, never by its name', (t) async {
    final sem = t.ensureSemantics();
    final v = File('${tmp.path}/v')..writeAsBytesSync([0, 0, 0, 24]);
    await show(t, [
      bubble(
        false,
        VideoBubble(
          path: v.path,
          fileName: 'video_77aa01.mp4',
          width: 240,
          onOpen: () {},
        ),
      ),
    ]);
    // its size and length are read off the file: waited for, not timed
    final until = DateTime.now().add(const Duration(seconds: 60));
    while (find.text('…').evaluate().isNotEmpty &&
        DateTime.now().isBefore(until)) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await t.pump();
    }
    expect(find.text('…'), findsNothing);
    expect(t.takeException(), isNull);
    // no frame grabber (a computer answers no frame): a clean card that
    // still says it is a video, with its size
    final tag = find.descendant(
      of: find.byType(VideoBubble),
      matching: find.textContaining(l10n.videoBubbleVideo),
    );
    expect(tag, findsOneWidget);
    expect(find.textContaining('video_77aa01'), findsNothing);
    expect(
      find.bySemanticsLabel(RegExp('^${l10n.videoBubbleVideo}')),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel(RegExp('video_77aa01')), findsNothing);
    sem.dispose();
  });

  for (final (name, light) in [('dark', false), ('light', true)]) {
    testWidgets('photo and document bubbles, $name', (t) async {
      t.view.physicalSize = const Size(390, 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      HaloColors.setLight(light);
      addTearDown(() => HaloColors.setLight(false));
      final a = photo('a');
      final b = photo('b');
      final d = doc();
      await t.runAsync(() async {
        await readFileFacts(a.path, _photo);
        await readFileFacts(b.path, 'photo_91c0be42.jpg');
        await readFileFacts(d.path, _doc);
      });
      await show(t, [
        bubble(false, fileCard(a.path, _photo, false)),
        bubble(true, fileCard(b.path, 'photo_91c0be42.jpg', true)),
        bubble(false, fileCard(d.path, _doc, false)),
      ]);
      expect(t.takeException(), isNull);
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/photo_name_$name.png'),
      );
    });
  }
}
