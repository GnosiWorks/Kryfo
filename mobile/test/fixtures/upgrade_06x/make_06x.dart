// SPDX-License-Identifier: GPL-3.0-or-later
// makes the files a phone on 0.6.0, 0.6.1, 0.6.2 or 0.6.3 leaves, for the
// upgrade test (upgrade_06x_test.dart). it runs inside that version's
// checkout (make_06x.sh), so the schema, the rows, the pin table, the
// backups and their cipher come from that version's own code and engine:
// halo.db, everyday, with chats of every kind; halo_d.db, the decoy's;
// halo_v.db, hidden chats, its key only in the pin table; the media and
// catch-up files beside them; settings.json, the key store and prefs;
// everyday.backup and hidden.backup; expected.json, what the checks read.
// throwaway test keys only
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/backup.dart';
import 'package:kryfo/container.dart';
import 'package:kryfo/devices/own_device_store.dart';
import 'package:kryfo/devices/own_devices.dart' show DeviceKind;
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart';
import 'package:kryfo/polls.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/secure_store.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/signal_session.dart';
import 'package:kryfo/translate/settings.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'host_engine.dart';
import 'make_06x_more.dart';
import 'mem_db.dart';
import 'pin_flow_fakes.dart' show NoBio, StillClock;
import 'signal_ls/shim_lib.dart';
import 'sqlite_channel.dart';

const me = 'quiet-maple-harbor';
const alice = 'amber-otter-lake';
const bob = 'brisk-cedar-moon';
const carol = 'coral-finch-dune';
const dave = 'dusty-heron-vale';
const erin = 'ember-larch-cove';
const hush = 'hush-pine-rill';
// the decoy's own identity and its one contact
const still = 'still-fern-brook';
const calm = 'calm-reed-isle';
final everydayKey = '0e' * 32;
final decoyKey = "x'${'0d' * 32}'";
final vaultKey = '1f' * 32;
const gid = 'g0a1b2c3d4e5f60718293a4b5c6d7e8f9';
const rid = 'r0f1e2d3c4b5a69788796a5b4c3d2e1f0';
const appPin = '1234';
const decoyPin = '5555';
const vaultPin = '246810';
const passphrase = 'test backup 06x';
// a computer linked to the everyday identity, and one taken off
const laptop = 'c0ffee00c0ffee00c0ffee00c0ffee00';
const oldPc = 'deadbeefdeadbeefdeadbeefdeadbeef';
// far ahead: no sweep in either version takes these
const later = 4102444800000;
// what the catch-up files say: how far each address read its relays
const anchors = {
  'nostr_last_0123456789abcdef': '1763000000',
  'nostr_last_fedcba9876543210': '1763000500',
};

// words that may sit only inside a database: the plaintext scan looks for
// them in every other file
// a real photo, from this tree's fixtures (older trees may lack it)
final photo = Platform.environment['UPGRADE_PHOTO']!;

const markers = [
  'first words',
  'a reply, edited',
  'only here',
  'decoy small talk',
  'met at the station',
];

String hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

class _Engine implements HaloEngine {
  _Engine(this.ed, this.x);
  String ed;
  String x;
  @override
  String myEdPrivkey() => ed;
  @override
  String myXPrivkey() => x;
  @override
  String setBridges(String lines, bool on) => 'ok';
  @override
  String bridgeState() => 'false|';
  @override
  Future<String> wipeHold() async => 'ok';
  @override
  dynamic noSuchMethod(Invocation i) => null;
}

Future<Map<String, String>> settings() async {
  final out = Map.of(await secureStore.readAll());
  final prefs = await SharedPreferences.getInstance();
  for (final k in prefs.getKeys()) {
    out['prefs:$k'] = jsonEncode(prefs.get(k));
  }
  return out;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final out = Platform.environment['UPGRADE_OUT'] ?? '';
  final version = Platform.environment['UPGRADE_VERSION'] ?? '';
  final engineAt = Platform.environment['KRYFO_HOST_ENGINE'] ?? '';
  final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory docs;
  late SqliteChannel sql;

  setUpAll(() {
    expect(loadHostEngine(engineAt), isTrue, reason: engineAt);
    expect(shim, isNotNull, reason: 'KRYFO_SIGNAL_LIB');
  });

  setUp(() {
    docs = Directory.systemTemp.createTempSync('make_06x');
    FlutterSecureStorage.setMockInitialValues({
      'halo.db.passphrase': everydayKey,
      'halo.d.key': decoyKey,
      'onboarding_done': 'true',
      // a non default for each, so a value lost shows
      // fast, as 0.6 keeps it, its one-time card seen
      'send_mode': 'balanced',
      'route_merge_note': 'done',
      'theme_accent': 'purple',
      'theme_light': 'true',
      'disguise_on': '1',
      'my_handle': 'quietmaple',
      'my_handle_bio': 'night owl',
      'my_handle_listed': 'true',
      'my_handle_name': 'Quiet',
      'my_avatar': '7',
      'fc_counter': '9',
      'peer_fc': jsonEncode({alice: 4, bob: 2, hush: 1}),
      'bridge_mode': 'auto',
      'd.my_handle': 'stillfern',
      'd.fc_counter': '2',
    });
    SharedPreferences.setMockInitialValues({
      'onboarding.complete': true,
      'kryfo.typing.on': false,
      'kryfo.scamshield.on': false,
      'notif_hide_content': false,
      'kryfo.intro.accept': false,
      'voice_speed': 1.5,
      // read by the android side too, so a pref
      'delivery_mode': 'checkins',
      'app_locale': 'de',
    });
    m.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => docs.path,
    );
    sql = SqliteChannel.install()!;
  });

  tearDown(() {
    sql.uninstall();
    // its own folder: the rows name it, and no later test may find it
    docs.deleteSync(recursive: true);
  });

  test('the files of $version', () async {
    expect(out, isNotEmpty, reason: 'UPGRADE_OUT names where they go');
    final db = HaloDb();
    final raw = await db.open();
    final decoy = HaloDb(HaloContainer.decoy);
    await decoy.open();
    await listContainer(HaloContainer.decoy, true);

    // me and the decoy's identity, each with signal keys of its own
    final mine = xPair();
    final myEd = hex(xPair().priv);
    await db.saveIdentity(me, myEd, hex(mine.priv));
    final stillK = xPair();
    await decoy.saveIdentity(still, hex(xPair().priv), hex(stillK.priv));
    useEngineForTest(_Engine(myEd, hex(mine.priv)));
    appState.myId = me;
    appState.mainKeysForFixture = (ed: myEd, x: hex(mine.priv));

    // alice: a session opened from her card, a few turns, and one message
    // of hers still on the relay when the phone updates
    final ss = SignalSession(shim);
    await ss.bootstrap(
      database: raw,
      xPubBytes: mine.pub,
      xPrivBytes: mine.priv,
    );
    final her = Phone();
    final herS = await her.openLs();
    await ss.processBundle(
      alice,
      lsBundleOf(shim!, await herS.makeBundleB64()),
    );
    final mePhone = Phone.of(mine, MemDb())..ls = ss;
    for (var i = 0; i < 2; i++) {
      expect(await her.read(me, await mePhone.seal(alice, 'on $i')), 'on $i');
      expect(
        await mePhone.read(alice, await her.seal(me, 'back $i')),
        'back $i',
      );
    }
    final inFlight = await her.seal(me, 'sent before the update');

    // contacts: three-word ids, names given here, every state
    await db.upsertContact(alice, 'alice.onion', hex(her.keys.pub));
    await db.setVerified(alice, true, key: hex(her.keys.pub));
    await db.setNickname(alice, 'Alice');
    await db.markBackPaired(alice);
    await db.upsertContact(bob, 'bob.onion', hex(xPair().pub));
    await db.setNickname(bob, 'Bobby 🧗 Ünal');
    await db.setMuted(bob, true);
    await db.upsertContact(carol, 'carol.onion', hex(xPair().pub));
    await db.setBlocked(carol, true);
    await db.upsertContact(dave, 'dave.onion', hex(xPair().pub), accepted: 0);
    await db.holdCipher(dave, 'sealed-for-later-1');
    await db.upsertContact(erin, 'erin.onion', hex(xPair().pub));
    await db.setArchived(erin, true);
    await db.setNote(erin, 'met at the station');
    await db.setContactPinned(erin, true);
    await db.bumpUnread(erin);

    // the media a chat names, where the app keeps them
    final media = await HaloContainer.everyday.mediaDir();
    File(
      p.join(media.path, 'a-6.jpg'),
    ).writeAsBytesSync(File(photo).readAsBytesSync());
    File(
      p.join(media.path, 'a-8.opus'),
    ).writeAsBytesSync(List.generate(600, (i) => (i * 7) & 0xff));
    // a received file sits with the photos, under its message's id
    File(
      p.join(media.path, 'a-7.pdf'),
    ).writeAsStringSync('%PDF-1.4\n% kryfo test file\n%%EOF\n');
    File(
      p.join(media.path, 'g-4.jpg'),
    ).writeAsBytesSync(File(photo).readAsBytesSync());

    // a 1:1 thread with everything a message can carry
    await db.saveMessage(alice, 'out', 'first words', msgUid: 'a-1');
    await db.saveMessage(alice, 'in', 'hello back', msgUid: 'a-2');
    await db.saveMessage(
      alice,
      'out',
      'a reply',
      msgUid: 'a-3',
      replyTo: 'a-2',
    );
    await db.editMessage('a-3', 'a reply, edited');
    await db.queueEdit('a-3', alice, 'a reply, edited');
    await db.setPinned('a-1', true, at: 1700000000000);
    await db.queuePin('a-1', alice, true);
    await db.addReaction('a-2', me, '👍');
    await db.addReaction('a-1', alice, '❤');
    await db.saveMessage(
      alice,
      'out',
      'burns later',
      msgUid: 'a-4',
      burnAt: later,
      burnSecs: 30,
    );
    await db.saveMessage(alice, 'out', 'not sent yet', msgUid: 'a-5', sent: 0);
    await db.saveMessage(
      alice,
      'in',
      '',
      msgUid: 'a-6',
      mediaPath: p.join(media.path, 'a-6.jpg'),
      preview: 'photo',
    );
    await db.saveMessage(
      alice,
      'in',
      '',
      msgUid: 'a-7',
      filePath: p.join(media.path, 'a-7.pdf'),
      fileName: 'notes.pdf',
      saved: true,
    );
    await db.saveMessage(
      alice,
      'out',
      '',
      msgUid: 'a-8',
      mediaPath: p.join(media.path, 'a-8.opus'),
      fileName: 'voice.opus',
      voiceDisguised: true,
    );
    await db.saveMessage(
      alice,
      'out',
      'Lunch?',
      msgUid: 'a-10',
      poll: const PollSpec(options: ['Noon', 'One'], multi: true).toRow(),
      secure: true,
    );
    await db.putPollVote('a-10', alice, null, [0, 1], 1);
    await db.saveMessage(alice, 'out', 'gone for me', msgUid: 'a-11');
    await db.deleteMessage('a-11');
    await db.saveMessage(alice, 'in', 'taken back', msgUid: 'a-12');
    await db.deleteMessage('a-12', from: alice);
    await db.markDelivered('a-1', from: alice);
    await db.setSaved('a-2', true);
    await db.saveMessage(bob, 'in', 'hi from bob', msgUid: 'b-1');
    await db.saveMessage(erin, 'in', 'archived but here', msgUid: 'e-1');

    // a group with a photo, a poll, a pin and a reaction
    await db.createGroup(gid, 'Climbing', [me, alice, bob], isAdmin: true);
    await db.saveMessage(me, 'out', 'rope check', msgUid: 'g-1', groupId: gid);
    await db.saveMessage(alice, 'in', 'done', msgUid: 'g-2', groupId: gid);
    await db.saveMessage(
      me,
      'out',
      'Saturday?',
      msgUid: 'g-3',
      groupId: gid,
      poll: const PollSpec(options: ['Yes', 'No']).toRow(),
    );
    await db.putPollVote('g-3', bob, gid, [0], 1);
    await db.saveMessage(
      bob,
      'in',
      '',
      msgUid: 'g-4',
      groupId: gid,
      mediaPath: p.join(media.path, 'g-4.jpg'),
      preview: 'photo',
    );
    await db.setPinned('g-2', true, at: 1700000001000);
    await db.addReaction('g-1', bob, '🔥');
    await db.bumpGroupUnread(gid);

    // a room, joined
    await db.createRoom(
      groupId: rid,
      name: 'Night shift',
      priv: hex(List.filled(32, 3)),
      pub: hex(List.filled(32, 4)),
      expiresAt: later,
      creatorPub: hex(List.filled(32, 4)),
      fcPk: hex(List.filled(32, 5)),
      cap: 12,
      members: [me, hex(List.filled(32, 6))],
    );
    await db.saveMessage(
      hex(List.filled(32, 6)),
      'in',
      'anyone up?',
      msgUid: 'r-1',
      groupId: rid,
    );

    // the linked computers: one still linked, one taken off
    await addOwnDevice(
      raw,
      uid: laptop,
      name: 'Work laptop',
      kind: DeviceKind.computer,
      linkedAt: DateTime.fromMillisecondsSinceEpoch(1762000000000),
      keys: [(ident: 0, dev: 2, key: hex(List.filled(32, 9)), reg: 4242)],
    );
    await addOwnDevice(
      raw,
      uid: oldPc,
      name: 'Old desktop',
      kind: DeviceKind.computer,
      linkedAt: DateTime.fromMillisecondsSinceEpoch(1761000000000),
      keys: [(ident: 0, dev: 3, key: hex(List.filled(32, 10)), reg: 4343)],
    );
    await raw.update(
      'own_devices',
      {'removed_at': 1762500000000},
      where: 'uid = ?',
      whereArgs: [oldPc],
    );

    // translation: on, a language read, alice's chat on its own, one kept
    final tr = DbTranslateStore(db.open);
    await tr.save(
      const TranslateSettings(
        mine: ['de'],
        target: 'en',
        wifiOnly: false,
        never: ['fr'],
      ),
    );
    await tr.setChatAuto(alice, true);
    await tr.setBarHidden(bob, true);
    await tr.keep(
      alice,
      'a-2',
      KeptTranslation(
        KeptTranslation.hashOf('hello back'),
        'en:de',
        'hallo zurück',
      ),
      'hello back',
    );

    // the hidden chat's entry in the everyday list
    final router = SqlRouterStore(db.open);
    await router.putHidden(hush, 'peer', '{"h":"$hush"}', 1700000003000);

    await db.fillSearchIndex();
    await more(db, gid);

    // the decoy: its own chat, nothing of the everyday one
    await decoy.upsertContact(calm, 'calm.onion', hex(xPair().pub));
    await decoy.setNickname(calm, 'Calm');
    await decoy.saveMessage(calm, 'in', 'decoy small talk', msgUid: 'd-1');
    await decoy.saveMessage(calm, 'out', 'decoy answer', msgUid: 'd-2');
    await decoy.fillSearchIndex();

    // the hidden chats' file, its key only in the pin table below
    final vault = HaloDb.withKey(HaloContainer.vault, vaultKey);
    await vault.open();
    await vault.upsertContact(hush, 'hush.onion', hex(xPair().pub));
    await vault.setVerified(hush, true);
    await vault.setNickname(hush, 'Hush');
    await vault.saveMessage(hush, 'in', 'only here', msgUid: 'h-1');
    await vault.saveMessage(
      hush,
      'out',
      'and back',
      msgUid: 'h-2',
      burnAt: later,
      burnSecs: 60,
    );
    final vmedia = await HaloContainer.vault.mediaDir();
    File(
      p.join(vmedia.path, 'h-3.jpg'),
    ).writeAsBytesSync(File(photo).readAsBytesSync());
    await vault.saveMessage(
      hush,
      'in',
      '',
      msgUid: 'h-3',
      mediaPath: p.join(vmedia.path, 'h-3.jpg'),
      preview: 'photo',
    );
    await vault.fillSearchIndex();

    // the lock through this version's own engine: the app's pin, the
    // decoy's and the hidden chats', which wraps the vault key
    final lock = LockState(
      engine: FfiPinEngine(),
      clock: StillClock(),
      bio: NoBio(),
      revealAfter: Duration.zero,
    );
    await lock.load();
    expect(await lock.setupPin(appPin), isTrue);
    expect(await lock.setupDecoyPin(decoyPin), isTrue);
    expect(await lock.setupVaultPin(vaultPin, vaultKey), isTrue);

    // the catch-up files the engine keeps beside the databases
    for (final e in anchors.entries) {
      File(p.join(docs.path, e.key)).writeAsStringSync(e.value);
    }

    // the backups this version makes: without the hidden chats, and with
    // them open
    useDatabasesForTest(db, Session(db));
    final dir = Directory(out)..createSync(recursive: true);
    await createBackupFile(passphrase, p.join(dir.path, 'everyday.backup'));
    useDatabasesForTest(db, await Session.withVault(db, vault));
    await createBackupFile(
      passphrase,
      p.join(dir.path, 'hidden.backup'),
      withHiddenChats: true,
    );
    await vault.close();
    await db.close();
    await decoy.close();

    // the folder as the phone leaves it, by path under the documents
    final tree = <String>[];
    for (final e in docs.listSync(recursive: true)) {
      if (e is! File) continue;
      final rel = p.relative(e.path, from: docs.path);
      // the host's sqlite leaves no sidecars a phone would not
      if (rel.endsWith('-journal')) continue;
      tree.add(rel);
      // a database packed: mostly empty pages
      final db = rel.endsWith('.db');
      final to = File(p.join(dir.path, 'docs', db ? '$rel.gz' : rel));
      to.parent.createSync(recursive: true);
      if (db) {
        to.writeAsBytesSync(GZipCodec(level: 9).encode(e.readAsBytesSync()));
      } else {
        e.copySync(to.path);
      }
    }
    tree.sort();
    final kept = await settings();
    File(
      p.join(dir.path, 'settings.json'),
    ).writeAsStringSync(const JsonEncoder.withIndent('  ').convert(kept));
    File(p.join(dir.path, 'expected.json')).writeAsStringSync(
      const JsonEncoder.withIndent('  ').convert({
        'version': version,
        'schema': await _schemaOf(),
        'docs': docs.path,
        'tree': tree,
        'keys': {'everyday': everydayKey, 'decoy': decoyKey, 'vault': vaultKey},
        'pins': {'app': appPin, 'decoy': decoyPin, 'vault': vaultPin},
        'passphrase': passphrase,
        'me': {
          'id': me,
          'ed_priv': myEd,
          'x_priv': hex(mine.priv),
          'x_pub': hex(mine.pub),
        },
        'alice': {'x_pub': hex(her.keys.pub)},
        'in_flight': inFlight,
        'anchors': anchors,
        'markers': markers,
      }),
    );
  });
}

Future<int> _schemaOf() async {
  final db = HaloDb();
  final v = await (await db.open()).getVersion();
  await db.close();
  return v;
}
