// SPDX-License-Identifier: GPL-3.0-or-later
// the composer's + and its sheet: what folds while typing, what the sheet
// holds in a chat, a group and on a computer, and the timer on the +
import 'dart:io';

import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;

import 'package:flutter/material.dart' hide Curve;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devchat/dev_chat.dart' show devChatTables;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show
        HaloDb,
        appState,
        makePreKeyBundleB64,
        processPeerBundle,
        useDatabasesForTest,
        useEngineForTest,
        AppStateRoute,
        AppStateRefresh;
import 'package:kryfo/polls.dart' show PollVote;
import 'package:kryfo/screens/chat_screen.dart';
import 'package:kryfo/screens/group_chat_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/stickers/sticker_pack.dart' show StickerLibrary;
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/burn_sheet.dart' show FlameTime;
import 'package:kryfo/widgets/plus_sheet.dart';
import 'signal_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'mem_db.dart';
import 'pin_flow_fakes.dart' show app, phone;
import 'say_hi_fakes.dart';

const _peer = 'amber-new-river';
const _group = 'g1';

// a group with nothing in it yet, as the group screen reads it
class _GroupDb implements HaloDb {
  @override
  HaloContainer get container => HaloContainer.everyday;
  @override
  Future<Map<String, Object?>?> getGroup(String groupId) async => {
    'group_id': _group,
    'name': 'Friends',
    'is_admin': 0,
  };
  @override
  Future<bool> groupExists(String groupId) async => true;
  // a chat that sent a file before asks the list to look again
  @override
  Future<List<Map<String, Object?>>> loadGroups() async => [];
  @override
  Future<String?> getGroupAtmosphere(String groupId) async => null;
  @override
  Future<List<String>> getGroupMembers(String groupId) async => ['a', 'b'];
  @override
  Future<Set<String>> blockedIds() async => {};
  @override
  Future<List<Map<String, Object?>>> groupMessagesPage(
    String groupId, {
    int? beforeRowid,
    int? beforeAt,
    int limit = 60,
  }) async => [];
  @override
  Future<List<Map<String, Object?>>> loadGroupMessages(String groupId) async =>
      [];
  @override
  Future<List<Map<String, Object?>>> groupMessagesAfter(
    String groupId,
    int afterRowid,
  ) async => [];
  @override
  Future<Map<String, List<MapEntry<String, String>>>> loadReactionsFor(
    List<String> msgUids,
  ) async => {};
  @override
  Future<Map<String, Map<String, PollVote>>> pollVotesFor(
    List<String> uids,
  ) async => {};
  @override
  Future<Map<String, ({int have, int of, int gaveUp})>> groupFileReach(
    String groupId,
  ) async => {};
  @override
  Future<List<Map<String, Object?>>> pinnedIn({
    String? peerId,
    String? groupId,
  }) async => [];
  @override
  Future<Map<String, Object?>?> shieldFor(String haloId) async => null;
  @override
  Future<void> markRoomSeen(String groupId) async {}
  @override
  Future<void> clearGroupUnread(String groupId) async {}
  @override
  dynamic noSuchMethod(Invocation i) =>
      throw UnimplementedError('${i.memberName}');
}

// a group nobody else is in yet
class _LoneGroupDb extends _GroupDb {
  @override
  Future<List<String>> getGroupMembers(String groupId) async => [];
}

TextEditingController _ctrl(WidgetTester t) =>
    t.widget<TextField>(find.byType(TextField)).controller!;

Finder get _plus => find.byKey(const ValueKey('plus'));
Finder _tile(PlusKind k) => find.byKey(ValueKey('plus-${k.name}'));
Finder get _timerRow => find.byKey(const ValueKey('plus-timer'));
Finder get _camera => find.byIcon(Icons.photo_camera_outlined);

// the chat with [_peer]
Future<void> _chat(
  WidgetTester t, {
  bool still = false,
  bool accepted = true,
}) async {
  final mem = MemDb();
  await devChatTables(mem, now: 1);
  await mem.insert('contacts', {
    'halo_id': _peer,
    'onion': '',
    'xpub': 'ab' * 32,
    'first_seen': 1,
    'last_seen': 1,
    'accepted': accepted ? 1 : 0,
    // a friend: a request to a stranger takes no file
    'back_paired': accepted ? 1 : 0,
  });
  final db = SayHiDb(mem);
  useDatabasesForTest(db, Session(db));
  await appState.refreshContacts();
  phone(t);
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  setL10nLocale(const Locale('en'));
  await t.pumpWidget(
    devApp(
      const ChatScreen(
        peerHaloId: _peer,
        peerOnion: '',
        peerXPub: '',
        avatarSeed: _peer,
      ),
      still: still,
    ),
  );
  for (var i = 0; i < 6; i++) {
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _group_(WidgetTester t, {bool lone = false}) async {
  phone(t);
  final db = lone ? _LoneGroupDb() : _GroupDb();
  useDatabasesForTest(db, Session(db));
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
  setL10nLocale(const Locale('en'));
  await t.pumpWidget(app(const GroupChatScreen(groupId: _group)));
  await t.pump(const Duration(seconds: 1));
}

Future<void> _closeGroup(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pump(const Duration(seconds: 2));
}

Future<void> _open(WidgetTester t) async {
  await t.tap(_plus);
  await t.pump();
  await t.pump(const Duration(milliseconds: 700));
}

Future<void> _shut(WidgetTester t) async {
  // a tap on the dimmed thread
  await t.tapAt(const Offset(200, 120));
  await t.pump();
  await t.pump(const Duration(milliseconds: 300));
}

// the bare bar: the +, what folds, a field
class _Bar extends StatefulWidget {
  final bool timerOn;
  final List<String> taps;
  // null: a chat's tiles on a phone
  final List<PlusKind>? kinds;
  const _Bar({required this.taps, this.timerOn = false, this.kinds});
  @override
  State<_Bar> createState() => _BarState();
}

class _BarState extends State<_Bar> {
  final ctrl = TextEditingController();
  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        const Expanded(child: SizedBox.expand()),
        PlusBar(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                ComposerPlus(
                  timerOn: widget.timerOn,
                  secs: 3600,
                  onTimer: () => widget.taps.add('timer'),
                  tiles: () => [
                    for (final k
                        in widget.kinds ??
                            plusKinds(group: false, desktop: false))
                      PlusTile(k, () => widget.taps.add(k.name)),
                  ],
                ),
                FlameTime(on: widget.timerOn, secs: 3600),
                FoldWhileTyping(
                  controller: ctrl,
                  child: const SizedBox(
                    key: ValueKey('folds'),
                    width: 38,
                    height: 40,
                  ),
                ),
                Expanded(child: TextField(controller: ctrl)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

void main() {
  late Directory docs;

  setUpAll(() async {
    final me = testKeyPair();
    await signalSession.bootstrap(
      database: MemDb(),
      xPubBytes: me.publicKey.serialize().sublist(1),
      xPrivBytes: me.privateKey.serialize(),
    );
    final pair = testKeyPair();
    final amber = SignalSession();
    await amber.bootstrap(
      database: MemDb(),
      xPubBytes: pair.publicKey.serialize().sublist(1),
      xPrivBytes: pair.privateKey.serialize(),
    );
    await processPeerBundle(_peer, await makePreKeyBundleB64(amber));
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'battery_opt_prompt_seen': true,
      'miui_autostart_prompt_seen': true,
    });
    FlutterSecureStorage.setMockInitialValues({'send_mode': 'balanced'});
    appState.sendModeForTest = 'balanced';
    useEngineForTest(SayHiRelay());
    docs = Directory.systemTemp.createTempSync('composer_plus');
    mockChannel('plugins.flutter.io/path_provider', (_) async => docs.path);
    mockChannel('com.llfbandit.record/messages', (_) async => null);
    StickerLibrary.use(StickerLibrary(const []));
    setL10nLocale(const Locale('en'));
  });

  tearDown(() {
    StickerLibrary.use(null);
    mockChannel('plugins.flutter.io/path_provider', null);
    mockChannel('com.llfbandit.record/messages', null);
    docs.deleteSync(recursive: true);
  });

  test('the tiles per kind of chat, in order', () {
    expect(plusKinds(group: false, desktop: false), [
      PlusKind.photos,
      PlusKind.file,
      PlusKind.introduce,
    ]);
    expect(plusKinds(group: true, desktop: false), [
      PlusKind.photos,
      PlusKind.file,
      PlusKind.poll,
    ]);
    // a computer's file button is in the bar
    expect(plusKinds(group: false, desktop: true), [
      PlusKind.photos,
      PlusKind.introduce,
    ]);
    expect(plusKinds(group: true, desktop: true), [
      PlusKind.photos,
      PlusKind.poll,
    ]);
    // a request still waiting sends words alone; someone blocked is not
    // introduced
    expect(plusKinds(group: false, desktop: false, media: false), [
      PlusKind.introduce,
    ]);
    expect(plusKinds(group: false, desktop: false, introduce: false), [
      PlusKind.photos,
      PlusKind.file,
    ]);
  });

  for (final still in [false, true]) {
    final tag = still ? ' (reduced motion)' : '';
    testWidgets('what sits beside the + folds while typing$tag', (t) async {
      await t.pumpWidget(devApp(_Bar(taps: []), still: still));
      final folds = find.byKey(const ValueKey('folds'));
      final field = find.byType(TextField);
      double shown() => t
          .getSize(
            find.ancestor(of: folds, matching: find.byType(ClipRect)).first,
          )
          .width;
      expect(shown(), 38);
      final wide = t.getSize(field).width;

      await t.enterText(field, 'on my way');
      await t.pump();
      if (still) {
        // no width on the move: it fades where it is, then is gone
        await t.pump(const Duration(milliseconds: 80));
        expect(shown(), 38);
      } else {
        await t.pump(const Duration(milliseconds: 80));
        expect(shown(), inExclusiveRange(0, 38));
      }
      await t.pump(const Duration(milliseconds: 200));
      expect(shown(), 0);
      expect(t.getSize(field).width, wide + 38);
      expect(_plus, findsOneWidget, reason: 'the + stays');

      // spaces alone are not words
      await t.enterText(field, '   ');
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(shown(), 38);
      expect(t.getSize(field).width, wide);
    });

    testWidgets('the sheet opens from the +, closes, and a tile runs once '
        'it has$tag', (t) async {
      final taps = <String>[];
      await t.pumpWidget(devApp(_Bar(taps: taps), still: still));
      expect(find.bySemanticsLabel(l10n.plusAdd), findsOneWidget);
      await _open(t);
      // the + is the way out now
      expect(find.bySemanticsLabel(l10n.commonClose), findsWidgets);
      expect(find.text(l10n.chatTimedMessages), findsOneWidget);
      expect(find.text(l10n.commonOff), findsOneWidget);
      expect(find.text(l10n.plusPhotos), findsOneWidget);
      expect(find.text(l10n.plusFile), findsOneWidget);
      expect(find.text(l10n.plusIntroduce), findsOneWidget);
      // the card sits over the bar, its bottom ten above it
      final card = t.getRect(_timerRow);
      final bar = t.getRect(find.byType(PlusBar));
      expect(card.bottom, lessThan(bar.top));
      expect(card.left, greaterThanOrEqualTo(bar.left + 10));

      await _shut(t);
      expect(_timerRow, findsNothing);
      expect(taps, isEmpty);
      expect(find.bySemanticsLabel(l10n.plusAdd), findsOneWidget);

      await _open(t);
      await t.tap(_tile(PlusKind.file));
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(taps, ['file']);
      expect(_timerRow, findsNothing);

      await _open(t);
      await t.tap(_timerRow);
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(taps, ['file', 'timer']);
    });
  }

  testWidgets('every tile it is given has a place, past three in a row', (
    t,
  ) async {
    final taps = <String>[];
    await t.pumpWidget(devApp(_Bar(taps: taps, kinds: PlusKind.values)));
    await _open(t);
    for (final k in PlusKind.values) {
      expect(_tile(k), findsOneWidget, reason: k.name);
    }
    // the fourth starts a second row
    expect(
      t.getCenter(_tile(PlusKind.values[3])).dy,
      greaterThan(t.getCenter(_tile(PlusKind.values[0])).dy),
    );
    await t.tap(_tile(PlusKind.values[3]));
    await t.pump();
    await t.pump(const Duration(milliseconds: 300));
    expect(taps, [PlusKind.values[3].name]);
  });

  group('the field on a computer', () {
    setUp(() => onDesktop = true);
    tearDown(() => onDesktop = false);

    testWidgets('closed with nothing picked, the field has the caret again', (
      t,
    ) async {
      final taps = <String>[];
      await t.pumpWidget(devApp(_Bar(taps: taps)));
      await t.tap(find.byType(TextField));
      await t.pump();
      bool focused() =>
          t.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus;
      expect(focused(), isTrue);
      await _open(t);
      expect(focused(), isFalse);
      await _shut(t);
      expect(focused(), isTrue);
      // a tile picked: what it opens keeps the focus
      await _open(t);
      await t.tap(_tile(PlusKind.photos));
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(taps, ['photos']);
      expect(focused(), isFalse);
    });
  });

  testWidgets('let go while it rises, the sheet leaves without a jump', (
    t,
  ) async {
    await t.pumpWidget(devApp(_Bar(taps: [])));
    await t.tap(_plus);
    await t.pump();
    await t.pump(const Duration(milliseconds: 60));
    expect(_timerRow, findsOneWidget);
    await t.tapAt(const Offset(200, 120));
    await t.pump();
    await t.pump(const Duration(milliseconds: 200));
    expect(_timerRow, findsNothing);
    expect(t.takeException(), isNull);
  });

  testWidgets('a timer on: the + is amber with a flame mark and the time, '
      'a hold opens the timer', (t) async {
    final taps = <String>[];
    await t.pumpWidget(devApp(_Bar(taps: taps)));
    Color circle() =>
        (t
                    .widget<AnimatedContainer>(
                      find.descendant(
                        of: _plus,
                        matching: find.byType(AnimatedContainer),
                      ),
                    )
                    .decoration!
                as BoxDecoration)
            .color!;
    double mark() => t
        .widget<AnimatedOpacity>(
          find.ancestor(
            of: find.byKey(const ValueKey('plus-flame')),
            matching: find.byType(AnimatedOpacity),
          ),
        )
        .opacity;
    expect(circle(), HaloColors.surface3);
    expect(mark(), 0);
    expect(find.text('1h'), findsNothing);

    await t.pumpWidget(devApp(_Bar(taps: taps, timerOn: true)));
    await t.pump(const Duration(milliseconds: 400));
    expect(circle(), HaloColors.amber);
    expect(mark(), 1);
    expect(find.text('1h'), findsOneWidget);
    expect(
      find.bySemanticsLabel('${l10n.plusAdd}, ${l10n.chatTimedMessages}, 1h'),
      findsOneWidget,
    );
    // typing leaves the + and its time as they are
    await t.enterText(find.byType(TextField), 'hello');
    await t.pump(const Duration(milliseconds: 300));
    expect(circle(), HaloColors.amber);
    expect(find.text('1h'), findsOneWidget);

    await t.longPress(_plus);
    await t.pump();
    expect(taps, ['timer']);
    expect(_timerRow, findsNothing, reason: 'the hold skips the sheet');

    // the sheet's row shows the time set
    await _open(t);
    expect(
      find.descendant(of: _timerRow, matching: find.text('1h')),
      findsOneWidget,
    );
    expect(find.text(l10n.commonOff), findsNothing);
    await _shut(t);
  });

  testWidgets('a chat: + and camera in the bar, the sheet holds photos, '
      'file and introduce', (t) async {
    await _chat(t);
    expect(_plus, findsOneWidget);
    expect(_camera, findsOneWidget);
    expect(find.byIcon(Icons.add_photo_alternate_outlined), findsNothing);
    expect(find.bySemanticsLabel(l10n.plusSendFile), findsNothing);

    await _open(t);
    expect(_timerRow, findsOneWidget);
    expect(_tile(PlusKind.photos), findsOneWidget);
    expect(_tile(PlusKind.file), findsOneWidget);
    expect(_tile(PlusKind.introduce), findsOneWidget);
    expect(_tile(PlusKind.poll), findsNothing);
    // in order
    expect(
      t.getCenter(_tile(PlusKind.photos)).dx,
      lessThan(t.getCenter(_tile(PlusKind.file)).dx),
    );
    expect(
      t.getCenter(_tile(PlusKind.file)).dx,
      lessThan(t.getCenter(_tile(PlusKind.introduce)).dx),
    );
    // the row opens today's timer sheet
    await t.tap(_timerRow);
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text(l10n.chatHowLongAfterReading), findsOneWidget);
    expect(find.text(l10n.chat30Seconds), findsOneWidget);
    await t.tap(find.text(l10n.chat1Hour));
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    // the timer is on the +
    expect(
      find.bySemanticsLabel('${l10n.plusAdd}, ${l10n.chatTimedMessages}, 1h'),
      findsOneWidget,
    );

    // typing folds the camera away, the + stays
    await t.enterText(find.byType(TextField), 'on my way');
    await t.pump();
    await t.pump(const Duration(milliseconds: 300));
    expect(_camera.hitTestable(), findsNothing);
    expect(_plus, findsOneWidget);
    // and the sheet still opens, the words kept
    await _open(t);
    expect(_tile(PlusKind.photos), findsOneWidget);
    await _shut(t);
    expect(_ctrl(t).text, 'on my way');
    _ctrl(t).clear();
    await devClose(t);
  });

  testWidgets('a request not accepted yet: introduce someone is shown dimmed '
      'and says to accept them first', (t) async {
    await _chat(t, accepted: false);
    await _open(t);
    expect(_tile(PlusKind.introduce), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        '${l10n.plusIntroduce}, ${l10n.chatAcceptThemFirst}',
      ),
      findsOneWidget,
    );
    await t.tap(_tile(PlusKind.introduce));
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text(l10n.chatAcceptThemFirst), findsWidgets);
    expect(find.text(l10n.introduceIntroduceTo(_peer)), findsNothing);
    // the sheet stays: nothing was picked
    expect(_timerRow, findsOneWidget);
    await _shut(t);
    await devClose(t);
  });

  testWidgets('a chat: introduce someone opens the introduce sheet', (t) async {
    await _chat(t);
    await _open(t);
    await t.tap(_tile(PlusKind.introduce));
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text(l10n.introduceIntroduceTo(_peer)), findsOneWidget);
    await devClose(t);
  });

  testWidgets('a group with nobody else in it: the poll tile says so and '
      'opens no poll', (t) async {
    await _group_(t, lone: true);
    await _open(t);
    await t.tap(_tile(PlusKind.poll));
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text(l10n.pollNewTitle), findsNothing);
    expect(find.text(l10n.groupChatNobodyToReadIt), findsWidgets);
    await _closeGroup(t);
  });

  testWidgets('a group: the sheet holds photos, file and poll', (t) async {
    await _group_(t);
    expect(_plus, findsOneWidget);
    expect(_camera, findsOneWidget);
    expect(find.byIcon(Icons.add_photo_alternate_outlined), findsNothing);
    await _open(t);
    expect(_timerRow, findsOneWidget);
    expect(_tile(PlusKind.photos), findsOneWidget);
    expect(_tile(PlusKind.file), findsOneWidget);
    expect(_tile(PlusKind.poll), findsOneWidget);
    expect(_tile(PlusKind.introduce), findsNothing);
    await t.tap(_tile(PlusKind.poll));
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text(l10n.pollNewTitle), findsOneWidget);
    await _closeGroup(t);
  });

  group('on a computer', () {
    setUp(() => onDesktop = true);
    tearDown(() => onDesktop = false);

    testWidgets('a chat: the file button sits beside the +, no camera, and '
        'the sheet has no file tile', (t) async {
      await _chat(t);
      expect(_plus, findsOneWidget);
      expect(_camera, findsNothing);
      expect(find.bySemanticsLabel(l10n.plusSendFile), findsOneWidget);
      await _open(t);
      expect(_tile(PlusKind.photos), findsOneWidget);
      expect(_tile(PlusKind.file), findsNothing);
      expect(_tile(PlusKind.introduce), findsOneWidget);
      expect(_tile(PlusKind.poll), findsNothing);
      await _shut(t);
      // the file button folds while typing as the camera does
      await t.enterText(find.byType(TextField), 'hello');
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
      expect(
        find.bySemanticsLabel(l10n.plusSendFile).hitTestable(),
        findsNothing,
      );
      _ctrl(t).clear();
      await devClose(t);
    });

    testWidgets('a group: photos and poll', (t) async {
      await _group_(t);
      expect(_camera, findsNothing);
      expect(find.bySemanticsLabel(l10n.plusSendFile), findsOneWidget);
      await _open(t);
      expect(_tile(PlusKind.photos), findsOneWidget);
      expect(_tile(PlusKind.poll), findsOneWidget);
      expect(_tile(PlusKind.file), findsNothing);
      expect(_tile(PlusKind.introduce), findsNothing);
      await _shut(t);
      await _closeGroup(t);
    });
  });
}
