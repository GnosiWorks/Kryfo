// SPDX-License-Identifier: GPL-3.0-or-later
// a hidden chat that what came sealed brought back opens from a tap once
// the hidden chats are open, and only there: the everyday side and a decoy
// never find it, and opening a chat reads no container that is shut. the
// databases, signal and the engine are stand-ins
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        session,
        useDatabasesForTest,
        AppStateVault,
        AppStateReceive,
        AppStateContacts;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/screens/chat_door.dart' show chatPageForTest, openChatAt;
import 'package:kryfo/session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';

const _h = 'hidden-wreck-tone'; // a hidden contact, the group's admin
const _g = 'g2hidden0001'; // a hidden group this phone was taken out of

class _World {
  _World([ArrivalRows? vault])
    : vault = vault ?? ArrivalRows(HaloContainer.vault);
  final live = ArrivalRows(HaloContainer.everyday);
  final ArrivalRows vault;
  final store = ArrivalStore();
  final io = ArrivalIo();
  late AppState app;
  var _n = 0;

  // the group's row went with an earlier removal; its card still names it,
  // so what its admin sends for it waits sealed
  static Future<_World> make([ArrivalRows? vault]) async {
    final w = _World(vault);
    w.vault.person(_h, onion: 'o-$_h', xpub: 'x-$_h');
    await w.store.putHidden(
      _h,
      kHiddenPeer,
      peerCard(RouterCard(_h, 'o-$_h', 'x-$_h', backPaired: true)),
      1,
    );
    await w.store.putHidden(_g, kHiddenGroup, groupCard(const []), 1);
    await w.store.putMeta('pub', 'pub-A');
    final router = VaultRouter(w.store, ArrivalSeal());
    await router.load();
    w.app = AppState(io: w.io, router: router)..myId = 'me';
    useDatabasesForTest(w.live, Session(w.live));
    return w;
  }

  // the admin adds this phone again while the hidden chats are shut
  Future<void> addedBack() async {
    final c = 'c${_n++}';
    io.opens[c] = (
      _h,
      await wrapMessage(
        '',
        groupId: _g,
        groupControl: const GroupControl(
          type: 'create',
          name: 'back again',
          members: ['me', _h],
          participants: [
            {'h': _h, 'o': 'o-$_h', 'x': 'x-$_h'},
          ],
        ),
        sender: asSender(_h),
      ),
    );
    await app.receiveOnion([c]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  // the admin takes this phone out of the group
  Future<void> removed() => _comes(
    '',
    groupId: _g,
    ctl: const GroupControl(type: 'remove', members: ['me']),
  );

  // a 1:1 message from the admin
  Future<void> says(String text) => _comes(text);

  Future<void> _comes(String text, {String? groupId, GroupControl? ctl}) async {
    final c = 'c${_n++}';
    io.opens[c] = (
      _h,
      await wrapMessage(
        text,
        groupId: groupId,
        groupControl: ctl,
        sender: asSender(_h),
      ),
    );
    await app.receiveOnion([c]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  // the hidden chats open as the session reads them, nothing sealed
  Future<void> openOnly() async =>
      useDatabasesForTest(live, await Session.withVault(live, vault));

  // the hidden chats PIN: the session reads the vault, then what waited
  Future<void> open() async {
    useDatabasesForTest(live, await Session.withVault(live, vault));
    await app.drainSealed(vault, 'priv-A');
  }
}

// a vault whose next read of the chats it holds lets [meanwhile] run first,
// as a lock or a hide can while a session is read
class _Racing extends ArrivalRows {
  _Racing() : super(HaloContainer.vault);
  Future<void> Function()? meanwhile;

  @override
  Future<({Map<String, bool> people, Set<String> groups})> heldChats() async {
    final held = await super.heldChats();
    final f = meanwhile;
    meanwhile = null;
    if (f != null) await f();
    return held;
  }
}

// a tap on a row that opens [groupId] or [peer], as search and saved do
Future<bool?> _tap(WidgetTester t, {String? groupId, String? peer}) async {
  bool? opened;
  // a new navigator each time: nothing an earlier tap opened stays on top
  await t.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async {
            opened = await openChatAt(context, groupId: groupId, peer: peer);
          },
          child: const Text('row'),
        ),
      ),
    ),
  );
  await t.tap(find.text('row'));
  for (var i = 0; i < 4; i++) {
    await t.runAsync(() => Future<void>.delayed(Duration.zero));
    await t.pump(const Duration(milliseconds: 300));
  }
  return opened;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    chatPageForTest = ({String? groupId, String? peer, String? uid}) =>
        Scaffold(body: Text('chat $groupId $peer'));
  });
  tearDown(() => chatPageForTest = null);

  testWidgets('a hidden group that came back sealed opens once the hidden '
      'chats open', (t) async {
    final w = (await t.runAsync(_World.make))!;
    await t.runAsync(w.addedBack);
    // shut: it waits sealed, and nothing of it is filed anywhere
    expect(w.store.inbox, hasLength(1));
    expect(w.live.groupRows.containsKey(_g), isFalse);
    expect(w.vault.groupRows.containsKey(_g), isFalse);
    await t.runAsync(w.open);
    // filed in the vault, and the session says so
    expect(w.vault.groupRows.containsKey(_g), isTrue);
    expect(session.isHidden(_g), isTrue);
    expect(session.groupDb(_g), same(w.vault));
    expect(await t.runAsync(() => session.groupExists(_g)), isTrue);
    final listed = (await t.runAsync(session.loadGroups))!;
    expect([for (final r in listed) r['group_id']], contains(_g));
    w.live.calls.clear();
    expect(await _tap(t, groupId: _g), isTrue);
    expect(find.text('chat $_g null'), findsOneWidget);
    // the everyday side is never asked about it
    expect(w.live.calls.where((c) => c.contains(_g)), isEmpty);
    // its admin's own chat opens there as well
    expect(await _tap(t, peer: _h), isTrue);
    expect(w.live.calls.where((c) => c.contains(_h)), isEmpty);
  });

  testWidgets('the everyday side never finds it, and reads no shut vault', (
    t,
  ) async {
    final w = (await t.runAsync(_World.make))!;
    await t.runAsync(w.addedBack);
    await t.runAsync(w.open);
    // the lock: the everyday session alone
    useDatabasesForTest(w.live, Session(w.live));
    w.vault.calls.clear();
    expect(session.isHidden(_g), isFalse);
    expect(await _tap(t, groupId: _g), isFalse);
    expect(await _tap(t, peer: _h), isFalse);
    expect(w.vault.calls, isEmpty);
  });

  testWidgets('a decoy session never finds it, and reads nothing of the real '
      'side', (t) async {
    final w = (await t.runAsync(_World.make))!;
    await t.runAsync(w.addedBack);
    await t.runAsync(w.open);
    final decoy = ArrivalRows(HaloContainer.decoy);
    final decoyVault = ArrivalRows(HaloContainer.vault);
    for (final s in [
      Session(decoy),
      (await t.runAsync(() => Session.withVault(decoy, decoyVault)))!,
    ]) {
      useDatabasesForTest(w.live, s);
      w.live.calls.clear();
      w.vault.calls.clear();
      expect(session.isHidden(_g), isFalse);
      expect(await _tap(t, groupId: _g), isFalse);
      expect(await _tap(t, peer: _h), isFalse);
      expect(w.live.calls, isEmpty);
      expect(w.vault.calls, isEmpty);
    }
  });

  testWidgets('what waited sealed is not opened into a decoy session', (
    t,
  ) async {
    final w = (await t.runAsync(_World.make))!;
    await t.runAsync(w.addedBack);
    final decoy = ArrivalRows(HaloContainer.decoy);
    final s = (await t.runAsync(() => Session.withVault(decoy, w.vault)))!;
    useDatabasesForTest(w.live, s);
    await t.runAsync(() => w.app.drainSealed(w.vault, 'priv-A'));
    // still sealed, and the session the decoy had stays as it was
    expect(w.store.inbox, hasLength(1));
    expect(w.vault.groupRows.containsKey(_g), isFalse);
    expect(session, same(s));
  });

  testWidgets('a lock while the session is read again keeps the lock', (
    t,
  ) async {
    final racing = _Racing();
    final w = (await t.runAsync(() => _World.make(racing)))!;
    await t.runAsync(w.addedBack);
    final locked = Session(w.live);
    useDatabasesForTest(
      w.live,
      (await t.runAsync(() => Session.withVault(w.live, racing)))!,
    );
    racing.meanwhile = () async => useDatabasesForTest(w.live, locked);
    await t.runAsync(() => w.app.drainSealed(racing, 'priv-A'));
    expect(session, same(locked));
    expect(session.isHidden(_g), isFalse);
  });

  testWidgets('a hide that swapped the session first is not undone', (t) async {
    final racing = _Racing();
    final w = (await t.runAsync(() => _World.make(racing)))!;
    await t.runAsync(w.addedBack);
    useDatabasesForTest(
      w.live,
      (await t.runAsync(() => Session.withVault(w.live, racing)))!,
    );
    // the group leaves the vault and its own rebuild lands first
    racing.meanwhile = () async {
      racing.groupRows.remove(_g);
      useDatabasesForTest(w.live, await Session.withVault(w.live, racing));
    };
    await t.runAsync(() => w.app.drainSealed(racing, 'priv-A'));
    expect(session.vault, same(racing));
    expect(session.isHidden(_g), isFalse);
  });

  testWidgets('a hidden group added back while the hidden chats are open '
      'opens from a tap', (t) async {
    final w = (await t.runAsync(_World.make))!;
    await t.runAsync(w.openOnly);
    await t.runAsync(w.addedBack);
    // straight into the vault, nothing sealed
    expect(w.store.inbox, isEmpty);
    expect(w.vault.groupRows.containsKey(_g), isTrue);
    expect(w.live.groupRows.containsKey(_g), isFalse);
    expect(session.isHidden(_g), isTrue);
    expect(session.groupDb(_g), same(w.vault));
    final listed = (await t.runAsync(session.loadGroups))!;
    expect([for (final r in listed) r['group_id']], contains(_g));
    w.live.calls.clear();
    expect(await _tap(t, groupId: _g), isTrue);
    expect(find.text('chat $_g null'), findsOneWidget);
    expect(w.live.calls.where((c) => c.contains(_g)), isEmpty);
    // and the lock hides it again
    useDatabasesForTest(w.live, Session(w.live));
    expect(await _tap(t, groupId: _g), isFalse);
  });

  testWidgets('a hidden group removed and added back while the hidden chats '
      'are open opens from a tap', (t) async {
    final w = (await t.runAsync(_World.make))!;
    w.vault.group(_g, ['me', _h], admin: _h);
    await t.runAsync(w.openOnly);
    expect(session.isHidden(_g), isTrue);
    await t.runAsync(w.removed);
    expect(w.vault.groupRows.containsKey(_g), isFalse);
    expect(await _tap(t, groupId: _g), isFalse);
    // a hide of another chat reads the session again meanwhile
    await t.runAsync(w.openOnly);
    expect(session.isHidden(_g), isFalse);
    await t.runAsync(w.addedBack);
    expect(w.store.inbox, isEmpty);
    expect(w.vault.groupRows.containsKey(_g), isTrue);
    expect(w.live.groupRows.containsKey(_g), isFalse);
    expect(session.isHidden(_g), isTrue);
    final listed = (await t.runAsync(session.loadGroups))!;
    expect([for (final r in listed) r['group_id']], contains(_g));
    expect(await _tap(t, groupId: _g), isTrue);
  });

  testWidgets('a hidden contact deleted while the hidden chats are open '
      'writes again into the hidden requests', (t) async {
    final w = (await t.runAsync(_World.make))!;
    await t.runAsync(w.openOnly);
    await t.runAsync(() => w.app.deleteConversation(_h));
    // the row stays, parked, so the session still names them
    expect(w.vault.people[_h]?['accepted'], 0);
    expect(w.live.people.containsKey(_h), isFalse);
    // a hide of another chat reads the session again meanwhile
    await t.runAsync(w.openOnly);
    expect(session.isHidden(_h), isTrue);
    await t.runAsync(() => w.says('back'));
    expect(w.store.inbox, isEmpty);
    expect(w.live.people.containsKey(_h), isFalse);
    expect(session.isHidden(_h), isTrue);
    final asks = (await t.runAsync(session.pendingRequests))!;
    expect([for (final r in asks) r['halo_id']], contains(_h));
    // the everyday side never lists it
    useDatabasesForTest(w.live, Session(w.live));
    final none = (await t.runAsync(session.pendingRequests))!;
    expect([for (final r in none) r['halo_id']], isNot(contains(_h)));
  });

  testWidgets('a hidden group added back while a decoy is open waits sealed '
      'and the decoy never finds it', (t) async {
    final w = (await t.runAsync(_World.make))!;
    final decoy = ArrivalRows(HaloContainer.decoy);
    final decoyVault = ArrivalRows(HaloContainer.vault);
    for (final s in [
      Session(decoy),
      (await t.runAsync(() => Session.withVault(decoy, decoyVault)))!,
    ]) {
      useDatabasesForTest(w.live, s);
      await t.runAsync(w.addedBack);
      expect(session, same(s));
      expect(w.vault.groupRows.containsKey(_g), isFalse);
      expect(w.live.groupRows.containsKey(_g), isFalse);
      expect(decoy.groupRows.containsKey(_g), isFalse);
      expect(decoyVault.groupRows.containsKey(_g), isFalse);
      w.vault.calls.clear();
      expect(session.isHidden(_g), isFalse);
      expect(await _tap(t, groupId: _g), isFalse);
      expect(await _tap(t, peer: _h), isFalse);
      expect(w.vault.calls, isEmpty);
    }
    expect(w.store.inbox, hasLength(2));
    // the hidden chats PIN later files it there
    await t.runAsync(w.open);
    expect(w.vault.groupRows.containsKey(_g), isTrue);
    expect(session.isHidden(_g), isTrue);
    expect(await _tap(t, groupId: _g), isTrue);
  });
}
