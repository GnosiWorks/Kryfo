// SPDX-License-Identifier: GPL-3.0-or-later
// the pickers name a person the same way: the name you gave them over their
// three words, the words alone when there is no name, and a search that
// finds either
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/screens/home_screen.dart' show ContactPreview;
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/contact_pick_row.dart';
import 'package:kryfo/widgets/pick_row.dart';

import 'narrow_settings.dart' show loadAppFonts;

const _named = 'cedar-tolerate-cup';
const _plain = 'river-copper-lamp';

ContactPreview _c(String id, [String? nick]) =>
    ContactPreview(haloId: id, nickname: nick, avatarSeed: id);

Widget _app(Widget child, {bool light = false}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, c) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: true),
    child: c!,
  ),
  home: Scaffold(backgroundColor: HaloColors.surface, body: child),
);

// the text beside the face, not the face's own letters
Finder _lines() =>
    find.descendant(of: find.byType(Expanded), matching: find.byType(Text));

void main() {
  setUpAll(loadAppFonts);

  group('contactName', () {
    test('a given name comes first, the words second', () {
      final n = contactName(_named, 'Anna');
      expect(n.main, 'Anna');
      expect(n.words, _named);
      expect(n.named, isTrue);
    });

    test('no name: the words alone, as before', () {
      final n = contactName(_plain, null);
      expect(n.main, _plain);
      expect(n.words, isNull);
      expect(n.named, isFalse);
    });

    test('a blank name counts as none', () {
      expect(contactName(_plain, '').named, isFalse);
      expect(contactName(_plain, '   ').main, _plain);
      expect(contactName(_named, ' Anna ').main, 'Anna');
    });
  });

  group('contactMatches', () {
    test('finds the given name', () {
      expect(contactMatches('ann', _named, 'Anna'), isTrue);
      expect(contactMatches('ANNA', _named, 'Anna'), isTrue);
    });

    test('finds the three words of a named contact', () {
      expect(contactMatches('tolerate', _named, 'Anna'), isTrue);
    });

    test('finds the words of a contact with no name', () {
      expect(contactMatches('copper', _plain, null), isTrue);
    });

    test('folds accents', () {
      expect(contactMatches('jose', _named, 'José'), isTrue);
    });

    test('misses what is in neither', () {
      expect(contactMatches('zebra', _named, 'Anna'), isFalse);
      expect(contactMatches('anna', _plain, null), isFalse);
    });
  });

  // the main line sits above the words line
  void nameOverWords(WidgetTester t, String main, String words) {
    final top = t.getTopLeft(find.text(main)).dy;
    final under = t.getTopLeft(find.text(words)).dy;
    expect(top, lessThan(under));
  }

  group('add members and introduce picker row', () {
    testWidgets('a named contact: name first, words under it', (t) async {
      await t.pumpWidget(
        _app(
          ContactPickRow(
            contact: _c(_named, 'Anna'),
            picked: false,
            onTap: () {},
          ),
        ),
      );
      expect(find.text('Anna'), findsOneWidget);
      expect(find.text(_named), findsOneWidget);
      nameOverWords(t, 'Anna', _named);
      expect(find.bySemanticsLabel('Anna'), findsOneWidget);
    });

    testWidgets('no name: the words alone, as before', (t) async {
      await t.pumpWidget(
        _app(ContactPickRow(contact: _c(_plain), picked: false, onTap: () {})),
      );
      expect(find.text(_plain), findsOneWidget);
      expect(_lines(), findsOneWidget);
    });

    testWidgets('a blank name shows the words once', (t) async {
      await t.pumpWidget(
        _app(
          ContactPickRow(
            contact: _c(_plain, '  '),
            picked: false,
            onTap: () {},
          ),
        ),
      );
      expect(find.text(_plain), findsOneWidget);
      expect(_lines(), findsOneWidget);
    });
  });

  group('new group picker row', () {
    testWidgets('a named contact: name first, words under it', (t) async {
      await t.pumpWidget(
        _app(
          PickRow(
            id: _named,
            nickname: 'Anna',
            seed: _named,
            picked: false,
            onTap: () {},
          ),
        ),
      );
      nameOverWords(t, 'Anna', _named);
    });

    testWidgets('no name: the words alone, as before', (t) async {
      await t.pumpWidget(
        _app(PickRow(id: _plain, seed: _plain, picked: true, onTap: () {})),
      );
      expect(find.text(_plain), findsOneWidget);
      expect(_lines(), findsOneWidget);
    });
  });

  // pictures for review, only when asked for: KRYFO_SHOTS=<folder>
  final shots = Platform.environment['KRYFO_SHOTS'];
  if (shots != null) {
    for (final light in [false, true]) {
      final mode = light ? 'light' : 'dark';
      for (final sheet in ['add-to-group', 'introduce']) {
        testWidgets('shot $sheet $mode', (t) async {
          t.view.physicalSize = const Size(390, 420);
          t.view.devicePixelRatio = 1;
          addTearDown(t.view.reset);
          HaloColors.setLight(light);
          addTearDown(() => HaloColors.setLight(false));
          final key = GlobalKey();
          final people = [
            _c(_named, 'Anna'),
            _c(_plain),
            _c('silver-orbit-fern', 'Dad'),
            _c('quiet-harbor-mint'),
          ];
          await t.pumpWidget(
            _app(
              RepaintBoundary(
                key: key,
                child: Container(
                  color: HaloColors.surface,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 4),
                        child: Text(
                          sheet == 'introduce'
                              ? l10n.introduceIntroduceTo('Mum')
                              : l10n.groupInfoAddMembers,
                          style: HaloType.serif(
                            size: 18,
                            italic: true,
                            color: HaloColors.text,
                          ),
                        ),
                      ),
                      for (final (i, c) in people.indexed)
                        ContactPickRow(
                          contact: c,
                          picked: sheet == 'introduce' ? i == 0 : i.isEven,
                          onTap: () {},
                        ),
                    ],
                  ),
                ),
              ),
              light: light,
            ),
          );
          await t.pumpAndSettle();
          await t.runAsync(() async {
            final b =
                key.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final img = await b.toImage(pixelRatio: 2);
            final png = await img.toByteData(format: ui.ImageByteFormat.png);
            final tag = Platform.environment['KRYFO_SHOTS_TAG'] ?? 'after';
            File(
              '$shots/$tag-$sheet-$mode.png',
            ).writeAsBytesSync(png!.buffer.asUint8List());
          });
        });
      }
    }
  }
}
