// SPDX-License-Identifier: GPL-3.0-or-later
// a translation is made from the words with their spoilers hidden, and is
// drawn plain: the ranges were put on the original's words, not on these
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/format/format_lane.dart';
import 'package:kryfo/format/format_spans.dart';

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

  testWidgets('the source waits for the ranges, then has no spoiler', (
    t,
  ) async {
    final seen = <String?>[];
    await t.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: spoilerFree(k, said, (src) {
          seen.add(src);
          return Text(src ?? 'waiting');
        }),
      ),
    );
    expect(seen.first, isNull);
    await t.pump();
    await t.pump();
    expect(find.text('the killer is $kSpoilerMask'), findsOneWidget);
    expect(seen.whereType<String>().any((s) => s.contains('Bruce')), isFalse);
  });

  testWidgets('the translated words are drawn plain', (t) async {
    // the original's key would put a spoiler on 14..19 of these words too
    await t.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: FormattedBody(
          fkey: null,
          text: 'el asesino es Bruce',
          style: TextStyle(),
          onAmber: false,
          linkColor: Colors.orange,
          plain: Text('plain words'),
        ),
      ),
    );
    await t.pump();
    expect(find.text('plain words'), findsOneWidget);
  });

  test('a bubble asks by the key its row is kept under', () {
    Map<String, Object?> row(String peer, String dir, [String? group]) => {
      'msg_uid': 'u1',
      'peer_id': peer,
      'direction': dir,
      'group_id': group,
    };
    // 1:1, theirs and ours
    expect(
      bubbleFormatKey('u1', 'bob', out: false, from: 'bob'),
      formatKeyOfRow(row('bob', 'in')),
    );
    expect(
      bubbleFormatKey('u1', 'bob', out: true, from: 'bob'),
      formatKeyOfRow(row('bob', 'out')),
    );
    // a group: a member's, and ours under whatever peer the row names
    expect(
      bubbleFormatKey('u1', 'g1', out: false, from: 'alice', group: true),
      formatKeyOfRow(row('alice', 'in', 'g1')),
    );
    expect(
      bubbleFormatKey('u1', 'g1', out: true, from: 'me', group: true),
      formatKeyOfRow(row('session-id', 'out', 'g1')),
    );
  });
}
