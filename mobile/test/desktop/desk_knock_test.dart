// SPDX-License-Identifier: GPL-3.0-or-later
// kryfo's own knock on a computer: with each post that would have made a
// sound, beside a silent notification, once per burst, never under do not
// disturb, never with the system sound or none picked
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications_linux/flutter_local_notifications_linux.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desk_knock.dart';
import 'package:kryfo/desktop/desktop_audio.dart'
    show AudioPipe, VoiceKind, voiceKindOf;
import 'package:kryfo/desktop/desktop_mode.dart' show DeskSound, deskSound;
import 'package:kryfo/desktop/desktop_start.dart';
import 'package:kryfo/desktop/win_audio.dart' show notePcm;

class _Pipe implements AudioPipe {
  _Pipe(this.log, {this.loads = true});
  final List<String> log;
  final bool loads;
  @override
  Future<Duration?> load(String path) async {
    log.add('load $path');
    return loads ? const Duration(milliseconds: 380) : null;
  }

  @override
  void play() => log.add('play');
  @override
  void dispose() => log.add('gone');
  @override
  void pause() {}
  @override
  void seek(Duration to) {}
  @override
  void volume(double v) {}
  @override
  Duration position() => Duration.zero;
  @override
  bool ended() => false;
  @override
  String? failed() => null;
}

class _Linux extends QuietLinuxNotifications {
  _Linux() : super(locked: ValueNotifier(false));
  final quiets = <bool>[];
  @override
  Future<void> post({
    required int id,
    required String title,
    required String body,
    String? payload,
    bool quiet = false,
  }) async => quiets.add(quiet);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<String> log;
  late DateTime now;
  var dnd = false;

  DeskKnock knock({bool loads = true}) => DeskKnock(
    pipe: () => _Pipe(log, loads: loads),
    quiet: () async => dnd,
    path: '/k/data/message.wav',
    now: () => now,
  );

  setUp(() {
    log = [];
    now = DateTime(2026, 11, 16, 12);
    dnd = false;
    deskSound.value = DeskSound.kryfo;
  });
  tearDown(() {
    deskKnock = null;
    deskSound.value = DeskSound.kryfo;
  });

  test('the knock sits in the bundle\'s data folder', () {
    expect(
      knockPath(exe: '/app/lib/kryfo/kryfo'),
      '/app/lib/kryfo/data/message.wav',
    );
  });

  test('the shipped file is a wav both players take', () {
    final wav = File('sounds/message.wav').readAsBytesSync();
    expect(voiceKindOf(wav.sublist(0, 12)), VoiceKind.wav);
    final pcm = notePcm(wav);
    expect(pcm, isNotNull);
    final (_, len, channels, rate) = pcm!;
    expect((channels, rate), (1, 48000));
    // a short knock, not a ring
    expect(len ~/ (2 * channels) / rate, lessThan(1));
  });

  test('linux asks the runner, and plays when it cannot', () async {
    const ch = MethodChannel('kryfo/desk_knock_test');
    final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    addTearDown(() => m.setMockMethodCallHandler(ch, null));
    Object? answer;
    final asked = <String>[];
    m.setMockMethodCallHandler(ch, (c) async {
      asked.add(c.method);
      if (answer is Exception) throw answer;
      return answer;
    });
    answer = true;
    expect(await systemQuiet(channel: ch), isTrue);
    answer = false;
    expect(await systemQuiet(channel: ch), isFalse);
    answer = null;
    expect(await systemQuiet(channel: ch), isFalse);
    answer = PlatformException(code: 'x');
    expect(await systemQuiet(channel: ch), isFalse);
    expect(asked, everyElement('notifyQuiet'));
  }, skip: !Platform.isLinux);

  test('the linux runner answers notifyQuiet', () {
    final cc = File('linux/runner/my_application.cc').readAsStringSync();
    expect(cc, contains('"notifyQuiet"'));
    expect(cc, contains('"show-banners"'));
    expect(cc, contains('"Inhibited"'));
    expect(cc, contains('"/do-not-disturb"'));
  });

  test('plays the file once, then lets the player go', () async {
    expect(await knock().play(), isTrue);
    expect(log, ['load /k/data/message.wav', 'play']);
    await Future<void>.delayed(const Duration(milliseconds: 750));
    expect(log.last, 'gone');
  });

  test('a burst knocks once, the next after the gap', () async {
    final k = knock();
    expect(await k.play(), isTrue);
    now = now.add(const Duration(milliseconds: 400));
    expect(await k.play(), isFalse);
    now = now.add(const Duration(milliseconds: 1200));
    expect(await k.play(), isTrue);
    expect(log.where((l) => l == 'play').length, 2);
  });

  test('do not disturb keeps it quiet', () async {
    dnd = true;
    expect(await knock().play(), isFalse);
    expect(log, isEmpty);
  });

  test('a file that does not load plays nothing and is let go', () async {
    expect(await knock(loads: false).play(), isFalse);
    expect(log, ['load /k/data/message.wav', 'gone']);
  });

  test('only kryfo sounds knock, and never for a quiet post', () async {
    deskKnock = knock();
    knockWith(quiet: true);
    await pumpEventQueue();
    expect(log, isEmpty);
    deskSound.value = DeskSound.system;
    knockWith(quiet: false);
    deskSound.value = DeskSound.off;
    knockWith(quiet: false);
    await pumpEventQueue();
    expect(log, isEmpty);
    deskSound.value = DeskSound.kryfo;
    knockWith(quiet: false);
    await pumpEventQueue();
    expect(log, contains('play'));
  });

  test('windows: focus assist or a full screen app is quiet', () {
    expect(windowsQuietOf(), isFalse);
    expect(windowsQuietOf(focus: 0, shell: 5), isFalse);
    // the lock plays, as its toasts do
    expect(windowsQuietOf(focus: 0, shell: 1), isFalse);
    expect(windowsQuietOf(focus: 1, shell: 5), isTrue);
    expect(windowsQuietOf(focus: 2), isTrue);
    for (final s in [2, 3, 4, 6, 7]) {
      expect(windowsQuietOf(focus: 0, shell: s), isTrue, reason: '$s');
    }
  });

  group('linux', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('kryfo sounds: a silent post and the knock beside it', () async {
      deskKnock = knock();
      final n = _Linux();
      await n.show(id: 1, title: 'Wren', body: 'hi');
      await pumpEventQueue();
      expect(n.quiets, [false]);
      expect(quietDetails(quiet: n.quiets.single).suppressSound, isTrue);
      expect(log, contains('play'));
    });

    test('a post sent without sound stays silent, no knock', () async {
      deskKnock = knock();
      final n = _Linux();
      await n.show(
        id: 1,
        title: 'Wren',
        body: 'hi',
        notificationDetails: const LinuxNotificationDetails(
          suppressSound: true,
        ),
      );
      await pumpEventQueue();
      expect(n.quiets, [true]);
      expect(log, isEmpty);
      // the system sound picked: still silent
      deskSound.value = DeskSound.system;
      expect(quietDetails(quiet: true).suppressSound, isTrue);
      expect(quietDetails().suppressSound, isFalse);
    });
  });
}
