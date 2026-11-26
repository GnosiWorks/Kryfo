// SPDX-License-Identifier: GPL-3.0-or-later
// the names rule and both apps on the share screens, today next to the
// switch on. the fit checks run always: german and arabic at 200% with the
// switches on, nothing overflows. the pictures only with KRYFO_MOCK064 set
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show AppStateRoute, appState, useDatabasesForTest, useEngineForTest;
import 'package:kryfo/screens/contact_screen.dart';
import 'package:kryfo/screens/group_info_screen.dart' show MembersCard;
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart';
import 'package:kryfo/share_offline/desk/desk_screens.dart';
import 'package:kryfo/share_offline/desk/desk_session.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_page.dart';
import 'package:kryfo/share_offline/share_session.dart';
import 'package:kryfo/share_offline/share_sheets.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mem_db.dart';
import 'narrow_settings.dart' show loadAppFonts;
import 'say_hi_fakes.dart';
import 'share_desk_fakes.dart';
import 'share_offline_fakes.dart';
import 'share_offline_golden_test.dart' show loadIcons;
import 'sticker_test_util.dart' show useLibrary;

const _me = 'neon-tiger-saturn';
const _lena = 'calm-orbit-lantern';
const _wren = 'storm-owl-flint';
const _anon = 'amber-river-stone';
const _handles = {_lena: 'lena_m', _wren: 'wren_k'};

final _mock = Platform.environment.containsKey('KRYFO_MOCK064');

SharePack _both() => SharePack(
  own: ownApk(),
  version: '0.6.3',
  cert: kReleaseCert,
  words: kReleaseWords,
  files: const [
    ShareFile(id: 'arm64', path: '/a/base.apk', name: 'Kryfo-0.6.3.apk'),
    ShareFile(
      id: 'universal',
      path: '/a/universal.apk',
      name: 'Kryfo-0.6.3-universal.apk',
    ),
  ],
  main: const PageFile('arm64', 92825489),
  older: const PageFile('universal', 173955923),
);

Widget _app(Widget home, {Locale locale = const Locale('en'), double s = 1}) =>
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildHaloTheme(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(
          ctx,
        ).copyWith(disableAnimations: true, textScaler: TextScaler.linear(s)),
        child: child!,
      ),
      home: home,
    );

List<ContactPreview> _chats() => [
  ContactPreview(
    haloId: _lena,
    nickname: 'Lena',
    avatarSeed: _lena,
    preview: 'See you at eight',
    when: DateTime(2026, 11, 26, 9, 41),
    unread: 2,
  ),
  ContactPreview(
    haloId: _wren,
    avatarSeed: _wren,
    preview: 'The file is on its way',
    when: DateTime(2026, 11, 26, 9, 12),
  ),
  ContactPreview(
    haloId: _anon,
    avatarSeed: _anon,
    preview: 'Thanks!',
    when: DateTime(2026, 11, 25, 18, 3),
  ),
];

Widget _home() => HomeScreen(
  haloId: _me,
  contacts: _chats(),
  onAddContact: () {},
  onNewGroup: () {},
  onNewRoom: () {},
  onOpenDev: () {},
  onOpenSettingsDirect: () {},
  onOpenChat: (_) {},
  onOpenGroup: (_) {},
);

Widget _members() => Scaffold(
  backgroundColor: HaloColors.surface,
  body: SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: MembersCard(
          members: const [_me, _lena, _wren, _anon],
          isMe: (id) => id == _me,
          canRemove: false,
          onRemove: (_) {},
          quiet: true,
          contactOf: (id) => _chats().where((c) => c.haloId == id).firstOrNull,
        ),
      ),
    ),
  ),
);

// a stand-in for android's shade: what kryfo hands it as the title
Widget _shade() {
  Widget card(String title, String body) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: HaloColors.surface2,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: HaloColors.amber,
            shape: BoxShape.circle,
          ),
          child: Text(
            'K',
            style: HaloType.serif(size: 18, color: HaloColors.onAmber),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Kryfo · now',
                style: HaloType.sans(size: 11.5, color: HaloColors.text),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                style: HaloType.sans(
                  size: 14,
                  weight: FontWeight.w600,
                  color: HaloColors.text,
                ),
              ),
              Text(
                body,
                style: HaloType.sans(size: 13.5, color: HaloColors.text),
              ),
            ],
          ),
        ),
      ],
    ),
  );
  // the app's own rule for the shade (state_arrivals.dart): your name for
  // them, else "someone". with the names rule it would be their @name
  String title(String id, String? nick) => nick != null
      ? nick
      : namesRuleOn && handleFor(id) != null
      ? '@${handleFor(id)}'
      : l10n.notificationsSomeone;
  return Scaffold(
    backgroundColor: HaloColors.ink,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            card(title(_lena, 'Lena'), 'See you at eight'),
            card(title(_wren, null), 'The file is on its way'),
            card(title(_anon, null), 'Thanks!'),
            card(l10n.notifPlainLine, l10n.notifPlainChannel),
          ],
        ),
      ),
    ),
  );
}

class _Rows extends SayHiDb {
  _Rows(super.mem, [super.container]);
  @override
  Future<List<Map<String, Object?>>> vouchesFor(String haloId) async => [];
  @override
  Future<List<Map<String, Object?>>> mediaFor(String peerId) async => [];
  @override
  Future<int?> firstMessageAt(String peerId) async => null;
}

Future<void> _world(WidgetTester t) async {
  SharedPreferences.setMockInitialValues({
    'battery_opt_prompt_seen': true,
    'miui_autostart_prompt_seen': true,
  });
  FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
  appState.sendModeForTest = 'balanced';
  useEngineForTest(SayHiRelay());
  lockState.openForTest();
  final docs = Directory.systemTemp.createTempSync('names064');
  addTearDown(() => docs.deleteSync(recursive: true));
  mockChannel('plugins.flutter.io/path_provider', (_) async => docs.path);
  addTearDown(() => mockChannel('plugins.flutter.io/path_provider', null));
  mockChannel('halo/platform', (_) async => null);
  addTearDown(() => mockChannel('halo/platform', null));
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  useLibrary();
  await t.runAsync(() async {
    final mem = MemDb();
    await devChatTables(mem, now: 1);
    for (final (id, nick) in [(_lena, 'Lena'), (_wren, null), (_anon, null)]) {
      await mem.insert('contacts', {
        'halo_id': id,
        'onion': '',
        'xpub': '',
        'first_seen': 1,
        'last_seen': 1,
        'accepted': 1,
        'blocked': 0,
        'nickname': nick,
      });
    }
    final db = _Rows(mem, HaloContainer.everyday);
    useDatabasesForTest(db, Session(db));
  });
}

Future<void> _settle(WidgetTester t) async {
  for (var i = 0; i < 8; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 300));
  }
}

// one view, pumped and drawn to an image
final _frame = GlobalKey();
Future<ui.Image> _grab(
  WidgetTester t,
  Widget w,
  Size size, {
  Future<void> Function()? then,
}) async {
  t.view.physicalSize = size * 2;
  t.view.devicePixelRatio = 2;
  await t.pumpWidget(RepaintBoundary(key: _frame, child: w));
  await _settle(t);
  if (then != null) {
    await then();
    await _settle(t);
  }
  final b = _frame.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  return (await t.runAsync(() => b.toImage(pixelRatio: 2)))!;
}

// today on the left, the switch on at the right, a label over each
Future<void> _pair(
  WidgetTester t,
  String name,
  ui.Image today,
  ui.Image next,
  Size size,
) async {
  final w = size.width;
  t.view.physicalSize = Size(w * 2 + 24, size.height + 40) * 2;
  t.view.devicePixelRatio = 2;
  Widget pane(String label, ui.Image im) => Column(
    children: [
      SizedBox(
        height: 32,
        child: Center(
          child: Text(
            label,
            style: HaloType.sans(
              size: 14,
              weight: FontWeight.w600,
              color: HaloColors.text,
            ),
          ),
        ),
      ),
      SizedBox(
        width: w,
        height: size.height,
        child: RawImage(image: im, fit: BoxFit.fill),
      ),
    ],
  );
  await t.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: HaloColors.line,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [pane('Today', today), pane('New', next)],
          ),
        ),
      ),
    ),
  );
  await t.pump();
  await expectLater(
    find.byType(Directionality).first,
    matchesGoldenFile('mock064/$name.png'),
  );
}

Future<void> _open(WidgetTester t) async {
  await t.tap(find.text('open'));
  await t.pumpAndSettle();
}

Widget _sheetHost(void Function(BuildContext) open) => Builder(
  builder: (ctx) => Scaffold(
    backgroundColor: HaloColors.surface,
    body: Center(
      child: TextButton(onPressed: () => open(ctx), child: const Text('open')),
    ),
  ),
);

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await loadIcons();
  });
  setUp(() {
    contactHandleOf = (id) => _handles[id];
    sharePlatform = FakeSharePlatform();
    shareServer = FakeShareServer();
  });
  tearDown(() {
    namesRuleOn = false;
    shareBothOn = false;
    contactHandleOf = null;
    HaloColors.setLight(false);
    setL10nLocale(const Locale('en'));
  });

  // the views each picture is made of, by name
  final phone = const Size(360, 760);
  final views =
      <String, (Widget Function(), Size, Future<void> Function(WidgetTester)?)>{
        'names_chat_list': (_home, phone, null),
        'names_group_members': (_members, const Size(360, 420), null),
        'names_notifications': (_shade, const Size(360, 420), null),
        'names_profile_named': (
          () => const ContactScreen(
            haloId: _lena,
            avatarSeed: _lena,
            peerXPub: '',
          ),
          phone,
          null,
        ),
        'names_profile_no_name': (
          () => const ContactScreen(
            haloId: _wren,
            avatarSeed: _wren,
            peerXPub: '',
          ),
          phone,
          null,
        ),
        'share_file_sheet': (
          () => _sheetHost((c) => showFileSheet(c, _both())),
          phone,
          _open,
        ),
        'share_usb_sheet': (
          () => _sheetHost((c) => showUsbSheet(c, _both())),
          phone,
          _open,
        ),
      };

  void rule(bool on) {
    namesRuleOn = on;
    shareBothOn = on;
    contactHandleOf = (id) => _handles[id];
  }

  group('fit, switches on', () {
    for (final lang in ['de', 'ar']) {
      for (final e in views.entries) {
        testWidgets('$lang 200% ${e.key}', (t) async {
          await _world(t);
          rule(true);
          final locale = Locale(lang);
          setL10nLocale(locale);
          final (make, size, then) = e.value;
          t.view.physicalSize = size * 2;
          t.view.devicePixelRatio = 2;
          addTearDown(t.view.reset);
          await t.pumpWidget(_app(make(), locale: locale, s: 2));
          await _settle(t);
          if (then != null) {
            await then(t);
            await _settle(t);
          }
          expect(t.takeException(), isNull);
          if (lang == 'ar') {
            expect(
              Directionality.of(t.element(find.byType(Scaffold).first)),
              TextDirection.rtl,
            );
          }
          await t.pumpWidget(const SizedBox());
          await t.pump(const Duration(seconds: 3));
        });
      }
    }
  });

  group('pictures', skip: !_mock, () {
    for (final (theme, light) in [('light', true), ('dark', false)]) {
      for (final e in views.entries) {
        testWidgets('${e.key} $theme', (t) async {
          await _world(t);
          HaloColors.setLight(light);
          addTearDown(t.view.reset);
          final (make, size, then) = e.value;
          final shots = <ui.Image>[];
          for (final on in [false, true]) {
            rule(on);
            shots.add(
              await _grab(
                t,
                _app(make()),
                size,
                then: then == null ? null : () => then(t),
              ),
            );
            await t.pumpWidget(const SizedBox());
            await t.pump(const Duration(seconds: 3));
          }
          await _pair(t, '${e.key}_$theme', shots[0], shots[1], size);
        });
      }

      testWidgets('share_pc_other $theme', (t) async {
        HaloColors.setLight(light);
        addTearDown(t.view.reset);
        final d = FakeDeskShare();
        deskShare = d;
        resetDeskPack();
        const size = Size(764, 600);
        final shots = <ui.Image>[];
        for (final on in [false, true]) {
          rule(on);
          shots.add(
            await _grab(
              t,
              _app(
                DeskOtherScreen(
                  pack: DeskPack(own: winFile()),
                  os: DeskOs.windows,
                ),
              ),
              size,
            ),
          );
          await t.pumpWidget(const SizedBox());
          await t.pump(const Duration(seconds: 1));
        }
        await _pair(t, 'share_pc_other_$theme', shots[0], shots[1], size);
      });
    }

    // the page a browser gets, for chrome to draw
    test('share page html', () {
      final out = Directory(Platform.environment['KRYFO_MOCK064']!)
        ..createSync(recursive: true);
      final l = lookupAppLocalizations(const Locale('en'));
      final pack = _both();
      for (final on in [false, true]) {
        shareBothOn = on;
        final html = androidPage(
          l,
          'en',
          main: pack.main,
          older: pack.older,
          words: pack.words,
          cert: pack.cert,
        ).replaceAll('{base}', '#');
        for (final dark in [false, true]) {
          // the page follows the browser's theme: pin it for the picture
          final pinned = dark
              ? html
                    .replaceFirst('<style>', '<style>:root{color-scheme:dark}')
                    .replaceAll(
                      '@media (prefers-color-scheme:dark){',
                      '@media all{',
                    )
              : html.replaceAll(
                  '@media (prefers-color-scheme:dark)',
                  '@media not all',
                );
          File(
            '${out.path}/page_${on ? 'new' : 'today'}_${dark ? 'dark' : 'light'}.html',
          ).writeAsStringSync(pinned);
        }
      }
      // one-file phones: the switch changes nothing
      shareBothOn = true;
      final one = androidPage(
        l,
        'en',
        main: pack.main,
        words: pack.words,
        cert: pack.cert,
      );
      expect(one, isNot(contains(l.sharePickFirst)));
    });
  });
}
