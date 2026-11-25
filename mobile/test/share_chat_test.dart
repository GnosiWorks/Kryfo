// SPDX-License-Identifier: GPL-3.0-or-later
// send kryfo's own app file in a chat: its frame of parts, the cut and the
// join, who can take it, both sides' signature checks, and the cards. the
// engine's real check of real signatures is engine/appfile_ffi_test.go;
// here the checker is a fake that answers per path
import 'dart:io';

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/file_drop.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/share_offline/app_file.dart';
import 'package:kryfo/share_offline/share_api.dart';
import 'package:kryfo/share_offline/share_chat.dart';
import 'package:kryfo/share_offline/share_pick_screen.dart';
import 'package:kryfo/share_offline/share_session.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/transfers.dart';
import 'package:kryfo/typing.dart';

import 'share_offline_fakes.dart';

String hex(int c, [int n = 64]) => List.filled(n, c.toRadixString(16)).join();

Map<String, Object> partWire(int i, int size) => {
  'h': 'f1',
  'i': hex(i, 32),
  'k': hex(i),
  's': size,
  'c': dropPadChunks((size + kDropChunk - 1) ~/ kDropChunk),
  'd': hex(i + 1),
  't': hex(i + 2),
};

Map<String, Object> wholeWire(List<Map<String, Object>> parts, {String? sum}) {
  final frames = [for (final p in parts) DropFrame.fromWire(p)!];
  return DropFrame.whole(frames, sum: sum ?? hex(9)).toWire();
}

// answers for the paths it was told, null (not signed by the pin) for
// the rest. remembers what it was asked
class FakeChecker implements AppFileChecker {
  final ok = <String>{};
  final asked = <String>[];
  @override
  Future<AppFileInfo?> check(String path, String pin) async {
    asked.add(path);
    if (!ok.contains(path) || pin != kReleaseCert) return null;
    return const AppFileInfo(
      version: '0.6.4',
      cert: kReleaseCert,
      abis: ['arm64-v8a'],
    );
  }
}

Widget app(Widget home) => MaterialApp(
  theme: buildHaloTheme(),
  locale: const Locale('en'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  late FakeChecker checker;
  setUp(() {
    setL10nLocale(const Locale('en'));
    checker = FakeChecker();
    appFileChecker = checker;
    appFilePin = () async => kReleaseCert;
    appFiles.value = const {};
    fileWaits.value = const {};
  });

  group('the frame of parts', () {
    test('goes over the wire and back', () {
      final parts = [
        partWire(1, 40 * 1024 * 1024),
        partWire(2, 40 * 1024 * 1024),
      ];
      final w = wholeWire(parts);
      final f = DropFrame.fromWire(w)!;
      expect(f.whole, isTrue);
      expect(f.parts, hasLength(2));
      expect(f.size, 80 * 1024 * 1024);
      expect(f.size, greaterThan(kFreeFileBytes));
      expect(f.sum, hex(9));
      expect(f.parts[1].token, hex(4));
    });

    test('refuses anything off its shape', () {
      final a = partWire(1, 40 * 1024 * 1024), b = partWire(2, 30000000);
      // one part, too many, a part past the part size, a part twice
      expect(
        DropFrame.fromWire({
          ...wholeWire([a, b]),
          'p': [a],
        }),
        isNull,
      );
      expect(
        DropFrame.fromWire({
          ...wholeWire([a, b]),
          'p': [for (var i = 0; i < 11; i++) partWire(i, 1000000)],
        }),
        isNull,
      );
      final big = {...partWire(3, kFreeFileBytes), 'c': 0};
      expect(DropFrame.fromWire(wholeWire([a, b])..['p'] = [a, big]), isNull);
      expect(DropFrame.fromWire(wholeWire([a, b])..['p'] = [a, a]), isNull);
      // its own fields not its parts', no sum, a part without a token
      expect(DropFrame.fromWire(wholeWire([a, b])..['s'] = 1), isNull);
      expect(DropFrame.fromWire(wholeWire([a, b])..['i'] = hex(7, 32)), isNull);
      expect(DropFrame.fromWire(wholeWire([a, b])..['d'] = 'x'), isNull);
      final noToken = {...b}..remove('t');
      expect(
        DropFrame.fromWire(wholeWire([a, b])..['p'] = [a, noToken]),
        isNull,
      );
      // an ordinary frame past the limit stays refused
      expect(
        DropFrame.fromWire({...partWire(1, 1), 's': kFreeFileBytes + 1}),
        isNull,
      );
    });
  });

  group('parts on disk', () {
    test('sizes: only past the limit, about even, never past the most', () {
      expect(appPartSizes(kFreeFileBytes), isEmpty);
      expect(appPartSizes(kAppFileMost + 1), isEmpty);
      final s = appPartSizes(92300000);
      expect(s, hasLength(2));
      expect(s.reduce((a, b) => a + b), 92300000);
      expect(s.every((x) => x <= kAppPartBytes), isTrue);
      final u = appPartSizes(173000000);
      expect(u, hasLength(4));
      expect(u.reduce((a, b) => a + b), 173000000);
    });

    test('cut and joined give the same bytes, the parts go', () async {
      final dir = await Directory.systemTemp.createTemp('appfile');
      addTearDown(() => dir.delete(recursive: true));
      final src = File('${dir.path}/src')
        ..writeAsBytesSync(List.generate(100003, (i) => i * 7 % 251));
      final parts = await splitAppFile(src.path, '${dir.path}/parts', [
        50000,
        50003,
      ]);
      expect(parts, hasLength(2));
      await joinAppParts(parts, '${dir.path}/out');
      expect(File('${dir.path}/out').readAsBytesSync(), src.readAsBytesSync());
      expect(parts.every((p) => !File(p).existsSync()), isTrue);
    });
  });

  group('the receiver checks it itself', () {
    late Directory dir;
    late String joined;
    late String sum;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('appfile');
      final bytes = List.generate(4000, (i) => i % 256);
      File('${dir.path}/whole').writeAsBytesSync(bytes);
      sum = await sha256Of('${dir.path}/whole');
      final parts = await splitAppFile('${dir.path}/whole', '${dir.path}/p', [
        2000,
        2000,
      ]);
      joined = '${dir.path}/got.join';
      await joinAppParts(parts, joined);
    });
    tearDown(() => dir.delete(recursive: true));

    test('a file signed with the pinned key passes', () async {
      checker.ok.add(joined);
      final (info, why) = await checkJoinedAppFile(joined, sum);
      expect(info?.version, '0.6.4');
      expect(why, '');
      expect(File(joined).existsSync(), isTrue);
    });

    test('a wrongly signed file is refused and deleted', () async {
      // the checker knows no such signature: as the engine says of a file
      // signed with any key but the pinned one
      final (info, why) = await checkJoinedAppFile(joined, sum);
      expect(info, isNull);
      expect(why, 'error: sig');
      expect(checker.asked, [joined]);
      expect(File(joined).existsSync(), isFalse);
    });

    test(
      'a file the frame does not name is refused before any signature',
      () async {
        checker.ok.add(joined);
        File(joined).writeAsBytesSync([1, 2, 3], mode: FileMode.append);
        final (info, why) = await checkJoinedAppFile(joined, sum);
        expect(info, isNull);
        expect(why, 'error: sig');
        expect(checker.asked, isEmpty);
        expect(File(joined).existsSync(), isFalse);
      },
    );

    test('a check that cannot run is no verdict: kept to try again', () async {
      appFileChecker = _Throws();
      final (info, why) = await checkJoinedAppFile(joined, sum);
      expect(info, isNull);
      expect(why, 'error: check');
      expect(File(joined).existsSync(), isTrue);
    });

    test('a debug pin is no release pin', () async {
      checker.ok.add(joined);
      appFilePin = () async => kOtherCert;
      expect((await checkJoinedAppFile(joined, sum)).$2, 'error: sig');
    });

    test('the engine\'s answers', () {
      expect(appFileInfoOf('{"ok":false,"why":"sig"}'), isNull);
      expect(
        appFileInfoOf(
          '{"ok":true,"version":"0.6.4","cert":"$kReleaseCert",'
          '"abis":["arm64-v8a"]}',
        )?.abis,
        ['arm64-v8a'],
      );
      for (final bad in ['{"ok":false,"why":"gone"}', 'error', '[]', '{}']) {
        expect(
          () => appFileInfoOf(bad),
          throwsA(isA<AppFileCheckFailed>()),
          reason: bad,
        );
      }
    });
  });

  group('who can take it', () {
    test('by the caps their phone sent', () {
      expect(appFileReachOf('ak,cc,fb', 5), AppFileReach.ready);
      expect(appFileReachOf('cc,fb', 5), AppFileReach.old);
      expect(appFileReachOf('an,cc,fb', 5), AppFileReach.cant);
      expect(appFileReachOf('ak,an', 5), AppFileReach.ready);
      // a frame with no list at all: a version from before lists
      expect(appFileReachOf('', -5), AppFileReach.old);
      expect(appFileReachOf('', 0), AppFileReach.unknown);
    });

    test('only a build that takes it says so', () {
      final was = takesAppFiles;
      addTearDown(() => takesAppFiles = was);
      takesAppFiles = true;
      expect(myCaps, contains(kCapAppFile));
      expect(myCaps, isNot(contains(kCapNoAppFile)));
      expect(myGroupCaps, isNot(contains(kCapAppFile)));
      takesAppFiles = false;
      expect(myCaps, isNot(contains(kCapAppFile)));
      // play and computers say they never take it
      expect(myCaps, contains(kCapNoAppFile));
      expect(myGroupCaps, isNot(contains(kCapNoAppFile)));
      // a phone that says it is heard
      expect(capsFromWire(['ak', 'fb']), contains(kCapAppFile));
      expect(capsFromWire(['an', 'fb']), contains(kCapNoAppFile));
    });

    test('the app file name', () {
      expect(isAppFileName('Kryfo-0.6.4.apk'), isTrue);
      expect(isAppFileName('Kryfo-0.6.4.apk.exe'), isFalse);
      expect(isAppFileName('kryfo-0.6.4.apk'), isFalse);
      expect(isAppFileName('Kryfo-latest.apk'), isFalse);
      expect(appFileName('0.6.4'), 'Kryfo-0.6.4.apk');
    });
  });

  group('the sheet', () {
    late List<(String, AppFileSend)> opened;
    setUp(() {
      opened = [];
      openAppFileChat = (_, id, a) => opened.add((id, a));
      appFileTargets = () async => const [
        AppFileTarget(id: 'river-tiger-salt', reach: AppFileReach.ready),
        AppFileTarget(
          id: 'quiet-maple-ox',
          nickname: 'Omar',
          reach: AppFileReach.old,
        ),
        AppFileTarget(
          id: 'warm-cloud-pin',
          nickname: 'Sara',
          reach: AppFileReach.unknown,
        ),
      ];
    });

    Future<void> open(WidgetTester t) async {
      t.view.physicalSize = const Size(390, 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        app(
          Builder(
            builder: (c) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => showSendInChatSheet(c, testPack()),
                  child: const Text('go'),
                ),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
    }

    testWidgets('shows who can take it and who cannot', (t) async {
      await open(t);
      expect(find.text(l10n.shareChatLimit), findsOneWidget);
      expect(find.text(l10n.shareChatNeedsLatest), findsOneWidget);
      expect(find.text(l10n.shareChatUnknown), findsOneWidget);
      expect(find.text('Omar'), findsOneWidget);
      expect(find.text('river-tiger-salt'), findsOneWidget);
    });

    testWidgets('an older kryfo cannot be picked', (t) async {
      await open(t);
      await t.tap(find.text('Omar'));
      await t.pump();
      expect(find.text(l10n.shareChatNeedsLatestLine('Omar')), findsOneWidget);
      await t.tap(find.text('Sara'));
      await t.pump();
      expect(find.text(l10n.shareChatUnknownLine('Sara')), findsOneWidget);
      expect(opened, isEmpty);
      expect(checker.asked, isEmpty);
      await t.pump(const Duration(seconds: 5));
    });

    testWidgets('the own file is checked before a chat opens', (t) async {
      final pack = testPack();
      checker.ok.add(pack.own.path);
      // the version the check reads must be the pack's
      appFileChecker = _VersionChecker(checker, pack.version);
      await open(t);
      await t.tap(find.text('river-tiger-salt'));
      await t.pumpAndSettle();
      expect(opened, hasLength(1));
      expect(opened.first.$1, 'river-tiger-salt');
      expect(opened.first.$2.path, pack.own.path);
      expect(opened.first.$2.cert, kReleaseCert);
    });

    testWidgets('a wrongly signed own file is not sent', (t) async {
      await open(t);
      await t.tap(find.text('river-tiger-salt'));
      await t.pump();
      await t.pump();
      expect(opened, isEmpty);
      expect(checker.asked, [testPack().own.path]);
      expect(find.text(l10n.shareChatNotSent), findsOneWidget);
      await t.pump(const Duration(seconds: 5));
    });
  });

  group('the card', () {
    Future<void> card(WidgetTester t, {required bool out, String? path}) =>
        t.pumpWidget(
          app(
            Scaffold(
              body: Center(
                child: AppFileCard(
                  uid: 'u1',
                  isOut: out,
                  path: path,
                  sending: out,
                  onGet: (u) => got.add(u),
                  onPause: (_) {},
                ),
              ),
            ),
          ),
        );

    setUp(got.clear);

    testWidgets('before the check: no version, no signed line', (t) async {
      setFileWait(
        'u1',
        const FileWait(
          size: 92300000,
          state: WaitState.asks,
          rule: AutoGet.always,
          app: true,
        ),
      );
      expect(appFileShown('u1', false), isTrue);
      await card(t, out: false);
      expect(find.text(l10n.shareChatAppPlain), findsOneWidget);
      expect(find.textContaining('signed'), findsNothing);
      expect(find.textContaining('0.6.4'), findsNothing);
      await t.tap(find.text(l10n.shareChatDownload(l10n.shareMb(92))));
      expect(got, ['u1']);
    });

    testWidgets('a plain file named like it is no app file', (t) async {
      setFileWait(
        'u1',
        const FileWait(
          size: 9000000,
          state: WaitState.asks,
          rule: AutoGet.always,
        ),
      );
      expect(appFileShown('u1', false), isFalse);
    });

    testWidgets('a phone too full says so', (t) async {
      appFileFree['u1'] = 120000000;
      setFileWait(
        'u1',
        const FileWait(
          size: 92300000,
          state: WaitState.asks,
          rule: AutoGet.always,
          app: true,
          full: true,
        ),
      );
      await card(t, out: false);
      expect(
        find.text(l10n.shareChatNoSpace(l10n.shareMb(92), l10n.shareMb(120))),
        findsOneWidget,
      );
    });

    testWidgets('once checked: version, words, save and pass it on', (t) async {
      setAppFile(
        'u1',
        const AppFileFacts(
          version: '0.6.4',
          size: 92300000,
          words: kReleaseWords,
          out: false,
        ),
      );
      SharePack? passed;
      passPackForTest = (p) async {
        passed = testPack();
        return passed;
      };
      addTearDown(() => passPackForTest = null);
      await card(t, out: false, path: '/x/f_u1.apk');
      expect(find.text(l10n.shareChatAppTitle('0.6.4')), findsOneWidget);
      expect(
        find.text(l10n.shareChatWords(kReleaseWords.join(' '))),
        findsOneWidget,
      );
      expect(find.text(l10n.shareChatInstallLine), findsOneWidget);
      await t.tap(find.text(l10n.shareChatPass));
      await t.pumpAndSettle();
      expect(passed, isNotNull);
      expect(find.byType(SharePickScreen), findsOneWidget);
    });

    testWidgets('ours while it goes', (t) async {
      setAppFile(
        'u1',
        const AppFileFacts(
          version: '0.6.4',
          size: 92300000,
          words: kReleaseWords,
          out: true,
        ),
      );
      expect(appFileShown('u1', true), isTrue);
      expect(appFileShown('u1', false), isFalse);
      await card(t, out: true);
      expect(find.text(l10n.shareChatAppTitle('0.6.4')), findsOneWidget);
      expect(find.text(l10n.shareChatSending(0, 92)), findsOneWidget);
      expect(find.text(l10n.shareChatSave), findsNothing);
    });
  });
}

final got = <String>[];

Future<String> sha256Of(String path) async =>
    sha256.convert(await File(path).readAsBytes()).toString();

class _Throws implements AppFileChecker {
  @override
  Future<AppFileInfo?> check(String path, String pin) =>
      throw const AppFileCheckFailed('gone');
}

// the fake's answer with the pack's own version
class _VersionChecker implements AppFileChecker {
  final FakeChecker inner;
  final String version;
  _VersionChecker(this.inner, this.version);
  @override
  Future<AppFileInfo?> check(String path, String pin) async {
    final r = await inner.check(path, pin);
    return r == null
        ? null
        : AppFileInfo(version: version, cert: r.cert, abis: r.abis);
  }
}
