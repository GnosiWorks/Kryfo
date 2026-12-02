// SPDX-License-Identifier: GPL-3.0-or-later
// sub-pages on a wide computer window keep a centred column at reading
// width. the face picker there has a bigger face, bigger circles and its
// save under the picker; the phone keeps its own
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        HaloEngine,
        appState,
        useDatabasesForTest,
        useEngineForTest,
        AppStateProfile,
        AppStateRoute;
import 'package:kryfo/screens/avatar_picker_screen.dart';
import 'package:kryfo/screens/fast_servers_screen.dart';
import 'package:kryfo/screens/key_verification_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/wide/read_width.dart' show kReadWidth;
import 'package:kryfo/widgets/halo_buttons.dart';
import 'package:kryfo/widgets/kryfo_avatar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dev_chat_fakes.dart' show DevTestDb, devApp, devMem, devWorld;

class _Engine implements HaloEngine {
  @override
  Map<String, dynamic> transportState() => {
    'relays': [
      {'url': 'wss://relay.example', 'fails': 0},
    ],
  };
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

class _Db extends DevTestDb {
  _Db() : super(devMem);
  @override
  Future<String?> heldKey(String haloId) async => '22' * 32;
  @override
  Future<bool> isVerified(String haloId) async => false;
}

const _kv = KeyVerificationScreen(
  peerHaloId: 'grey-owl-dune',
  peerName: 'Ada',
  myXpub: '1111111111111111111111111111111111111111111111111111111111111111',
  peerXpub: '2222222222222222222222222222222222222222222222222222222222222222',
);

void _size(WidgetTester t, Size s) {
  t.view.physicalSize = s;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
}

void _desk() {
  onDesktop = true;
  addTearDown(() => onDesktop = false);
}

Future<void> _open(WidgetTester t, Widget page) async {
  await t.pumpWidget(devApp(page, still: true));
  for (var i = 0; i < 3; i++) {
    await t.pump(const Duration(seconds: 1));
  }
}

Future<void> _end(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 2));
}

Finder _face(double size) =>
    find.byWidgetPredicate((w) => w is KryfoAvatar && w.size == size);

Finder _save() => find.ancestor(
  of: find.text(l10n.commonSave),
  matching: find.byType(HaloPrimaryButton),
);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(_Engine());
    await devWorld();
    final db = _Db();
    useDatabasesForTest(db, Session(db));
    setL10nLocale(const Locale('en'));
    await appState.setMyAvatar(null);
  });

  tearDown(() => HaloColors.setLight(false));

  testWidgets('the face picker keeps a centred column on a computer', (
    t,
  ) async {
    _desk();
    _size(t, const Size(1440, 900));
    await _open(t, const AvatarPickerScreen());
    final list = t.getRect(find.byType(ListView));
    expect(list.width, kReadWidth);
    expect(list.center.dx, closeTo(720, 1));
    // the face bigger, every circle a comfortable target
    expect(_face(144), findsOneWidget);
    final dots = find.byWidgetPredicate(
      (w) => w is KryfoAvatar && w.size == 56,
    );
    expect(dots, findsWidgets);
    for (final e in dots.evaluate()) {
      final r = t.getRect(find.byWidget(e.widget));
      expect(r.width, greaterThanOrEqualTo(48));
      expect(list.contains(r.center), isTrue);
    }
    // save is the amber button under the picker, not in the bar
    expect(find.byType(TextButton), findsNothing);
    expect(_save(), findsOneWidget);
    final save = t.getRect(_save());
    expect(save.center.dx, closeTo(list.center.dx, 1));
    expect(save.top, greaterThan(t.getRect(dots.last).bottom));
    await _end(t);
  });

  testWidgets('save under the picker keeps the face picked', (t) async {
    _desk();
    _size(t, const Size(1440, 900));
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    addTearDown(
      () => m.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await _open(t, const AvatarPickerScreen());
    // the first shape after the initial
    await t.tap(
      find.byWidgetPredicate((w) => w is KryfoAvatar && w.size == 56).at(1),
    );
    await t.pump(const Duration(milliseconds: 400));
    await t.ensureVisible(_save());
    await t.pump();
    await t.tap(_save());
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await t.pump(const Duration(seconds: 1));
    expect(appState.myAvatar, isNotNull);
    await _end(t);
  });

  testWidgets('the phone keeps its save in the bar and its sizes', (t) async {
    _size(t, const Size(400, 860));
    await _open(t, const AvatarPickerScreen());
    expect(find.byType(TextButton), findsOneWidget);
    expect(_save(), findsNothing);
    expect(_face(96), findsOneWidget);
    expect(_face(144), findsNothing);
    expect(t.getRect(find.byType(ListView)).width, 400);
    await _end(t);
  });

  testWidgets('fast servers and the safety number read at column width', (
    t,
  ) async {
    _desk();
    _size(t, const Size(1920, 1080));
    await _open(t, const FastServersScreen());
    expect(t.getRect(find.byType(ListView)).width, kReadWidth);
    await _end(t);
    await _open(t, _kv);
    expect(t.getRect(find.byType(SafeArea).first).width, kReadWidth);
    await _end(t);
  });

  testWidgets('the phone keeps both pages edge to edge', (t) async {
    _size(t, const Size(400, 860));
    await _open(t, const FastServersScreen());
    expect(t.getRect(find.byType(ListView)).width, 400);
    await _end(t);
  });

  for (final light in [false, true]) {
    final theme = light ? 'light' : 'dark';
    testWidgets('the face picker on a computer, $theme', (t) async {
      _desk();
      _size(t, const Size(1440, 900));
      HaloColors.setLight(light);
      await _open(t, const AvatarPickerScreen());
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/desk_face_picker_$theme.png'),
      );
      await _end(t);
    });
  }

  testWidgets('fast servers on a computer', (t) async {
    _desk();
    _size(t, const Size(1440, 900));
    await _open(t, const FastServersScreen());
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/desk_fast_servers.png'),
    );
    await _end(t);
  });
}
