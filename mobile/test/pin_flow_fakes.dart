// SPDX-License-Identifier: GPL-3.0-or-later
// stand-ins for App lock and its flows: the lock over a storage and an
// engine kept in memory, and the app side as a list of chats that a hide
// moves and a remove brings back
import 'dart:convert';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide LockState;
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';

import 'pin_key_fakes.dart' show fakeX;
import 'package:kryfo/screens/hide_picker.dart';
import 'package:kryfo/screens/pin_flow_screen.dart';

class MemStore implements LockStore {
  final Map<String, String> m = {};

  @override
  Future<String?> read(String key) async => m[key];

  @override
  Future<void> write(String key, String value) async => m[key] = value;

  @override
  Future<void> delete(String key) async => m.remove(key);
}

// the engine's rules in dart, as lock_state_test has them: a table is
// {"v", "n", "e": {index: {"p", "k", "c", "w"}}}
class MemEngine implements PinEngine {
  Map<String, dynamic> _t(String s) => jsonDecode(s) as Map<String, dynamic>;

  static bool _clashes(Map e, int index, String pin) {
    for (final kv in e.entries) {
      if (kv.key != '$index' && (kv.value as Map)['p'] == pin) return true;
    }
    return false;
  }

  @override
  Future<Map<String, dynamic>> calibrate() async => {'n': 15, 'ms': 120};

  @override
  Future<String> newTable(int logN) async =>
      jsonEncode({'v': 2, 'n': logN, 'e': <String, dynamic>{}});

  @override
  Future<Map<String, dynamic>> check(
    String pin,
    String table,
    String legacy, {
    PinMac? mac,
    String key = '',
  }) async {
    if (mac != null) await mac(fakeX(pin));
    var r = <String, dynamic>{
      'i': -1,
      'k': 0,
      'c': '',
      'la': false,
      'lw': false,
      'u': '',
    };
    for (final kv in (_t(table)['e'] as Map<String, dynamic>).entries) {
      final v = kv.value as Map;
      if (v['p'] == pin) {
        r = {
          ...r,
          'i': int.parse(kv.key),
          'k': v['k'],
          'c': v['c'] ?? '',
          'u': v['w'] ?? '',
        };
      }
    }
    return r;
  }

  @override
  Future<Map<String, dynamic>> setup(
    String pin,
    String table,
    String legacy,
    int index,
    int kind,
    String container,
    String wrapPlain, {
    PinMac? mac,
    String key = '',
  }) async {
    if (mac != null) await mac(fakeX(pin));
    final t = _t(table);
    final e = Map<String, dynamic>.from(t['e'] as Map);
    if (_clashes(e, index, pin)) throw PinCollision();
    e['$index'] = {'p': pin, 'k': kind, 'c': container, 'w': wrapPlain};
    return {
      't': {...t, 'v': 2, 'e': e},
    };
  }

  @override
  Future<Map<String, dynamic>> rewrap(
    String oldPin,
    String newPin,
    String table,
    String legacy,
    int index, {
    PinMac? mac,
    String key = '',
  }) async {
    if (mac != null) {
      await mac(fakeX(oldPin));
      await mac(fakeX(newPin));
    }
    final t = _t(table);
    final e = Map<String, dynamic>.from(t['e'] as Map);
    final at = e['$index'] as Map?;
    if (at == null || at['p'] != oldPin) throw StateError('wrong pin');
    if ((at['w'] ?? '') == '') throw StateError('nothing wrapped');
    if (_clashes(e, index, newPin)) throw PinCollision();
    e['$index'] = {...at, 'p': newPin};
    return {
      't': {...t, 'v': 2, 'e': e},
    };
  }

  @override
  Future<String> upgrade(String table) async =>
      jsonEncode({..._t(table), 'v': 2});

  @override
  Future<String> clear(String table, int index) async {
    final t = _t(table);
    final e = Map<String, dynamic>.from(t['e'] as Map)..remove('$index');
    return jsonEncode({...t, 'v': 2, 'e': e});
  }
}

class StillClock implements LockClock {
  @override
  Future<int> uptimeMs() async => 1000000;
  @override
  Future<int> bootCount() async => 7;
}

// no fingerprint on this phone, so nothing asks the platform
class NoBio implements LockBio {
  @override
  Future<bool> ready() async => false;
  @override
  Future<String> state() async => 'none';
  @override
  Future<String?> seal(String opens) async => null;
  @override
  Future<void> disable() async {}
  @override
  Future<BioOpened> unlock(String title, String cancel, String seal) async =>
      const BioOpened('none');
}

// a phone with a finger, as BioKey.kt answers: a new key for each seal, a
// seal opens only with the key it was made for, and every seal has the same
// length whatever it holds. [answer] is what the prompt ends with
class SealBio implements LockBio {
  final calls = <String>[];
  String key = 'none';
  String answer = 'ok';
  // the seals the key opens, and to what
  final _opens = <String, String>{};
  final _rnd = Random(3);

  @override
  Future<bool> ready() async => true;
  @override
  Future<String> state() async => key;
  // what each seal was asked to hold, in order
  final sealedFor = <String>[];

  @override
  Future<String?> seal(String opens) async {
    calls.add('seal');
    sealedFor.add(opens);
    _opens.clear();
    key = 'ok';
    final s = List.generate(
      257,
      (_) => _rnd.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    _opens[s] = opens;
    return s;
  }

  @override
  Future<void> disable() async {
    calls.add('disable');
    _opens.clear();
    key = 'none';
  }

  // a finger added: the phone drops the key
  void addFinger() {
    _opens.clear();
    key = 'invalidated';
  }

  @override
  Future<BioOpened> unlock(String title, String cancel, String seal) async {
    calls.add('unlock');
    if (key != 'ok') return BioOpened(key);
    if (answer != 'ok') return BioOpened(answer);
    final o = _opens[seal];
    return o == null ? const BioOpened('none') : BioOpened('ok', o);
  }
}

const appPin = '1234';
const wipePin = '9999';
const decoyPin = '5555';
const vaultPin = '246810';
// the decoy's own hidden chats PIN
const decoyVaultPin = '112233';
final vaultKey = '1f' * 32;

String _containerOf(int index, int kind) => switch (kind) {
  PinKind.decoy => HaloContainer.decoy.id,
  PinKind.vault when index == PinSlot.decoyVault => HaloContainer.decoyVault.id,
  PinKind.vault => HaloContainer.vault.id,
  _ => HaloContainer.everyday.id,
};

class Lock {
  Lock(this.state, this.store);
  final LockState state;
  final MemStore store;

  Map<String, dynamic> get entries =>
      jsonDecode(store.m['halo.lock.table']!)['e'] as Map<String, dynamic>;
}

// a lock with these pins set: {slot: (pin, kind)}, vault entries wrapping
// the vault key. null for no app lock at all
Future<Lock> makeLock(
  Map<int, (String, int)>? pins, {
  bool inDecoy = false,
  bool inVault = false,
  bool wipeOn = false,
  LockBio? bio,
  Map<String, String> stored = const {},
  Duration revealAfter = Duration.zero,
  Duration sealWait = const Duration(seconds: 30),
  Duration dropWait = const Duration(seconds: 5),
  LockClock? clock,
}) async {
  final store = MemStore()..m.addAll(stored);
  if (pins != null) {
    store.m['halo.lock.enabled'] = 'true';
    if (wipeOn) store.m['halo.lock.panic_enabled'] = 'true';
    // the app lists a decoy before its entry is written
    if (pins.containsKey(PinSlot.decoy)) {
      store.m[kListedContainers] = HaloContainer.decoy.id;
    }
    store.m['halo.lock.table'] = jsonEncode({
      'v': 2,
      'n': 15,
      'e': {
        for (final e in pins.entries)
          '${e.key}': {
            'p': e.value.$1,
            'k': e.value.$2,
            'c': _containerOf(e.key, e.value.$2),
            'w': e.value.$2 == PinKind.vault ? vaultKey : '',
          },
      },
    });
  }
  final s = LockState(
    store: store,
    engine: MemEngine(),
    clock: clock ?? StillClock(),
    bio: bio ?? NoBio(),
    revealAfter: revealAfter,
    sealWait: sealWait,
    dropWait: dropWait,
  );
  await s.load();
  if (inDecoy) s.inDecoy = true;
  if (inVault) s.inVault = true;
  return Lock(s, store);
}

const Map<int, (String, int)> appOnly = {
  PinSlot.app: (appPin, PinKind.everyday),
};

const Map<int, (String, int)> withVault = {
  PinSlot.app: (appPin, PinKind.everyday),
  PinSlot.vault: (vaultPin, PinKind.vault),
};

// the app side: chats on show and chats hidden, moved as the app moves them
class FakeHost extends PinsHost {
  FakeHost({
    this.lock,
    List<HideChoice>? everyday,
    List<HideChoice>? hidden,
    this.decoy = false,
    this.failHide = false,
  }) : everyday = everyday ?? [],
       hidden = hidden ?? [];

  final LockState? lock;
  final List<HideChoice> everyday;
  final List<HideChoice> hidden;
  bool decoy;
  bool failHide;
  final calls = <String>[];
  final _n = ChangeNotifier();

  @override
  Listenable get changes => _n;

  @override
  bool get hasDecoy => decoy;

  @override
  Future<bool> setDecoyPin(String pin) async {
    calls.add('setDecoyPin');
    return true;
  }

  @override
  Future<void> removeDecoy() async {
    calls.add('removeDecoy');
    decoy = false;
  }

  // as the app makes one: whatever was there goes first, the entry last
  @override
  Future<bool> createVault(String pin) async {
    calls.add('createVault');
    await lock!.clearVault();
    hidden.clear();
    return lock!.setupVaultPin(pin, vaultKey);
  }

  @override
  Future<int> hideChats({
    List<String> people = const [],
    List<String> groups = const [],
  }) async {
    calls.add('hideChats');
    if (failHide) throw StateError('move cut short');
    final ids = {...people, ...groups};
    final went = everyday.where((c) => ids.contains(c.id)).toList();
    everyday.removeWhere(went.contains);
    hidden.addAll(went);
    return went.length;
  }

  @override
  Future<void> vaultSetupDone() async => calls.add('vaultSetupDone');

  @override
  Future<void> removeVault() async {
    calls.add('removeVault');
    everyday.addAll(hidden);
    hidden.clear();
    await lock!.clearVault();
    lock!.inVault = false;
  }

  @override
  Future<void> destroyVault() async {
    calls.add('destroyVault');
    hidden.clear();
    await lock?.clearVault();
  }

  @override
  List<HideChoice> hideable() => [...everyday];

  @override
  Future<void> backup(BuildContext context) async => calls.add('backup');

  // a backup made before: tests that ask for none say so
  bool made = true;
  @override
  Future<bool> backedUp() async => made;

  @override
  Future<void> backupFirst(BuildContext context) async {
    calls.add('backupFirst');
    made = true;
  }

  // what changes chats: a change of pin calls none of these
  List<String> get moves => [
    for (final c in calls)
      if (const {
        'createVault',
        'hideChats',
        'removeVault',
        'destroyVault',
      }.contains(c))
        c,
  ];
}

List<HideChoice> someChats() => [
  const HideChoice(id: 'g2hidden0001', name: 'Saturday hike', group: true),
  const HideChoice(id: 'silent-crane-bell', name: 'Hana'),
  const HideChoice(id: 'visible-plain-row', name: 'Vic'),
];

// the app around a screen: a phone's size, the language's direction and
// reduced motion when asked
Widget app(
  Widget home, {
  bool still = false,
  Locale locale = const Locale('en'),
  GlobalKey? shot,
}) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (ctx, child) => MediaQuery(
    data: MediaQuery.of(ctx).copyWith(disableAnimations: still),
    child: RepaintBoundary(key: shot, child: child!),
  ),
  home: home,
);

void phone(WidgetTester t) {
  t.view.physicalSize = const Size(1080, 2340);
  t.view.devicePixelRatio = 3;
  addTearDown(t.view.reset);
}

// the haptics asked for, by type
List<String> hearHaptics(WidgetTester t) {
  final got = <String>[];
  t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'HapticFeedback.vibrate') {
        got.add((call.arguments as String).split('.').last);
      }
      return null;
    },
  );
  addTearDown(
    () => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  return got;
}

// the screen reader's whole tree, without the numbers nodes are given
String semanticsTree(WidgetTester t) {
  final root = t.binding.renderViews.first.debugSemantics!;
  return root
      .toStringDeep(childOrder: DebugSemanticsDumpOrder.traversalOrder)
      .replaceAll(RegExp(r'#\d+'), '')
      .replaceAll(RegExp(r'id: \d+'), '');
}

Future<List<int>> pixels(WidgetTester t, GlobalKey shot) async {
  final boundary =
      shot.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  late List<int> bytes;
  await t.runAsync(() async {
    final img = await boundary.toImage();
    final data = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
    img.dispose();
    bytes = data!.buffer.asUint8List().toList();
  });
  return bytes;
}

// a button the page may have scrolled away on a small screen
// scrolled only as far as it takes, so nothing springs back after
Future<void> press(WidgetTester t, Finder f) async {
  await Scrollable.ensureVisible(t.element(f), alignment: 1);
  await t.pump();
  await t.tap(f);
}

// digits on the pad, then its enter key
Future<void> typePin(WidgetTester t, String pin) async {
  for (final d in pin.split('')) {
    await t.tap(find.text(d));
    await t.pump();
  }
}

Future<void> enter(WidgetTester t) async {
  await t.tap(find.byIcon(Icons.check_rounded));
  await t.pump();
}
