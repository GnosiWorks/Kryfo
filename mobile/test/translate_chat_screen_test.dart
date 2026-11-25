// SPDX-License-Identifier: GPL-3.0-or-later
// the real chat screen: translate under their bubble, and in the menu of
// every message not already in the reader's language. the translator is
// a stand-in
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        AppStateRefresh,
        AppStateRoute,
        appState,
        useDatabasesForTest,
        useEngineForTest;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/translate/catalog.dart' show builtInCatalog;
import 'package:kryfo/translate/chat_translation.dart' show kAutoAgainAfter;
import 'package:kryfo/translate/hub.dart';
import 'package:kryfo/translate/lang_names.dart';
import 'package:kryfo/translate/settings.dart';
import 'package:kryfo/translate/translate_bubble.dart';
import 'package:kryfo/widgets/menu_backdrop.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'mem_db.dart';
import 'say_hi_fakes.dart';
import 'sticker_test_util.dart';
import 'translate_fakes.dart';

const _peer = 'calm-grey-heron';
const _zh = '你好，我们明天见吧';
const _en = 'Hello, see you tomorrow';
const _ours = 'see you at the station then';
const _zhSoon = '三点在车站等我';
const _enSoon = 'Wait for me at the station at three';
const _de = 'Wir sehen uns dann morgen um drei Uhr am Bahnhof';
const _enIn = 'see you at the station tomorrow then, okay';

Finder rich(String s) => find.textContaining(s, findRichText: true);

// a burn takes the row out of the database too
class _Db extends SayHiDb {
  _Db(super.mem, [super.container]);
  @override
  Future<void> deleteMessage(String msgUid, {String? from}) async =>
      mem.delete('messages', where: 'msg_uid = ?', whereArgs: [msgUid]);
}

void main() {
  late Directory docs;
  late Fakes f;
  late MemDb m;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(SayHiRelay());
    // the menu opens only over an unlocked app
    lockState.openForTest();
    docs = Directory.systemTemp.createTempSync('translate_chat');
    mockChannel('plugins.flutter.io/path_provider', (_) async => docs.path);
    mockChannel('com.llfbandit.record/messages', (_) async => null);
    useLibrary();
    m = MemDb();
    await devChatTables(m, now: 1);
    await m.insert('contacts', {
      'halo_id': _peer,
      'onion': '',
      'xpub': 'ab' * 32,
      'first_seen': 1,
      'last_seen': 1,
      'accepted': 1,
      'back_paired': 1,
    });
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': _zh,
      'msg_uid': 'u-zh',
      'sent_at': 1,
    });
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'out',
      'plaintext': _ours,
      'msg_uid': 'u-ours',
      'sent_at': 2,
      'delivered': 1,
    });
    final db = _Db(m, HaloContainer.everyday);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
    f = fakeHub(installed: true, words: {_zh: _en, _zhSoon: _enSoon});
    TranslationHub.instance = f.hub;
  });

  tearDown(() {
    TranslationHub.instance = null;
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

  Future<void> openMenu(WidgetTester t, String text) async {
    await t.longPress(rich(text).first);
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(find.byType(MenuBackdrop), findsOneWidget);
  }

  Future<void> open(WidgetTester t, {bool still = false}) async {
    await devOpen(
      t,
      const ChatScreen(
        peerHaloId: _peer,
        peerOnion: '',
        peerXPub: 'abab',
        avatarSeed: _peer,
      ),
      still: still,
    );
    await settle(t);
  }

  testWidgets('theirs in chinese offers translate; ours does not', (t) async {
    await open(t);
    expect(find.text(_zh), findsOneWidget);
    expect(find.text(_ours), findsOneWidget);
    expect(rich(l10n.translateAction), findsOneWidget);
    await t.tap(rich(l10n.translateAction));
    await settle(t);
    expect(find.text(_en), findsOneWidget);
    expect(find.text(_zh), findsNothing);
    expect(rich(l10n.translateFrom(l10n.translateLangZh)), findsOneWidget);
    await t.tap(rich(l10n.translateShowOriginal));
    await settle(t);
    expect(find.text(_zh), findsOneWidget);
    expect(find.text(_en), findsNothing);
    await devClose(t);
  });

  testWidgets('the long-press menu translates, and shows the original', (
    t,
  ) async {
    await open(t);
    await openMenu(t, _zh);
    expect(find.text(l10n.translateAction), findsOneWidget);
    await t.tap(find.text(l10n.translateAction));
    await settle(t, 10);
    expect(find.text(_en), findsOneWidget);

    await openMenu(t, _en);
    expect(find.text(l10n.translateShowOriginal), findsOneWidget);
    await t.tap(find.text(l10n.translateShowOriginal));
    await settle(t, 10);
    expect(find.text(_zh), findsOneWidget);

    // ours is in english, the language translations go into: no row
    await openMenu(t, _ours);
    expect(find.text(l10n.translateAction), findsNothing);
    expect(find.text(l10n.translateAlwaysChat), findsNothing);
    await devClose(t);
  });

  testWidgets('a language with no model: the menu has Translate, and the '
      'tap says it is not there yet', (t) async {
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': _de,
      'msg_uid': 'u-de',
      'sent_at': 3,
    });
    await open(t);
    await openMenu(t, _de);
    expect(find.text(l10n.translateAction), findsOneWidget);
    await t.tap(find.text(l10n.translateAction));
    await settle(t, 10);
    expect(
      find.text('Translation not available for German yet'),
      findsOneWidget,
    );
    expect(find.text(_de), findsOneWidget);
    await devClose(t);
  });

  testWidgets('theirs in a language i read: no Translate in the menu', (
    t,
  ) async {
    f = fakeHub(
      installed: true,
      words: {_zh: _en},
      settings: const TranslateSettings(wifiOnly: false, mine: ['de']),
    );
    TranslationHub.instance = f.hub;
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': _de,
      'msg_uid': 'u-de',
      'sent_at': 3,
    });
    await open(t);
    await openMenu(t, _de);
    expect(find.text(l10n.commonCopy), findsWidgets);
    expect(find.text(l10n.translateAction), findsNothing);
    await devClose(t);
  });

  testWidgets('theirs in my language: no Translate in the menu', (t) async {
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': _enIn,
      'msg_uid': 'u-en-in',
      'sent_at': 3,
    });
    await open(t);
    await openMenu(t, _enIn);
    expect(find.text(l10n.commonCopy), findsWidgets);
    expect(find.text(l10n.translateAction), findsNothing);
    await devClose(t);
  });

  testWidgets('a short message reads as the chat\'s language, from the menu, '
      'and back', (t) async {
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': '好的',
      'msg_uid': 'u-short',
      'sent_at': 3,
    });
    await open(t);
    // too short to offer by itself: only the long one has a line
    expect(rich(l10n.translateAction), findsOneWidget);
    await openMenu(t, '好的');
    expect(find.text(l10n.translateAction), findsOneWidget);
    // the always and never rows stay with what offers by itself
    expect(find.text(l10n.translateAlwaysChat), findsNothing);
    await t.tap(find.text(l10n.translateAction));
    await settle(t, 10);
    expect(find.text('[en] 好的'), findsOneWidget);
    expect(rich(l10n.translateFrom(l10n.translateLangZh)), findsOneWidget);
    await t.tap(rich(l10n.translateShowOriginal));
    await settle(t, 10);
    expect(find.text('好的'), findsOneWidget);
    // the menu again: translated again at once
    await openMenu(t, '好的');
    await t.tap(find.text(l10n.translateAction));
    await settle(t, 10);
    expect(find.text('[en] 好的'), findsOneWidget);
    await devClose(t);
  });

  testWidgets('one of ours in another language translates from the menu, '
      'on our own bubble', (t) async {
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'out',
      'plaintext': _zhSoon,
      'msg_uid': 'u-ours-zh',
      'sent_at': 4,
      'delivered': 1,
    });
    await open(t);
    // ours offers nothing under it by itself
    expect(rich(l10n.translateAction), findsOneWidget);
    await openMenu(t, _zhSoon);
    await t.tap(find.text(l10n.translateAction));
    await settle(t, 10);
    expect(find.text(_enSoon), findsOneWidget);
    expect(rich(l10n.translateFrom(l10n.translateLangZh)), findsOneWidget);
    await devClose(t);
  });

  testWidgets('the long-press menu: always this chat, never this language', (
    t,
  ) async {
    await open(t);
    await openMenu(t, _zh);
    expect(find.text(l10n.translateAlwaysChat), findsOneWidget);
    expect(find.text(l10n.translateBarNever(langName('zh'))), findsOneWidget);
    expect(
      t.widget<Icon>(find.byIcon(Icons.check_rounded)).color,
      Colors.transparent,
    );
    await t.tap(find.text(l10n.translateAlwaysChat));
    await settle(t, 10);
    expect(await f.store.chatAuto(_peer), isTrue);
    expect(find.text(_en), findsOneWidget);

    // on now: the row says so, and turns it off
    await openMenu(t, _en);
    expect(
      t.widget<Icon>(find.byIcon(Icons.check_rounded)).color,
      HaloColors.amberText,
    );
    await t.tap(find.text(l10n.translateAlwaysChat));
    await settle(t, 10);
    expect(await f.store.chatAuto(_peer), isFalse);
    expect(find.text(_zh), findsOneWidget);

    await openMenu(t, _zh);
    await t.tap(find.text(l10n.translateBarNever(langName('zh'))));
    await settle(t, 10);
    expect(f.store.settings.never, ['zh']);
    expect(rich(l10n.translateAction), findsNothing);
    expect(find.text(l10n.translateNeverDone(langName('zh'))), findsOneWidget);

    // ours has neither
    await openMenu(t, _ours);
    expect(find.text(l10n.translateAlwaysChat), findsNothing);
    await devClose(t);
  });

  testWidgets('a chat set to translate shows it translated', (t) async {
    await f.store.setChatAuto(_peer, true);
    await open(t);
    expect(find.text(_en), findsOneWidget);
    expect(rich(l10n.translateShowOriginal), findsOneWidget);
    await devClose(t);
  });

  testWidgets('reduced motion: no animation', (t) async {
    t.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await open(t, still: true);
    await t.tap(rich(l10n.translateAction));
    await settle(t);
    expect(find.text(_en), findsOneWidget);
    expect(t.takeException(), isNull);
    await devClose(t);
  });

  testWidgets('a timed message takes its translation with it', (t) async {
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': _zhSoon,
      'msg_uid': 'u-soon',
      'sent_at': 3,
      'burn_secs': 5,
      'burn_at': DateTime.now().millisecondsSinceEpoch + 5000,
    });
    await open(t);
    expect(rich(_zhSoon), findsOneWidget);
    final soon = find.byWidgetPredicate(
      (w) => w is TranslatedBody && w.text == _zhSoon,
    );
    await t.tap(
      find.descendant(of: soon, matching: rich(l10n.translateAction)),
    );
    await settle(t, 10);
    expect(rich(_enSoon), findsOneWidget);
    final chat = t.widget<TranslatedBody>(soon).chat!;
    expect(chat.of('u-soon').text, _enSoon);

    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5200)),
    );
    for (var i = 0; i < 6; i++) {
      await t.pump(const Duration(milliseconds: 500));
    }
    expect(rich(_enSoon), findsNothing);
    expect(chat.of('u-soon').text, isNull);
    // the other message keeps its own
    expect(find.text(_zh), findsOneWidget);
    await devClose(t);
  });

  // messages already on screen when auto comes on, or when the pack lands
  const sorry = '我今天在外面所以没有看手机哈哈哈哈';
  const sorryEn =
      'I was out today, so I did not look at my phone, haha';
  Future<void> older(MemDb m) => m.insert('messages', {
    'peer_id': _peer,
    'direction': 'in',
    'plaintext': sorry,
    'msg_uid': 'u-sorry',
    'sent_at': 3,
  });

  testWidgets('auto turned on: a message already on screen translates', (
    t,
  ) async {
    f = fakeHub(installed: true, words: {_zh: _en, sorry: sorryEn});
    TranslationHub.instance = f.hub;
    await older(m);
    await open(t);
    expect(find.text(sorry), findsOneWidget);
    await t.runAsync(() => f.hub.setChatAuto(_peer, true));
    await settle(t, 10);
    expect(find.text(sorryEn), findsOneWidget);
    expect(find.text(_en), findsOneWidget);
    await devClose(t);
  });

  testWidgets('auto on and the pack lands: messages on screen translate', (
    t,
  ) async {
    f = fakeHub(words: {_zh: _en, sorry: sorryEn});
    TranslationHub.instance = f.hub;
    await f.store.setChatAuto(_peer, true);
    await older(m);
    await open(t);
    expect(find.text(sorry), findsOneWidget);
    expect(find.text(sorryEn), findsNothing);
    f.backend.finish('zh');
    await t.runAsync(() => f.hub.downloads.refresh('zh'));
    await settle(t, 10);
    expect(find.text(sorryEn), findsOneWidget);
    expect(find.text(_en), findsOneWidget);
    await devClose(t);
  });

  testWidgets('auto: a translation that failed once is tried again', (t) async {
    f = fakeHub(installed: true, words: {_zh: _en, sorry: sorryEn});
    TranslationHub.instance = f.hub;
    await f.store.setChatAuto(_peer, true);
    await older(m);
    // the first one asked breaks in the library
    f.translator.breakNext = true;
    await open(t);
    await settle(t, 10);
    // tried again a little later, with no tap and nothing else changing
    await t.runAsync(
      () => Future<void>.delayed(
        kAutoAgainAfter + const Duration(milliseconds: 300),
      ),
    );
    await settle(t, 10);
    expect(find.text(sorryEn), findsOneWidget);
    expect(find.text(_en), findsOneWidget);
    await devClose(t);
  });

  // 我很开心😊: four characters, short of the three rough words an offer
  // needs, so the menu reads it by its script and its chat
  const like = '我很开心😊';
  Future<void> likeIn(MemDb m, List<String> before) async {
    var at = 10;
    for (final b in before) {
      await m.insert('messages', {
        'peer_id': _peer,
        'direction': 'in',
        'plaintext': b,
        'msg_uid': 'u-b$at',
        'sent_at': at++,
      });
    }
    await m.insert('messages', {
      'peer_id': _peer,
      'direction': 'in',
      'plaintext': like,
      'msg_uid': 'u-like',
      'sent_at': at,
    });
  }

  Future<void> likeTranslates(WidgetTester t) async {
    await openMenu(t, like);
    expect(find.text(l10n.translateAction), findsOneWidget);
    await t.tap(find.text(l10n.translateAction));
    await settle(t, 10);
    expect(rich('I am very happy'), findsOneWidget);
    expect(rich('😗'), findsWidgets);
    expect(rich(l10n.translateFrom(l10n.translateLangZh)), findsOneWidget);
  }

  testWidgets('我很开心😊 in a chinese chat translates from the menu', (t) async {
    f = fakeHub(
      installed: true,
      words: {_zh: _en, '我很开心': 'I am very happy'},
    );
    TranslationHub.instance = f.hub;
    await likeIn(m, [sorry]);
    await open(t);
    await likeTranslates(t);
    await devClose(t);
  });

  testWidgets('我很开心😊 with only short chinese around it translates too', (
    t,
  ) async {
    f = fakeHub(installed: true, words: {'我很开心': 'I am very happy'});
    TranslationHub.instance = f.hub;
    await m.delete('messages', where: 'msg_uid = ?', whereArgs: ['u-zh']);
    await likeIn(m, ['好的', '哈哈']);
    await open(t);
    await likeTranslates(t);
    await devClose(t);
  });

  testWidgets('我很开心😊 alone in the chat translates from the menu', (t) async {
    f = fakeHub(installed: true, words: {'我很开心': 'I am very happy'});
    TranslationHub.instance = f.hub;
    await m.delete('messages', where: 'msg_uid = ?', whereArgs: ['u-zh']);
    await likeIn(m, const []);
    await open(t);
    await likeTranslates(t);
    await devClose(t);
  });

  testWidgets('我很开心😊 for a reader of chinese: no Translate', (t) async {
    f = fakeHub(
      installed: true,
      settings: const TranslateSettings(wifiOnly: false, mine: ['zh']),
    );
    TranslationHub.instance = f.hub;
    await m.delete('messages', where: 'msg_uid = ?', whereArgs: ['u-zh']);
    await likeIn(m, ['好的']);
    await open(t);
    await openMenu(t, like);
    expect(find.text(l10n.commonCopy), findsWidgets);
    expect(find.text(l10n.translateAction), findsNothing);
    await devClose(t);
  });

  testWidgets('short polish lines translate pl to en from the menu', (t) async {
    const lines = {
      'jesteś tutaj': 'you are here',
      'część': 'hi there',
      'jestem tutaj i czekam': 'I am here and waiting',
    };
    f = fakeHub(installed: true, catalog: builtInCatalog, words: lines);
    TranslationHub.instance = f.hub;
    await m.delete('messages', where: 'msg_uid = ?', whereArgs: ['u-zh']);
    var at = 10;
    for (final l in lines.keys) {
      await m.insert('messages', {
        'peer_id': _peer,
        'direction': 'in',
        'plaintext': l,
        'msg_uid': 'u-pl$at',
        'sent_at': at++,
      });
    }
    await open(t);
    for (final e in lines.entries) {
      await openMenu(t, e.key);
      expect(find.text(l10n.translateAction), findsOneWidget, reason: e.key);
      await t.tap(find.text(l10n.translateAction));
      await settle(t, 10);
      expect(rich(e.value), findsOneWidget, reason: e.key);
    }
    expect(
      f.translator.asked.where((a) => a.startsWith('pl-en:')),
      hasLength(lines.length),
    );
    await devClose(t);
  });
}
