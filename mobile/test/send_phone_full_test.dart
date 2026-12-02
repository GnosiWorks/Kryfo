// SPDX-License-Identifier: GPL-3.0-or-later
// a text the phone has no room to keep fails with a line that says the
// phone is full, not a bare try again. any other save failure stays quiet
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/album.dart' show AlbumTag;
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        appState,
        makePreKeyBundleB64,
        processPeerBundle,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateRefresh;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/widgets/hand_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'hand_find.dart';
import 'mem_db.dart';
import 'say_hi_fakes.dart';
import 'signal_kit.dart';
import 'sticker_test_util.dart';

const _peer = 'calm-grey-heron';

class _Db extends SayHiDb {
  _Db(super.mem);
  // what an outgoing save throws, null when it saves
  Object? fails;

  @override
  Future<void> saveMessage(
    String peerId,
    String direction,
    String plaintext, {
    int? burnAt,
    int? burnSecs,
    String? msgUid,
    String? replyTo,
    String? groupId,
    String? mediaPath,
    String? filePath,
    String? fileName,
    bool voiceDisguised = false,
    bool saved = false,
    int sent = 1,
    String? preview,
    bool secure = false,
    String? poll,
    String? sticker,
    int? sentAt,
    int? writtenAt,
    bool viaDev = false,
    AlbumTag? album,
    bool spoiler = false,
  }) async {
    if (direction == 'out' && fails != null) throw fails!;
    return super.saveMessage(
      peerId,
      direction,
      plaintext,
      msgUid: msgUid,
      replyTo: replyTo,
      sent: sent,
      sticker: sticker,
      sentAt: sentAt,
    );
  }
}

void main() {
  late _Db db;
  late Directory docs;

  setUpAll(() async {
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
    await processPeerBundle(_peer, await makePreKeyBundleB64(them));
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(SayHiRelay());
    docs = Directory.systemTemp.createTempSync('send_phone_full');
    mockChannel('plugins.flutter.io/path_provider', (_) async => docs.path);
    mockChannel('com.llfbandit.record/messages', (_) async => null);
    useLibrary();
    final m = MemDb();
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
      'plaintext': 'are you there',
      'sent_at': 1,
    });
    db = _Db(m);
    useDatabasesForTest(db, Session(db));
    await appState.refreshContacts();
  });

  tearDown(() {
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

  Future<void> sendText(WidgetTester t, String text) async {
    await devOpen(
      t,
      ChatScreen(
        peerHaloId: _peer,
        peerOnion: '',
        peerXPub: 'ab' * 32,
        avatarSeed: _peer,
      ),
    );
    await settle(t);
    await t.enterText(find.byType(TextField).last, text);
    // the mic makes way for the send button
    await t.pump();
    await t.pump(const Duration(milliseconds: 300));
    await t.pump();
    await t.tap(findHand(Hand.send));
    await t.pump();
    await t.pump(const Duration(milliseconds: 900));
    await settle(t);
  }

  testWidgets('a full phone says so', (t) async {
    db.fails = Exception(
      'DatabaseException(database or disk is full (code 13 SQLITE_FULL))',
    );
    await sendText(t, 'on my way');
    expect(find.text(l10n.commonPhoneFull), findsOneWidget);
    await devClose(t);
  });

  testWidgets('another save failure adds no line', (t) async {
    db.fails = StateError('closed');
    await sendText(t, 'on my way');
    expect(find.text(l10n.commonPhoneFull), findsNothing);
    await devClose(t);
  });
}
