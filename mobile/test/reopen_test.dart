// SPDX-License-Identifier: GPL-3.0-or-later
// "Restart Kryfo" must end the process: a draft write stuck behind the
// trouble does not hold it, and a screen channel that is gone or that did
// not end the process is followed by the process's own
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/drafts.dart' show restartKeepingDrafts;
import 'package:kryfo/reopen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const screen = MethodChannel('halo/platform');
  const process = MethodChannel('halo/restart');

  tearDown(() {
    messenger.setMockMethodCallHandler(screen, null);
    messenger.setMockMethodCallHandler(process, null);
  });

  test('a stuck draft write does not hold the restart', () async {
    var reopened = false;
    await restartKeepingDrafts(
      () async => reopened = true,
      flush: () => Completer<void>().future,
      wait: const Duration(milliseconds: 50),
    );
    expect(reopened, isTrue);
  });

  test('no screen channel: the process channel reopens', () async {
    final asked = <String>[];
    messenger.setMockMethodCallHandler(process, (c) async {
      asked.add('process ${c.method}');
      return null;
    });
    await reopenApp(
      wait: Duration.zero,
      end: () => asked.add('end'),
      phone: true,
    );
    expect(asked, ['process reopen', 'end']);
  });

  test('a screen channel that did not end the process: the process channel '
      'next', () async {
    final asked = <String>[];
    messenger.setMockMethodCallHandler(screen, (c) async {
      asked.add('screen ${c.method}');
      return null;
    });
    messenger.setMockMethodCallHandler(process, (c) async {
      asked.add('process ${c.method}');
      return null;
    });
    final ok = await reopenApp(
      wait: Duration.zero,
      end: () => asked.add('end'),
      phone: true,
    );
    // still here after both: the process ends all the same
    expect(asked, ['screen reopen', 'process reopen', 'end']);
    expect(ok, isFalse);
  });

  test('a computer reopens on the screen channel alone', () async {
    final asked = <String>[];
    messenger.setMockMethodCallHandler(screen, (c) async {
      asked.add('screen ${c.method}');
      return null;
    });
    final ok = await reopenApp(end: () => asked.add('end'), phone: false);
    expect(asked, ['screen reopen']);
    expect(ok, isTrue);
  });
}
