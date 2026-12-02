// SPDX-License-Identifier: GPL-3.0-or-later
// identity containers: each one is a database under its own key, its own
// media folders and its own slice of settings

import 'desktop/desktop_mode.dart' show containersSwept, onDesktop, rawFiles;
import 'dart:io';
import 'secure_store.dart';
import 'dart:math';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database, openDatabase;

import 'dlog.dart';
import 'shred.dart';

enum Binding {
  // the engine keeps this identity online
  live,
  // the identity inside is never brought online. nothing typed in it
  // leaves the phone
  quiet,
  // more chats of the identity it extends, under a key only its pin
  // unwraps. no identity and no settings of its own
  extending,
}

class HaloContainer {
  const HaloContainer._({
    required this.id,
    required this.binding,
    required String dbFile,
    required this.keyName,
    required String suffix,
    required this.prefix,
    required this.rawKey,
    this.extendsId,
    this.wrapped = false,
  }) : _dbFile = dbFile,
       _suffix = suffix,
       assert((keyName == null) == wrapped),
       assert((extendsId != null) == (binding == Binding.extending));

  // the id sealed into a pin table entry: sixteen bytes, hex
  final String id;
  final Binding binding;
  // the database file, in the documents folder: by number on every install
  final String _dbFile;
  String get dbFile => _desk.$1;

  /// the database file a phone used before the numbers
  String get oldDbFile => _dbFile;
  // where its database key sits in secure storage. none when wrapped
  final String? keyName;
  // after the media and wallpapers folder names, '' for the everyday one
  final String _suffix;
  String get suffix => onDesktop ? _desk.$2 : _suffix;

  // a copied folder names no decoy and no vault: the files of the others
  // go by number. the everyday one keeps the names backups carry
  (String, String) get _desk => switch (id) {
    '00000000000000000000000000000002' => ('k2.db', '_k2'),
    '00000000000000000000000000000003' => ('k3.db', '_k3'),
    '00000000000000000000000000000004' => ('k4.db', '_k4'),
    _ => (_dbFile, _suffix),
  };

  /// after the media and wallpapers folder names: by number on every
  /// install, so a folder's name never says whose it is
  String get folderSuffix => _desk.$2;

  /// the folder suffix a phone used before the numbers, '' when the same
  String get oldFolderSuffix => _suffix == folderSuffix ? '' : _suffix;
  // settings prefix, '' for the everyday one
  final String prefix;
  // a raw 32-byte key, so sqlcipher skips its key derivation
  final bool rawKey;
  // the container whose identity and settings this one uses
  final String? extendsId;
  // its key is kept only inside its pin entry, so storage never says it
  // exists: it is opened with the key the pin check hands back
  final bool wrapped;

  HaloContainer? get extended => extendsId == null ? null : byId(extendsId!);

  // a vault of the decoy is as quiet as the decoy
  bool get quiet => binding == Binding.quiet || (extended?.quiet ?? false);

  // where a setting of this container is kept. a setting of one identity
  // gets the prefix; one of the phone is shared by every identity. a key on
  // neither list is refused, so a new setting has to be placed first
  String key(String k) {
    if (containerKeys.contains(k)) return '$prefix$k';
    if (deviceKeys.contains(k)) return k;
    throw ArgumentError('setting $k is on neither list');
  }

  // what a chat's state in memory is kept under: two containers can hold a
  // chat of the same id, and each keeps its own
  String chatKey(String chatId) => '$id|$chatId';

  static const everyday = HaloContainer._(
    id: '00000000000000000000000000000001',
    binding: Binding.live,
    dbFile: 'halo.db',
    keyName: 'halo.db.passphrase',
    suffix: '',
    prefix: '',
    rawKey: false,
  );

  static const decoy = HaloContainer._(
    id: '00000000000000000000000000000002',
    binding: Binding.quiet,
    dbFile: 'halo_d.db',
    keyName: kDecoyKeyName,
    suffix: '_d',
    prefix: 'd.',
    rawKey: true,
  );

  // a vault has the prefix of the container it extends: its settings are
  // that identity's
  static const vault = HaloContainer._(
    id: '00000000000000000000000000000003',
    binding: Binding.extending,
    dbFile: 'halo_v.db',
    keyName: null,
    suffix: '_v',
    prefix: '',
    rawKey: true,
    extendsId: '00000000000000000000000000000001',
    wrapped: true,
  );

  static const decoyVault = HaloContainer._(
    id: '00000000000000000000000000000004',
    binding: Binding.extending,
    dbFile: 'halo_dv.db',
    keyName: null,
    suffix: '_dv',
    prefix: 'd.',
    rawKey: true,
    extendsId: '00000000000000000000000000000002',
    wrapped: true,
  );

  static const all = [everyday, decoy, vault, decoyVault];

  static HaloContainer? byId(String id) {
    for (final c in all) {
      if (c.id == id) return c;
    }
    return null;
  }

  Future<String> dbPath() async =>
      p.join((await getApplicationDocumentsDirectory()).path, dbFile);

  Future<Directory> folder(String name) async {
    final d = Directory(
      p.join(
        (await getApplicationDocumentsDirectory()).path,
        '$name$folderSuffix',
      ),
    );
    if (!await d.exists()) await d.create(recursive: true);
    return d;
  }

  // received and sent photos, voice notes and files
  Future<Directory> mediaDir() => folder('media');

  // anything of it on disk: its database, a sidecar or a folder
  Future<bool> onDisk() async {
    final path = await dbPath();
    for (final f in [path, '$path-wal', '$path-shm', '$path-journal']) {
      if (await File(f).exists()) return true;
    }
    final docs = (await getApplicationDocumentsDirectory()).path;
    for (final name in folderNames) {
      if (await _holdsFiles(Directory(p.join(docs, name)))) return true;
    }
    return false;
  }

  /// its media and wallpapers folders, under the names of before too
  List<String> get folderNames => [
    for (final name in ['media', 'wallpapers']) ...[
      '$name$folderSuffix',
      if (oldFolderSuffix.isNotEmpty) '$name$oldFolderSuffix',
    ],
  ];

  /// more of it than every install keeps: a sidecar of its database or a
  /// file in its folders. a lone database file and its key may be the place
  /// every phone holds, and stay as they are
  Future<bool> beyondItsPlace() async {
    final path = await dbPath();
    for (final f in ['$path-wal', '$path-shm', '$path-journal']) {
      if (await File(f).exists()) return true;
    }
    final docs = (await getApplicationDocumentsDirectory()).path;
    for (final name in folderNames) {
      if (await _holdsFiles(Directory(p.join(docs, name)))) return true;
    }
    return false;
  }

  // every install has the numbered folders: an empty one says nothing
  static Future<bool> _holdsFiles(Directory d) async {
    if (!await d.exists()) return false;
    try {
      await for (final e in d.list(recursive: true, followLinks: false)) {
        if (e is File) return true;
      }
    } catch (_) {
      return true;
    }
    return false;
  }

  // a fresh key in the form the database expects: 64 hex characters for
  // the passphrase, or x'<64 hex>' for a raw key
  String newKey() {
    final rnd = Random.secure();
    final hex = List<int>.generate(
      32,
      (_) => rnd.nextInt(256),
    ).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return rawKey ? "x'$hex'" : hex;
  }

  // everything of this container on disk: the database and its sidecars,
  // its folders and its key. never the everyday one. a wrapped one has no
  // key in storage and shares its settings, so only its files go
  Future<void> wipeFiles() async {
    if (this == everyday) return;
    final path = await dbPath();
    // and one an older version left under the name from before
    final old = p.join(p.dirname(path), oldDbFile);
    for (final f in [
      for (final at in {path, if (!onDesktop) old}) ...[
        at,
        '$at-wal',
        '$at-shm',
        '$at-journal',
      ],
    ]) {
      try {
        await File(f).delete();
      } on PathNotFoundException {
        // not there: nothing to drop
      } catch (e) {
        // the boot sweep takes it once nothing could open it
        dlog('container: a file stayed (${e.runtimeType})');
      }
    }
    for (final name in folderNames) {
      final d = Directory(
        p.join((await getApplicationDocumentsDirectory()).path, name),
      );
      try {
        // its pictures and voice notes: zeroed first
        await shredTree(d.path);
      } catch (e) {
        // the boot sweep takes it once nothing could open it
        dlog('container: a folder stayed (${e.runtimeType})');
      }
    }
    if (wrapped) return;
    await _registry.delete(key: keyName!);
    if (this == decoy) await _registry.delete(key: kOldDecoyKeyName);
    // and its settings, wherever each kind is kept
    final prefs = await SharedPreferences.getInstance();
    for (final k in containerKeys) {
      await _registry.delete(key: key(k));
      // read from memory: a sweep of a place held alone writes nothing here
      if (prefs.containsKey(key(k))) await prefs.remove(key(k));
    }
  }
}

// which containers besides the everyday one exist. listed before a
// container's pin entry is written, and struck after it is cleared, so a
// crash in between leaves a listed container and never an unlisted one.
// every install keeps it, at one length, listed or not
const _registry = secureStore;
const kListedContainers = 'halo.containers';
const _kListWidth = 66;

String _listValue(Iterable<String> ids) =>
    ids.join(',').padRight(_kListWidth, ',');

/// where the decoy's database key is kept, and where it was before the
/// names went by number
const kDecoyKeyName = 'halo.k2.key';
const kOldDecoyKeyName = 'halo.d.key';

Future<Set<String>> listedContainers() async {
  final s = await _registry.read(key: kListedContainers);
  if (s == null || s.isEmpty) return {};
  return s.split(',').where((x) => x.isNotEmpty).toSet();
}

Future<void> listContainer(HaloContainer c, bool on) async {
  // a list entry would say a vault exists
  if (c.wrapped) throw ArgumentError('${c.dbFile} is never listed');
  final now = await listedContainers();
  on ? now.add(c.id) : now.remove(c.id);
  await _registry.write(key: kListedContainers, value: _listValue(now));
}

// a container on disk that no list names was being made or taken away
// when the app stopped: whatever of it is left goes. a wrapped one is never
// listed and its pin entry looks like any other, so its files go only when
// nothing could open them: no pin table at all, or for the decoy's, no decoy
Future<void> sweepContainers(
  Set<String> listed, {
  required bool pinTable,
}) async {
  for (final c in HaloContainer.all) {
    if (c == HaloContainer.everyday) continue;
    final mayOpen = c.wrapped
        ? pinTable &&
              (c.extendsId == HaloContainer.everyday.id ||
                  listed.contains(c.extendsId))
        : listed.contains(c.id);
    if (mayOpen) continue;
    // a database file alone may be the place every phone holds: wiped and
    // made again each start, its times would say there is nothing there
    if (await c.beyondItsPlace()) await c.wipeFiles();
  }
  await refillContainerPlaceholders();
}

/// after a sweep or a container went: every name back in its place
Future<void> refillContainerPlaceholders() async {
  try {
    await makeContainerPlaceholders(
      (await getApplicationDocumentsDirectory()).path,
    );
  } catch (e) {
    dlog('containers: placeholders not made (${e.runtimeType})');
  }
  containersSwept?.call();
}

/// the names from before the numbers moved over, whatever version left
/// them: the decoy's and the hidden chats' databases with their sidecars
/// (the main file last, so a stop between leaves no database without its
/// journal), the decoy's key (written under the new name before the old
/// one goes) and the list at its one length. a numbered file is never
/// replaced by one an older version made beside it unless nothing opens it.
/// safe to run at every start
Future<void> moveToNumberedNames(String docs) async {
  if (!onDesktop) {
    for (final c in HaloContainer.all) {
      if (c.oldDbFile == c.dbFile) continue;
      await _toNumberedName(c, docs);
    }
  }
  // a decoy restore before this left its onion key beside it, unread
  for (final n in const ['onion_d.key', 'onion_k2.key']) {
    final f = p.join(docs, n);
    if (rawFiles(() => File(f).existsSync())) {
      await rawFiles(() => shredFile(f));
    }
  }
  await _decoyKeyToNumber(docs);
  final list = await _registry.read(key: kListedContainers);
  if (list != null && list.length != _kListWidth) {
    await _registry.write(
      key: kListedContainers,
      value: _listValue(list.split(',').where((x) => x.isNotEmpty)),
    );
  }
}

const _sides = ['-wal', '-shm', '-journal'];

// the decoy's key under the name from before goes with its file: one still
// under the old name keeps it. with the file moved, it takes the new name
// unless a key there opens the numbered file and it does not
Future<void> _decoyKeyToNumber(String docs) async {
  final key = await _registry.read(key: kOldDecoyKeyName);
  if (key == null) return;
  if (rawFiles(
    () => File(p.join(docs, HaloContainer.decoy.oldDbFile)).existsSync(),
  )) {
    return;
  }
  final held = await _registry.read(key: kDecoyKeyName);
  if (held != null && held != key) {
    final now = p.join(docs, HaloContainer.decoy.dbFile);
    if (!onDesktop && rawFiles(() => File(now).existsSync())) {
      if (await _opensUnder(now, held)) {
        // a key an older version wrote before its file, never used
        await _registry.delete(key: kOldDecoyKeyName);
        return;
      }
      if (!await _opensUnder(now, key)) return;
    }
  }
  await _registry.write(key: kDecoyKeyName, value: key);
  await _registry.delete(key: kOldDecoyKeyName);
}

// [c]'s file under the name from before, moved to its number. a numbered
// file there already (every phone keeps one, see makeContainerPlaceholders)
// goes first only when nothing opens it: an older version put back on the
// phone made the other one after it
Future<void> _toNumberedName(HaloContainer c, String docs) async {
  final old = p.join(docs, c.oldDbFile);
  final now = p.join(docs, c.dbFile);
  if (!rawFiles(() => File(old).existsSync())) return;
  if (rawFiles(() => File(now).existsSync())) {
    // a hidden chats file waits for its pin (settleOldName)
    if (c.wrapped) return;
    if (!await _decoyOldWins(old, now)) return;
    await _dropMain(now);
    _moveDb(old, now);
    // the key that opened it goes with it, over the place holder's
    final key = await _registry.read(key: kOldDecoyKeyName);
    if (key != null) {
      await _registry.write(key: kDecoyKeyName, value: key);
      await _registry.delete(key: kOldDecoyKeyName);
    }
    return;
  }
  _moveDb(old, now);
}

// the decoy under both names: the one holding an identity is the decoy.
// the old one takes the number only when it holds one and the numbered one
// does not (a place holder). an old one that holds none, or has no key
// left, beside a numbered one that does was never a decoy (an older version
// makes the file at its start and writes nothing in it) and goes with its
// key. anything not shown either way stays as it is
Future<bool> _decoyOldWins(String old, String now) async {
  final nowKey = await _registry.read(key: kDecoyKeyName);
  final oldKey = await _registry.read(key: kOldDecoyKeyName);
  final oldHolds = oldKey == null ? false : await _identityIn(old, oldKey);
  if (await _identityIn(now, nowKey) != true) return oldHolds == true;
  if (oldHolds == false) {
    // the key first: a stop before the file goes leaves a file nothing opens
    await _registry.delete(key: kOldDecoyKeyName);
    await _shredDb(old);
  }
  return false;
}

// true when the file opens under [key] and holds an identity, false when
// it opens and holds none, null when it does not open (a place holder,
// another key, or a journal only a write could roll back). read only: an
// open for writing drops a file it cannot read on android
Future<bool?> _identityIn(String path, String? key) async {
  if (key == null) return null;
  final Database db;
  try {
    db = await openDatabase(
      path,
      password: key,
      readOnly: true,
      singleInstance: false,
    );
  } catch (_) {
    return null;
  }
  try {
    final t = await db.rawQuery(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'identity'",
    );
    if (t.isEmpty) return false;
    return (await db.rawQuery('SELECT 1 FROM identity LIMIT 1')).isNotEmpty;
  } catch (_) {
    return null;
  } finally {
    await db.close();
  }
}

// a numbered main file that gives way. a sidecar beside it is the other
// one's, moved there by a start that stopped, or is taken over by its own
Future<void> _dropMain(String path) async {
  if (rawFiles(() => File(path).existsSync())) {
    await rawFiles(() => shredFile(path));
  }
}

// a database and its sidecars to [now], the main file last
void _moveDb(String old, String now) => rawFiles(() {
  for (final ext in [..._sides, '']) {
    final f = File('$old$ext');
    if (f.existsSync()) f.renameSync('$now$ext');
  }
});

// a database and its sidecars, the sidecars first
Future<void> _shredDb(String path) async {
  for (final ext in [..._sides, '']) {
    final f = '$path$ext';
    if (rawFiles(() => File(f).existsSync())) {
      await rawFiles(() => shredFile(f));
    }
  }
}

/// a hidden chats file an older version made under the name from before,
/// beside the numbered one: settled once its pin hands back [key] (raw, as
/// the database takes it). the numbered file stays when it opens under the
/// key; when it does not and the other does, the other takes its place
Future<void> settleOldName(HaloContainer c, String key) async {
  if (onDesktop || !c.wrapped || c.oldDbFile == c.dbFile) return;
  final docs = (await getApplicationDocumentsDirectory()).path;
  final old = p.join(docs, c.oldDbFile);
  final now = p.join(docs, c.dbFile);
  if (!rawFiles(() => File(old).existsSync())) return;
  if (rawFiles(() => File(now).existsSync())) {
    if (await _opensUnder(now, key) || !await _opensUnder(old, key)) return;
    await _dropMain(now);
  }
  _moveDb(old, now);
}

// read only, as in _identityIn
Future<bool> _opensUnder(String path, String key) async {
  try {
    final db = await openDatabase(
      path,
      password: key,
      readOnly: true,
      singleInstance: false,
    );
    try {
      await db.rawQuery('SELECT count(*) FROM sqlite_master');
      return true;
    } finally {
      await db.close();
    }
  } catch (_) {
    return false;
  }
}

/// the names every phone keeps whether a decoy or hidden chats exist or
/// not: the list, a key in the decoy's place, and a file in the place of
/// each numbered database. what is there stays
Future<void> makeContainerPlaceholders(String docs, {Random? random}) async {
  if (onDesktop) return;
  final rnd = random ?? Random.secure();
  rawFiles(() {
    for (final c in HaloContainer.all) {
      if (c == HaloContainer.everyday) continue;
      final f = File(p.join(docs, c.dbFile));
      if (f.existsSync()) continue;
      // the size of a database that holds a few chats, in one write
      f.writeAsBytesSync(randomBytes((40 + rnd.nextInt(80)) * 4096, rnd));
    }
  });
  if (await _registry.read(key: kListedContainers) == null) {
    await _registry.write(key: kListedContainers, value: _listValue(const []));
  }
  // a key under the name from before is the decoy's own until it moves
  if (await _registry.read(key: kDecoyKeyName) == null &&
      await _registry.read(key: kOldDecoyKeyName) == null) {
    await _registry.write(
      key: kDecoyKeyName,
      value: HaloContainer.decoy.newKey(),
    );
  }
}

/// [n] random bytes: from the kernel in one read where it has them, else
/// four at a time from [rnd]
Uint8List randomBytes(int n, Random rnd) {
  try {
    final r = File('/dev/urandom').openSync();
    try {
      final b = r.readSync(n);
      if (b.length == n) return b;
    } finally {
      r.closeSync();
    }
  } catch (_) {}
  final out = Uint8List(n + 3);
  final words = Uint32List.view(out.buffer, 0, out.length ~/ 4);
  for (var i = 0; i < words.length; i++) {
    words[i] = rnd.nextInt(1 << 32);
  }
  return Uint8List.sublistView(out, 0, n);
}

// an identity's own settings: a decoy starts without them and keeps its own.
// the transport screen's history is kept once for the phone
const containerKeys = {
  'my_handle',
  'my_handle_bio',
  'my_handle_listed',
  'my_handle_name',
  'my_handle_claimed',
  'my_handle_released',
  'handle_restore_check',
  'invite_reset_owed',
  'my_avatar',
  'ghost_on',
  'ghost_secs',
  'disguise_on',
  'supporter_tier',
  'supporter_receipt_payload',
  'supporter_receipt_sig',
  'supporter_show_self',
  'supporter_share_contacts',
  'badge_open_invoice',
  // a google play tip this identity started whose outcome play may still
  // owe (tips/tip_jar.dart): settled only in the session that started it
  'tip_owed',
  'kryfo.intro.accept',
  'kryfo.intro.sent',
  'kryfo.scamshield.on',
  'kryfo.typing.on',
  'kryfo.gif.on',
  'kryfo.gif.asked',
  // chats in android's share menu: only the everyday one's puts any there
  'kryfo.share_menu.on',
  'kryfo.update.on',
  // each identity hides the card for itself
  'kryfo.update.dismissed',
  'kryfo.get.photo',
  'kryfo.get.video',
  'kryfo.get.file',
  'notif_hide_content',
  // a message request pops up and sounds (notifications.dart)
  'kryfo.requests.popups',
  'sticker_recents',
  // the sticker picker's last tab
  'sticker_tab',
  'notes_hold_told',
  // first-time tips told once (widgets/once_told.dart)
  'react_hold_told',
  'format_tip_told',
  'backup_tip_told',
  // how fast received voice notes play (voice_speed.dart)
  'voice_speed',
  // drafts written down for a restart the person asked for, read back once
  'kept_drafts',
  // when this identity last handed a backup out (last_backup.dart)
  'kryfo.backup.last',
  // a decoy's light cover traffic switch, which only its row reads
  // (cover_traffic.dart)
  'kryfo.cover.decoy',
};

// the phone's, and the everyday identity's working keys that only the
// receiving side reads: kept once, never prefixed
const deviceKeys = {
  'app_locale',
  'delivery_mode',
  // light cover traffic's switch, one for the phone (cover_traffic.dart)
  'kryfo.cover.on',
  'delivery_heartbeat',
  'delivery_kills',
  'delivery_nudge_shown',
  'delivery_last_check',
  'delivery_last_wake',
  'delivery_last_how',
  'delivery_last_tried',
  'delivery_last_relays',
  'notif_blocked_hint_dismissed',
  // the computer's one-time note before a copy goes outside (file_actions)
  'open_outside_note_seen',
  'miui_autostart_prompt_seen',
  'battery_opt_prompt_seen',
  'hb.listen',
  'hb.drain',
  'hb.gaps',
  'hb.jobs',
  'hb.jobAt',
  'auto_restart.at',
  'send_mode',
  'route_merge_note',
  'block_screenshots',
  // the app-wide screenshot and assistant block, one for the phone so a
  // decoy shows the same (state_screen.dart)
  'kryfo.blockai.on',
  'theme_light',
  'theme_accent',
  'wide_list_width',
  // what the share menu's chat ids are made with (share_targets.dart)
  'kryfo.share_menu.salt',
  // the computer's notification sound, one for every identity on it; the
  // old switch's key is read once and dropped
  'desk_sound_kind',
  'desk_sound',
  'bridge_lines',
  'bridges_on',
  'bridge_hint_off',
  'bridge_source',
  'bridge_mode',
  'bridge_moat_lines',
  'bridge_consent',
  'bridge_skip_direct',
  'bridge_country',
  'bridge_offer_auto',
  'bridge_auto_mem',
  'bridge_cache',
  // tor carried once on this phone: the first-run bridge hint stays away
  'tor_up_once',
  'bridge_fresh',
  'onboarding_done',
  // the first start's 4-word check was answered (share_offline)
  'share_check_answered',
  'moved.at',
  'fc_counter',
  'peer_fc',
  'peer_fc_swept',
  'pair_read',
  'xpub_cache',
  'helper_slots',
  'helper_synced',
  'helper_forget',
  'helper_asked',
  'helper_quiet',
  'helper_forget_tried',
  'helper_relay_knocks',
  'helper_gone',
  // google push, the phone's as the helper app's are
  'gpush_endpoints',
  'gpush_sealed_for',
  'gpush_on',
  'gpush_offer',
  'kryfo.update.checked',
  'kryfo.update.latest',
  // a computer's refused download: the release's, not an identity's
  'kryfo.update.refusedFile',
  // plain notifications and the line after an icon switch: the icon is the
  // phone's, so what goes with it is too
  'notif_plain',
  'icon_changed',
  // when our burner room unsends last went again (state_rooms.dart)
  'room_unsends_again',
};
