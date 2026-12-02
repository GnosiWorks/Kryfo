// SPDX-License-Identifier: GPL-3.0-or-later
// the safety number page reads the key held for them when it opens, not the
// one the page under it was opened with, and follows a change while open:
// the number assembles again and a line says so. a tap marks the number on
// screen only: a key that moved under it is refused, and the page shows the
// new number. copy takes the number in its groups. the rows are the app's
// own tables, kept in maps

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/main.dart'
    show appState, heldKeyHex, markVerified, useDatabasesForTest, verifiedNow;
import 'package:kryfo/screens/key_verification_screen.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'mem_db.dart';

const _peer = 'calm-orbit-lantern';
String _hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
final _mine = _hex(List<int>.generate(32, (i) => 90 + i));
final _keyA = List<int>.generate(32, (i) => i + 1);
final _keyB = List<int>.generate(32, (i) => 200 - i);
final _keyC = List<int>.generate(32, (i) => 7 * i % 251);

class _Db extends DevTestDb {
  _Db(super.mem);

  @override
  Future<String?> heldKey(String haloId) => heldKeyHex(mem, haloId);

  @override
  Future<bool> isVerified(String haloId) async =>
      (await verifiedNow(mem, mem.rows('contacts'))).first['verified'] == 1;

  @override
  Future<bool> setVerified(String haloId, bool verified, {String? key}) =>
      markVerified(mem, haloId, verified, key: key);

  @override
  Future<bool> keyChanged(String haloId) async => false;
}

Future<void> _identity(MemDb mem, List<int> key) async {
  await mem.delete('peer_identities');
  await mem.insert('peer_identities', {
    'address': _peer,
    'identity_key': Uint8List.fromList([5, ...key]),
  });
}

Widget _page({String? passed}) => MaterialApp(
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: KeyVerificationScreen(
    peerHaloId: _peer,
    peerName: 'Lena',
    myXpub: _mine,
    // the key the chat under it was opened with, gone since
    peerXpub: passed ?? _hex(_keyB),
  ),
);

String _first(List<int> peer) =>
    haloSafetyNumber(_mine, _hex(peer)).split(' ').first;

void main() {
  late MemDb mem;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    mem = MemDb();
    await mem.insert('contacts', {
      'halo_id': _peer,
      'onion': 'o',
      'xpub': '',
      'first_seen': 1,
      'last_seen': 1,
    });
    await _identity(mem, _keyA);
    final db = _Db(mem);
    useDatabasesForTest(db, Session(db));
  });

  testWidgets('the number is the held key\'s, and a change while open shows '
      'the new one with a line', (t) async {
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    await t.pumpWidget(_page());
    await t.pumpAndSettle();
    expect(find.text(_first(_keyA)), findsOneWidget);
    expect(find.text(_first(_keyB)), findsNothing);
    expect(find.text(l10n.keyVerificationNewNumber), findsNothing);

    await _identity(mem, _keyC);
    appState.keyChanged();
    await t.pumpAndSettle();
    expect(find.text(_first(_keyC)), findsOneWidget);
    expect(find.text(l10n.keyVerificationNewNumber), findsOneWidget);
  });

  testWidgets('a tap marks the number on screen; a key that moved under it '
      'is refused and the new number shows', (t) async {
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    await t.pumpWidget(_page());
    await t.pumpAndSettle();
    // their key moves on, and nothing has told the page yet
    await _identity(mem, _keyC);
    await t.tap(find.text(l10n.keyVerificationMarkAsVerified));
    await t.pumpAndSettle();
    expect(find.text(l10n.keyVerificationKeyMoved), findsOneWidget);
    expect(mem.rows('contacts').first['verified'], 0);
    expect(find.text(_first(_keyC)), findsOneWidget);
    await t.pump(const Duration(seconds: 4));

    await t.tap(find.text(l10n.keyVerificationMarkAsVerified));
    await t.pumpAndSettle();
    expect(mem.rows('contacts').first['verified'], 1);
    expect(mem.rows('contacts').first['verified_key'], _hex(_keyC));
  });

  testWidgets('with no key from them yet the page says so and offers no '
      'mark', (t) async {
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    await mem.delete('peer_identities');
    await t.pumpWidget(_page(passed: ''));
    await t.pumpAndSettle();
    expect(find.text(l10n.keyVerificationNoKeyYet('Lena')), findsOneWidget);
    expect(find.text(l10n.keyVerificationMarkAsVerified), findsNothing);
    expect(find.text(l10n.commonCopy), findsNothing);
    expect(find.text(l10n.keyVerificationOtherChannel), findsNothing);
  });

  testWidgets('copy puts the number on screen on the clipboard, in its '
      'groups, and says so', (t) async {
    String? copied;
    final m = t.binding.defaultBinaryMessenger;
    m.setMockMethodCallHandler(SystemChannels.platform, (_) async => null);
    // the app's own sensitive copy, which keeps it out of keyboard history
    const halo = MethodChannel('halo/platform');
    m.setMockMethodCallHandler(halo, (c) async {
      if (c.method != 'copySensitive') return null;
      copied = (c.arguments as Map)['text'] as String?;
      return true;
    });
    addTearDown(() => m.setMockMethodCallHandler(halo, null));
    await t.pumpWidget(_page());
    await t.pumpAndSettle();
    expect(find.text(l10n.keyVerificationOtherChannel), findsOneWidget);
    await t.ensureVisible(find.text(l10n.commonCopy));
    await t.pumpAndSettle();
    await t.tap(find.text(l10n.commonCopy));
    await t.pump();
    await t.pump(const Duration(milliseconds: 300));
    final number = haloSafetyNumber(_mine, _hex(_keyA));
    expect(copied, number);
    expect(number.split(' '), hasLength(12));
    expect(
      find.text(l10n.profileCopied(l10n.keyVerificationSafetyNumber)),
      findsOneWidget,
    );
    await t.pump(const Duration(seconds: 70));

    // a screen reader hears it as a button, and can press it
    final h = t.ensureSemantics();
    copied = null;
    final node = t.getSemantics(find.bySemanticsLabel(l10n.commonCopy).first);
    expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
    t.semantics.tap(find.semantics.byLabel(l10n.commonCopy));
    await t.pump();
    await t.pump(const Duration(milliseconds: 300));
    expect(copied, number);
    await t.pump(const Duration(seconds: 70));
    h.dispose();
  });
}
