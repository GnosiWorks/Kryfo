// SPDX-License-Identifier: GPL-3.0-or-later
// the sending sheet with a video in it: its frame, its length and what it
// goes at, the real limit before send, and send held while something will
// not go. a picker's uuid name shows as a video. the gallery tab holds the
// camera, the video and the picker, and an empty pick says its way out.
// KRYFO_MOCKS=1 writes the pictures to test/mock/ (dark, english, 360 dp)
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_guard.dart';
import 'package:kryfo/photo_quality.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/video_shrink.dart';
import 'package:kryfo/widgets/media_bubbles.dart' show fileTooBigLine;
import 'package:kryfo/widgets/send_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'narrow_settings.dart' show loadAppFonts;

const _mb = 1024 * 1024;
final _mocks = Platform.environment['KRYFO_MOCKS'] == '1';

// a frame for the card: a dusk sky over a field, drawn here
Future<Uint8List> _frame() async {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  const w = 320.0, h = 180.0;
  c.drawRect(
    const Rect.fromLTWH(0, 0, w, h),
    Paint()
      ..shader = ui.Gradient.linear(const Offset(0, 0), const Offset(0, h), [
        const Color(0xFF2B3A67),
        const Color(0xFFE58A2B),
      ]),
  );
  c.drawRect(
    const Rect.fromLTWH(0, h * 0.68, w, h * 0.32),
    Paint()..color = const Color(0xFF2E3B1F),
  );
  c.drawCircle(
    const Offset(w * 0.7, h * 0.6),
    18,
    Paint()..color = const Color(0xFFFFD27A),
  );
  final img = await rec.endRecording().toImage(w.toInt(), h.toInt());
  final png = await img.toByteData(format: ui.ImageByteFormat.png);
  return png!.buffer.asUint8List();
}

void main() {
  setUpAll(() async {
    await loadAppFonts();
    // the icons as the phone draws them, for the pictures
    final icons = File(
      '${Platform.environment['HOME']}/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) {
      await (FontLoader('MaterialIcons')..addFont(
            Future.value(ByteData.sublistView(icons.readAsBytesSync())),
          ))
          .load();
    }
  });
  late Uint8List frame;
  setUpAll(() async => frame = await _frame());

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    sendSheetGuard = LockGuard(isLocked: () => false);
    videoShrinkHereForTest = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('halo/platform'), (
          c,
        ) async {
          if (c.method != 'videoInfo') return null;
          return {'jpeg': frame, 'ms': 40000, 'w': 1920, 'h': 1080};
        });
  });
  tearDown(() {
    sendSheetGuard = lockGuard;
    videoShrinkHereForTest = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('halo/platform'), null);
  });

  SendPick video([String name = 'b7f5d421-b65b-4dba-a78c-9f1e2d3c4b5a.mov']) =>
      SendPick(
        path: '/x/$name',
        name: name,
        size: (30.9 * _mb).round(),
        from: SendTab.gallery,
        media: true,
        video: true,
      );

  Future<SendSheetState> open(
    WidgetTester t, {
    required int most,
    List<SendPick> picks = const [],
    PhotoQuality quality = PhotoQuality.standard,
    bool rtl = false,
    bool light = false,
    double scale = 1,
  }) async {
    t.view.physicalSize = const Size(720, 1600);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    HaloColors.setLight(light);
    addTearDown(() => HaloColors.setLight(false));
    final locale = rtl ? const Locale('ar') : const Locale('en');
    setL10nLocale(locale);
    addTearDown(() => setL10nLocale(const Locale('en')));
    await savePhotoQuality(quality);
    await t.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildHaloTheme(),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (ctx, child) => MediaQuery(
          data: MediaQuery.of(ctx).copyWith(
            disableAnimations: true,
            textScaler: TextScaler.linear(scale),
          ),
          child: child!,
        ),
        home: Builder(
          builder: (c) => Scaffold(
            backgroundColor: HaloColors.ink,
            body: Center(
              child: TextButton(
                onPressed: () => showSendSheet(
                  c,
                  to: 'silver-coat-mango',
                  most: most,
                  pickGallery: () async => picks,
                  pickPhoneGallery: () async => const [],
                  pickFiles: () async => const [],
                  recent: () async => const [],
                  shortcuts: [
                    SendShortcut(
                      (c) => Icon(Icons.photo_camera_outlined, color: c),
                      l10n.chatCamera,
                      HaloColors.amber,
                      () {},
                    ),
                    SendShortcut(
                      (c) => Icon(Icons.videocam_outlined, color: c),
                      l10n.chatVideo,
                      HaloColors.rose,
                      () {},
                    ),
                  ],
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
    await t.tap(find.text(l10n.sendSheetChoosePhotos));
    // the frame comes over the channel, off the test's clock
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await t.pumpAndSettle();
    return t.state<SendSheetState>(find.byType(SendSheet));
  }

  Future<void> shot(WidgetTester t, String name) async {
    if (!_mocks) return;
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('mock/video_sheet_$name.png'),
    );
  }

  bool sendOn(WidgetTester t) {
    final s = t.getSemantics(
      find.bySemanticsLabel(l10n.sendSheetSend(1, '1')).last,
    );
    return s.flagsCollection.isEnabled == ui.Tristate.isTrue;
  }

  testWidgets('a uuid name shows as a video with its length; standard '
      'makes it fit, and send is on', (t) async {
    final h = t.ensureSemantics();
    await open(t, most: 50 * _mb, picks: [video()]);
    expect(find.textContaining('b7f5d421'), findsNothing);
    expect(find.text('${l10n.videoBubbleVideo} · 0:40'), findsWidgets);
    // 40 s at standard: about 13 mb on a phone holding android's floor
    final about = videoSizeAbout(40, PhotoQuality.standard)!;
    expect(about, lessThan(16 * _mb));
    expect(find.text(l10n.videoQualityTitle), findsOneWidget);
    expect(find.textContaining('Too big to'), findsNothing);
    expect(sendOn(t), isTrue);
    await shot(t, 'standard');
    h.dispose();
  });

  testWidgets('hd past an older phone\'s 15 mb: the size and the limit '
      'said whole before send, and send held', (t) async {
    final h = t.ensureSemantics();
    await open(
      t,
      most: 15 * _mb,
      picks: [video()],
      quality: PhotoQuality.original,
    );
    final line = fileTooBigLine((30.9 * _mb).round(), 15 * _mb);
    expect(find.text(line), findsOneWidget);
    expect(find.textContaining('Too big to'), findsNothing);
    expect(sendOn(t), isFalse);
    await shot(t, 'hd_too_big');
    // the way out is in view: standard brings it under, send comes back
    expect(find.text(l10n.videoQualityTitle).hitTestable(), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('quality-standard')));
    await t.pumpAndSettle();
    expect(find.text(line), findsNothing);
    expect(sendOn(t), isTrue);
    await shot(t, 'standard_fits');
    h.dispose();
  });

  testWidgets('an empty pick says so, with the gallery app as its way '
      'out; no gif tile, no gallery row', (t) async {
    await open(t, most: 50 * _mb);
    expect(find.text(l10n.chatGifFromPhoneShown), findsNothing);
    expect(find.text(l10n.pickNotOnPhone), findsOneWidget);
    expect(find.text(l10n.sendSheetOpenInGallery), findsOneWidget);
    await shot(t, 'none_came');
  });

  for (final (v, rtl, light, scale) in [
    ('light', false, true, 1.0),
    ('ar', true, false, 1.0),
    ('200', false, false, 2.0),
  ]) {
    testWidgets('no overflow and nothing cut: $v', (t) async {
      await open(
        t,
        most: 15 * _mb,
        picks: [video()],
        quality: PhotoQuality.original,
        rtl: rtl,
        light: light,
        scale: scale,
      );
      expect(t.takeException(), isNull);
    });
  }

  group('on a computer', () {
    setUp(() => videoShrinkHereForTest = false);

    testWidgets('a video goes whole, and the sheet says so: no size choice '
        'for it', (t) async {
      await open(t, most: 50 * _mb, picks: [video()]);
      expect(find.text(l10n.trayVideoDeskLine), findsOneWidget);
      expect(find.text(l10n.videoQualityTitle), findsNothing);
      // its real size, and the limit, before send
      expect(find.textContaining('30.9'), findsWidgets);
      await shot(t, 'desktop');
    });

    testWidgets('past an older phone\'s 15 mb it says so and holds send', (
      t,
    ) async {
      final h = t.ensureSemantics();
      await open(t, most: 15 * _mb, picks: [video()]);
      expect(
        find.text(fileTooBigLine((30.9 * _mb).round(), 15 * _mb)),
        findsOneWidget,
      );
      expect(sendOn(t), isFalse);
      h.dispose();
    });
  });

  test('a gif picked as a file goes as a gif', () {
    SendPick f(String n) =>
        SendPick(path: '/x/$n', name: n, size: 10, from: SendTab.files);
    expect(asPhotoPick(f('dance.gif')).media, isTrue);
    expect(asPhotoPick(f('dance.gif')).video, isFalse);
    expect(asPhotoPick(f('notes.pdf')).media, isFalse);
  });
}
