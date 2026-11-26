// SPDX-License-Identifier: GPL-3.0-or-later
// the second way to pick photos, the phone's own gallery app, and the line
// a pick says when the photo is not on the phone yet: a pick back with
// nothing, unreadable, or still not back well after the app is in front
// again. backing out of the gallery app says nothing, and the sheet is
// never left waiting
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:kryfo/gallery_pick.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_guard.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/recent_files.dart';
import 'package:kryfo/widgets/send_sheet.dart';

import 'source_body.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late int said;

  setUp(() {
    lockState.openForTest(enabled: true);
    lockState.inDecoy = false;
    lockState.inVault = false;
    said = 0;
    sayNotOnPhone = () => said++;
  });

  group('the not on the phone line', () {
    test('says nothing came, and where a cloud photo opens', () {
      final en = lookupAppLocalizations(const Locale('en'));
      expect(
        en.pickNotOnPhone,
        "No photo came through. If it's only in the cloud, open it in "
        'Google Photos first.',
      );
      for (final l in AppLocalizations.supportedLocales) {
        final s = lookupAppLocalizations(l).pickNotOnPhone;
        expect(s.trim(), isNotEmpty, reason: '$l');
        if (l.languageCode != 'en') expect(s, isNot(en.pickNotOnPhone));
      }
    });
  });

  group('the gallery app answer', () {
    test('read from the platform', () {
      final a = galleryAnswerOf({
        'state': 'picked',
        'paths': ['/c/u/a.jpg', '', 3, '/c/u/b.jpg'],
        'missed': 1,
      });
      expect(a.end, GalleryEnd.picked);
      expect(a.paths, ['/c/u/a.jpg', '/c/u/b.jpg']);
      expect(a.missed, 1);
      expect(galleryAnswerOf({'state': 'cancelled'}).end, GalleryEnd.cancelled);
      expect(galleryAnswerOf(null).end, GalleryEnd.unreadable);
      expect(galleryAnswerOf({'state': 'odd'}).end, GalleryEnd.unreadable);
    });

    test('the line is owed for what did not read, never for a back out', () {
      expect(const GalleryAnswer(GalleryEnd.cancelled).saysNotOnPhone, false);
      expect(const GalleryAnswer(GalleryEnd.unreadable).saysNotOnPhone, true);
      expect(
        const GalleryAnswer(GalleryEnd.picked, paths: ['/a']).saysNotOnPhone,
        false,
      );
      expect(
        const GalleryAnswer(
          GalleryEnd.picked,
          paths: ['/a'],
          missed: 1,
        ).saysNotOnPhone,
        true,
      );
      expect(const GalleryAnswer(GalleryEnd.picked).saysNotOnPhone, true);
    });

    test('a channel that throws is unreadable, not a hang', () async {
      final a = await openPhoneGallery(
        ask: () async => throw PlatformException(code: 'x'),
      );
      expect(a.end, GalleryEnd.unreadable);
    });
  });

  group('pickWithin', () {
    test('an answer in time is the answer', () async {
      final late = <int>[];
      final r = await pickWithin<int>(
        Future.value(3),
        back: Completer<void>().future,
        stalled: -1,
        late: late.add,
      );
      expect(r, 3);
      expect(late, isEmpty);
    });

    testWidgets('the clock runs only once the app is back', (t) async {
      final pick = Completer<int>();
      final back = Completer<void>();
      final late = <int>[];
      int? got;
      unawaited(
        pickWithin<int>(
          pick.future,
          back: back.future,
          stalled: -1,
          late: late.add,
          within: const Duration(seconds: 45),
        ).then((v) => got = v),
      );
      // browsing the picker for ten minutes is fine
      await t.pump(const Duration(minutes: 10));
      expect(got, isNull);
      back.complete();
      await t.pump(const Duration(seconds: 44));
      expect(got, isNull);
      await t.pump(const Duration(seconds: 2));
      expect(got, -1);
      // what came later goes to be let go
      pick.complete(7);
      await t.pump();
      expect(late, [7]);
    });

    test('an error passes through', () async {
      expect(
        pickWithin<int>(
          Future.error(StateError('x')),
          back: Completer<void>().future,
          stalled: -1,
          late: (_) {},
        ),
        throwsStateError,
      );
    });
  });

  group('the system picker in the sheet', () {
    test('nothing back says the line', () async {
      final r = await galleryPicksForSheet(
        pick: () async => const [],
        back: () => Completer<void>().future,
      );
      expect(r, isEmpty);
      expect(said, 1);
    });

    test('a pick it could not read says the line', () async {
      final r = await galleryPicksForSheet(
        pick: () async => throw PlatformException(code: 'no_valid_media_uri'),
        back: () => Completer<void>().future,
      );
      expect(r, isEmpty);
      expect(said, 1);
    });

    test('a pick says nothing and comes in as a photo', () async {
      final d = await Directory.systemTemp.createTemp('pick');
      addTearDown(() => d.delete(recursive: true));
      final f = File('${d.path}/a.jpg')..writeAsBytesSync([1, 2, 3]);
      final r = await galleryPicksForSheet(
        pick: () async => [XFile(f.path)],
        back: () => Completer<void>().future,
      );
      expect(said, 0);
      expect(r.single.path, f.path);
      expect(r.single.media, isTrue);
      expect(r.single.size, 3);
      expect(r.single.from, SendTab.gallery);
    });
  });

  group('the gallery app in the sheet', () {
    test('backing out says nothing', () async {
      final r = await phoneGalleryPicksForSheet(
        open: () async => const GalleryAnswer(GalleryEnd.cancelled),
      );
      expect(r, isEmpty);
      expect(said, 0);
    });

    test('unreadable says the line', () async {
      final r = await phoneGalleryPicksForSheet(
        open: () async => const GalleryAnswer(GalleryEnd.unreadable),
      );
      expect(r, isEmpty);
      expect(said, 1);
    });

    test(
      'its copies come in as gallery photos, let go like the picker\'s',
      () async {
        final d = await Directory.systemTemp.createTemp('pick');
        addTearDown(() => d.delete(recursive: true));
        final a = File('${d.path}/a.jpg')..writeAsBytesSync([1, 2, 3, 4]);
        final r = await phoneGalleryPicksForSheet(
          open: () async =>
              GalleryAnswer(GalleryEnd.picked, paths: [a.path], missed: 1),
        );
        // one of two read: it comes, and the line says why the other did not
        expect(said, 1);
        expect(r.single.path, a.path);
        expect(r.single.name, 'a.jpg');
        expect(r.single.media, isTrue);
        expect(r.single.video, isFalse);
        expect(r.single.size, 4);
        expect(r.single.release, isNotNull);
      },
    );

    test('a pick the lock dropped is quiet', () {
      final body = bodyOf(
        sourceOf('lib/recent_files.dart'),
        'Future<List<SendPick>> phoneGalleryPicksForSheet(',
      );
      expect(body, contains('await lockState.hold('));
      final quiet = body.indexOf('} on LockDropped {');
      expect(quiet, greaterThan(0));
      final arm = body.substring(quiet, body.indexOf('}', quiet + 20));
      expect(arm, isNot(contains('sayNotOnPhone')));
    });

    test('the sheet asks for a pick from the media store, not get content', () {
      final kt = sourceOf(
        'android/app/src/main/kotlin/app/kryfo/GalleryPick.kt',
      );
      expect(kt, contains('Intent.ACTION_PICK'));
      expect(
        kt,
        contains(
          'setDataAndType(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, "image/*")',
        ),
      );
      // copies go where the picker's go, so the same shred and sweeps take them
      expect(kt, contains('File(cache, UUID.randomUUID().toString())'));
      final main = sourceOf(
        'android/app/src/main/kotlin/app/kryfo/MainActivity.kt',
      );
      expect(main, contains('"openGallery" -> openGallery(result)'));
      expect(main, contains('GalleryPick.CODE'));
    });
  });

  group('the sheet row', () {
    Future<void> open(
      WidgetTester t, {
      Future<List<SendPick>> Function()? phone,
    }) async {
      t.view.physicalSize = const Size(390, 844);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      sendSheetGuard = LockGuard(isLocked: () => false);
      addTearDown(() => sendSheetGuard = lockGuard);
      await t.pumpWidget(
        MaterialApp(
          builder: (ctx, child) => MediaQuery(
            data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
            child: child!,
          ),
          home: Builder(
            builder: (c) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => showSendSheet(
                    c,
                    to: 'Lena',
                    pickGallery: () async => const [],
                    pickFiles: () async => const [],
                    recent: () async => const [],
                    pickPhoneGallery: phone,
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
    }

    testWidgets('only where it is offered', (t) async {
      await open(t);
      expect(find.text(l10n.sendSheetChoosePhotos), findsOneWidget);
      expect(find.text(l10n.sendSheetOpenInGallery), findsNothing);
    });

    testWidgets('its picks go into the tray, its own row spinning', (t) async {
      final gave = Completer<List<SendPick>>();
      var asked = 0;
      await open(
        t,
        phone: () {
          asked++;
          return gave.future;
        },
      );
      // the gallery app is the rescue: offered once the picker gave nothing
      expect(find.text(l10n.sendSheetOpenInGallery), findsNothing);
      await t.tap(find.text(l10n.sendSheetChoosePhotos));
      await t.pumpAndSettle();
      expect(find.text(l10n.pickNotOnPhone), findsOneWidget);
      expect(find.text(l10n.sendSheetOpenInGallery), findsOneWidget);
      await t.tap(find.text(l10n.sendSheetOpenInGallery));
      await t.pump();
      expect(asked, 1);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      // a second tap on either row while it is open does nothing
      await t.tap(find.text(l10n.sendSheetChoosePhotos));
      // the rescue's own button spins in place of its words
      await t.tap(find.byType(CircularProgressIndicator));
      await t.pump();
      expect(asked, 1);
      final p = SendPick(
        path: '/c/u/a.jpg',
        name: 'a.jpg',
        size: 10,
        from: SendTab.gallery,
        media: true,
        release: () async {},
      );
      gave.complete([p]);
      await t.pumpAndSettle();
      expect(find.byType(CircularProgressIndicator), findsNothing);
      final s = t.state<SendSheetState>(find.byType(SendSheet));
      expect(s.chosen, [p]);
      // it came through: the line goes
      expect(find.text(l10n.pickNotOnPhone), findsNothing);
    });
  });
}
