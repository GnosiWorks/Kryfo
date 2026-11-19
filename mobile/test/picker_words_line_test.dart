// SPDX-License-Identifier: GPL-3.0-or-later
// the forward and share sheet and the room link sheet name each person as
// the other pickers do: the name you gave them over their three words, the
// three words alone when there is no name
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart' show appState;
import 'package:kryfo/rooms.dart';
import 'package:kryfo/screens/forward_sheet.dart';
import 'package:kryfo/screens/home_screen.dart' show ContactPreview;
import 'package:kryfo/screens/room_link_sheet.dart';
import 'package:kryfo/theme.dart' show HaloType;

import 'pin_flow_fakes.dart' show app;

const _anna = 'amber-river-stone';
const _bo = 'quiet-north-field';

void _quiet(WidgetTester t) {
  final m = t.binding.defaultBinaryMessenger;
  m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
  addTearDown(() => m.setMockMethodCallHandler(SystemChannels.platform, null));
}

Future<void> _open(WidgetTester t, void Function(BuildContext) go) async {
  t.view.physicalSize = const Size(720, 1600);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  _quiet(t);
  await t.pumpWidget(
    app(
      Scaffold(
        body: Builder(
          builder: (ctx) => GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => go(ctx),
            child: const SizedBox(width: 80, height: 80),
          ),
        ),
      ),
    ),
  );
  await t.tap(find.byType(GestureDetector).first);
  // the held-key read is real io: let it answer before the sheet settles
  await t.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 200)),
  );
  await t.pumpAndSettle();
}

// the words line sits right under the name, in the pickers' mono
void _wordsUnder(WidgetTester t, String name, String words) {
  final top = t.getRect(find.text(name));
  final under = t.getRect(find.text(words));
  expect(under.top, greaterThanOrEqualTo(top.bottom - 0.5));
  expect(under.left, closeTo(top.left, 0.5));
  final style = t.widget<Text>(find.text(words)).style!;
  expect(style.fontFamily, HaloType.mono(size: 10).fontFamily);
  expect(style.fontSize, 10);
}

void main() {
  setUp(() {
    appState.contacts = [
      ContactPreview(haloId: _anna, nickname: 'Anna', avatarSeed: _anna),
      ContactPreview(haloId: _bo, avatarSeed: _bo),
    ];
  });
  tearDown(() => appState.contacts = []);

  testWidgets('the forward sheet: a name has its three words under it, '
      'no name shows the words once', (t) async {
    String? picked;
    await _open(t, (ctx) async {
      picked = await pickWordsChat(ctx, title: 'Forward to', empty: 'none');
    });
    expect(find.text('Anna'), findsOneWidget);
    expect(find.text(_anna), findsOneWidget);
    _wordsUnder(t, 'Anna', _anna);
    expect(find.text(_bo), findsOneWidget);
    // a tap on the words line picks the row too
    await t.tap(find.text(_anna));
    await t.pumpAndSettle();
    expect(picked, _anna);
  });

  testWidgets('the room link sheet: the same line under each name', (t) async {
    final link = RoomLink(
      roomId: 'r1',
      name: 'Porch',
      expiresAt: DateTime.now()
          .add(const Duration(hours: 10))
          .millisecondsSinceEpoch,
      creatorPub: 'aa',
      fcPk: 'bb',
    );
    await _open(t, (ctx) => showRoomLinkSheet(ctx, link));
    await t.tap(find.text(l10n.roomLinkSendToAContact));
    await t.pumpAndSettle();
    expect(find.text('Anna'), findsOneWidget);
    _wordsUnder(t, 'Anna', _anna);
    expect(find.text(_bo), findsOneWidget);
    // read once, by name: the words stay out of what is spoken
    expect(find.bySemanticsLabel('Anna'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(minutes: 11));
  });
}
