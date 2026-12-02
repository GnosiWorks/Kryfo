// SPDX-License-Identifier: GPL-3.0-or-later
// where "Open with…" is offered on a computer: an everyday chat's file, after
// a one-time note; never a hidden chat's, never in the decoy, which save
// instead. a phone keeps it as it was
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/desktop/desktop_mode.dart' show onDesktop;
import 'package:kryfo/file_kind.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/file_actions.dart';
import 'package:kryfo/widgets/file_sheet.dart';
import 'package:kryfo/widgets/text_viewer.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late Directory tmp;
  late List<String> calls;
  var notes = 0;
  var noteSays = true;

  setUp(() {
    tmp = Directory.systemTemp.createTempSync('kryfo-openwith-');
    Directory('${tmp.path}/media').createSync();
    Directory('${tmp.path}/media_k2').createSync();
    SharedPreferences.setMockInitialValues({});
    lockState.openForTest();
    onDesktop = true;
    calls = [];
    notes = 0;
    noteSays = true;
    outsideNoteForTest = () async {
      notes++;
      return noteSays;
    };
    setL10nLocale(const Locale('en'));
  });
  tearDown(() {
    onDesktop = false;
    lockState.inDecoy = false;
    lockState.unloadForTest();
    outsideNoteForTest = null;
    tmp.deleteSync(recursive: true);
  });

  File put(String leaf) =>
      File('${tmp.path}/$leaf')..writeAsStringSync('words\n');

  void listen(WidgetTester t) {
    for (final ch in ['halo/platform', 'halo/tools']) {
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        MethodChannel(ch),
        (c) async {
          calls.add(c.method);
          return switch (c.method) {
            'openFile' => true,
            _ => null,
          };
        },
      );
      addTearDown(
        () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          MethodChannel(ch),
          null,
        ),
      );
    }
  }

  Future<BuildContext> host(WidgetTester t, [Widget? child]) async {
    await t.pumpWidget(
      MaterialApp(
        theme: buildHaloTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child ?? const SizedBox()),
      ),
    );
    return t.element(find.byType(Scaffold));
  }

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 30; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 30)),
      );
      await t.pump(const Duration(milliseconds: 200));
    }
  }

  test('offered for an everyday chat\'s file only, and never in the decoy', () {
    expect(openWithOffered('${tmp.path}/media/in_a.pdf'), isTrue);
    // a hidden chat's or the decoy's folder goes by number
    expect(openWithOffered('${tmp.path}/media_k2/in_a.pdf'), isFalse);
    expect(openWithOffered('${tmp.path}/media_k3/in_a.pdf'), isFalse);
    expect(openWithOffered('${tmp.path}/tools_out/a.pdf'), isFalse);
    expect(openWithOffered(null), isFalse);
    lockState.inDecoy = true;
    expect(openWithOffered('${tmp.path}/media/in_a.pdf'), isFalse);
    lockState.inDecoy = false;
    // a phone: as it always was
    onDesktop = false;
    expect(openWithOffered('${tmp.path}/media_k2/in_a.pdf'), isTrue);
  });

  test('the file sheet of a hidden chat has no way out but a save', () {
    const pdf = FileFacts(FileKind.pdf, 'pdf');
    expect(
      fileSheetPicks(pdf, path: '${tmp.path}/media/in_a.pdf'),
      contains(FileSheetPick.open),
    );
    expect(
      fileSheetPicks(pdf, path: '${tmp.path}/media_k2/in_a.pdf'),
      isNot(contains(FileSheetPick.open)),
    );
  });

  testWidgets('the note comes once, before the first copy goes', (t) async {
    listen(t);
    final f = put('media/in_a.txt');
    final ctx = await host(t);
    // said no: nothing goes, and it asks again next time
    noteSays = false;
    unawaited(openFileOutside(ctx, f.path, 'a.txt'));
    await settle(t);
    expect(notes, 1);
    expect(calls, isNot(contains('openFile')));
    noteSays = true;
    unawaited(openFileOutside(ctx, f.path, 'a.txt'));
    await settle(t);
    expect(notes, 2);
    expect(calls, contains('openFile'));
    // said yes once: never again
    calls.clear();
    unawaited(openFileOutside(ctx, f.path, 'a.txt'));
    await settle(t);
    expect(notes, 2);
    expect(calls, contains('openFile'));
    final prefs = await t.runAsync(SharedPreferences.getInstance);
    expect(prefs!.getBool(kOpenOutsideNoteSeen), isTrue);
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets(
    'a hidden chat\'s file and the decoy\'s go to a save, never out',
    (t) async {
      listen(t);
      final hidden = put('media_k2/in_a.txt');
      final everyday = put('media/in_b.txt');
      final ctx = await host(t);
      unawaited(openFileOutside(ctx, hidden.path, 'a.txt'));
      await settle(t);
      lockState.inDecoy = true;
      unawaited(openFileOutside(ctx, everyday.path, 'b.txt'));
      await settle(t);
      expect(calls, isNot(contains('openFile')));
      expect(notes, 0);
    },
  );

  for (final (what, leaf, offered) in [
    ('an everyday chat', 'media/in_c.log', true),
    ('a hidden chat', 'media_k2/in_c.log', false),
  ]) {
    testWidgets('the text viewer of $what ${offered ? 'offers' : 'has no'} '
        'Open with', (t) async {
      final f = put(leaf);
      await host(
        t,
        TextViewer(
          path: f.path,
          name: 'c.log',
          facts: const FileFacts(FileKind.text, 'log'),
        ),
      );
      await settle(t);
      expect(
        find.text(l10n.fileOpenWith),
        offered ? findsOneWidget : findsNothing,
      );
      expect(find.text(l10n.fileSaveToDevice), findsOneWidget);
    });
  }
}
