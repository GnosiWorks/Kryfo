// SPDX-License-Identifier: GPL-3.0-or-later
// a catch-up of 200 texts rebuilds home once at its start, now and then
// while it runs and once at its end, not once per text (hunt D3). home
// still ends on the newest. real signal messages, the databases and the
// engine stand-ins
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        HaloEngine,
        useDatabasesForTest,
        useEngineForTest,
        AppStateReceive,
        AppStateRefresh;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'signal_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'arrival_fakes.dart';
import 'mem_db.dart';

const _v = 'plain-friend-here';
const _w = 'other-friend-here';

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

Future<SignalSession> _phone() async {
  final pair = testKeyPair();
  final ss = SignalSession();
  await ss.bootstrap(
    database: MemDb(),
    xPubBytes: pair.publicKey.serialize().sublist(1),
    xPrivBytes: pair.privateKey.serialize(),
  );
  return ss;
}

// the sender's session to the receiver, from the receiver's invite keys
Future<void> _start(SignalSession from, SignalSession to) async {
  await from.processBundle(
    'me',
    lsBundleOf(from.lib, await to.makeBundleB64()),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory docs;

  setUp(() {
    docs = Directory.systemTemp.createTempSync('home_batch');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });
  tearDown(() => docs.deleteSync(recursive: true));

  Future<(AppState, ArrivalRows, List<({String peer, String cipher})>)> setup(
    int n, {
    String who = _v,
  }) async {
    final live = ArrivalRows(HaloContainer.everyday)
      ..person(_v, onion: 'o-$_v', xpub: 'x-$_v')
      ..person(_w, onion: 'o-$_w', xpub: 'x-$_w');
    final io = ArrivalIo()..sessions = [_v, _w];
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useEngineForTest(_Engine());
    final app = AppState(io: io, router: router)..myId = 'me';
    useDatabasesForTest(live, Session(live));
    final sender = await _phone();
    await _start(sender, await _phone());
    final batch = <({String peer, String cipher})>[];
    for (var i = 1; i <= n; i++) {
      final cipher = await sender.encryptTo('me', 'wire $i');
      io.opens[cipher] = (
        who,
        await wrapMessage(
          'line $i',
          msgUid: '$who-u$i',
          sender: SenderInfo(
            haloId: who,
            edPub: 'ed-$who',
            onion: 'o-$who',
            xPub: 'x-$who',
          ),
        ),
      );
      batch.add((peer: 'x-$who', cipher: cipher));
    }
    return (app, live, batch);
  }

  int homeReads(ArrivalRows live) =>
      live.calls.where((c) => c == 'lastMessages').length;

  test('200 arrivals in one batch: a few home rebuilds, not 200', () async {
    final (app, live, batch) = await setup(200);
    live.calls.clear();
    var notifies = 0;
    app.addListener(() => notifies++);
    final sw = Stopwatch()..start();
    await app.receiveRelay(batch);
    sw.stop();
    final kept = live.msgs.where((m) => m['direction'] == 'in').length;
    expect(kept, 200);
    final reads = homeReads(live);
    // ignore: avoid_print
    print(
      'home rebuilds for 200 arrivals: $reads in ${sw.elapsedMilliseconds} '
      'ms, notifies $notifies',
    );
    // one at the start, one each 400 ms at most, one at the end
    expect(reads, lessThanOrEqualTo(2 + sw.elapsedMilliseconds ~/ 400));
    expect(reads, lessThan(20));
    // an open chat still hears of each one
    expect(notifies, greaterThanOrEqualTo(200));
    // and home's last read came after the last one was kept
    final lastKept = live.calls.lastIndexWhere(
      (c) => c.startsWith('insertMessage') || c.startsWith('saveMessage'),
    );
    final lastHome = live.calls.lastIndexOf('lastMessages');
    if (lastKept >= 0) expect(lastHome, greaterThan(lastKept));
  });

  test('one arrival still rebuilds home at once', () async {
    final (app, live, batch) = await setup(1, who: _w);
    live.calls.clear();
    await app.receiveRelay(batch);
    expect(homeReads(live), 1);
    expect(app.contacts.map((c) => c.haloId), contains(_w));
  });

  test('home rebuilt outside a batch is not held back', () async {
    final (app, live, _) = await setup(0);
    live.calls.clear();
    await app.refreshContacts();
    await app.refreshContacts();
    expect(homeReads(live), 2);
  });
}
