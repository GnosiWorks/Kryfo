// SPDX-License-Identifier: GPL-3.0-or-later
// pictures of the recording line: the chat list and a chat's
// header while a contact records a voice note. english, dark, 360 dp.
// renders only with KRYFO_MOCKS=1 and --update-goldens, into test/mock/,
// which is never committed
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        appState,
        makePreKeyBundleB64,
        processPeerBundle,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRefresh,
        AppStateRoute,
        AppStateTyping;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'mem_db.dart';
import 'narrow_settings.dart' show loadAppFonts;
import 'say_hi_fakes.dart';
import 'signal_kit.dart';
import 'sticker_test_util.dart';

const _lena = 'calm-grey-heron';
const _sam = 'slow-kite-moss';
const _noor = 'wren-oak-lamp';

Future<void> _icons() async {
  final f = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/flutter'}'
    '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  final l = FontLoader('MaterialIcons')
    ..addFont(f.readAsBytes().then((b) => ByteData.sublistView(b)));
  await l.load();
}

void main() {
  final on = Platform.environment['KRYFO_MOCKS'] == '1';
  late MemDb mem;
  late Directory docs;

  setUpAll(() async {
    if (!on) return;
    await loadAppFonts();
    await _icons();
    final me = testKeyPair();
    await signalSession.bootstrap(
      database: MemDb(),
      xPubBytes: me.publicKey.serialize().sublist(1),
      xPrivBytes: me.privateKey.serialize(),
    );
    final pair = testKeyPair();
    final them = SignalSession();
    await them.bootstrap(
      database: MemDb(),
      xPubBytes: pair.publicKey.serialize().sublist(1),
      xPrivBytes: pair.privateKey.serialize(),
    );
    await processPeerBundle(_lena, await makePreKeyBundleB64(them));
  });

  setUp(() async {
    if (!on) return;
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'private'});
    appState.sendModeForTest = 'private';
    useEngineForTest(SayHiRelay());
    docs = Directory.systemTemp.createTempSync('recording_mock');
    mockChannel('plugins.flutter.io/path_provider', (_) async => docs.path);
    mockChannel('com.llfbandit.record/messages', (_) async => null);
    useLibrary();
    mem = MemDb();
    await devChatTables(mem, now: 1);
    for (final (id, nick) in [
      (_lena, 'Lena'),
      (_sam, 'Sam'),
      (_noor, 'Noor'),
    ]) {
      await mem.insert('contacts', {
        'halo_id': id,
        'nickname': nick,
        'onion': '',
        'xpub': 'ab' * 32,
        'first_seen': 1,
        'last_seen': 1,
        'accepted': 1,
        'back_paired': 1,
      });
    }
    await mem.insert('messages', {
      'peer_id': _lena,
      'direction': 'in',
      'plaintext': 'Call you in five',
      'sent_at': DateTime(2026, 11, 26, 14, 2).millisecondsSinceEpoch,
    });
    final db = SayHiDb(mem, HaloContainer.everyday);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
    HaloColors.setLight(false);
    appState.setTorStatusForTest(TorStatus.reachable);
    appState.setRouteOKForTest(true);
  });

  tearDown(() {
    if (!on) return;
    appState.typing.board.clearAll();
    mockChannel('plugins.flutter.io/path_provider', null);
    mockChannel('com.llfbandit.record/messages', null);
    docs.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester t, [int beats = 6]) async {
    for (var i = 0; i < beats; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  void showNow() {
    appState.typing.board.heard(appState.typingKey(_lena), recording: true);
    appState.typing.board.heard(appState.typingKey(_sam));
  }

  testWidgets('chat list', skip: !on, (t) async {
    await devOpen(
      t,
      ListenableBuilder(
        listenable: appState,
        builder: (_, _) => HomeScreen(
          haloId: 'neon-tiger-saturn',
          contacts: appState.contacts,
          onAddContact: () {},
          onNewGroup: () {},
          onNewRoom: () {},
          onOpenDev: () {},
          onOpenSettingsDirect: () {},
          onOpenChat: (_) {},
          onOpenGroup: (_) {},
        ),
      ),
      still: true,
      size: const Size(720, 1560),
    );
    await settle(t);
    showNow();
    await settle(t, 3);
    expect(find.text(l10n.recordingVoiceNow), findsOneWidget);
    await expectLater(
      find.byType(HomeScreen),
      matchesGoldenFile('mock/recording_1_list.png'),
    );
    appState.typing.board.clearAll();
    await devClose(t);
  });

  testWidgets('chat header', skip: !on, (t) async {
    await devOpen(
      t,
      const ChatScreen(
        peerHaloId: _lena,
        peerOnion: '',
        peerXPub:
            'abababababababababababababababababababababababababababababababab',
        avatarSeed: _lena,
        nickname: 'Lena',
      ),
      still: true,
      size: const Size(720, 1560),
    );
    await settle(t);
    showNow();
    await settle(t, 3);
    expect(find.text(l10n.recordingVoiceShort), findsOneWidget);
    await expectLater(
      find.byType(ChatScreen),
      matchesGoldenFile('mock/recording_2_header.png'),
    );
    appState.typing.board.clearAll();
    await devClose(t);
  });
}
