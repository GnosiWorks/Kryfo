// SPDX-License-Identifier: GPL-3.0-or-later
// a group's photo between phones: its admin sets and takes it back, a
// member's tap does nothing, a member keeps only the admin's slices that
// join to their hash, a phone known to run an older app gets none and asks
// once updated, an older app drops the control, and nothing of the picked
// file's tags leaves. the app's receive and send paths on its own schema,
// in the host's sqlite; signal and the wire are stand-ins
//
// each test opens the schema in a file on the disk: on a loaded machine
// that alone can pass the default 30 s
@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/group_photo.dart';
import 'package:kryfo/main.dart'
    show
        AppState,
        GroupPhotoHeld,
        groupPhotoLineFor,
        kGroupPhotoLineSlack,
        HaloDb,
        HaloEngine,
        groupPhotoNow,
        groupPhotoTablesAtOpen,
        searchTables,
        useDatabasesForTest,
        useEngineForTest,
        AppStateGroupLanes,
        AppStateGroupPhotos,
        AppStateGroups,
        AppStateReceive,
        AppStateRefresh,
        AppStateRoute;
import 'package:kryfo/message_envelope.dart';
import 'package:kryfo/profile_photo.dart';
import 'package:kryfo/router.dart';
import 'package:kryfo/session.dart';
import 'package:kryfo/typing.dart' show kCapGroupPhoto, kKnownCaps, kMyCaps;
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'arrival_fakes.dart';
import 'sqlite_ffi.dart';

// the real phone photo drawn at kPhotoSide, as our phones send one
final _square = File('test/fixtures/photo_512.jpg').readAsBytesSync();
final Uint8List _clean = photoFit(_square)!;

// [b] with an exif block after its start, holding a place and a camera
Uint8List _tagged(Uint8List b) {
  final words = utf8.encode('Exif\x00\x00GPS 52.5200N 13.4050E Pixel 9 Pro');
  final len = words.length + 2;
  return Uint8List.fromList([
    0xFF, 0xD8, 0xFF, 0xE1, len >> 8, len & 0xFF, //
    ...words,
    ...b.sublist(2),
  ]);
}

bool _holds(Uint8List b, String s) {
  final w = utf8.encode(s);
  outer:
  for (var i = 0; i + w.length <= b.length; i++) {
    for (var j = 0; j < w.length; j++) {
      if (b[i + j] != w[j]) continue outer;
    }
    return true;
  }
  return false;
}

class _Rows extends HaloDb {
  _Rows(this.s);
  final SqliteMem s;
  @override
  Future<Database> open() async => s;
}

class _Engine implements HaloEngine {
  @override
  String myXPubkey() => 'x-me';
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Io extends ArrivalIo {
  List<UnwrappedMessage> to(String member) => [
    for (final (_, c) in sent)
      if (c.startsWith('to $member '))
        unwrapMessage(c.substring('to $member '.length)),
  ];

  List<GroupControl> ctls(String member, String type) => [
    for (final m in to(member))
      if (m.groupControl?.type == type) m.groupControl!,
  ];

  List<GroupPhotoFrame> photos(String member) => [
    for (final c in ctls(member, kGroupPhotoCtl)) c.photo!,
  ];
}

const _theirs = 'g1'; // bob runs it, me and carol in it
const _mine = 'g2'; // this phone runs it, bob and carol in it

Uint8List _joined(List<GroupPhotoFrame> fs) {
  final out = BytesBuilder();
  for (final f in [...fs]..sort((a, b) => a.index - b.index)) {
    out.add(f.bytes!);
  }
  return out.takeBytes();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final skip = SqliteMem.open() == null ? 'no sqlite on this host' : null;
  late Directory docs;
  late SqliteMem s;
  late _Rows db;
  late _Io io;
  late AppState app;
  var n = 0;

  Future<AppState> start() async {
    final router = VaultRouter(ArrivalStore(), ArrivalSeal());
    await router.load();
    useDatabasesForTest(db, Session(db));
    return AppState(io: io, router: router)
      ..myId = 'me'
      ..sendModeForTest = 'fast';
  }

  Future<void> addGroup(String id, {required String admin}) async {
    await s.insert('groups', {
      'group_id': id,
      'name': 'Friends',
      'created_at': 1,
      'is_admin': admin == 'me' ? 1 : 0,
      'admin_id': admin,
    });
    for (final (i, m) in ['me', 'bob', 'carol'].indexed) {
      await s.insert('group_members', {
        'group_id': id,
        'halo_id': m,
        'joined_at': i,
      });
    }
  }

  setUp(() async {
    if (skip != null) return;
    docs = Directory.systemTemp.createTempSync('group_photo');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => docs.path,
        );
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    useEngineForTest(_Engine());
    s = SqliteMem.open(path: p.join(docs.path, 'halo.db'))!;
    await appSchemaOn(s);
    await groupPhotoTablesAtOpen(s);
    await searchTables(s, fresh: true);
    for (final who in ['bob', 'carol']) {
      await s.insert('contacts', {
        'halo_id': who,
        'onion': 'o-$who',
        'xpub': 'x-$who',
        'first_seen': 1,
        'last_seen': 1,
        'accepted': 1,
        'back_paired': 1,
      });
    }
    await addGroup(_theirs, admin: 'bob');
    await addGroup(_mine, admin: 'me');
    db = _Rows(s);
    io = _Io();
    photoBook.clear();
    groupPhotoNow = () => DateTime.now().millisecondsSinceEpoch;
    app = await start();
    await app.refreshGroups();
  });

  tearDown(() async {
    if (skip != null) return;
    photoBook.clear();
    await s.close();
    docs.deleteSync(recursive: true);
  });

  Future<void> comes(String from, String wire) async {
    final c = 'c-${n++}';
    io.opens[c] = (from, wire);
    await app.receiveOnion([c]);
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }

  Future<String> ctl(
    GroupControl gc, {
    String by = 'bob',
    String g = _theirs,
  }) => wrapMessage('', groupId: g, groupControl: gc, sender: asSender(by));

  // [photo]'s slices as its admin's lanes send them
  Future<void> slicesFrom(
    String by,
    Uint8List photo,
    int ver, {
    String g = _theirs,
    String? hash,
  }) async {
    for (final f in groupPhotoSlices(photo, ver)) {
      var slice = f.withBytes(groupPhotoSliceOf(photo, f.index)!);
      if (hash != null) {
        slice = GroupPhotoFrame.slice(
          version: ver,
          hash: hash,
          index: slice.index,
          total: slice.total,
          bytes: slice.bytes,
        );
      }
      await comes(
        by,
        await ctl(
          GroupControl(type: kGroupPhotoCtl, photo: slice),
          by: by,
          g: g,
        ),
      );
    }
  }

  Future<GroupPhotoHeld> held(String g) => db.groupPhotoOf(g);

  Future<int> messages() async =>
      (await s.rawQuery('SELECT COUNT(*) AS n FROM messages')).single['n']
          as int;

  Future<void> caps(String who, String list) => s.update(
    'contacts',
    {'caps': list, 'caps_at': 5},
    where: 'halo_id = ?',
    whereArgs: [who],
  );

  final ver = DateTime.now().millisecondsSinceEpoch - 60000;

  test('a line for a photo made while in the group, or just before', () {
    const join = 1000000000;
    final slack = kGroupPhotoLineSlack.inMilliseconds;
    expect(groupPhotoLineFor(join + 1, join), isTrue);
    expect(groupPhotoLineFor(join - slack, join), isTrue);
    expect(groupPhotoLineFor(join - slack - 1, join), isFalse);
  });

  group('the wire', () {
    test('a slice goes and comes back whole; its description has no '
        'bytes', () {
      final fs = groupPhotoSlices(_clean, ver);
      expect(fs, isNotEmpty);
      expect(fs.length, lessThanOrEqualTo(kPhotoSlicesMost));
      final f = fs.first.withBytes(groupPhotoSliceOf(_clean, 0)!);
      final back = GroupPhotoFrame.fromWire(
        jsonDecode(jsonEncode(f.toWire())),
      )!;
      expect(back.version, ver);
      expect(back.hash, groupPhotoHash(_clean));
      expect(back.bytes, f.bytes);
      expect(f.describe().containsKey('d'), isFalse);
      expect(f.describe(), {'v': ver, 'h': f.hash, 'n': fs.length});
      expect(
        GroupPhotoFrame.fromWire(const GroupPhotoFrame.drop(5).toWire())!.drop,
        isTrue,
      );
    });

    test('a frame with no hash, a bad index or too many bytes is none', () {
      expect(GroupPhotoFrame.fromWire({'v': 1, 'i': 0, 'n': 1}), isNull);
      final h = groupPhotoHash(_clean);
      expect(
        GroupPhotoFrame.fromWire({'v': 1, 'h': h, 'i': 1, 'n': 1}),
        isNull,
      );
      expect(
        GroupPhotoFrame.fromWire({
          'v': 1,
          'h': h,
          'i': 0,
          'n': 1,
          'd': base64Encode(Uint8List(kPhotoSliceBytes + 1)),
        }),
        isNull,
      );
      expect(GroupPhotoFrame.fromWire({'v': 0, 'x': 1}), isNull);
    });

    test('this app says it takes group photos', () {
      expect(kMyCaps, contains(kCapGroupPhoto));
      expect(kKnownCaps, contains(kCapGroupPhoto));
    });
  });

  group('the admin', () {
    test('sets it: a clean copy shows here and goes to every member in '
        'slices that join to it', () async {
      expect(await app.setGroupPhoto(_mine, _clean), isTrue);
      await app.ctlPassForTest;
      final h = await held(_mine);
      expect(h.photo, isNotNull);
      expect(photoBook.of(groupPhotoKey(_mine)), h.photo);
      for (final m in ['bob', 'carol']) {
        final fs = io.photos(m);
        expect(fs, isNotEmpty, reason: m);
        expect(fs.every((f) => f.version == h.ver), isTrue);
        expect(_joined(fs), h.photo, reason: m);
        expect(fs.first.hash, groupPhotoHash(h.photo!));
      }
      // its messages carry the version from now
      io.sent.clear();
      await app.sendToGroup(_mine, 'hi');
      expect(io.to('bob').single.groupPhotoVer, h.ver);
      // a member's messages carry none
      io.sent.clear();
      await app.sendToGroup(_theirs, 'hello');
      expect(io.to('bob').single.groupPhotoVer, isNull);
    }, skip: skip);

    test('nothing of the picked file\'s tags is kept or sent', () async {
      final tagged = _tagged(_clean);
      expect(_holds(tagged, 'GPS'), isTrue);
      expect(await app.setGroupPhoto(_mine, tagged), isTrue);
      await app.ctlPassForTest;
      final h = (await held(_mine)).photo!;
      for (final w in ['Exif', 'GPS', 'Pixel']) {
        expect(_holds(h, w), isFalse, reason: w);
      }
      final sent = _joined(io.photos('bob'));
      expect(sent, h);
      expect(_holds(sent, 'GPS'), isFalse);
      expect(listEquals(sent, tagged), isFalse);
      expect(photoSquareJpeg(sent), isTrue);
    }, skip: skip);

    test('takes it back: every member gets the take-back last', () async {
      await app.setGroupPhoto(_mine, _clean);
      await app.ctlPassForTest;
      groupPhotoNow = () => DateTime.now().millisecondsSinceEpoch + 120000;
      expect(await app.setGroupPhoto(_mine, null), isTrue);
      await app.ctlPassForTest;
      final h = await held(_mine);
      expect(h.photo, isNull);
      expect(h.ver, greaterThan(0));
      expect(photoBook.has(groupPhotoKey(_mine)), isFalse);
      for (final m in ['bob', 'carol']) {
        final fs = io.photos(m);
        expect(fs.last.drop, isTrue, reason: m);
        expect(fs.last.version, h.ver);
      }
    }, skip: skip);

    test(
      'slices of an older photo still waiting in a lane go nowhere',
      () async {
        await app.setGroupPhoto(_mine, _clean);
        await app.ctlPassForTest;
        io.sent.clear();
        final old = (await held(_mine)).ver;
        // a newer version took its place before they went
        await db.queueGroupCtl(
          _mine,
          ['bob'],
          GroupControl(
            type: kGroupPhotoCtl,
            photo: groupPhotoSlices(_clean, old - 1).first,
          ),
          now: 1,
        );
        await app.owedDueForTest('bob');
        await app.ctlPassForTest;
        expect(io.photos('bob'), isEmpty);
        expect(await db.groupPhotoQueuedFor(_mine, 'bob'), isFalse);
      },
      skip: skip,
    );

    test('a set and a take-back each leave one line in the chat here, '
        'and nothing more goes', () async {
      expect(await db.groupPhotoLineOf(_mine), isNull);
      groupPhotoNow = () => ver + 60000;
      await app.setGroupPhoto(_mine, _clean);
      await app.ctlPassForTest;
      expect(await db.groupPhotoLineOf(_mine), (
        at: ver + 60000,
        mine: true,
        removed: false,
      ));
      // only the slices went: no message, no other control
      expect(await messages(), 0);
      for (final m in ['bob', 'carol']) {
        expect(
          io.to(m).every((x) => x.groupControl?.type == kGroupPhotoCtl),
          isTrue,
          reason: m,
        );
      }
      groupPhotoNow = () => ver + 180000;
      await app.setGroupPhoto(_mine, null);
      expect(await db.groupPhotoLineOf(_mine), (
        at: ver + 180000,
        mine: true,
        removed: true,
      ));
      // none to take back: the line stays as it was
      groupPhotoNow = () => ver + 300000;
      await app.setGroupPhoto(_mine, null);
      expect((await db.groupPhotoLineOf(_mine))!.at, ver + 180000);
      // the group gone takes its line with it
      await s.delete('groups', where: 'group_id = ?', whereArgs: [_mine]);
      expect(await db.groupPhotoLineOf(_mine), isNull);
    }, skip: skip);

    test('a clock that once ran days ahead does not hold back the next '
        'photo', () async {
      final real = DateTime.now().millisecondsSinceEpoch;
      groupPhotoNow = () => real + const Duration(days: 3).inMilliseconds;
      await app.setGroupPhoto(_mine, _clean);
      await app.ctlPassForTest;
      final far = (await held(_mine)).ver;
      expect(groupPhotoVersionTakes(far, 0, now: real), isFalse);
      // the clock is right again: the next photo goes under today's minute
      groupPhotoNow = () => real;
      io.sent.clear();
      expect(await app.setGroupPhoto(_mine, null), isTrue);
      await app.ctlPassForTest;
      final h = await held(_mine);
      expect(h.ver, lessThanOrEqualTo(real));
      expect(groupPhotoVersionTakes(h.ver, 0, now: real), isTrue);
      expect(io.photos('bob').last.version, h.ver);
    }, skip: skip);

    test('a member cannot set the group\'s photo', () async {
      expect(await app.setGroupPhoto(_theirs, _clean), isFalse);
      await app.ctlPassForTest;
      expect((await held(_theirs)).photo, isNull);
      expect(io.photos('bob'), isEmpty);
      expect(io.photos('carol'), isEmpty);
    }, skip: skip);

    test('a member known to run an older app gets none, and is answered '
        'once it asks', () async {
      await caps('bob', 'gs,ty');
      await caps('carol', 'gs,ty,$kCapGroupPhoto');
      await app.setGroupPhoto(_mine, _clean);
      await app.ctlPassForTest;
      expect(io.photos('bob'), isEmpty);
      expect(io.photos('carol'), isNotEmpty);
      // bob updated: he asks, and the photo goes to him alone
      io.sent.clear();
      final v = (await held(_mine)).ver;
      await comes(
        'bob',
        await ctl(
          GroupControl(type: kGroupPhotoAskCtl, stamp: v),
          g: _mine,
        ),
      );
      await app.ctlPassForTest;
      expect(_joined(io.photos('bob')), (await held(_mine)).photo);
      expect(io.photos('carol'), isEmpty);
      // asked again at once: no second copy
      io.sent.clear();
      await comes(
        'bob',
        await ctl(
          GroupControl(type: kGroupPhotoAskCtl, stamp: v),
          g: _mine,
        ),
      );
      await app.ctlPassForTest;
      expect(io.photos('bob'), isEmpty);
    }, skip: skip);
  });

  group('a member', () {
    test('keeps the admin\'s photo, never another member\'s', () async {
      await slicesFrom('carol', _clean, ver);
      expect((await held(_theirs)).photo, isNull);
      expect(photoBook.has(groupPhotoKey(_theirs)), isFalse);
      await slicesFrom('bob', _clean, ver);
      final h = await held(_theirs);
      expect(h.ver, ver);
      expect(h.photo, isNotNull);
      expect(photoSquareJpeg(h.photo!), isTrue);
      expect(photoBook.of(groupPhotoKey(_theirs)), h.photo);
      // no message, no ring
      expect(await messages(), 0);
      expect(io.rang, isEmpty);
      // a take-back from a member does nothing, the admin's takes it off
      await comes(
        'carol',
        await ctl(
          GroupControl(
            type: kGroupPhotoCtl,
            photo: GroupPhotoFrame.drop(ver + 1),
          ),
          by: 'carol',
        ),
      );
      expect((await held(_theirs)).photo, isNotNull);
      await comes(
        'bob',
        await ctl(
          GroupControl(
            type: kGroupPhotoCtl,
            photo: GroupPhotoFrame.drop(ver + 1),
          ),
        ),
      );
      expect((await held(_theirs)).photo, isNull);
      expect(photoBook.has(groupPhotoKey(_theirs)), isFalse);
      // an older photo after the take-back stays out
      await slicesFrom('bob', _clean, ver);
      expect((await held(_theirs)).photo, isNull);
    }, skip: skip);

    test('a new photo and its take-back each leave a line naming the '
        'admin\'s change; slices that did not take leave none', () async {
      groupPhotoNow = () => ver + 90000;
      await slicesFrom('carol', _clean, ver);
      expect(await db.groupPhotoLineOf(_theirs), isNull);
      await slicesFrom('bob', _clean, ver, hash: 'ab' * 32);
      expect(await db.groupPhotoLineOf(_theirs), isNull);
      await slicesFrom('bob', _clean, ver);
      expect(await db.groupPhotoLineOf(_theirs), (
        at: ver + 90000,
        mine: false,
        removed: false,
      ));
      // the same version again changes nothing
      groupPhotoNow = () => ver + 100000;
      await slicesFrom('bob', _clean, ver);
      expect((await db.groupPhotoLineOf(_theirs))!.at, ver + 90000);
      await comes(
        'bob',
        await ctl(
          GroupControl(
            type: kGroupPhotoCtl,
            photo: GroupPhotoFrame.drop(ver + 1),
          ),
        ),
      );
      expect(await db.groupPhotoLineOf(_theirs), (
        at: ver + 100000,
        mine: false,
        removed: true,
      ));
      // a take-back of none shown says nothing
      groupPhotoNow = () => ver + 200000;
      await comes(
        'bob',
        await ctl(
          GroupControl(
            type: kGroupPhotoCtl,
            photo: GroupPhotoFrame.drop(ver + 2),
          ),
        ),
      );
      expect((await db.groupPhotoLineOf(_theirs))!.at, ver + 100000);
      expect(await messages(), 0);
    }, skip: skip);

    test('a new member\'s first photo, older than its place in the group, '
        'shows with no line', () async {
      await s.update(
        'groups',
        {'created_at': ver + const Duration(minutes: 10).inMilliseconds},
        where: 'group_id = ?',
        whereArgs: [_theirs],
      );
      await slicesFrom('bob', _clean, ver);
      expect((await held(_theirs)).photo, isNotNull);
      expect(await db.groupPhotoLineOf(_theirs), isNull);
      // the next one, made while it is in, says so
      final next = ver + const Duration(minutes: 20).inMilliseconds;
      await slicesFrom('bob', _clean, next);
      expect((await held(_theirs)).ver, next);
      expect(await db.groupPhotoLineOf(_theirs), isNotNull);
    }, skip: skip);

    test('drops slices that do not join to their hash', () async {
      await slicesFrom('bob', _clean, ver, hash: 'ab' * 32);
      expect((await held(_theirs)).photo, isNull);
      final left = await s.rawQuery(
        'SELECT COUNT(*) AS n FROM group_photo_parts',
      );
      expect(left.single['n'], 0);
    }, skip: skip);

    test('drops a picture that is no square jpeg of ours', () async {
      final png = base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
      );
      await slicesFrom('bob', png, ver);
      expect((await held(_theirs)).photo, isNull);
    }, skip: skip);

    test('asks the admin once for a version it missed', () async {
      await comes(
        'bob',
        await wrapMessage(
          'hi',
          msgUid: 'm1',
          groupId: _theirs,
          groupPhotoVer: ver,
          sender: asSender('bob'),
        ),
      );
      await app.ctlPassForTest;
      final asks = io.ctls('bob', kGroupPhotoAskCtl);
      expect(asks, hasLength(1));
      expect(asks.single.stamp, ver);
      // a member's word is no reason to ask
      await comes(
        'carol',
        await wrapMessage(
          'hey',
          msgUid: 'm2',
          groupId: _theirs,
          groupPhotoVer: ver + 5,
          sender: asSender('carol'),
        ),
      );
      // the same version again: no second ask
      await comes(
        'bob',
        await wrapMessage(
          'again',
          msgUid: 'm3',
          groupId: _theirs,
          groupPhotoVer: ver,
          sender: asSender('bob'),
        ),
      );
      await app.ctlPassForTest;
      expect(io.ctls('bob', kGroupPhotoAskCtl), hasLength(1));
      expect(io.ctls('carol', kGroupPhotoAskCtl), isEmpty);
      // once it holds the version, nothing more. it changed meanwhile,
      // and the chat says so
      await slicesFrom('bob', _clean, ver);
      expect((await held(_theirs)).ver, ver);
      expect((await db.groupPhotoLineOf(_theirs))?.removed, isFalse);
    }, skip: skip);
  });

  group('an older app', () {
    test('has no case for the control: a type it does not know leaves no '
        'row and changes nothing', () async {
      // 0.6.1's switch over a control's type has no 'photo' case, as this
      // one has none for this type. its parser reads the frame the same
      final wire = await ctl(
        GroupControl(
          type: 'photo_next',
          photo: groupPhotoSlices(
            _clean,
            ver,
          ).first.withBytes(groupPhotoSliceOf(_clean, 0)!),
        ),
      );
      final env = unwrapMessage(wire);
      expect(env.groupControl!.type, 'photo_next');
      expect(env.message, '');
      await comes('bob', wire);
      expect(await messages(), 0);
      expect(io.rang, isEmpty);
      expect((await held(_theirs)).photo, isNull);
      final g = (await s.query(
        'groups',
        where: 'group_id = ?',
        whereArgs: [_theirs],
      )).single;
      expect(g['name'], 'Friends');
    }, skip: skip);

    test('a message carrying the version reads as before', () async {
      final wire = await wrapMessage(
        'see you',
        msgUid: 'm9',
        groupId: _theirs,
        groupPhotoVer: ver,
        sender: asSender('bob'),
      );
      // only the one new key: everything an older parser reads is as it was
      final plain = await wrapMessage(
        'see you',
        msgUid: 'm9',
        groupId: _theirs,
        sender: asSender('bob'),
      );
      Map<String, Object?> body(String w) =>
          jsonDecode(w.substring(kEnvelopePrefix.length))
              as Map<String, Object?>;
      final a = body(wire)..remove('w');
      final b = body(plain)..remove('w');
      expect(a.remove(kGroupPhotoVerWire), ver);
      expect(a, b);
    }, skip: skip);
  });
}
