// SPDX-License-Identifier: GPL-3.0-or-later
// the send loop of linked devices in the app (device_send.dart): a seal to
// a contact goes to every device of theirs and of mine, the phone's copy
// back to the caller. nothing here runs with the switch off

part of '../main.dart';

DeviceSend? _deviceSend;

/// the send loop, once the device state loaded; null with the switch off
DeviceSend? get deviceSend => _deviceSend;

@visibleForTesting
void deviceSendForTest(DeviceSend? s) => _deviceSend = s;

final _devSessions = <int, DeviceSessions>{};

@visibleForTesting
DeviceWire get engineDeviceWireForTest => _EngineDeviceWire();

class _EngineDeviceWire implements DeviceWire {
  // nothing of the everyday account leaves while the decoy is open, own
  // sync included: the copy waits in dev_out
  static bool get _held => _madeApp?.everydayHeld ?? false;

  @override
  Future<String> send(int ident, String arg, String cipher) async =>
      _held ? 'held' : engine.nostrSendDevice(ident, arg, cipher);
  @override
  Future<String> sendOpener(int ident, String arg, String cipher) async =>
      _held ? 'held' : engine.nostrSendDevice(ident, arg, cipher, opener: true);
}

// a linked computer's last word to its phone, as it ends: the start check's
// hold does not hold it (the end may come before the check could pass), the
// decoy's and a removal's do. only while an end runs, and the engine takes
// one sealed message on this path, to my own phone alone
class _LastWordWire implements DeviceWire {
  static bool get _held =>
      !_linkedEnding ||
      _linkRemoved ||
      sessionQuiet ||
      (_madeApp?._quietMarked ?? false);

  @override
  Future<String> send(int ident, String arg, String cipher) async =>
      _held ? 'held' : engine.nostrSendLast(ident, arg, cipher);
  @override
  Future<String> sendOpener(int ident, String arg, String cipher) async =>
      _held ? 'held' : engine.nostrSendLast(ident, arg, cipher, opener: true);
}

@visibleForTesting
DeviceWire get lastWordWireForTest => _LastWordWire();

// a linked computer's ask to its phone while its start check cannot tell:
// only while that check runs, never in the decoy, a quiet session or after
// a removal, and the engine takes a few sealed asks on this path, to my
// own phone alone
class _CheckAskWire implements DeviceWire {
  static bool get _held =>
      linkCheck.value == null ||
      _linkRemoved ||
      _linkedEnding ||
      sessionQuiet ||
      (_madeApp?._quietMarked ?? false);

  @override
  Future<String> send(int ident, String arg, String cipher) async =>
      _held ? 'held' : engine.nostrSendAsk(ident, arg, cipher);
  @override
  Future<String> sendOpener(int ident, String arg, String cipher) async =>
      _held ? 'held' : engine.nostrSendAsk(ident, arg, cipher, opener: true);
}

@visibleForTesting
DeviceWire get checkAskWireForTest => _CheckAskWire();

// the device sessions the send and receive loops use. on a linked device
// a contact's phone, and mine, are devices here: built as the phone's own
// identity they would be refused, and nothing from device 1 would open
Future<DeviceSessions> _appDeviceSessions(int ident) async {
  final ss = await signalOfIdent(ident);
  // checked after the await: the send and receive loops ask at once at
  // boot, and two instances would seal and open one pair side by side
  final held = _devSessions[ident];
  if (held != null && identical(held.s, ss) && held.linked == linkedRole) {
    return held;
  }
  return _devSessions[ident] = DeviceSessions(ss, linked: linkedRole);
}

@visibleForTesting
Future<DeviceSessions> appDeviceSessionsForTest(int ident) =>
    _appDeviceSessions(ident);

// after the state loaded: the engine takes device-pair args from now on
void _bootDeviceSend(DeviceState ds) {
  final r = engine.devicePairsOn(true);
  if (r != 'ok') dlog('devices: pairs not on ($r)');
  _devSessions.clear();
  _deviceSend = DeviceSend(
    state: ds,
    db: live.open,
    sessions: _appDeviceSessions,
    wire: _EngineDeviceWire(),
    listen: engine.deviceListenBg,
    door: _devDoor,
    hiddenRemovals: true,
    // a linked device's message is sent once a relay holds a copy
    relayed: (_, uid) => unawaited(_madeApp?._deviceRelayed(uid)),
    lapsed: (_, uid) => unawaited(_madeApp?._deviceLapsed(uid)),
    changed: (changes) {
      final a = _madeApp;
      if (a == null) return;
      unawaited(
        a._hiddenListsChanged(changes).catchError((Object e) {
          dlog('devices: hidden chats not told (${e.runtimeType})');
        }),
      );
    },
  );
  _bootDeviceReceive(ds, _deviceSend!);
}

// my identity [ident] and the contact [peer] as the send loop takes them,
// from their row [on] (the everyday container unless the open vault holds
// them); null for a contact with no identity key on its row
Future<({DevMe me, DevContact c})?> _devWhoOf(
  int ident,
  String peer,
  SignalSession ss, {
  HaloDb? on,
}) async {
  final db = await (on ?? live).open();
  final r = await db.query(
    'contacts',
    columns: ['ikey', 'caps'],
    where: 'halo_id = ? AND ident = ?',
    whereArgs: [peer, ident],
    limit: 1,
  );
  final ikey = r.isEmpty ? null : r.first['ikey'] as String?;
  if (ikey == null) return null;
  // the whole row: a file from before the column has none, and is a phone
  final id = await (await live.open()).query(
    'identities',
    where: 'id = ?',
    whereArgs: [ident],
    limit: 1,
  );
  final info = await ss.sessionInfo(peer);
  return (
    me: (
      ident: ident,
      identity: ss.identity.public,
      device: id.isEmpty ? 1 : (id.first['dev_id'] as int? ?? 1),
    ),
    c: (
      peer: peer,
      identity: ikey,
      devices: capsOfText(r.first['caps'] as String?).contains(kCapDevices),
      phoneClassic: info != null && (info.version < 4 || !info.pq),
    ),
  );
}

// the phone's seal with linked devices on: the burst's copy of the phone,
// or today's seal when no burst went
Future<String> _phoneSeal(
  int ident,
  SignalSession ss,
  String peer,
  String framed,
  Future<String> Function(String frame, int? size) seal,
) async {
  final d = await _deviceSeal(ident, ss, peer, framed, (
    measure: (f) => ss.sealSize(peer, f),
    seal: seal,
  ));
  final phone = d.phone;
  if (phone != null) return phone;
  // no burst: to a contact who reads device lists it says it reached none
  // of their devices, so their phone passes it on
  final cipher = await seal(
    await _readsLists(peer) ? withNoneReached(framed) : framed,
    null,
  );
  // no burst carried my own copy: it goes alone, once the seal went
  if (d.owed) await _ownCopyAlone(ident, peer, framed);
  return cipher;
}

// whether [peer]'s row, where their chat lives, says they read device lists
Future<bool> _readsLists(String peer) async {
  final home = _devHomeDb(peer);
  if (home == null) return false;
  try {
    final r = await (await home.open()).query(
      'contacts',
      columns: ['caps'],
      where: 'halo_id = ?',
      whereArgs: [peer],
      limit: 1,
    );
    return r.isNotEmpty &&
        capsOfText(r.first['caps'] as String?).contains(kCapDevices);
  } catch (_) {
    return false;
  }
}

// my own copy of what the phone sealed without a burst (a contact with no
// identity key, one the engine does not hold, a device step that failed),
// as a burst would carry it: the same uid, so a device files it once
Future<void> _ownCopyAlone(int ident, String peer, String framed) async {
  final own = _ownSync;
  if (own == null || linkedRole) return;
  try {
    if (!_ownSends || ownCopyOf(ident, peer, framed) == null) return;
    final chat = (id: peer, group: false);
    if (!await _ownChatShared(chat)) return;
    await own.copy(ident, chat, framed);
  } catch (e) {
    dlog('own: a copy of mine not sent (${e.runtimeType})');
  }
}

/// the phone's seal with linked devices on, as signalSeal runs it
@visibleForTesting
Future<String> phoneSealForTest(
  int ident,
  SignalSession ss,
  String peer,
  String framed,
  Future<String> Function(String frame, int? size) seal,
) => _phoneSeal(ident, ss, peer, framed, seal);

// signalSeal's fan-out: every copy of [framed] to [peer] and to my own
// devices, the phone's copy sealed by [phone] and handed back. null when
// the phone alone takes it: today's seal then, byte for byte, and owed
// when my own copy did not go with it
Future<({String? phone, bool owed})> _deviceSeal(
  int ident,
  SignalSession ss,
  String peer,
  String framed,
  DevPhone phone,
) async {
  const none = (phone: null, owed: false);
  if (!linkedDevicesOn || isDevId(peer)) return none;
  // a hidden chat's go from the open vault's side, never while it is shut
  final home = _devHomeDb(peer);
  final send = home == null ? null : _devSendFor(peer);
  if (send == null) return none;
  final everyday = identical(home, live);
  // anything of the devices' that fails before the phone's copy is sealed
  // leaves that copy to today's seal: a device never stops the chat. what
  // the phone's own seal throws (a key held, an answer awaited) is the
  // chat's, as today
  var sealing = false;
  try {
    final who = await _devWhoOf(ident, peer, ss, on: home);
    if (who == null) return (phone: null, owed: everyday);
    // my own devices get a copy only of a chat they share (devices_own_app)
    var own = false;
    try {
      own =
          everyday &&
          _ownSends &&
          await _ownChatShared((id: peer, group: false));
    } catch (e) {
      dlog('devices: no own copy (${e.runtimeType})');
    }
    final b = await send.burst(
      who.me,
      who.c,
      framed,
      ownCopy: own,
      phone: (
        measure: phone.measure,
        seal: (f, n) {
          sealing = true;
          return phone.seal(f, n);
        },
      ),
    );
    return (phone: b?.phone, owed: b == null && everyday);
  } catch (e) {
    if (sealing) rethrow;
    dlog('devices: no copies for devices (${e.runtimeType})');
    return (phone: null, owed: everyday);
  }
}

// a linked device's seal: every copy of [framed] to [peer]'s devices and
// my own, queued and handed out here. false when none could go: a contact
// this device holds no list of, an older Kryfo, a hidden chat. null for a
// message whose copies wait and no relay took one yet: it is not sent
// until one does, and a send of it again makes no second copy
Future<bool?> _deviceSealHere(
  int ident,
  SignalSession ss,
  String peer,
  String framed,
) async {
  if (!linkedDevicesOn || isDevId(peer)) return false;
  final send = _deviceSend;
  if (send == null || !identical(_devHomeDb(peer), live)) return false;
  try {
    final who = await _devWhoOf(ident, peer, ss);
    if (who == null || !who.c.devices) return false;
    final b = await send.burst(
      who.me,
      who.c,
      framed,
      force: true,
      ownCopy: _ownSends && await _ownChatShared((id: peer, group: false)),
      // a contact whose devices never wrote to this one is not reached
      mustReach: true,
      // a text of mine waits a moment for a relay, so a quick one shows
      // sent at once; a group's frame or a file's slice counts as gone
      // once queued and waits for nothing
      settle: _textFrame(framed) ? kDeviceSettleMost : null,
    );
    return switch (await send.copiesOf(ident, who.c.identity, framed)) {
      DevCopies.relayed => true,
      DevCopies.owed => null,
      DevCopies.none => b != null && b.copies > 0,
    };
  } catch (e) {
    dlog('devices: no copies from this device (${e.runtimeType})');
    return false;
  }
}

Future<bool> Function(String peer)? _reachesForTest;

@visibleForTesting
set deviceReachesForTest(Future<bool> Function(String peer)? f) =>
    _reachesForTest = f;

/// on a linked device, whether this device reaches [peer] itself: a device
/// of theirs holds a session with it. false sends from the phone
Future<bool> deviceReaches(String peer) async {
  if (!linkedDevicesOn || !linkedRole || isDevId(peer)) return false;
  final f = _reachesForTest;
  if (f != null) return f(peer);
  final send = _deviceSend;
  if (send == null || !identical(_devHomeDb(peer), live)) return false;
  try {
    final ident = identOfPeer(peer);
    final who = await _devWhoOf(ident, peer, await signalOfIdent(ident));
    if (who == null || !who.c.devices) return false;
    return await send.reaches(who.me, who.c);
  } catch (e) {
    dlog('devices: reach not read (${e.runtimeType})');
    return false;
  }
}

bool _textFrame(String framed) {
  try {
    final j = jsonDecode(framed.substring(framed.indexOf(':') + 1));
    if (j is! Map || j['u'] is! String || j['mid'] != null || j['ci'] != null) {
      return false;
    }
    // a group's words, poll or sticker; never its photo in one piece, a
    // file or a control
    return j['g'] == null ||
        (j['i'] == null &&
            j['f'] == null &&
            j['bl'] == null &&
            j['gc'] == null);
  } catch (_) {
    return false;
  }
}

Future<({Set<String> relay, Set<String> phone})> Function(Iterable<String>)?
_groupWaitsForTest;

@visibleForTesting
set deviceGroupWaitsForTest(
  Future<({Set<String> relay, Set<String> phone})> Function(Iterable<String>)?
  f,
) => _groupWaitsForTest = f;

@visibleForTesting
bool deviceTextFrameForTest(String framed) => _textFrame(framed);

/// on a linked device: of my group messages [uids], the ones whose copies
/// wait here for a relay (relay) and the ones handed to my phone (phone).
/// both show waiting, not failed
Future<({Set<String> relay, Set<String> phone})> deviceGroupWaits(
  Iterable<String> uids,
) async {
  final relay = <String>{};
  final phone = <String>{};
  final t = _groupWaitsForTest;
  if (t != null) return t(uids);
  if (!linkedDevicesOn || !linkedRole) return (relay: relay, phone: phone);
  final want = uids.toSet();
  if (want.isEmpty) return (relay: relay, phone: phone);
  try {
    final handed = await ownHandedUids(await live.open());
    phone.addAll(want.where(handed.contains));
  } catch (e) {
    dlog('devices: handed not read (${e.runtimeType})');
  }
  for (final u in want) {
    if (await deviceCopyOwed(u)) relay.add(u);
  }
  return (relay: relay, phone: phone);
}

/// on a linked device, whether my message [uid] waits here for a relay
/// to take a copy: it shows waiting, not failed
Future<bool> deviceCopyOwed(String uid) async {
  if (!linkedDevicesOn || !linkedRole) return false;
  final send = _deviceSend;
  if (send == null) return false;
  try {
    return await send.owes(uid);
  } catch (e) {
    dlog('devices: owed not read (${e.runtimeType})');
    return false;
  }
}

/// how long a contact may go without writing before a linked device's
/// bar says so: their app may not be opened for a while
const kDeviceQuietAfter = Duration(days: 14);

bool Function(String peer)? _quietForTest;

@visibleForTesting
set deviceQuietForTest(bool Function(String peer)? f) => _quietForTest = f;

/// on a linked device, whether [peer]'s newest message here is older than
/// [kDeviceQuietAfter]. none at all says nothing: false
Future<bool> deviceQuiet(String peer) async {
  final f = _quietForTest;
  if (f != null) return f(peer);
  try {
    final at = await session.lastHeardAt(peer);
    if (at == null) return false;
    final now = DateTime.now().millisecondsSinceEpoch;
    return now - at > kDeviceQuietAfter.inMilliseconds;
  } catch (e) {
    dlog('devices: quiet not read (${e.runtimeType})');
    return false;
  }
}

/// on a linked device, a 0.6 contact this device does not reach yet: my
/// phone is asked to push my list to them now, so their app opens a pair
/// to this one as soon as it is online
Future<void> deviceAskReach(String peer) async {
  if (!linkedDevicesOn || !linkedRole || isDevId(peer)) return;
  final r = _deviceReceive;
  if (r == null || !identical(_devHomeDb(peer), live)) return;
  try {
    final ident = identOfPeer(peer);
    final row = await (await live.open()).query(
      'contacts',
      columns: ['ikey'],
      where: 'halo_id = ? AND accepted = 1 AND blocked = 0',
      whereArgs: [peer],
      limit: 1,
    );
    final ikey = row.isEmpty ? null : row.first['ikey'] as String?;
    if (ikey == null) return;
    await r.askPush(ident, ikey);
  } catch (e) {
    dlog('devices: push not asked (${e.runtimeType})');
  }
}

/// a linked device's line in place of the composer in [peer]'s chat
/// ([name] as the chat shows it), kept here as the desk words are, out of
/// the contact pages: an older Kryfo ([older]), one whose version is not
/// known here ([unknown]), or a 0.6 contact this device does not reach yet.
/// for that one my phone is asked to push my list to them now, and the
/// line says whether they wrote lately
Future<String> deviceReplyLine(
  String peer,
  String name, {
  required bool older,
  bool unknown = false,
}) async {
  if (older) return l10n.chatDeviceOlderKryfo(name);
  if (unknown) return l10n.chatDeviceNotYet(name);
  unawaited(deviceAskReach(peer));
  return await deviceQuiet(peer)
      ? l10n.chatDeviceQuietAWhile(name)
      : l10n.chatDeviceWaitingForApp(name);
}

/// the copies owed to devices and the list pushes due, with the outbox:
/// the everyday side's, and the open vault's
Future<void> pumpDeviceSends() async {
  if (!linkedDevicesOn || linkSendsHeld) return;
  await _pumpDevices(_deviceSend, live);
  final v = _vaultDevOf;
  if (v != null) await _pumpDevices(_vaultDevSend, v);
  await _madeApp?._pushHiddenRemovals();
  // lists a restore left: asked again until each phone sends its own, the
  // open vault's by its own side
  for (final r in [_deviceReceive, _vaultDevReceive]) {
    try {
      await r?.askStale();
    } catch (e) {
      dlog('devices: stale lists not asked (${e.runtimeType})');
    }
  }
}

Future<void> _pumpDevices(DeviceSend? send, HaloDb home) async {
  if (send == null) return;
  try {
    await send.pump();
    await send.pushes(
      contact: (ident, identity) async {
        final db = await home.open();
        final r = await db.query(
          'contacts',
          columns: ['halo_id'],
          where: 'ident = ? AND ikey = ? AND accepted = 1 AND blocked = 0',
          whereArgs: [ident, identity],
          limit: 1,
        );
        if (r.isEmpty) return null;
        final ss = await signalOfIdent(ident);
        return _devWhoOf(ident, r.first['halo_id'] as String, ss, on: home);
      },
      apart: (ident, identity) => _devApartOf(home, ident, identity),
      phone: (me, c) => _devicePushPhone(me.ident, c.peer),
      send: (me, c, cipher) async {
        final x = await peerXPubOf(c.peer);
        if (x == null) return false;
        return await engine.nostrSend(me.ident, x, cipher) == 'ok';
      },
    );
  } catch (e) {
    dlog('devices: pump (${e.runtimeType})');
  }
}

// a contact's phone showed it reads lists: my list goes to them once
Future<void> _devicesShown(String peer) async {
  if (!linkedDevicesOn) return;
  final home = _devHomeDb(peer);
  final send = _devSendFor(peer);
  if (home == null || send == null) return;
  try {
    final db = await home.open();
    final r = await db.query(
      'contacts',
      columns: ['ident', 'ikey', 'caps'],
      where: 'halo_id = ?',
      whereArgs: [peer],
      limit: 1,
    );
    final ikey = r.isEmpty ? null : r.first['ikey'] as String?;
    if (ikey == null) return;
    // only to a phone that reads lists
    if (!capsOfText(r.first['caps'] as String?).contains(kCapDevices)) return;
    final ident = r.first['ident'] as int? ?? kMainIdent;
    await send.devicesShown(ident, ikey);
    // and theirs is asked for when none is held (they may have kept me
    // since before I deleted them)
    await _devReceiveFor(peer)?.askList(ident, ikey);
  } catch (e) {
    dlog('devices: list push not queued (${e.runtimeType})');
  }
}

// a contact just added or accepted (subscribePeer, fresh): one who reads
// lists gets mine at once, as one I deleted and added again may still
// hold an old one naming a device I removed since
@visibleForTesting
Future<void> devAddedForTest(String haloId) => _devAdded(haloId);

Future<void> _devAdded(String haloId) async {
  if (!linkedDevicesOn || sessionQuiet || isDevId(haloId)) return;
  await _devicesShown(haloId);
}

// a contact goes (deleted, released, "not them"): the engine forgets their
// lists, quiet rows and proofs, and nothing more goes to them or their
// devices, a list or a removal owed included. nothing is sent for the delete.
// read before their row goes. a later message from their phone adds them
// again, as a new contact's does
@visibleForTesting
Future<void> devForgetForTest(String haloId) => _devForget(haloId);

/// a delete's device part, for the tests
@visibleForTesting
Future<void> devDeleteForTest(String haloId) => _devForget(haloId, gone: true);

// one of my [ident] in [home] I deleted or blocked, by their identity key,
// with a session held with their phone: my removals reach it, nothing
// else. none is started for it
Future<({DevMe me, DevContact c})?> _devApartOf(
  HaloDb home,
  int ident,
  String identity,
) async {
  final db = await home.open();
  final r = await db.query(
    'contacts',
    columns: ['halo_id'],
    where: 'ident = ? AND ikey = ? AND (accepted = 0 OR blocked = 1)',
    whereArgs: [ident, identity],
    limit: 1,
  );
  if (r.isEmpty) return null;
  final peer = r.first['halo_id'] as String;
  final ss = await signalOfIdent(ident);
  if (await ss.sessionInfo(peer) == null) return null;
  return _devWhoOf(ident, peer, ss, on: home);
}

// [gone]: a delete. one who could hold a computer of mine is still sent
// my removals (DeviceSend.forget)
Future<void> _devForget(
  String haloId, {
  bool sessions = false,
  bool gone = false,
}) async {
  final ds = _deviceState;
  if (ds == null || !linkedDevicesOn || isDevId(haloId)) return;
  // a hidden chat's from the open vault; nothing while it is shut
  final home = _devHomeDb(haloId);
  if (home == null) return;
  final vault = !identical(home, live);
  try {
    final db = await home.open();
    final r = await db.query(
      'contacts',
      columns: ['ident', 'ikey'],
      where: 'halo_id = ?',
      whereArgs: [haloId],
      limit: 1,
    );
    final ikey = r.isEmpty ? null : r.first['ikey'] as String?;
    if (ikey == null) return;
    final ident = r.first['ident'] as int? ?? kMainIdent;
    // their device pairs are heard on no more (read before the list goes)
    await _devReceiveFor(haloId)?.forget(ident, ikey);
    try {
      await ds.call(db, 'forget', {'identity': ikey});
    } on DevRefused catch (e) {
      if (e.why != 'unknown') rethrow;
    }
    if (vault) _vaultDevPeers.remove(ikey);
    // a linked computer sends no lists: the phone keeps the mark
    await _devSendFor(haloId)?.forget(ident, ikey, gone: gone && !linkedRole);
    // "not them": their devices' sessions go too, as their phone's does
    if (sessions) {
      final dss = DeviceSessions(
        await signalOfIdent(ident),
        linked: linkedRole,
        store: vault ? await home.open() : null,
      );
      for (final h in await dss.held(haloId)) {
        await dss.drop(haloId, h.device);
      }
    }
  } catch (e) {
    dlog('devices: a contact not forgotten (${e.runtimeType})');
  }
}
