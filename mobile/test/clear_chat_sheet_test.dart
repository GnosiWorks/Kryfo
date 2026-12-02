// SPDX-License-Identifier: GPL-3.0-or-later
// the clear chat sheet: unticked at first and saying it clears only here,
// the line follows the box, a box their app cannot take stays unticked and
// says why in the plain text colour, and a cancel is no answer
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/confirm_sheet.dart';

const _words = 'amber-otter-lake';

void main() {
  Future<List<bool?>> open(
    WidgetTester t, {
    required bool box,
    required bool canBoth,
  }) async {
    final got = <bool?>[];
    await t.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        theme: buildHaloTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async => got.add(
                await showClearChatSheet(
                  context,
                  name: _words,
                  box: box,
                  canBoth: canBoth,
                  onlyLine: l10n.chatClearOnlyYou,
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    return got;
  }

  Finder box() => find.textContaining('Also clear for');

  testWidgets('unticked at first, the line follows the box, and the answer '
      'says which', (t) async {
    final got = await open(t, box: true, canBoth: true);
    expect(find.text('Clear chat'), findsOneWidget);
    expect(find.text('Clear only for you?'), findsOneWidget);
    expect(find.byIcon(Icons.check_box_outline_blank), findsOneWidget);
    await t.tap(box());
    await t.pumpAndSettle();
    expect(find.text('Clear for both of you?'), findsOneWidget);
    expect(find.byIcon(Icons.check_box_rounded), findsOneWidget);
    await t.tap(find.text('Clear'));
    await t.pumpAndSettle();
    expect(got, [true]);
  });

  testWidgets('left unticked it clears only here', (t) async {
    final got = await open(t, box: true, canBoth: true);
    await t.tap(find.text('Clear'));
    await t.pumpAndSettle();
    expect(got, [false]);
  });

  testWidgets('their app too old: the box cannot be ticked and says why in '
      'the plain text colour', (t) async {
    final got = await open(t, box: true, canBoth: false);
    final why = find.text('Needs the latest Kryfo on their side');
    expect(why, findsOneWidget);
    expect(t.widget<Text>(why).style!.color, HaloColors.text);
    await t.tap(box());
    await t.pumpAndSettle();
    expect(find.text('Clear only for you?'), findsOneWidget);
    expect(find.byIcon(Icons.check_box_rounded), findsNothing);
    await t.tap(find.text('Clear'));
    await t.pumpAndSettle();
    expect(got, [false]);
  });

  testWidgets('no box where there is nobody to clear for, and a cancel is '
      'no answer', (t) async {
    final got = await open(t, box: false, canBoth: false);
    expect(box(), findsNothing);
    await t.tap(find.text('Cancel'));
    await t.pumpAndSettle();
    expect(got, [null]);
  });
}
