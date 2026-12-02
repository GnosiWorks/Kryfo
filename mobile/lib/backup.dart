// SPDX-License-Identifier: GPL-3.0-or-later
// full backup of identity, db, prefs and media, encrypted with a user
// passphrase by the engine (scrypt and aes-gcm). a v1 backup is one text
// blob; v2 is the streamed file below. one made with the hidden chats open
// carries them too, under vault/ names, with their key in the manifest.

import 'dart:async';
import 'secure_store.dart';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';
import 'carried_settings.dart';
import 'container.dart';
import 'lock_state.dart' show LockState, lockState;
import 'notifications.dart' show clearAllNotifications;
import 'main.dart'
    show
        HaloDb,
        TwoArgFn,
        TwoArgFnDart,
        appState,
        holdRestoredOutbox,
        live,
        photosUnsentInCopy,
        namesUnsentInCopy,
        session,
        sessionQuiet,
        engine,
        shredFile,
        shredTree,
        AppStateSession,
        AppStateIdentity;
import 'router.dart' show scrubHidden;
import 'handle_repoint.dart' show kHandleRestoreCheckKey, kInviteResetOwedKey;
import 'heal.dart' show kRestoreAfterPref, kRestoreCutPref, olderContacts;
import 'devchat/dev_gate.dart' show isDevId;
import 'signal_session.dart' show kRestoredFromPref, kSessionsRestoredPref;
import 'devchat/dev_chat.dart' show scrubDevAnon;
import 'dlog.dart';
import 'read_burn.dart' show burnStartBy;
import 'chunk_keys.dart';
import 'engine_strings.dart';
import 'dart:typed_data';
import 'backup_stream.dart';
import 'dart:math';
import 'restore_key.dart'
    show
        holdRestoredKey,
        kRestoreHeldPref,
        letRestoredKeyGo,
        restoreHeld,
        settleRestoredKey;
import 'restore_undo.dart' show pruneTaken;
import 'l10n/l10n.dart';
import 'desktop/desktop_mode.dart'
    show
        containerClosed,
        containerOpened,
        EngineMemory,
        engineDir,
        engineMemory,
        filesSealed,
        onDesktop,
        rawFiles,
        runIsolated;
import 'native_libs.dart';
import 'onion_seal.dart' show everydayOnionKey;

const _kDbPassphrase = 'halo.db.passphrase';
const _secureStorage = secureStore;

// where a backup or a restore stages. the first four sit in the app support
// folder, the last two in the documents folder
const _kBackupStage = 'backup_stage';
const _kRestoreQuiet = 'restore_d';
const _kPeek = 'restore_peek.db';
const _kPeekHidden = 'restore_peek_v.db';
const _kRestoreStage = 'restore_stage';
const _kRestoreHidden = 'restore_hidden';
// a v1 file's database, written whole before it moves in
const _kRestoreV1 = 'restore_v1.db';

// what a backup or a restore cut short leaves behind: the folders it staged
// in and the copies a look inside made. swept once a start, and every backup
// and restore waits for it
Future<void>? _leftoversSwept;
Future<void> sweepBackupLeftovers() => _leftoversSwept ??= _sweepLeftovers();

@visibleForTesting
void forgetLeftoverSweep() => _leftoversSwept = null;

// a copy older than [began] goes; a newer one is the screen's
Future<void> _sweepPickedCopy(String path, DateTime began) async {
  try {
    final f = File(path);
    if (!await f.exists()) return;
    if (!(await f.lastModified()).isBefore(began)) return;
    await shredFile(path);
  } catch (err) {
    dlog('backup: a picked copy stayed (${err.runtimeType})');
  }
}

Future<void> _sweepLeftovers() async {
  // a restore cut short finishes from what it staged before anything goes
  try {
    await finishHeldRestores();
  } catch (e) {
    dlog('backup: leftovers kept for a restore to finish (${e.runtimeType})');
    return;
  }
  final began = DateTime.now();
  try {
    final support = (await getApplicationSupportDirectory()).path;
    final docs = (await getApplicationDocumentsDirectory()).path;
    // the restore screen's own copy of a picked backup (restore_screen
    // _pick), left by a kill: one picked since this start is in use
    await _sweepPickedCopy(p.join(support, 'restore_in.kryfo'), began);
    // the one secret a stage holds in the clear, as a backup's own end does
    await shredFile(p.join(support, _kBackupStage, 'onion.key'));
    for (final e in <FileSystemEntity>[
      Directory(p.join(support, _kBackupStage)),
      Directory(p.join(support, _kRestoreQuiet)),
      File(p.join(support, _kPeek)),
      File(p.join(support, _kPeekHidden)),
      Directory(p.join(docs, _kRestoreStage)),
      Directory(p.join(docs, _kRestoreHidden)),
      File(p.join(docs, _kRestoreV1)),
    ]) {
      try {
        if (!await e.exists()) continue;
        if (e is File) {
          await shredFile(e.path);
        } else {
          await shredTree(e.path);
        }
      } catch (err) {
        dlog('backup: a leftover stayed (${err.runtimeType})');
      }
    }
  } catch (e) {
    dlog('backup: leftovers not swept (${e.runtimeType})');
  }
}

class BackupError implements Exception {
  final String message;
  BackupError(this.message);
  @override
  String toString() => message;
}

// the four things that can go wrong opening a backup, each in plain words
// rather than a code, and a landing cut short once the phone's own files
// began to go: the app then has to close and start again
enum RestoreFailure {
  wrongPassphrase,
  notABackup,
  newerVersion,
  damaged,
  cutShort,
  // the phone ran out of room on the way: the file may be fine
  noSpace,
}

class RestoreError implements Exception {
  final RestoreFailure why;
  const RestoreError(this.why);
  String get line => switch (why) {
    RestoreFailure.wrongPassphrase => l10n.backupThatPassphraseDoesNot,
    RestoreFailure.notABackup => l10n.backupThatFileIsNot,
    RestoreFailure.newerVersion => l10n.backupThisBackupIsFrom,
    RestoreFailure.damaged => l10n.backupThisFileIsDamaged,
    RestoreFailure.cutShort => l10n.backupTheRestoreStoppedPartway,
    RestoreFailure.noSpace =>
      onDesktop ? l10n.voiceNoRoomDesk : l10n.voiceNoRoom,
  };
  @override
  String toString() => line;
}

// map what the engine says to one of the four. the engine reports a
// failed gcm auth as "wrong passphrase or corrupt", and a wrong
// passphrase is by far the ordinary way to get there.
RestoreFailure classifyRestoreError(String engineError) {
  final e = engineError.toLowerCase();
  if (e.contains('not a halo backup')) return RestoreFailure.notABackup;
  if (e.contains('wrong passphrase') || e.contains('gcm')) {
    return RestoreFailure.wrongPassphrase;
  }
  return RestoreFailure.damaged;
}

// what a backup holds, read before anything is touched. bytes and files are
// zero for a v1 file, which never carried attachments.
class BackupSummary {
  final DateTime? when;
  final int bytes;
  final int files;
  // true when the phone that made the file retired itself. null for v1
  final bool? moved;
  final int version;
  final String haloId;
  final int contacts;
  final int messages;
  // how many chats and groups it holds hidden, null when it holds none that
  // come back here
  final int? hiddenChats;
  // the names of the contacts it holds who use an older Kryfo: their chats
  // pause after the restore until they update (Q20). empty for a file from
  // before 0.6, which cannot tell
  final List<String> older;
  const BackupSummary({
    required this.when,
    required this.version,
    required this.haloId,
    required this.contacts,
    required this.messages,
    this.bytes = 0,
    this.files = 0,
    this.moved,
    this.hiddenChats,
    this.older = const [],
  });
}

// the contacts in a backup's database who use an older Kryfo, by name. a
// file whose contacts carry no capability list (before 0.6) says none
Future<List<String>> _olderIn(Database db) async {
  try {
    final cols = {
      for (final r in await db.rawQuery('PRAGMA table_info(contacts)'))
        r['name'] as String,
    };
    if (!cols.contains('caps')) return const [];
    return [for (final c in await olderContacts(db, isDev: isDevId)) c.name];
  } catch (_) {
    return const [];
  }
}

// scrypt takes a good second on a phone. it runs on its own isolate so the
// screen keeps painting while it works.
Future<String> _decryptOnIsolate(String blob, String passphrase) {
  return Isolate.run(() {
    final lib = haloLibrary();
    final fn = lib.lookupFunction<TwoArgFn, TwoArgFnDart>('HaloDecryptBackup');
    final p1 = blob.toNativeUtf8();
    final p2 = passphrase.toNativeUtf8();
    try {
      return engineTakeSecret(fn(p1, p2));
    } finally {
      calloc.free(p1);
      freeSecret(p2);
    }
  });
}

Future<Map<String, dynamic>> _openPayload(
  String blob,
  String passphrase,
) async {
  if (!(blob.startsWith('kryfo-backup:') || blob.startsWith('halo-backup:'))) {
    throw const RestoreError(RestoreFailure.notABackup);
  }
  final result = await _decryptOnIsolate(blob, passphrase);
  if (result.startsWith('error:')) {
    throw RestoreError(classifyRestoreError(result));
  }
  Map<String, dynamic> payload;
  try {
    payload = jsonDecode(result) as Map<String, dynamic>;
  } catch (_) {
    throw const RestoreError(RestoreFailure.damaged);
  }
  final v = payload['v'];
  if (v is! int) throw const RestoreError(RestoreFailure.damaged);
  if (v > 1) throw const RestoreError(RestoreFailure.newerVersion);
  if (payload['db'] is! String || payload['dbPassphrase'] is! String) {
    throw const RestoreError(RestoreFailure.damaged);
  }
  return payload;
}

// decrypt, look, say what is inside, touch nothing. the database bytes go
// to a private temp file just long enough to be counted, then are shredded.
Future<BackupSummary> inspectBackup(String blob, String passphrase) async {
  await sweepBackupLeftovers();
  final payload = await _openPayload(blob, passphrase);
  final ts = payload['ts'];
  final when = ts is int ? DateTime.fromMillisecondsSinceEpoch(ts) : null;
  final dir = await getApplicationSupportDirectory();
  final peek = File(p.join(dir.path, _kPeek));
  var contacts = 0;
  var messages = 0;
  var haloId = '';
  var older = const <String>[];
  try {
    await peek.writeAsBytes(base64Decode(payload['db'] as String), flush: true);
    final db = await openDatabase(
      peek.path,
      password: payload['dbPassphrase'] as String,
      readOnly: true,
    );
    try {
      final c = await db.rawQuery(
        'SELECT COUNT(*) c FROM contacts WHERE accepted = 1',
      );
      contacts = (c.first['c'] as int?) ?? 0;
      final m = await db.rawQuery('SELECT COUNT(*) c FROM messages');
      messages = (m.first['c'] as int?) ?? 0;
      final i = await db.query('identity', columns: ['id'], limit: 1);
      if (i.isNotEmpty) haloId = (i.first['id'] as String?) ?? '';
      older = await _olderIn(db);
    } finally {
      await db.close();
    }
  } catch (e) {
    if (e is RestoreError) rethrow;
    throw const RestoreError(RestoreFailure.damaged);
  } finally {
    await shredFile(peek.path);
  }
  return BackupSummary(
    when: when,
    version: payload['v'] as int,
    haloId: haloId,
    contacts: contacts,
    messages: messages,
    older: older,
  );
}

// it lands on the session it began in, [own] when the screen began before
// this: the other one may be unlocked by the time the file is open
// [keep] is what the same identity keeps (keepIfDropped)
Future<void> restoreBackupBlob(
  String blob,
  String passphrase, {
  HaloDb? own,
  Map<String, String> keep = const {},
}) => _oneRestore(() async {
  _restoredSettings = false;
  final db = own ?? session.primary;
  return landV1Payload(
    await _openPayload(blob, passphrase),
    own: db,
    keep: keep,
  );
});

// one restore at a time: a second, begun in the other session while the
// first still lands, would land over it. one that landed, or was cut short,
// holds it until the app closes
var _restoreRunning = false;

/// a restore is running, or one landed and the app is about to close
bool get restoreRunning => _restoreRunning;

@visibleForTesting
set restoreRunningForTest(bool v) => _restoreRunning = v;

// backups being written: a restart would cut the file short
var _backupsRunning = 0;

/// a backup file is being written
bool get backupRunning => _backupsRunning > 0;

/// [run] counted as a backup being written for as long as it runs
@visibleForTesting
Future<T> whileBackingUp<T>(Future<T> Function() run) async {
  _backupsRunning++;
  try {
    return await run();
  } finally {
    _backupsRunning--;
  }
}

/// what a second restore meets while one runs
class RestoreBusy implements Exception {
  const RestoreBusy();
}

Future<void> _oneRestore(Future<void> Function() run) async {
  if (_restoreRunning) throw const RestoreBusy();
  _restoreRunning = true;
  try {
    await run();
  } on RestoreError catch (e) {
    if (e.why != RestoreFailure.cutShort) _restoreRunning = false;
    rethrow;
  } catch (_) {
    _restoreRunning = false;
    rethrow;
  }
}

/// a restore bound to the session open as it begins: it lands there, even
/// when the other one is open by the time the file is read
class RestoreHere {
  RestoreHere() : _own = session.primary;
  final HaloDb _own;

  /// the container it lands in
  HaloContainer get into => _own.container;

  Future<void> file(
    String path,
    String passphrase, {
    void Function(int done, int total)? onProgress,
    Map<String, String> keep = const {},
  }) => restoreBackupFile(
    path,
    passphrase,
    onProgress: onProgress,
    own: _own,
    keep: keep,
  );

  Future<void> blob(
    String blob,
    String passphrase, {
    Map<String, String> keep = const {},
  }) => restoreBackupBlob(blob, passphrase, own: _own, keep: keep);
}

/// the end of a v1 restore, once the text file is open. [own] is the
/// database of the session it began in
@visibleForTesting
Future<void> landV1Payload(
  Map<String, dynamic> payload, {
  HaloDb? own,
  LockState? lock,
  Map<String, String> keep = const {},
}) async {
  final db = own ?? session.primary;
  final docsDir = await getApplicationDocumentsDirectory();
  // in a decoy session an old file becomes the decoy's account, as a v2 one
  // does, and the everyday one is not touched
  if (db.container.quiet) {
    return _landV1InDecoy(db, payload, docsDir.path, lock ?? lockState);
  }

  final dbPassphrase = payload['dbPassphrase'] as String;
  final dbBytes = base64Decode(payload['db'] as String);
  final onionKeyB64 = payload['onionKey'] as String?;
  // read before anything moves: a start finishing the restore writes it
  if (onionKeyB64 != null) base64Decode(onionKeyB64);
  final edPriv = payload['edPriv'] as String;
  final xPriv = payload['xPriv'] as String;

  // written whole beside the database first, then moved in with one rename:
  // a start after a cut finds one file or the other, never half of one
  final dbPath = p.join(docsDir.path, 'halo.db');
  final staged = p.join(docsDir.path, _kRestoreV1);
  // a v1 file carries no catch-up: the relays are read again whole
  final tail = <String, Object?>{
    'ts': payload['ts'],
    'onion': onionKeyB64,
    'prefs': payload['prefs'],
    'secure': payload['secure'],
    'onboardingDone': payload['onboardingDone'],
    'kept': keep,
  };
  try {
    await File(staged).writeAsBytes(dbBytes, flush: true);
    await holdRestoredKey(
      HaloContainer.everyday,
      staged,
      dbPassphrase,
      tail: tail,
    );
  } catch (e) {
    throw _classify(e);
  }
  await _cut('held');
  await _landing(() async {
    // nothing is kept in the database being replaced from here on
    await db.retire();
    await _cut('retired');
    await File(staged).rename(dbPath);
    await _cut('moved halo.db');
    await _secureStorage.write(key: _kDbPassphrase, value: dbPassphrase);
    await _cut('key');
    await _landTail(
      tail,
      docs: docsDir.path,
      // hidden chats of the account just replaced go with it
      hidden: () => landHidden(
        docsDir.path,
        null,
        const {},
        clearEntry: () =>
            (lock ?? lockState).clearVault(of: HaloContainer.vault),
      ),
      relays: _holdRelays,
    );
    // restoring the identity in the engine also rehydrates myId
    engine.restoreIdentity(edPriv, xPriv);
    _coverAfterRestore();
    identityReplaced();
    await letRestoredKeyGo(HaloContainer.everyday);
  });
  dlog('backup: restored identity');
}

/// where a test stops the phone: after the named step of a restore, or of
/// a start finishing one
@visibleForTesting
Future<void> Function(String step)? restoreCutForTest;

Future<void> _cut(String step) async => restoreCutForTest?.call(step);

// what a restore does once its database is in place under its key: as the
// restore runs it, and as a start finishes one cut short. [hidden] is what
// becomes of the hidden chats here; [relays] lets go of the relays first
Future<void> _landTail(
  Map<String, Object?> tail, {
  required String docs,
  required Future<void> Function() hidden,
  Future<void> Function()? relays,
}) async {
  await hidden();
  await _cut('hidden');
  final onion = tail['onion'];
  if (onion is String) {
    await File(
      p.join(docs, 'onion.key'),
    ).writeAsBytes(base64Decode(onion), flush: true);
    await _cut('onion');
  }
  await restorePrefs(tail['prefs']);
  await _cut('prefs');
  await relays?.call();
  try {
    await _clearShade();
  } catch (e) {
    dlog('backup: shade not cleared (${e.runtimeType})');
  }
  await _cut('shade');
  await landCatchUpAnchors(
    engineDir(docs),
    tail['catchUp'],
    book: tail['book'],
  );
  await _cut('anchors');
  // in place before the restart reads them. a v1 file carries none
  _restoredSettings = await landCarriedSettings(
    tail['settings'],
    HaloContainer.everyday,
    phone: true,
  );
  await _cut('settings');
  await _livesHereNow(tail['ts']);
  await _cut('sessions');
  // what the file carries of these; what is here is the old identity's
  await _applyIdentitySecure(tail['secure']);
  // the same identity from a file made before they were carried
  final kept = tail['kept'];
  if (kept is Map) {
    await keepIfDropped({
      for (final e in kept.entries)
        if (e.key is String &&
            e.value is String &&
            e.key != kKeptCountForSameIdentity)
          e.key as String: e.value as String,
    });
  }
  // a file older than a reset: nothing of the old link comes back. on this
  // phone the counter says so; with a handle the registry is asked first
  final secure = tail['secure'];
  String? text(Object? v) => v is String ? v : null;
  final past = counterAfterRestore(
    before: kept is Map ? text(kept[kKeptCountForSameIdentity]) : null,
    file: secure is Map ? text(secure['fc_counter']) : null,
  );
  const st = secureStore;
  if (past != null) {
    await st.write(key: 'fc_counter', value: '$past');
    await st.write(key: kInviteResetOwedKey, value: '1');
  }
  final made = tail['ts'];
  await st.write(
    key: kHandleRestoreCheckKey,
    value: made is int && made > 0 ? '$made' : '1',
  );
  await _cut('secure');
  if (onboardingAfterRestore(tail['onboardingDone']) case final done?) {
    await secureStore.write(key: 'onboarding_done', value: done);
  }
  await _cut('onboarding');
}

Future<void>? _heldRun;

/// at a start, before the lock reads its table, the leftovers are swept or
/// a database opens: a restore cut short once its file was in place is
/// finished as it would have been, and one cut before goes. throws when a
/// step would not go: the start stops, and a retry runs it again
Future<void> finishHeldRestores({LockState? lock}) async {
  _heldAsked = true;
  final run = _heldRun ??= _finishHeld(lock ?? lockState);
  try {
    await run;
  } catch (_) {
    if (identical(_heldRun, run)) _heldRun = null;
    rethrow;
  }
}

/// a database about to open waits for that finish, or tries it again after
/// one that failed, once the start has asked for it (main does, first)
Future<void> heldRestoresBeforeOpen() async {
  if (_heldAsked) await finishHeldRestores();
}

var _heldAsked = false;

/// a new process, for a test's restart
@visibleForTesting
void forgetHeldRestoresForTest() => _heldRun = null;

Future<void> _finishHeld(LockState lock) async {
  if (!await restoreHeld()) return;
  final docs = (await getApplicationDocumentsDirectory()).path;
  final everyday = await settleRestoredKey(HaloContainer.everyday);
  if (everyday != null) {
    dlog('backup: finishing a restore cut short');
    await _landStagedRest(
      docs,
      Directory(p.join(docs, _kRestoreStage)),
      start: true,
    );
    await _cut('finish files');
    await _landTail(
      everyday,
      docs: docs,
      // the account replaced takes its hidden chats with it. the file's
      // own had their key only in memory: they go too
      hidden: () async {
        await lock.clearVaultStored(HaloContainer.vault);
        await HaloContainer.vault.wipeFiles();
        await _dropKept(Directory(p.join(docs, _kRestoreHidden)));
      },
    );
    await letRestoredKeyGo(HaloContainer.everyday);
  }
  final decoy = await settleRestoredKey(HaloContainer.decoy);
  if (decoy != null) {
    dlog('backup: finishing a restore cut short');
    final from = p.join(
      (await getApplicationSupportDirectory()).path,
      _kRestoreQuiet,
    );
    await _decoyRest(from, docs, start: true);
    await _cut('decoy finish files');
    await lock.clearVaultStored(HaloContainer.decoyVault);
    await HaloContainer.decoyVault.wipeFiles();
    await _dropKept(Directory(p.join(docs, _kRestoreHidden)));
    await landCarriedSettings(
      decoy['settings'],
      HaloContainer.decoy,
      phone: false,
    );
    await letRestoredKeyGo(HaloContainer.decoy);
    await _dropKept(Directory(from));
  }
  // no record left: the next start reads none
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(kRestoreHeldPref);
  } catch (e) {
    dlog('backup: restore mark stayed (${e.runtimeType})');
  }
}

// the old install's knock registrations are not known here: the engine
// holds cover back for their month
void _coverAfterRestore() {
  try {
    engine.coverRestored();
  } catch (e) {
    dlog('backup: cover not told (${e.runtimeType})');
  }
}

/// told once a restore put another identity in the engine: what the app
/// held of the old one goes, so nothing backs it up before the restart
void Function() identityReplaced = () {};

// this device is where the identity lives now, whatever it was before. the
// file's signal sessions are older than the far side's view of them: the
// next start marks them, with when the file was made ([made]), and none is
// sealed on again
Future<void> _livesHereNow(Object? made) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('moved.at');
  await prefs.setBool(kSessionsRestoredPref, true);
  if (made is int && made > 0) {
    await prefs.setInt(kRestoredFromPref, made);
  } else {
    await prefs.remove(kRestoredFromPref);
  }
  // and what follows a restore runs once on the next start: invites and
  // session prekeys made again, linked devices cut off, heals sent
  await prefs.setInt(kRestoreAfterPref, made is int && made > 0 ? made : 0);
  await prefs.setInt(kRestoreCutPref, DateTime.now().millisecondsSinceEpoch);
}

// what the shade holds came for the account just replaced. a decoy's
// session shows none. after the relays are held, so nothing rings again
Future<void> _clearShade() => clearAllNotifications('restore shade');

// from here on the phone's own files are going: a failure leaves the app on
// a database it no longer has, so it has to close and start again
Future<void> _landing(Future<void> Function() land) async {
  try {
    await land();
  } catch (e) {
    dlog('backup: landing cut short (${e.runtimeType})');
    // hidden chats that landed go with the rest: the file comes back whole
    // from the next start
    _restoredKey = null;
    throw const RestoreError(RestoreFailure.cutShort);
  }
}

// a v1 payload staged as the files of a v2 one, then landed the same way
Future<void> _landV1InDecoy(
  HaloDb own,
  Map<String, dynamic> payload,
  String docs,
  LockState pins,
) async {
  final root = Directory(
    p.join((await getApplicationSupportDirectory()).path, _kRestoreQuiet),
  );
  await shredTree(root.path);
  await root.create(recursive: true);
  final files = <Map<String, dynamic>>[];
  Future<void> stage(String name, String b64) async {
    final bytes = base64Decode(b64);
    await File(p.join(root.path, name)).writeAsBytes(bytes, flush: true);
    files.add({'name': name, 'size': bytes.length});
  }

  // its onion key stays out: the decoy keeps its own in its database
  await stage('halo.db', payload['db'] as String);
  await _landing(() async {
    // the decoy's hidden chats go with the account they belonged to
    await landHidden(
      docs,
      null,
      const {},
      clearEntry: () => pins.clearVault(of: HaloContainer.decoyVault),
      into: HaloContainer.decoyVault,
    );
    await _landInDecoy(own, root.path, docs, {
      'files': files,
      'dbPassphrase': payload['dbPassphrase'],
    });
  });
}

// ---- v2: the streamed file ----
//
// one key from the passphrase, every record sealed on its own, the files
// read and written a chunk at a time. see backup_stream.dart for the
// layout. the cryptography is the engine's (HaloBackupKey, HaloSealChunk,
// HaloOpenChunk); it is reached from a worker isolate, which opens the
// library itself, so scrypt and a year of photos never block the screen.

// a file that carries hidden chats says 3, so an older Kryfo says it is from
// a newer one instead of leaving them behind
// identity v4 (8): 4 everyday, 5 with hidden chats. a 0.5.x phone takes
// up to 3 and says the file is from a newer version, before it touches
// anything; it could not read v4 sessions anyway. 2 and 3 still restore
// here: hidden chats are found by the manifest's vault key, never by the
// number
const kBackupVersion = 4;
const kBackupVersionHidden = 5;
// the newest a file may say, and the newest a 0.5.x phone takes
const kBackupVersionMost = kBackupVersionHidden;
const kBackupVersion05 = 3;

// the hidden chats' files in a backup: their database and their folders
const kHiddenDir = 'vault';
const kHiddenDb = '$kHiddenDir/halo_v.db';

// the rest of a name under vault/, null for a name of the everyday side
String? hiddenPart(String name) => name.startsWith('$kHiddenDir/')
    ? name.substring(kHiddenDir.length + 1)
    : null;

/// whether a restore puts [name] back: the database, the onion key and the
/// files under media/ and wallpapers/, and under vault/ the hidden chats'
/// database and folders. anything else in a file is left where it is
bool restorableName(String name) {
  if (!safeBackupName(name)) return false;
  final rest = hiddenPart(name);
  final n = rest ?? name;
  if (n == (rest == null ? 'halo.db' : 'halo_v.db')) return true;
  if (rest == null && n == 'onion.key') return true;
  for (final folder in const ['media/', 'wallpapers/']) {
    if (n.startsWith(folder) && n.length > folder.length) return true;
  }
  return false;
}

/// the prefs a restore takes from a file: the ones a backup ever carried
/// that still mean something here
const kRestorablePrefs = {
  'onboarding.complete',
  ...kSupporterPrefs,
  // an invoice not yet settled. one the file lacks stays: a paid one is
  // never lost to a file older than it
  'badge_open_invoice',
};

/// the supporter badge, the receipt that proves it and where it shows, as
/// the restore sheet promises. one the file lacks goes: it was the
/// identity's being replaced
const kSupporterPrefs = {
  'supporter_tier',
  'supporter_receipt_payload',
  'supporter_receipt_sig',
  'supporter_show_self',
  'supporter_share_contacts',
};

/// what a restore writes as onboarding_done: a file that says it was done
/// says so as boot reads it, whatever word an older decoy backup used
String? onboardingAfterRestore(Object? carried) =>
    carried is String && carried.isNotEmpty ? 'true' : null;

@visibleForTesting
Future<void> restorePrefs(Object? carried) async {
  final prefs = await SharedPreferences.getInstance();
  final from = carried is Map ? carried : const {};
  for (final k in kRestorablePrefs) {
    final v = from[k];
    if (v == null && kSupporterPrefs.contains(k)) {
      await prefs.remove(k);
    } else if (v is String) {
      await prefs.setString(k, v);
    } else if (v is int) {
      await prefs.setInt(k, v);
    } else if (v is bool) {
      await prefs.setBool(k, v);
    } else if (v is double) {
      await prefs.setDouble(k, v);
    }
  }
}

// the key of the hidden chats a manifest carries, null when it carries none
String? hiddenKeyOf(Map<String, dynamic> m) {
  final v = m['vault'];
  if (v == null) return null;
  final k = v is Map ? v['key'] : null;
  if (k is! String || !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(k)) {
    throw const BackupDamaged('hidden chats key');
  }
  return k;
}

// a backup made in this session carries the hidden chats: they are open
bool get sessionBackupHasHidden => session.vault != null;

// what a backup holds: the hidden chats of its identity when they are open
// or a setup just hid them ([made]). one from a setup never moves, and a
// decoy never does
({bool hidden, bool made, bool move}) backupShape({
  required bool quiet,
  required bool open,
  required bool setup,
  required bool move,
}) => (
  hidden: open || setup,
  made: setup && !open,
  move: move && !setup && !quiet,
);

typedef _KeyFn = Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Uint8>);
typedef _KeyFnDart = Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Uint8>);

DynamicLibrary _engineLib() => haloLibrary();

// derives the key, as bytes the caller zeroes. null when the engine
// refused, which it never should
Uint8List? _backupKey(DynamicLibrary lib, String passphrase, Uint8List salt) {
  final fn = lib.lookupFunction<_KeyFn, _KeyFnDart>('HaloBackupKey');
  final p1 = passphrase.toNativeUtf8();
  final ps = calloc<Uint8>(16);
  try {
    ps.asTypedList(16).setAll(0, salt);
    return engineTakeSecretKey(fn(p1, ps));
  } finally {
    freeSecret(p1);
    calloc.free(ps);
  }
}

// the engine holds the key for the whole run, and every record names it by
// its handle
class _EngineCipher implements ChunkCipher {
  final ChunkKeys _keys;
  final int _key;
  final Pointer<Uint8> _in;
  final Pointer<Uint8> _out;
  final int _cap;
  _EngineCipher._(this._keys, this._key, int chunk)
    : _cap = chunk + 16 + 4096,
      _in = calloc<Uint8>(chunk + 16 + 4096),
      _out = calloc<Uint8>(chunk + 16 + 4096);

  // null when the engine took no key. [key] is zeroed here
  static _EngineCipher? of(DynamicLibrary lib, Uint8List key, int chunk) {
    final keys = ChunkKeys(lib);
    final h = keys.take(key);
    key.fillRange(0, key.length, 0);
    return h > 0 ? _EngineCipher._(keys, h, chunk) : null;
  }

  @override
  Uint8List seal(int index, int type, Uint8List plain) {
    if (plain.length + 16 > _cap) throw ArgumentError('record too big');
    _in.asTypedList(_cap).setAll(0, plain);
    final n = _keys.seal(_key, index, type, _in, plain.length, _out);
    if (n < 0 || n > _cap) throw const BackupDamaged('seal failed');
    return Uint8List.fromList(_out.asTypedList(n));
  }

  @override
  Uint8List? open(int index, int type, Uint8List sealed) {
    if (sealed.length > _cap) return null;
    _in.asTypedList(_cap).setAll(0, sealed);
    final n = _keys.open(_key, index, type, _in, sealed.length, _out);
    // never more than the buffer holds, whatever the engine says
    if (n < 0 || n > _cap) return null;
    return Uint8List.fromList(_out.asTypedList(n));
  }

  // the key goes from the engine, and the last records are zeroed before
  // the memory goes back
  void dispose() {
    _keys.drop(_key);
    _in.asTypedList(_cap).fillRange(0, _cap, 0);
    _out.asTypedList(_cap).fillRange(0, _cap, 0);
    calloc.free(_in);
    calloc.free(_out);
  }
}

// the folders a backup carries. a wallpaper photo lives in the database
// now; a file an older version left in wallpapers/ was never cleaned, so
// it never leaves the phone. a restore still takes one from an old file
const _kCarried = ['media'];

// everything under docs that a restore has to bring back, relative to
// docs, in a fixed order: the database first so a peek can stop early
Future<List<BackupFileEntry>> _filesToCarry(Directory docs) async {
  final out = <BackupFileEntry>[];
  Future<void> add(String rel) async {
    final f = File(p.join(docs.path, rel));
    if (await f.exists()) out.add(BackupFileEntry(rel, await f.length()));
  }

  await add('halo.db');
  await add('onion.key');
  for (final folder in _kCarried) {
    final d = Directory(p.join(docs.path, folder));
    if (!await d.exists()) continue;
    final names = <String>[];
    await for (final e in d.list(recursive: true, followLinks: false)) {
      if (e is File) names.add(p.relative(e.path, from: docs.path));
    }
    names.sort();
    for (final n in names) {
      if (safeBackupName(n)) await add(n);
    }
  }
  return out;
}

// a container's photos, voice notes, files and wallpapers as they are on
// disk, under the names a backup gives them: [under] then media/.. or
// wallpapers/..
Future<void> _addFolders(
  List<BackupFileEntry> files,
  Map<String, String> sources,
  String docs,
  String suffix, {
  String under = '',
}) async {
  for (final folder in _kCarried) {
    final d = Directory(p.join(docs, '$folder$suffix'));
    if (!await d.exists()) continue;
    final found = <String, File>{};
    await for (final e in d.list(recursive: true, followLinks: false)) {
      if (e is! File) continue;
      found['$under$folder/${p.relative(e.path, from: d.path)}'] = e;
    }
    for (final name in found.keys.toList()..sort()) {
      if (!safeBackupName(name)) continue;
      final f = found[name]!;
      files.add(BackupFileEntry(name, await f.length()));
      sources[name] = f.path;
    }
  }
}

// what belongs to the identity but lives in secure storage, outside the
// database: the public handle and its line, which first-contact address is
// the live one, where each contact takes first contact, and the face picked.
// without them a restored phone does not know its own handle and can listen
// on a different address than its published invite names.
const kIdentitySecureKeys = [
  'my_handle',
  'my_handle_bio',
  'my_handle_listed',
  'my_handle_name',
  'fc_counter',
  'peer_fc',
  'peer_fc_swept',
  'pair_read',
  'my_avatar',
];

/// what a restore does to those keys: the carried ones are written, and
/// every other one is removed, because whatever sits there belonged to the
/// identity being replaced. a backup from before they were carried has
/// none, and removes them all.
({Map<String, String> write, List<String> remove}) identitySecurePlan(
  Object? carried,
) {
  final write = <String, String>{};
  if (carried is Map) {
    for (final k in kIdentitySecureKeys) {
      final v = carried[k];
      if (v is String && v.isNotEmpty) write[k] = v;
    }
  }
  return (
    write: write,
    remove: [
      for (final k in kIdentitySecureKeys)
        if (!write.containsKey(k)) k,
    ],
  );
}

/// what the same identity coming back keeps when its own older file did
/// not carry it: the handle, which the key still proves, and the face picked
const kKeptForSameIdentity = ['my_handle', 'my_avatar'];

/// the same identity's first-contact counter before a restore, read with
/// those keys: it moves only at a reset, so a higher one than the file's
/// says a reset came after the file ([counterAfterRestore])
const kKeptCountForSameIdentity = 'fc_counter';

/// the counter a restore lands with when this phone's, [before] it, is past
/// the file's: one past the phone's, so neither the file's address nor one
/// a reset since used comes back, and the link is reset at the next start.
/// null when the file is not older than a reset here
int? counterAfterRestore({required String? before, required String? file}) {
  final b = int.tryParse(before ?? '');
  if (b == null) return null;
  final f = int.tryParse(file ?? '') ?? 0;
  return b > f ? b + 1 : null;
}

/// those keys as they are before a restore. a decoy restore never touches
/// the everyday ones, so it keeps nothing
Future<Map<String, String>> readKeptForSameIdentity() async {
  if (sessionQuiet) return const {};
  const st = secureStore;
  final out = <String, String>{};
  for (final k in [...kKeptForSameIdentity, kKeptCountForSameIdentity]) {
    final v = await st.read(key: k);
    if (v != null && v.isNotEmpty) out[k] = v;
  }
  return out;
}

/// puts back what a restore of the same identity removed
Future<void> keepIfDropped(Map<String, String> before) async {
  const st = secureStore;
  for (final e in before.entries) {
    // the counter is read, never put back: counterAfterRestore
    if (e.key == kKeptCountForSameIdentity) continue;
    final now = await st.read(key: e.key);
    if (now == null || now.isEmpty) await st.write(key: e.key, value: e.value);
  }
}

Future<Map<String, String>> _readIdentitySecure() async {
  const st = secureStore;
  final out = <String, String>{};
  for (final k in kIdentitySecureKeys) {
    final v = await st.read(key: k);
    if (v != null && v.isNotEmpty) out[k] = v;
  }
  return out;
}

Future<void> _applyIdentitySecure(Object? carried) async {
  const st = secureStore;
  final plan = identitySecurePlan(carried);
  for (final e in plan.write.entries) {
    await st.write(key: e.key, value: e.value);
  }
  for (final k in plan.remove) {
    await st.delete(key: k);
  }
}

// what a backup reads besides the folders: the identity, and the databases
// while the vault holds still. the app's own, or stand-ins in the tests
class BackupSide {
  const BackupSide();

  ({String ed, String x, String id}) identity() {
    final k = appState.mainKeysForBackup;
    return (ed: k.ed, x: k.x, id: appState.myId);
  }

  Future<T> still<T>(
    Future<T> Function(HaloDb? vault) work, {
    required bool made,
  }) => appState.backupStill(work, made: made);

  Future<void> copyEveryday(String to) => live.copyTo(to);

  // the hidden chats' database copied whole. its key
  Future<String> copyHidden(HaloDb vault, String to) => vault.copyWithKey(to);

  // the copy of halo.db made to carry nothing of hidden chats, tidied on
  // the same connection. who the list named
  Future<Set<String>> scrub(String copy, String key) async {
    final db = await openDatabase(copy, password: key, singleInstance: false);
    try {
      final people = await scrubCopy(db);
      // every change in the file itself before it is read as bytes
      await db.rawQuery('PRAGMA wal_checkpoint(TRUNCATE)');
      return people;
    } finally {
      await db.close();
    }
  }

  // every copy of a container's database that leaves the phone: the name
  // an anonymous dev chat was made with stays behind. freed pages zeroed
  Future<void> scrubDev(String copy, String key) async {
    final db = await openDatabase(copy, password: key, singleInstance: false);
    try {
      await db.rawQuery('PRAGMA secure_delete = 1');
      await db.transaction(scrubDevAnon);
      await db.rawQuery('PRAGMA wal_checkpoint(TRUNCATE)');
    } finally {
      await db.close();
    }
  }

  // a copy that is not scrubbed, tidied (tidyCopy)
  Future<void> compact(String copy, String key) async {
    final db = await openDatabase(copy, password: key, singleInstance: false);
    try {
      await tidyCopy(db);
      await db.rawQuery('PRAGMA wal_checkpoint(TRUNCATE)');
    } finally {
      await db.close();
    }
  }

  // every copy of a container's database that leaves the phone: what waits
  // to be read counts from [at] in it (settleWaitingBurns), no contact is
  // taken to hold our photo or @name (photosUnsentInCopy, namesUnsentInCopy), and what of ours waits
  // to go goes from a restore only on a tap (holdRestoredOutbox)
  Future<void> settleBurns(String copy, String key, int at) async {
    final db = await openDatabase(copy, password: key, singleInstance: false);
    try {
      await db.transaction((t) async {
        await settleWaitingBurns(t, at);
        await photosUnsentInCopy(t);
        await namesUnsentInCopy(t);
        await holdRestoredOutbox(t);
        await pruneTaken(t, nowMs: at);
      });
      await db.rawQuery('PRAGMA wal_checkpoint(TRUNCATE)');
    } finally {
      await db.close();
    }
  }
}

/// a copy that leaves the phone: its kept translations and voice note
/// transcripts dropped, as they never leave it, its search index merged into one, so no word of a
/// message gone stays in it, then the file rebuilt without free pages,
/// whose count would say how much was taken out. the rebuild's scratch
/// stays in memory, as the library is built to keep it
Future<void> tidyCopy(Database db) async {
  // emptied, not dropped: the triggers that keep it stay valid
  final kept = await db.rawQuery(
    "SELECT 1 FROM sqlite_master WHERE type = 'table' AND "
    "name = 'translate_kept'",
  );
  if (kept.isNotEmpty) await db.delete('translate_kept');
  // voice note transcripts too: made again from the note after a restore
  final heard = await db.rawQuery(
    "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'voice_tx'",
  );
  if (heard.isNotEmpty) await db.delete('voice_tx');
  final fts = await db.rawQuery(
    "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'msg_fts'",
  );
  if (fts.isNotEmpty) {
    await db.execute("INSERT INTO msg_fts(msg_fts) VALUES('optimize')");
  }
  await db.execute('VACUUM');
}

/// the copy of halo.db made to carry nothing of hidden chats, then tidied.
/// who the list named
Future<Set<String>> scrubCopy(Database db) async {
  final people = await scrubHidden(db);
  await tidyCopy(db);
  return people;
}

// a timed message that came in and has not been read has no clock on the
// phone. in a copy it counts from the backup, [at], or from a day after it
// came if that is sooner (kBurnWaitMost): read and burned here later, a
// restore sweeps it by then, and never brings it back to be read again
// with a whole window. a restore soon after still shows it, with what is
// left, out of lists until read. ours already count from when they went
Future<void> settleWaitingBurns(DatabaseExecutor db, int at) async {
  final rows = await db.query(
    'messages',
    columns: ['id', 'sent_at', 'burn_secs'],
    where: "direction = 'in' AND burn_secs IS NOT NULL AND burn_at IS NULL",
  );
  for (final r in rows) {
    final secs = (r['burn_secs'] as num).toInt();
    final from = min(
      at,
      burnStartBy((r['sent_at'] as num?)?.toInt() ?? at, at),
    );
    await db.update(
      'messages',
      {'burn_at': from + secs * 1000, 'burn_unseen': 1},
      where: 'id = ?',
      whereArgs: [r['id']],
    );
  }
}

// the hidden chats a backup carries, taken while their vault holds still:
// their database copied whole under its own key, their folders where they
// lie, all under vault/. the key
Future<String> _carryHidden(
  BackupSide side,
  HaloDb vault,
  String stage,
  String docs,
  List<BackupFileEntry> files,
  Map<String, String> sources, {
  required int at,
}) async {
  final to = p.join(stage, kHiddenDb);
  await Directory(p.dirname(to)).create(recursive: true);
  final key = await side.copyHidden(vault, to);
  await side.settleBurns(to, "x'$key'", at);
  await side.compact(to, "x'$key'");
  files.add(BackupFileEntry(kHiddenDb, await File(to).length()));
  sources[kHiddenDb] = to;
  await _addFolders(
    files,
    sources,
    docs,
    vault.container.folderSuffix,
    under: '$kHiddenDir/',
  );
  return key;
}

// a backup put together before a byte of it is written: its manifest, and
// where each file it lists is read from
class BackupDraft {
  BackupDraft(this.manifest, this.sources);
  final Map<String, dynamic> manifest;
  final Map<String, String> sources;
}

/// the everyday identity's backup, put together in [stage]: halo.db copied
/// whole and every photo, voice note and file where it lies. with [hidden]
/// the hidden chats come too, copied in the same still moment with their
/// key: the open ones, or with [made] the ones a setup just hid. without,
/// the copy of halo.db carries nothing of them
Future<BackupDraft> draftBackup(
  String stage, {
  BackupSide side = const BackupSide(),
  bool move = false,
  bool hidden = false,
  bool made = false,
}) async {
  if (made && (move || !hidden)) {
    throw ArgumentError('a setup backup holds its hidden chats, never moves');
  }
  final docs = (await getApplicationDocumentsDirectory()).path;
  final id = side.identity();
  if (id.ed.isEmpty || id.x.isEmpty) throw BackupError('identity not loaded');
  // read before the database is copied: no anchor is past what it holds.
  // a file without the hidden chats carries none, vault or no vault, and
  // its restore reads every relay whole
  final catchUp = hidden
      ? await catchUpAnchors(engineDir(docs))
      : const <String, int>{};
  // the batches stay as they are on the new phone: a relay never sees an
  // address in two. the file names no address and shows no vault
  final book = await batchBook(engineDir(docs));
  final dbKey = await _secureStorage.read(key: _kDbPassphrase);
  if (dbKey == null) throw BackupError('db passphrase missing');
  final prefs = await SharedPreferences.getInstance();
  final prefsMap = <String, dynamic>{};
  for (final k in kRestorablePrefs) {
    final v = prefs.get(k);
    if (v != null) prefsMap[k] = v;
  }
  final onboardingDone = await secureStore.read(key: 'onboarding_done');
  final secure = await _readIdentitySecure();
  final settings = await readCarriedSettings(HaloContainer.everyday);
  final dbCopy = p.join(stage, 'halo.db');
  final folders = <BackupFileEntry>[];
  final sources = <String, String>{};
  // what waits to be read counts from here in the copy
  final at = DateTime.now().millisecondsSinceEpoch;
  final key = await side.still((vault) async {
    // a vault shut before this ran is not in the file, and the file is not
    // made: a backup that should hold hidden chats never comes out without
    if (hidden && vault == null) throw BackupError(l10n.backupHiddenGone);
    await side.copyEveryday(dbCopy);
    await _addFolders(folders, sources, docs, '');
    if (!hidden) return null;
    return _carryHidden(side, vault!, stage, docs, folders, sources, at: at);
  }, made: made);
  // no backup and no move carries an anonymous dev chat's made name
  await side.scrubDev(dbCopy, dbKey);
  await side.settleBurns(dbCopy, dbKey, at);
  if (!hidden) {
    final people = await side.scrub(dbCopy, dbKey);
    // the same steps whoever was left out, so the file reads alike either
    // way
    final fc = secure['peer_fc'];
    if (fc != null) {
      try {
        final m = Map<String, Object?>.from(jsonDecode(fc) as Map)
          ..removeWhere((k, _) => people.contains(k));
        secure['peer_fc'] = jsonEncode(m);
      } catch (_) {
        secure.remove('peer_fc');
      }
    }
    final seen = secure['pair_read'];
    if (seen != null) {
      try {
        final l = (jsonDecode(seen) as List).cast<String>()
          ..removeWhere(people.contains);
        secure['pair_read'] = jsonEncode(l);
      } catch (_) {
        secure.remove('pair_read');
      }
    }
  }
  // a scrubbed copy was tidied on the scrub's connection
  if (hidden) await side.compact(dbCopy, dbKey);
  final files = <BackupFileEntry>[];
  Future<void> add(String name, String from) async {
    final f = File(from);
    if (!await f.exists()) return;
    files.add(BackupFileEntry(name, await f.length()));
    sources[name] = from;
  }

  await add('halo.db', dbCopy);
  if (files.isEmpty) throw BackupError('db file not found');
  // on a phone the key is sealed: a copy in the stage, shredded with it
  final onion = await everydayOnionKey(docs);
  if (onion != null) {
    final at = p.join(stage, 'onion.key');
    await File(at).writeAsBytes(onion, flush: true);
    onion.fillRange(0, onion.length, 0);
    await add('onion.key', at);
  }
  files.addAll(folders);
  final manifest = <String, dynamic>{
    'v': hidden ? kBackupVersionHidden : kBackupVersion,
    'ts': DateTime.now().millisecondsSinceEpoch,
    'haloId': id.id,
    // whether the phone that made this retired itself. a copy to keep
    // says false, and the restore then warns that two phones on one
    // identity lose messages on both
    'moved': move,
    'edPriv': id.ed,
    'xPriv': id.x,
    'dbPassphrase': dbKey,
    'prefs': prefsMap,
    'secure': secure,
    'settings': settings,
    'onboardingDone': onboardingDone,
    'catchUp': catchUp,
    'book': ?book,
    'chunk': kBackupChunk,
    'files': [for (final f in files) f.toJson()],
    if (hidden) 'vault': {'key': key},
  };
  return BackupDraft(manifest, sources);
}

/// writes a v2 backup to [outPath]. everything the phone holds: identity,
/// database, onion key, prefs, and every photo, voice note and file; with
/// the shortest passphrase a new backup takes: the file holds the whole
/// identity and every message, and can be tried offline. a file made
/// before with a shorter one still opens
const kBackupMinPassphrase = 12;

/// the hidden chats open, or [withHiddenChats] from their setup, those too.
/// [onProgress] is told bytes done of bytes total.
Future<void> createBackupFile(
  String passphrase,
  String outPath, {
  bool move = false,
  bool withHiddenChats = false,
  void Function(int done, int total)? onProgress,
}) => whileBackingUp(
  () => _createBackupFile(
    passphrase,
    outPath,
    move: move,
    withHiddenChats: withHiddenChats,
    onProgress: onProgress,
  ),
);

Future<void> _createBackupFile(
  String passphrase,
  String outPath, {
  required bool move,
  required bool withHiddenChats,
  void Function(int done, int total)? onProgress,
}) async {
  if (passphrase.length < kBackupMinPassphrase) {
    throw BackupError('passphrase too short');
  }
  await sweepBackupLeftovers();
  final stage = Directory(
    p.join((await getApplicationSupportDirectory()).path, _kBackupStage),
  );
  await shredTree(stage.path);
  await stage.create(recursive: true);
  try {
    final shape = backupShape(
      quiet: sessionQuiet,
      open: sessionBackupHasHidden,
      setup: withHiddenChats,
      move: move,
    );
    final draft = sessionQuiet
        ? await _draftQuiet(stage.path, hidden: shape.hidden, made: shape.made)
        : await draftBackup(
            stage.path,
            move: shape.move,
            hidden: shape.hidden,
            made: shape.made,
          );
    await _export(passphrase, outPath, draft, onProgress);
  } finally {
    try {
      await shredFile(p.join(stage.path, 'onion.key'));
    } catch (_) {
      // shredFile logs its own failure; the delete below still runs
    }
    try {
      await shredTree(stage.path);
    } catch (_) {
      // the next start sweeps what is left
    }
  }
}

Future<void> _export(
  String passphrase,
  String outPath,
  BackupDraft draft,
  void Function(int done, int total)? onProgress,
) async {
  final salt = Uint8List(16);
  final rnd = Random.secure();
  for (var i = 0; i < 16; i++) {
    salt[i] = rnd.nextInt(256);
  }
  final port = ReceivePort();
  final sub = port.listen((m) {
    if (m is List && m.length == 2) {
      onProgress?.call(m[0] as int, m[1] as int);
    }
  });
  try {
    final err = await _runJob(
      _exportJob,
      _Job(
        passphrase: passphrase,
        salt: salt,
        path: outPath,
        root: '',
        manifest: draft.manifest,
        sources: draft.sources,
        tell: port.sendPort,
      ),
    );
    if (err is String && err.isNotEmpty) throw BackupError(err);
  } finally {
    await sub.cancel();
    port.close();
  }
}

// a backup in a decoy session holds only the decoy, under the names an
// everyday install uses, so it restores anywhere as its own account, with
// its hidden chats as an everyday backup holds them. never a move, and
// nothing of the everyday container is read
Future<BackupDraft> _draftQuiet(
  String stage, {
  BackupSide side = const BackupSide(),
  bool hidden = false,
  bool made = false,
}) async {
  final c = session.container;
  final docs = await getApplicationDocumentsDirectory();
  final hiddenFiles = <BackupFileEntry>[];
  final sources = <String, String>{};
  // what waits to be read counts from here in the copy
  final at = DateTime.now().millisecondsSinceEpoch;
  final key = !hidden
      ? null
      : await side.still((vault) async {
          if (vault == null) throw BackupError(l10n.backupHiddenGone);
          return _carryHidden(
            side,
            vault,
            stage,
            docs.path,
            hiddenFiles,
            sources,
            at: at,
          );
        }, made: made);
  final raw = await session.primary.open();
  final saved = await session.primary.loadIdentity();
  final onion = await raw.query(
    'signal_meta',
    where: 'k = ?',
    whereArgs: ['onion_key'],
    limit: 1,
  );
  final dbKey = await _secureStorage.read(key: c.keyName!);
  if (saved == null || onion.isEmpty || dbKey == null) {
    throw BackupError('identity not loaded');
  }
  await session.primary.checkpoint();
  await File(await c.dbPath()).copy(p.join(stage, 'halo.db'));
  await side.scrubDev(p.join(stage, 'halo.db'), dbKey);
  await side.settleBurns(p.join(stage, 'halo.db'), dbKey, at);
  await side.compact(p.join(stage, 'halo.db'), dbKey);
  await File(
    p.join(stage, 'onion.key'),
  ).writeAsBytes(_hex(onion.first['v'] as String), flush: true);
  for (final folder in _kCarried) {
    final from = Directory(p.join(docs.path, '$folder${c.folderSuffix}'));
    if (!await from.exists()) continue;
    await for (final e in from.list(recursive: true, followLinks: false)) {
      if (e is! File) continue;
      final rel = p.relative(e.path, from: from.path);
      final to = File(p.join(stage, folder, rel));
      await to.parent.create(recursive: true);
      await e.copy(to.path);
    }
  }
  final files = [...await _filesToCarry(Directory(stage)), ...hiddenFiles];
  // the face the decoy picked, under the name an account's own file has
  final face = await secureStore.read(key: c.key('my_avatar'));
  final manifest = <String, dynamic>{
    'v': hidden ? kBackupVersionHidden : kBackupVersion,
    'ts': DateTime.now().millisecondsSinceEpoch,
    'haloId': appState.sessionId,
    'moved': false,
    'edPriv': saved['ed_priv'],
    'xPriv': saved['x_priv'],
    'dbPassphrase': dbKey,
    'prefs': <String, dynamic>{},
    'secure': <String, String>{
      if (face != null && face.isNotEmpty) 'my_avatar': face,
    },
    // the decoy's own settings, and the phone's as the decoy sees them
    'settings': await readCarriedSettings(c),
    // as an account's own file has it: a decoy reads no relays
    'catchUp': const <String, int>{},
    'onboardingDone': 'true',
    'chunk': kBackupChunk,
    'files': [for (final f in files) f.toJson()],
    if (hidden) 'vault': {'key': key},
  };
  return BackupDraft(manifest, {
    for (final f in files) f.name: p.join(stage, f.name),
    ...sources,
  });
}

/// a draft for a decoy session, put together in [stage], as a backup there
/// makes it
@visibleForTesting
Future<BackupDraft> draftQuietBackup(
  String stage, {
  BackupSide side = const BackupSide(),
  bool hidden = false,
  bool made = false,
}) => _draftQuiet(stage, side: side, hidden: hidden, made: made);

Uint8List _hex(String s) => Uint8List.fromList([
  for (var i = 0; i + 1 < s.length; i += 2)
    int.parse(s.substring(i, i + 2), radix: 16),
]);

// what crosses into a worker isolate: plain values and a SendPort, nothing
// else. the job is a top-level function so the closure handed to Isolate.run
// captures this one object; an inline closure drags in its whole scope (the
// ReceivePort, a completer) and Isolate.run refuses it.
class _Job {
  final String passphrase;
  final Uint8List salt;
  final String path;
  final String root;
  final Map<String, dynamic>? manifest;
  // where each file of a backup being written is read from
  final Map<String, String>? sources;
  // the hidden chats' side: where a restore leaves their files, or where a
  // peek puts their database
  final String? hidden;
  final SendPort? tell;
  // a restore's files move into place in the job, or wait in the stage
  final bool land;
  const _Job({
    required this.passphrase,
    required this.salt,
    required this.path,
    required this.root,
    this.manifest,
    this.sources,
    this.hidden,
    this.tell,
    this.land = true,
  });
}

Future<Object?> _runJob(Future<Object?> Function(_Job) job, _Job j) =>
    runIsolated(() => job(j));

Future<Object?> _exportJob(_Job j) async {
  final lib = _engineLib();
  final key = _backupKey(lib, j.passphrase, j.salt);
  final cipher = key == null ? null : _EngineCipher.of(lib, key, kBackupChunk);
  if (cipher == null) return l10n.backupCouldNotMakeThe;
  final sources = j.sources!;
  try {
    await writeBackup(
      outPath: j.path,
      salt: j.salt,
      cipher: cipher,
      manifest: j.manifest!,
      root: j.root,
      source: (n) => sources[n]!,
      onProgress: (a, b) => j.tell?.send([a, b]),
    );
  } finally {
    cipher.dispose();
  }
  return '';
}

// reads the manifest and streams halo.db to j.root (the peek path), and the
// hidden chats' database to j.hidden, so the caller can count what is inside
// without touching the phone's own files
Future<Object?> _inspectJob(_Job j) async {
  final lib = _engineLib();
  final key = _backupKey(lib, j.passphrase, j.salt);
  final cipher = key == null ? null : _EngineCipher.of(lib, key, kBackupChunk);
  if (cipher == null) throw const BackupLocked();
  try {
    final m = await readBackupManifest(j.path, cipher);
    if (m['v'] is! int) throw const BackupDamaged('no version');
    if ((m['v'] as int) > kBackupVersionMost) {
      throw const RestoreError(RestoreFailure.newerVersion);
    }
    if (m['dbPassphrase'] is! String || m['edPriv'] is! String) {
      throw const BackupDamaged('manifest secrets');
    }
    final hidden = hiddenKeyOf(m) == null ? null : j.hidden;
    await extractBackup(
      j.path,
      cipher,
      want: (n) => n == 'halo.db'
          ? j.root
          : n == kHiddenDb
          ? hidden
          : null,
    );
    return m;
  } finally {
    cipher.dispose();
  }
}

Future<Object?> _restoreJob(_Job j) async {
  final lib = _engineLib();
  final key = _backupKey(lib, j.passphrase, j.salt);
  final cipher = key == null ? null : _EngineCipher.of(lib, key, kBackupChunk);
  if (cipher == null) throw const BackupLocked();
  try {
    return await _unpackJob(j, cipher);
  } finally {
    cipher.dispose();
  }
}

Future<Map<String, dynamic>> _unpackJob(_Job j, ChunkCipher cipher) =>
    unpackBackup(
      j.path,
      cipher,
      root: j.root,
      hidden: j.hidden,
      land: j.land,
      onProgress: (a, b) => j.tell?.send([a, b]),
    );

// a test's cipher for a restore, which then runs here and not on an isolate
@visibleForTesting
ChunkCipher Function()? restoreCipherForTest;

/// streams every file into a staging folder under [root] and only then
/// moves them into place. the file is proved whole, end record and all,
/// before a single byte of the phone's own data is touched, so a backup cut
/// short halfway leaves the phone exactly as it was. the hidden chats'
/// files wait in [hidden] for landHidden, or without it are left out.
/// without [land] the files wait in the stage for landStagedBackup
Future<Map<String, dynamic>> unpackBackup(
  String path,
  ChunkCipher cipher, {
  required String root,
  String? hidden,
  bool land = true,
  void Function(int done, int total)? onProgress,
}) async {
  final stage = Directory(p.join(root, _kRestoreStage));
  final keep = hidden == null ? null : Directory(hidden);
  var staged = false;
  try {
    for (final d in [stage, ?keep]) {
      await shredTree(d.path);
      await d.create(recursive: true);
    }
    final m = await readBackupManifest(path, cipher);
    if ((m['v'] as int? ?? 99) > kBackupVersionMost) {
      throw const RestoreError(RestoreFailure.newerVersion);
    }
    hiddenKeyOf(m);
    await extractBackup(
      path,
      cipher,
      want: (n) {
        if (!restorableName(n)) return null;
        final h = hiddenPart(n);
        if (h == null) return p.join(stage.path, n);
        return keep == null ? null : p.join(keep.path, h);
      },
      onProgress: onProgress,
    );
    if (!land) {
      staged = true;
      return m;
    }
    await _landStaged(root, stage, m);
    return m;
  } catch (_) {
    await _dropKept(keep);
    rethrow;
  } finally {
    if (!staged) await _dropStage(stage);
  }
}

/// what unpackBackup left in the stage under [root], moved into place. a
/// failure leaves the stage: once its database is in, the next start
/// finishes from it (finishHeldRestores); before that, the start sweeps it
Future<void> landStagedBackup(String root, Map<String, dynamic> m) async {
  final stage = Directory(p.join(root, _kRestoreStage));
  await _landStaged(root, stage, m);
  await _dropStage(stage);
}

Future<void> _landStaged(
  String root,
  Directory stage,
  Map<String, dynamic> m,
) async {
  // whole. now, and only now, the phone's own files go
  for (final folder in ['media', 'wallpapers']) {
    final d = Directory(p.join(root, folder));
    await shredTree(d.path);
  }
  // a rollback journal left by the open database would be replayed
  // over the restored one on the next open
  for (final side in ['halo.db-journal', 'halo.db-wal', 'halo.db-shm']) {
    final f = File(p.join(root, side));
    if (await f.exists()) await f.delete();
  }
  await _cut('shredded');
  // the database first: once it is in, a start finishes the rest
  final db = File(p.join(stage.path, 'halo.db'));
  if (await db.exists()) {
    await _moveIn(db, p.join(root, 'halo.db'));
    await _cut('moved halo.db');
  }
  await _landStagedRest(root, stage);
}

// what the stage still holds besides the database, moved into place, by
// name. a start finishing a restore cut short runs it from where it stopped,
// and there one file that will not go is left: the account opens without it
// rather than never
Future<void> _landStagedRest(
  String root,
  Directory stage, {
  bool start = false,
}) async {
  if (!await stage.exists()) return;
  final names = <String>[];
  await for (final e in stage.list(recursive: true, followLinks: false)) {
    if (e is! File) continue;
    final name = p.split(p.relative(e.path, from: stage.path)).join('/');
    if (name == 'halo.db') continue;
    if (hiddenPart(name) != null || !restorableName(name)) continue;
    names.add(name);
  }
  names.sort();
  for (final name in names) {
    try {
      final dest = File(p.join(root, name));
      await dest.parent.create(recursive: true);
      await _moveIn(File(p.join(stage.path, name)), dest.path);
    } catch (e) {
      if (!start) rethrow;
      dlog('backup: a restored file stayed out (${e.runtimeType})');
    }
    await _cut('moved $name');
  }
}

// a restored file into place. on the phone it lands as staged, before its
// database opens under the restored key, and that open seals it
Future<void> _moveIn(File src, String dest) async {
  if (filesSealed && !onDesktop) {
    rawFiles(() => File(src.path).renameSync(dest));
  } else {
    await src.rename(dest);
  }
}

Future<void> _dropKept(Directory? keep) async {
  try {
    if (keep != null && await keep.exists()) {
      await shredTree(keep.path);
    }
  } catch (_) {
    // the next start sweeps what is left
  }
}

Future<void> _dropStage(Directory stage) async {
  try {
    await shredTree(stage.path);
  } catch (_) {
    // the next start sweeps what is left
  }
}

// the key of hidden chats just restored, until the person chooses their PIN,
// and the vault they landed in
String? _restoredKey;
HaloContainer _restoredInto = HaloContainer.vault;

/// a restore brought hidden chats: they wait for a hidden chats PIN
bool get restoredHidden => _restoredKey != null;

/// the last restore put every privacy setting back: the phone's and the
/// identity's. not after an older file, a decoy restore or a v1 one
bool get restoredSettings => _restoredSettings;
var _restoredSettings = false;

@visibleForTesting
void restoredSettingsForTest(bool v) => _restoredSettings = v;

/// the hidden chats a restore brought, under the PIN the person chose. false
/// when that PIN is in use
Future<bool> sealRestoredHidden(LockState lock, String pin) async {
  final key = _restoredKey;
  if (key == null) throw StateError('no hidden chats to seal');
  if (!await lock.setupVaultPin(pin, key, of: _restoredInto)) return false;
  _restoredKey = null;
  return true;
}

@visibleForTesting
void forgetRestoredHidden() => _restoredKey = null;

@visibleForTesting
void restoredHiddenForTest(
  String key, {
  HaloContainer into = HaloContainer.vault,
}) {
  _restoredKey = key;
  _restoredInto = into;
}

/// what a restore does to hidden chats here: they belonged to the account
/// being replaced, so their entry goes first and then their files. hidden
/// chats in the backup take their place in [into], the vault of the
/// identity restored, waiting in [from] until then, and are held for the
/// new hidden chats PIN the person chooses at the end
Future<void> landHidden(
  String docs,
  String? from,
  Map<String, dynamic> manifest, {
  required Future<void> Function() clearEntry,
  HaloContainer into = HaloContainer.vault,
}) async {
  _restoredKey = null;
  HaloContainer? keyed;
  try {
    // an open vault on the files about to go takes nothing more: an arrival
    // stored there would be acknowledged and gone at the restart
    final open = session.vault;
    if (open != null && open.container == into) await open.retire();
    await clearEntry();
    await into.wipeFiles();
    final key = hiddenKeyOf(manifest);
    if (key == null || from == null) return;
    if (!await File(p.join(from, 'halo_v.db')).exists()) return;
    final c = into;
    // on desktop the hidden chats' files are sealed under their own key on
    // the way in, before anything opens their database
    containerOpened?.call(c.id, c.folderSuffix, "x'$key'");
    keyed = c;
    for (final f in manifest['files'] as List) {
      final rest = hiddenPart((f as Map<String, dynamic>)['name'] as String);
      if (rest == null) continue;
      final String dest;
      if (rest == 'halo_v.db') {
        dest = await c.dbPath();
      } else {
        final cut = rest.indexOf('/');
        final folder = cut <= 0 ? '' : rest.substring(0, cut);
        if (folder != 'media' && folder != 'wallpapers') continue;
        dest = p.join(
          docs,
          '$folder${c.folderSuffix}',
          rest.substring(cut + 1),
        );
      }
      await File(dest).parent.create(recursive: true);
      await File(p.join(from, rest)).rename(dest);
    }
    _restoredKey = key;
    _restoredInto = c;
  } finally {
    if (keyed != null) containerClosed?.call(keyed.id);
    try {
      if (from != null) await shredTree(from);
    } catch (_) {
      // the next start sweeps what is left
    }
  }
}

// a restore in a decoy session lands on the decoy's names. its onion key
// stays out: nothing reads one for the decoy, which keeps its own in its
// database. no engine call: the engine carries the everyday identity.
// [own] is the decoy's database, whichever session is open by now
Future<void> _landInDecoy(
  HaloDb own,
  String from,
  String docs,
  Map<String, dynamic> manifest,
) async {
  final c = HaloContainer.decoy;
  final key = manifest['dbPassphrase'] as String;
  final staged = p.join(from, 'halo.db');
  if (await File(staged).exists()) {
    await holdRestoredKey(
      c,
      staged,
      key,
      tail: {'settings': manifest['settings']},
    );
    await _cut('decoy held');
  }
  await own.close();
  final dbPath = await c.dbPath();
  // one that will not go stops the restore: a log of the old database left
  // beside the restored one would be played over it on the next open. the
  // database itself is replaced in one rename, so a start never finds none
  for (final f in ['$dbPath-wal', '$dbPath-shm', '$dbPath-journal']) {
    try {
      await File(f).delete();
    } on PathNotFoundException {
      // not there: nothing to drop
    }
  }
  for (final name in c.folderNames) {
    await shredTree(p.join(docs, name));
  }
  await _cut('decoy shredded');
  if (await File(staged).exists()) {
    await _moveIn(File(staged), dbPath);
    await _cut('decoy moved halo.db');
  }
  await _decoyRest(from, docs);
  await _secureStorage.write(key: c.keyName!, value: key);
  await _cut('decoy key');
  // the decoy's own settings. the phone's stay as the everyday side has them
  await landCarriedSettings(manifest['settings'], c, phone: false);
  await _cut('decoy settings');
  await letRestoredKeyGo(c);
  try {
    await shredTree(from);
  } catch (_) {
    // the next start sweeps what is left
  }
  dlog('backup: restored into the decoy');
}

// the files waiting in [from] besides the database, on the decoy's names.
// its onion key stays out, and hidden chats landed in its vault already
Future<void> _decoyRest(String from, String docs, {bool start = false}) async {
  final dir = Directory(from);
  if (!await dir.exists()) return;
  final c = HaloContainer.decoy;
  final names = <String>[];
  await for (final e in dir.list(recursive: true, followLinks: false)) {
    if (e is! File) continue;
    final name = p.split(p.relative(e.path, from: from)).join('/');
    if (name == 'halo.db' || name == 'onion.key') continue;
    if (hiddenPart(name) != null || !restorableName(name)) continue;
    names.add(name);
  }
  names.sort();
  for (final name in names) {
    final slash = name.indexOf('/');
    final dest = p.join(
      docs,
      '${name.substring(0, slash)}${c.folderSuffix}',
      name.substring(slash + 1),
    );
    try {
      await File(dest).parent.create(recursive: true);
      await _moveIn(File(p.join(from, name)), dest);
    } catch (e) {
      if (!start) rethrow;
      dlog('backup: a restored file stayed out (${e.runtimeType})');
    }
    await _cut('decoy moved $name');
  }
}

/// the end of a restore in a decoy session, as restoreBackupFile runs it
@visibleForTesting
Future<void> landQuietRestore(
  String from,
  String docs,
  Map<String, dynamic> manifest,
) => _landInDecoy(session.primary, from, docs, manifest);

RestoreError _classify(Object e) {
  if (e is RestoreError) return e;
  if (e is BackupLocked) {
    return const RestoreError(RestoreFailure.wrongPassphrase);
  }
  if (outOfSpace(e)) return const RestoreError(RestoreFailure.noSpace);
  return const RestoreError(RestoreFailure.damaged);
}

/// a write the phone refused for want of room, from dart or from the copy
/// job's own words
bool outOfSpace(Object e) {
  if (e is FileSystemException && e.osError?.errorCode == 28) return true;
  final s = e.toString();
  // sqlite's own words for it (SQLITE_FULL), from a vacuum or a copy
  return s.contains('ENOSPC') ||
      s.toLowerCase().contains('no space left on device') ||
      s.contains('database or disk is full');
}

// how many chats and groups a hidden chats database holds
Future<int> _countHidden(String path, String key) async {
  final db = await openDatabase(path, password: "x'$key'", readOnly: true);
  try {
    final c = await db.rawQuery(
      'SELECT COUNT(*) c FROM contacts WHERE accepted = 1',
    );
    final g = await db.rawQuery('SELECT COUNT(*) c FROM groups');
    return ((c.first['c'] as int?) ?? 0) + ((g.first['c'] as int?) ?? 0);
  } finally {
    await db.close();
  }
}

/// looks inside a v2 file: who it is, how much it holds, touching nothing.
/// the database is streamed to a private temp file just long enough to be
/// counted, then shredded.
Future<BackupSummary> inspectBackupFile(String path, String passphrase) async {
  if (!await isBackupV2(path)) {
    throw const RestoreError(RestoreFailure.notABackup);
  }
  await sweepBackupLeftovers();
  final salt = await backupSalt(path);
  final dir = await getApplicationSupportDirectory();
  final peek = p.join(dir.path, _kPeek);
  final peekHidden = p.join(dir.path, _kPeekHidden);
  Map<String, dynamic> manifest;
  try {
    manifest =
        await _runJob(
              _inspectJob,
              _Job(
                passphrase: passphrase,
                salt: salt,
                path: path,
                root: peek,
                hidden: peekHidden,
              ),
            )
            as Map<String, dynamic>;
  } catch (e) {
    await shredFile(peek);
    await shredFile(peekHidden);
    throw _classify(e);
  }
  var contacts = 0;
  var messages = 0;
  int? hiddenChats;
  var older = const <String>[];
  var haloId = manifest['haloId'] as String? ?? '';
  try {
    final db = await openDatabase(
      peek,
      password: manifest['dbPassphrase'] as String,
      readOnly: true,
    );
    try {
      final c = await db.rawQuery(
        'SELECT COUNT(*) c FROM contacts WHERE accepted = 1',
      );
      contacts = (c.first['c'] as int?) ?? 0;
      final m = await db.rawQuery('SELECT COUNT(*) c FROM messages');
      messages = (m.first['c'] as int?) ?? 0;
      final i = await db.query('identity', columns: ['id'], limit: 1);
      if (i.isNotEmpty) haloId = (i.first['id'] as String?) ?? haloId;
      older = await _olderIn(db);
    } finally {
      await db.close();
    }
    final key = hiddenKeyOf(manifest);
    if (key != null) hiddenChats = await _countHidden(peekHidden, key);
  } catch (_) {
    throw const RestoreError(RestoreFailure.damaged);
  } finally {
    await shredFile(peek);
    await shredFile(peekHidden);
  }
  final files = [
    for (final f in manifest['files'] as List)
      if (BackupFileEntry.fromJson(f as Map<String, dynamic>) case final e
          when e.name != kHiddenDb)
        e,
  ];
  final ts = manifest['ts'];
  return BackupSummary(
    when: ts is int ? DateTime.fromMillisecondsSinceEpoch(ts) : null,
    version: manifest['v'] as int,
    haloId: haloId,
    contacts: contacts,
    messages: messages,
    bytes: files.fold<int>(0, (a, f) => a + f.size),
    // the database and the onion key are not attachments
    files: files.where((f) => f.name.contains('/')).length,
    moved: manifest['moved'] as bool?,
    hiddenChats: hiddenChats,
    older: older,
  );
}

/// brings a v2 file in. the files land under docs exactly where they came
/// from, then the secrets and prefs go where the app reads them. hidden
/// chats in it wait for their new PIN (restoredHidden). the app is expected
/// to exit afterwards and boot from what was written. every step lands on
/// the session it began in: the other one may be unlocked by the time the
/// file is read. a failure once the phone's own files begin to go is
/// RestoreFailure.cutShort, and the app has to close then too. [own] is
/// the database of the session it began in, when that was before this
Future<void> restoreBackupFile(
  String path,
  String passphrase, {
  void Function(int done, int total)? onProgress,
  HaloDb? own,
  @visibleForTesting LockState? lock,
  Map<String, String> keep = const {},
}) => _oneRestore(
  () => _restoreFile(path, passphrase, onProgress, own, lock, keep),
);

Future<void> _restoreFile(
  String path,
  String passphrase,
  void Function(int done, int total)? onProgress,
  HaloDb? own,
  LockState? lock,
  Map<String, String> keep,
) async {
  _restoredSettings = false;
  if (!await isBackupV2(path)) {
    throw const RestoreError(RestoreFailure.notABackup);
  }
  await sweepBackupLeftovers();
  final salt = await backupSalt(path);
  final docs = await getApplicationDocumentsDirectory();
  // in a decoy session everything lands in the decoy's container, and the
  // everyday one is not touched
  final db = own ?? session.primary;
  final quiet = db.container.quiet;
  final into = quiet ? HaloContainer.decoyVault : HaloContainer.vault;
  final pins = lock ?? lockState;
  final root = quiet
      ? p.join((await getApplicationSupportDirectory()).path, _kRestoreQuiet)
      : docs.path;
  if (quiet) await Directory(root).create(recursive: true);
  final hidden = p.join(docs.path, _kRestoreHidden);
  final port = ReceivePort();
  final sub = port.listen((m) {
    if (m is List && m.length == 2) {
      onProgress?.call(m[0] as int, m[1] as int);
    }
  });
  final job = _Job(
    passphrase: passphrase,
    salt: salt,
    path: path,
    root: root,
    hidden: hidden,
    tell: port.sendPort,
    // the decoy's files wait in a folder of their own either way
    land: quiet,
  );
  final test = restoreCipherForTest;
  Map<String, dynamic> manifest;
  try {
    manifest = test != null
        ? await _unpackJob(job, test())
        : await _runJob(_restoreJob, job) as Map<String, dynamic>;
  } catch (e) {
    throw _classify(e);
  } finally {
    await sub.cancel();
    port.close();
  }
  final tail = <String, Object?>{
    'ts': manifest['ts'],
    'prefs': manifest['prefs'],
    'settings': manifest['settings'],
    'catchUp': manifest['catchUp'],
    'book': manifest['book'],
    'secure': manifest['secure'],
    'onboardingDone': manifest['onboardingDone'],
    'kept': keep,
  };
  if (!quiet) {
    try {
      await holdRestoredKey(
        HaloContainer.everyday,
        p.join(root, _kRestoreStage, 'halo.db'),
        manifest['dbPassphrase'] as String,
        tail: tail,
      );
    } catch (e) {
      throw _classify(e);
    }
    await _cut('held');
  }
  // the vault entry of the identity the restore began in
  Future<void> hiddenHere() => landHidden(
    docs.path,
    hidden,
    manifest,
    clearEntry: () => pins.clearVault(of: into),
    into: into,
  );
  await _landing(() async {
    if (quiet) {
      await hiddenHere();
      return _landInDecoy(db, root, docs.path, manifest);
    }
    // nothing is kept in the database being replaced from here on: a
    // message stored there would be acknowledged and gone at the restart
    await db.retire();
    await _cut('retired');
    await landStagedBackup(root, manifest);
    await _cut('files');
    // its key at once. the held one covers a cut until the last step
    await _secureStorage.write(
      key: _kDbPassphrase,
      value: manifest['dbPassphrase'] as String,
    );
    await _cut('key');
    await _landTail(
      tail,
      docs: docs.path,
      hidden: hiddenHere,
      relays: _holdRelays,
    );
    engine.restoreIdentity(
      manifest['edPriv'] as String,
      manifest['xPriv'] as String,
    );
    _coverAfterRestore();
    identityReplaced();
    await letRestoredKeyGo(HaloContainer.everyday);
  });
  if (quiet) return;
  dlog('backup: restored identity from a v2 file');
}

/// the engine's catch-up anchors, by file: how far each address of this
/// phone has read its relays, in seconds. one still owing its backlog (0)
/// or not readable is left out, so the new phone reads that one whole
@visibleForTesting
Future<Map<String, int>> catchUpAnchors(String docs) async {
  final out = <String, int>{};
  final mem = engineMemory;
  if (mem != null) {
    for (final name in mem.names()) {
      if (!_kAnchorName.hasMatch(name)) continue;
      final b = mem.get(name);
      final v = b == null ? null : int.tryParse(utf8.decode(b).trim());
      if (v != null && v > 0) out[name] = v;
    }
    return out;
  }
  try {
    await for (final e in Directory(docs).list()) {
      final name = p.basename(e.path);
      if (!_kAnchorName.hasMatch(name)) continue;
      final v = int.tryParse((await File(e.path).readAsString()).trim());
      if (v != null && v > 0) out[name] = v;
    }
  } catch (e) {
    dlog('backup: catch-up not read (${e.runtimeType})');
  }
  return out;
}

final _kAnchorName = RegExp(r'^nostr_last_[0-9a-f]{1,16}$');

// the same as landCatchUpAnchors, into the engine's memory folder
void _landInMemory(EngineMemory mem, Object? carried, Object? book) {
  for (final name in mem.names()) {
    if (name.startsWith('nostr_last_') ||
        name.startsWith('nostr_seen_') ||
        name.startsWith('nostr_walk_') ||
        name.startsWith('nostr_topup') ||
        name.startsWith('nostr_batch_') ||
        name.startsWith(kBatchBookName)) {
      mem.drop(name);
    }
  }
  if (book is String && _kBookLine.hasMatch(book)) {
    mem.put(kBatchBookName, utf8.encode('$book\n'));
  }
  if (carried is! Map) return;
  for (final MapEntry(:key, :value) in carried.entries) {
    if (key is! String || !_kAnchorName.hasMatch(key)) continue;
    if (value is! int || value <= 0) continue;
    mem.put(key, utf8.encode('$value'));
  }
}

/// the engine's batch book (engine/batches.go)
const kBatchBookName = 'nostr_book';
final _kBookLine = RegExp(r'^[A-Za-z0-9+/]+$');

/// the batch book as its file has it, one sealed line under a key from
/// the identity. null with none
@visibleForTesting
Future<String?> batchBook(String docs) async {
  final mem = engineMemory;
  if (mem != null) {
    final b = mem.get(kBatchBookName);
    final line = b == null ? '' : utf8.decode(b).trim();
    return _kBookLine.hasMatch(line) ? line : null;
  }
  try {
    final f = File(p.join(docs, kBatchBookName));
    if (!await f.exists()) return null;
    final line = (await f.readAsString()).trim();
    return _kBookLine.hasMatch(line) ? line : null;
  } catch (e) {
    dlog('backup: batch book not read (${e.runtimeType})');
    return null;
  }
}

// the relays let go before a restore rewrites their anchors: a reader
// still running would write its own back. the app starts again after
Future<void> _holdRelays() async {
  try {
    await engine.wipeHold();
  } catch (e) {
    dlog('backup: relays not held (${e.runtimeType})');
  }
}

/// a restore's catch-up: what this folder held of the relays goes, the
/// marks of what was read with it, and each address starts where the phone
/// the backup came from had read it. one the file does not name, or a file
/// from before this was carried, reads its relays whole: nothing is missed,
/// and the uid checks take what comes twice. the batch book the file
/// carries takes the place of this folder's, so every address stays in its
/// batch
@visibleForTesting
Future<void> landCatchUpAnchors(
  String docs,
  Object? carried, {
  Object? book,
}) async {
  final mem = engineMemory;
  if (mem != null) return _landInMemory(mem, carried, book);
  try {
    await for (final e in Directory(docs).list()) {
      final name = p.basename(e.path);
      // the queue of wraps for our relays belongs to the phone it was made on
      if (name.startsWith('nostr_last_') ||
          name.startsWith('nostr_seen_') ||
          name.startsWith('nostr_walk_') ||
          name.startsWith('nostr_topup') ||
          name.startsWith('nostr_batch_') ||
          name.startsWith(kBatchBookName)) {
        await e.delete();
      }
    }
  } catch (e) {
    dlog('backup: catch-up not cleared (${e.runtimeType})');
  }
  if (book is String && _kBookLine.hasMatch(book)) {
    try {
      final f = File(p.join(docs, '$kBatchBookName.new'));
      await f.writeAsString('$book\n', flush: true);
      await f.rename(p.join(docs, kBatchBookName));
    } catch (e) {
      dlog('backup: batch book not landed (${e.runtimeType})');
    }
  }
  if (carried is! Map) return;
  for (final MapEntry(:key, :value) in carried.entries) {
    if (key is! String || !_kAnchorName.hasMatch(key)) continue;
    if (value is! int || value <= 0) continue;
    await File(p.join(docs, key)).writeAsString('$value', flush: true);
  }
}
