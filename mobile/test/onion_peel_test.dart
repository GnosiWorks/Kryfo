// SPDX-License-Identifier: GPL-3.0-or-later
// the first send's onion: once per identity, ever, beside the bubble
// without moving it, never with reduced motion
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/onion_peel.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  var clock = 5000000;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FirstOnion.reset();
    clock = 5000000;
    FirstOnion.now = () => clock;
  });

  test('an identity gets it on its first send only', () async {
    await FirstOnion.warm('me');
    FirstOnion.sent('a', 'me');
    expect(FirstOnion.due.value, 'a');
    FirstOnion.sent('b', 'me');
    expect(FirstOnion.due.value, 'a');
    await pumpEventQueue();
    final p = await SharedPreferences.getInstance();
    expect(p.getBool('me'), isTrue);
    // a restart remembers it
    FirstOnion.reset();
    await FirstOnion.warm('me');
    FirstOnion.sent('c', 'me');
    expect(FirstOnion.due.value, isNull);
  });

  test('each identity has its own first', () async {
    await FirstOnion.warm('me');
    FirstOnion.sent('a', 'me');
    // a send before the flag is read still gets it, a moment later
    FirstOnion.sent('x', 'decoy.me');
    await pumpEventQueue();
    expect(FirstOnion.due.value, 'x');
  });

  Widget bubble(String? uid, {bool still = false}) => MaterialApp(
    home: MediaQuery(
      data: MediaQueryData(disableAnimations: still),
      child: Scaffold(
        body: Align(
          alignment: Alignment.centerRight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                key: const ValueKey('bubble'),
                width: 120,
                height: 34,
                color: Colors.orange,
              ),
              if (uid != null) onionBeside(uid),
            ],
          ),
        ),
      ),
    ),
  );

  final peel = find.byKey(const ValueKey('onion-peel'));

  testWidgets('plays beside the bubble and nothing moves', (t) async {
    await t.pumpWidget(bubble(null));
    final at = t.getRect(find.byKey(const ValueKey('bubble')));
    await FirstOnion.warm('me');
    FirstOnion.sent('a', 'me');
    await t.pumpWidget(bubble('a'));
    expect(peel, findsOneWidget);
    expect(t.getRect(find.byKey(const ValueKey('bubble'))), at);
    // beside it, on its start side, not over it
    expect(t.getRect(peel).right, lessThanOrEqualTo(at.left));
    clock += 800;
    await t.pump(const Duration(milliseconds: 800));
    expect(peel, findsOneWidget);
    clock += 1000;
    await t.pump(const Duration(milliseconds: 1000));
    expect(peel, findsNothing);
    // never again, not on a rebuild
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(bubble('a'));
    expect(peel, findsNothing);
  });

  testWidgets('only the send that has it shows it', (t) async {
    await FirstOnion.warm('me');
    FirstOnion.sent('a', 'me');
    await t.pumpWidget(bubble('b'));
    expect(peel, findsNothing);
  });

  testWidgets('reduced motion shows nothing', (t) async {
    await FirstOnion.warm('me');
    FirstOnion.sent('a', 'me');
    await t.pumpWidget(bubble('a', still: true));
    expect(peel, findsNothing);
  });
}
