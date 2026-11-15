// SPDX-License-Identifier: GPL-3.0-or-later
// a text field on a computer: a right click opens the same cut, copy,
// paste and select all a long press opens on a phone, in the app's theme
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/theme.dart';

Widget _app(TextEditingController c) => MaterialApp(
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(
    body: Center(
      child: SizedBox(width: 300, child: TextField(controller: c)),
    ),
  ),
);

void main() {
  // the variant sets the platform and puts it back even when an expect
  // fails, so a failure here never shows up as the next test's
  testWidgets(
    'a right click in a field offers the phone\'s actions on a computer',
    (t) async {
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async => call.method == 'Clipboard.hasStrings'
            ? {'value': true}
            : call.method == 'Clipboard.getData'
            ? {'text': 'copied'}
            : null,
      );
      final c = TextEditingController(text: 'hello there');
      addTearDown(c.dispose);
      await t.pumpWidget(_app(c));
      await t.tap(find.byType(TextField));
      await t.pump();
      c.selection = const TextSelection(baseOffset: 0, extentOffset: 5);
      await t.pump();
      final g = await t.startGesture(
        t.getTopLeft(find.byType(TextField)) + const Offset(20, 24),
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await g.up();
      await t.pumpAndSettle();
      final words = MaterialLocalizations.of(t.element(find.byType(TextField)));
      for (final w in [
        words.cutButtonLabel,
        words.copyButtonLabel,
        words.pasteButtonLabel,
        words.selectAllButtonLabel,
      ]) {
        expect(find.text(w), findsOneWidget, reason: w);
      }
      await t.tap(find.text(words.pasteButtonLabel));
      await t.pumpAndSettle();
      expect(c.text, 'copied there');
    },
    variant: TargetPlatformVariant(const {
      TargetPlatform.windows,
      TargetPlatform.linux,
    }),
  );
}
