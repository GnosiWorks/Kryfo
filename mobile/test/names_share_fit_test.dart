// SPDX-License-Identifier: GPL-3.0-or-later
// names and both apps on the screens that show them: english light and
// dark, german and arabic at 200%, nothing overflows and arabic runs right
// to left. a notification names someone you named, else "someone", never
// their @name. pictures of the pick screen only with KRYFO_SHOTS064=<dir>
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        AppStateRoute,
        appState,
        shadeName,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/screens/contact_screen.dart';
import 'package:kryfo/screens/group_info_screen.dart' show MembersCard;
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/share_offline/desk/desk_api.dart'
    show FetchFile, FetchStatus;
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_fetch.dart';
import 'package:kryfo/share_offline/share_page.dart';
import 'package:kryfo/share_offline/share_pick_screen.dart';
import 'package:kryfo/share_offline/share_session.dart';
import 'package:kryfo/share_offline/share_sheets.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'mem_db.dart';
import 'narrow_settings.dart' show loadAppFonts;
import 'say_hi_fakes.dart';
import 'share_offline_fakes.dart';
import 'share_offline_golden_test.dart' show loadIcons;
import 'sticker_test_util.dart' show useLibrary;

const _me = 'neon-tiger-saturn';
const _lena = 'calm-orbit-lantern';
const _wren = 'storm-owl-flint';
const _anon = 'amber-river-stone';
const _handles = {_lena: 'lena_m', _wren: 'wren_k'};

final _shots = Platform.environment['KRYFO_SHOTS064'];

SharePack _pack({bool both = false}) => SharePack(
  own: ownApk(size: 92825489),
  version: '0.6.3',
  cert: kReleaseCert,
  words: kReleaseWords,
  files: [
    const ShareFile(
      id: 'arm64',
      path: '/data/app/app.kryfo-1/base.apk',
      name: 'Kryfo-0.6.3.apk',
    ),
    if (both)
      const ShareFile(
        id: 'arm32',
        path: '/a/older.apk',
        name: 'Kryfo-0.6.3-older.apk',
      ),
  ],
  main: const PageFile('arm64', 92825489),
  older: both ? const PageFile('arm32', 86759337) : null,
  missing: both ? null : PackageKind.arm32,
  missingSize: both ? 0 : 86791831,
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
    contactHandleOf = null;
    HaloColors.setLight(false);
    setL10nLocale(const Locale('en'));
  });

  testWidgets('the other app: about its size, then the real one, then '
      'offered beside the first once it came', (t) async {
    final f = _Fetch();
    phoneFetch = f;
    addTearDown(() => phoneFetch = EnginePhoneFetch());
    shareExtraPackages = (v) async => f.have;
    addTearDown(() => shareExtraPackages = null);
    resetSharePack();
    t.view.physicalSize = const Size(360, 760) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    final pack = (await t.runAsync(() => sharePack()))!;
    expect(pack.missing, PackageKind.arm32);
    await t.pumpWidget(_app(SharePickScreen(pack: pack)));
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Get it first · about'));
    await t.pump();
    expect(f.asked, [PackageKind.arm32]);
    f.now = const FetchStatus(
      running: true,
      files: {
        'arm32': FetchFile(state: 'running', done: 40000000, total: 86759337),
      },
    );
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text('40 of 87 MB'), findsOneWidget);
    f.have = [const ExtraPackage(PackageKind.arm32, '/k/o.apk', 86759337)];
    f.now = const FetchStatus(
      files: {
        'arm32': FetchFile(state: 'done', done: 86759337, total: 86759337),
      },
    );
    await t.pump(const Duration(milliseconds: 600));
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await t.pumpAndSettle();
    expect(find.textContaining('Get it first'), findsNothing);
    expect(find.text('87 MB · signed by Kryfo'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('the stick gets both apps, the older one first, its sum in '
      'the note beside the other', (t) async {
    final pf = sharePlatform as FakeSharePlatform;
    t.view.physicalSize = const Size(360, 760) * 2;
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      _app(UsbSaveScreen(pack: _pack(both: true), uri: 'content://t/1')),
    );
    await t.pump();
    expect(pf.saved, [('/a/older.apk', 'Kryfo-0.6.3-older.apk')]);
    expect(pf.note, isEmpty);
    pf.saving!.complete(const SaveOutcome(ok: true, sum: 'feedc0de'));
    await t.pump();
    await t.pump();
    expect(pf.saved.last, (null, 'Kryfo-0.6.3.apk'));
    expect(pf.note, contains('SHA-256 Kryfo-0.6.3-older.apk:\n    feedc0de'));
    expect(pf.note, contains("Pick the first one. If it won't install"));
    pf.saving!.complete(const SaveOutcome(ok: true, sum: 'abcd'));
    await t.pumpAndSettle();
    await t.pumpWidget(const SizedBox());
  });

  test('a notification: your name for them, else someone, never @name', () {
    expect(shadeName({'nickname': 'Lena', 'handle': 'lena_m'}), 'Lena');
    expect(shadeName({'nickname': null, 'handle': 'wren_k'}), 'Someone');
    expect(shadeName({'nickname': '  '}), 'Someone');
    expect(shadeName(null), 'Someone');
  });

  const phone = Size(360, 760);
  final views = <String, Widget Function()>{
    'chat_list': _home,
    'group_members': _members,
    'profile_named': () =>
        const ContactScreen(haloId: _lena, avatarSeed: _lena, peerXPub: ''),
    'profile_handle_only': () =>
        const ContactScreen(haloId: _wren, avatarSeed: _wren, peerXPub: ''),
    'pick_get_first': () => SharePickScreen(pack: _pack()),
    'pick_both': () => SharePickScreen(pack: _pack(both: true)),
  };

  for (final (lang, scale, light) in [
    ('en', 1.0, true),
    ('en', 1.0, false),
    ('de', 2.0, false),
    ('ar', 2.0, false),
  ]) {
    for (final e in views.entries) {
      testWidgets('$lang ${scale}x ${light ? 'light' : 'dark'} ${e.key}', (
        t,
      ) async {
        await _world(t);
        HaloColors.setLight(light);
        final locale = Locale(lang);
        setL10nLocale(locale);
        t.view.physicalSize = phone * 2;
        t.view.devicePixelRatio = 2;
        addTearDown(t.view.reset);
        await t.pumpWidget(_app(e.value(), locale: locale, s: scale));
        await _settle(t);
        expect(t.takeException(), isNull);
        if (lang == 'ar') {
          expect(
            Directionality.of(t.element(find.byType(Scaffold).first)),
            TextDirection.rtl,
          );
        }
        if (e.key == 'chat_list') {
          expect(find.text('@wren_k'), findsOneWidget);
          expect(find.text('Lena'), findsOneWidget);
          expect(find.text(_anon), findsOneWidget);
        }
        if (e.key == 'profile_handle_only') {
          expect(find.text('@wren_k'), findsWidgets);
          expect(find.text(_wren), findsOneWidget);
        }
        if (e.key == 'profile_named') {
          expect(find.text('@lena_m'), findsOneWidget);
          expect(find.text(_lena), findsOneWidget);
        }
        if (e.key == 'pick_get_first' && lang == 'en') {
          expect(find.text('Get it first · about 87 MB'), findsOneWidget);
          expect(
            find.text(
              "Pick the first one. If it won't install, try the other.",
            ),
            findsOneWidget,
          );
        }
        if (_shots != null &&
            lang == 'en' &&
            !light &&
            e.key.startsWith('pick')) {
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('$_shots/${e.key}_dark.png'),
          );
        }
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(seconds: 3));
      });
    }
  }
}

class _Fetch implements PhoneFetch {
  final asked = <PackageKind>[];
  FetchStatus now = const FetchStatus();
  List<ExtraPackage> have = const [];
  @override
  Future<bool> start(String version, PackageKind kind) async {
    asked.add(kind);
    return true;
  }

  @override
  Future<FetchStatus> status() async => now;
  @override
  Future<List<ExtraPackage>> kept(String version) async => have;
}
