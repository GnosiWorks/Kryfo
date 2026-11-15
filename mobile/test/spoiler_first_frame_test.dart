// SPDX-License-Identifier: GPL-3.0-or-later
// a bubble with a spoiler never shows its words, not even in the first
// frame before its ranges are read: they keep their place, undrawn
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/format/format_lane.dart';
import 'package:kryfo/format/format_spans.dart';
import 'package:kryfo/format/formatted_text.dart' show FormattedText;

void main() {
  const k = (uid: 'u1', chat: 'bob', from: 'bob');
  const said = 'the killer is Bruce';

  setUp(() {
    final was = formatCache.read;
    formatCache
      ..clear()
      ..read = (keys) async => {
        for (final e in keys.keys)
          if (e == k) e: const [FormatSpan(Fmt.spoiler, 14, 19)],
      };
    addTearDown(() {
      formatCache
        ..read = was
        ..clear();
    });
  });

  // every widget that would draw [words], and whether it is drawn
  bool drawn(WidgetTester t, String words) {
    for (final e in find.textContaining(words).evaluate()) {
      final hidden = find.ancestor(
        of: find.byWidget(e.widget),
        matching: find.byWidgetPredicate((w) => w is Opacity && w.opacity == 0),
      );
      if (hidden.evaluate().isEmpty) return true;
    }
    return false;
  }

  testWidgets('the first frame draws no spoiler words, nor jumps', (t) async {
    await t.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: FormattedBody(
              fkey: k,
              text: said,
              style: TextStyle(fontSize: 15),
              onAmber: false,
              linkColor: Colors.orange,
              plain: Text(said, style: TextStyle(fontSize: 15)),
            ),
          ),
        ),
      ),
    );
    // the very first frame, before the read lands
    expect(drawn(t, 'Bruce'), isFalse);
    expect(find.bySemanticsLabel(RegExp('Bruce')), findsNothing);
    final first = t.getSize(find.byType(FormattedBody));
    await t.pump();
    await t.pump();
    expect(find.byType(FormattedText), findsOneWidget);
    expect(t.getSize(find.byType(FormattedBody)).height, first.height);
    await t.pumpWidget(const SizedBox());
  });
}
