// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer adds someone by asking its phone ('oq', own_ask.dart).
// the computer hands over the link or the @name the person gave and holds
// no key that could add anyone; the phone runs it through the door a link
// pasted there goes through, on its own keys, and the contact comes back
// as every contact of the phone's does. the phone takes an ask only from a
// device still on its list, once, so many an hour, never while the decoy
// is open, and never asks the person at the phone anything for it.
// a group goes the same way: the computer names who and what, the phone
// checks them against its own, makes the group or the change itself and
// passes it to every device as it passes any group

part of '../main.dart';

/// on a linked device, signal_meta: '1' once its phone said it takes asks
const kOwnPhoneAsksMeta = 'own_phone_asks';

/// on a linked device, signal_meta: '1' once its phone said it makes
/// groups for it
const kOwnPhoneGroupsMeta = 'own_phone_groups';

/// on a linked device, signal_meta: its asks the phone has not answered
const kOwnAsksMeta = 'own_asks';

/// on the phone, signal_meta: the asks that wait while the decoy is open
const kOwnAsksHeldMeta = 'own_asks_held';

/// on a linked device: its phone adds people for it. the add button shows
/// with it
final phoneAdds = ValueNotifier<bool>(false);

@visibleForTesting
set phoneAddsForTest(bool on) => phoneAdds.value = on;

/// on a linked device: its phone makes groups for it, renames them and
/// adds people. an older phone does not, and the computer says so
final phoneGroups = ValueNotifier<bool>(false);

@visibleForTesting
set phoneGroupsForTest(bool on) => phoneGroups.value = on;

/// whether a group is made from here: always on a phone, on a linked
/// device once its phone said it makes them
bool get groupsHere => !linkedRole || phoneGroups.value;

/// on the phone: called right before a group ask writes. a test opens a
/// vault there
@visibleForTesting
void Function()? groupAskBeforeWrite;

/// the most new groups one computer has its phone make in a day, once the
/// cap is on (groupAsksCapped)
const kOwnNewGroupsADay = 3;

// whether new groups asked from a computer are capped a day and noted on
// the phone
bool _groupAsksCapped = true;

/// on the phone, signal_meta and a group id: the group a linked computer
/// had this phone make, the computer's name ('' when it has none). its
/// line shows in the group until the person closes it
const kGroupMadeMeta = 'own_gmade:';

@visibleForTesting
set groupAsksCappedForTest(bool on) => _groupAsksCapped = on;

/// the door an ask goes through on the phone. a test hands in its own
@visibleForTesting
Future<(String, bool)> Function(String raw, RemoteAdd out, AppState app)
askDoor = _askDoor;

Future<(String, bool)> _askDoor(String raw, RemoteAdd out, AppState app) =>
    handleHaloUriAdded(raw, remote: out, app: app);

/// what the computer says once its phone answered. a test watches it here
@visibleForTesting
void Function(String line) askSaid = _askToast;

// wherever the person is, once the lock is not up
void _askToast(String line) => showHaloToastAnywhere(line);

Future<void> _ownPhoneAsksLoad(Database d) async {
  phoneAdds.value = await devMeta(d, kOwnPhoneAsksMeta) == '1';
  phoneGroups.value = await devMeta(d, kOwnPhoneGroupsMeta) == '1';
}

// the phone's word in its profile op that it makes groups for me
Future<void> _ownPhoneGroupsPut(Database d, Object? on) async {
  final takes = on == true;
  await d.insert('signal_meta', {
    'k': kOwnPhoneGroupsMeta,
    'v': takes ? '1' : '0',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
  phoneGroups.value = takes;
}

// the phone's word in its profile op
Future<void> _ownPhoneAsksPut(Database d, Object? on) async {
  final takes = on == true;
  await d.insert('signal_meta', {
    'k': kOwnPhoneAsksMeta,
    'v': takes ? '1' : '0',
  }, conflictAlgorithm: ConflictAlgorithm.replace);
  phoneAdds.value = takes;
}

/// whether the add button shows here: always on a phone, on a linked
/// device once its phone said it adds for it
bool get addsHere => !linkedRole || phoneAdds.value;

/// the clock asks read. a test hands in its own
@visibleForTesting
int Function() askClock = () => DateTime.now().millisecondsSinceEpoch;

// a json map kept in signal_meta; empty when none or when it does not read
Future<Map<String, dynamic>> _askMap(DatabaseExecutor d, String k) async {
  final v = await devMeta(d, k);
  if (v == null) return {};
  try {
    final j = jsonDecode(v);
    return j is Map ? j.cast<String, dynamic>() : {};
  } catch (_) {
    return {};
  }
}

Future<void> _askMapPut(
  DatabaseExecutor d,
  String k,
  Map<String, dynamic> m,
) async {
  if (m.isEmpty) {
    await d.delete('signal_meta', where: 'k = ?', whereArgs: [k]);
    return;
  }
  await d.insert('signal_meta', {
    'k': k,
    'v': jsonEncode(m),
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

extension AppStateAsks on AppState {
  // ---- on the computer ----

  /// on a linked device: the person gave [raw], a link or an @name, to add
  /// someone. it goes to the phone, which adds them; the line says so, or
  /// why nothing went
  Future<String> askPhoneToAdd(String raw) async {
    if (!linkedDevicesOn || !linkedRole) return l10n.linkedDoOnPhone;
    // not confirmed as linked, or removed: nothing leaves, nothing waits
    if (linkSendsHeld) return l10n.linkCheckWaitLine;
    final own = _ownSync;
    if (!phoneAdds.value || own == null || !_ownSends) {
      return l10n.linkedAddOnPhone;
    }
    var text = kryfoInviteOf(raw.trim());
    final h = handleFromInput(text);
    if (h != null) {
      text = '@$h';
    } else {
      final link = firstKryfoLink(text);
      if (link == null) return l10n.appInvalidUri;
      // a room is joined on the phone
      if (RoomLink.parse(link) != null) return l10n.linkedLinkOnPhone;
      final who = linkPartsOf(link)?['id'];
      if (who == null) return l10n.appInvalidUri;
      if (who == ownShownId) return l10n.appYourOwnInvite;
      text = link;
    }
    if (text.length > kOwnAskTextMost) return l10n.appInvalidUri;
    return _askPhone(
      own,
      kAskAdd,
      text,
      sent: l10n.linkedAskSent,
      notSent: l10n.linkedAddOnPhone,
    );
  }

  /// on a linked device: a group made with [name] and [members], or my
  /// group [group] renamed to [name], or [members] added to it, asked of
  /// the phone, which makes it. the line says it went, or why not. a
  /// removal, the screenshot block, the end, the photo and rooms stay on
  /// the phone
  Future<String> askPhoneForGroup(
    String kind, {
    String? group,
    String? name,
    List<String>? members,
  }) async {
    final make = kind == kAskNewGroup;
    final onPhone = make ? l10n.linkedGroupOnPhone : l10n.linkedDoOnPhone;
    if (!kOwnGroupAsks.contains(kind)) return l10n.linkedDoOnPhone;
    if (!linkedDevicesOn || !linkedRole) return onPhone;
    if (linkSendsHeld) return l10n.linkCheckWaitLine;
    final own = _ownSync;
    // an older phone makes no group for me: nothing leaves
    if (!phoneGroups.value || own == null || !_ownSends) return onPhone;
    final people = [
      for (final m in members ?? const <String>[])
        if (m != myId && m != _ownPhoneId) m,
    ];
    if (make && people.length + 1 > AppState.kGroupMemberCap) {
      return const GroupFull().message;
    }
    final text = ownGroupAskText(
      group: make ? null : group,
      name: kind == kAskGroupAdd ? null : name,
      members: kind == kAskGroupName ? null : people.toSet().toList(),
    );
    final ask = (id: newAskId(), kind: kind, text: text, at: askClock());
    // what the phone would not read is never sent
    if (text.length > kOwnAskTextMost || ownGroupAskOf(ask) == null) {
      return onPhone;
    }
    return _askPhone(
      own,
      kind,
      text,
      sent: make ? l10n.linkedGroupAskSent : l10n.linkedChangeAskSent,
      notSent: onPhone,
    );
  }

  // [text] asked of the phone as a [kind], kept here until its word comes
  // or the ask's life is over. [sent] once it went, [notSent] if not
  Future<String> _askPhone(
    OwnSync own,
    String kind,
    String text, {
    required String sent,
    required String notSent,
  }) async {
    final d = await live.open();
    final now = askClock();
    final waits = await _askMap(d, kOwnAsksMeta);
    // what the phone never answered waits no more. a short-lived one is
    // kept as long as any, so the phone's late no is still said here
    waits.removeWhere((_, w) {
      final t = w is Map ? w['t'] : null;
      return t is! int || now - t > kOwnAskFor.inMilliseconds || t > now;
    });
    // the same one asked already, still standing: it is on its way
    if (waits.values.any(
      (w) =>
          w is Map &&
          w['l'] == text &&
          (w['k'] ?? kAskAdd) == kind &&
          w['t'] is int &&
          now - (w['t'] as int) <= ownAskLife(kind).inMilliseconds,
    )) {
      await _askMapPut(d, kOwnAsksMeta, waits);
      return sent;
    }
    if (waits.length >= kOwnAsksWaitMost) return l10n.linkedDoOnPhone;
    final ask = (id: newAskId(), kind: kind, text: text, at: now);
    // kept before it goes, so the phone's word finds it
    waits[ask.id] = {'l': text, 't': now, if (kind != kAskAdd) 'k': kind};
    await _askMapPut(d, kOwnAsksMeta, waits);
    var went = false;
    try {
      went = !linkSendsHeld && await own.ask(kMainIdent, ask);
    } catch (e) {
      dlog('asks: one not sent (${e.runtimeType})');
    }
    if (!went) {
      waits.remove(ask.id);
      await _askMapPut(d, kOwnAsksMeta, waits);
      return linkSendsHeld ? l10n.linkCheckWaitLine : notSent;
    }
    return sent;
  }

  // the phone's word on an ask of this device's: said once, for an ask
  // that waits here and no other
  Future<bool> _ownAsked(Map<String, dynamic> a) async {
    if (!linkedDevicesOn || !linkedRole) return false;
    final r = ownAskedOf(a);
    if (r == null) return false;
    // the word on this start's ask whether the list still names me
    if (await _stillAnswered(r.id, r.outcome, r.who)) return true;
    final d = await live.open();
    final waits = await _askMap(d, kOwnAsksMeta);
    final w = waits.remove(r.id);
    if (w is! Map) return false;
    await _askMapPut(d, kOwnAsksMeta, waits);
    final asked = w['l'] is String ? w['l'] as String : '';
    final who = r.who ?? '';
    final kind = w['k'] is String ? w['k'] as String : kAskAdd;
    if (kOwnGroupAsks.contains(kind)) {
      final g = ownGroupAskOf((id: r.id, kind: kind, text: asked, at: 1));
      final line = switch (r.outcome) {
        kAskOk when kind == kAskNewGroup && g?.name != null =>
          l10n.linkedGroupMade(g!.name!),
        // a rename or an add shows in the group itself
        kAskOk => null,
        kAskFull => const GroupFull().message,
        _ => l10n.linkedDoOnPhone,
      };
      if (line != null) askSaid(line);
      return true;
    }
    final line = switch (r.outcome) {
      kAskOk when who.isNotEmpty => l10n.linkedAskAdded(who),
      kAskHave when who.isNotEmpty => l10n.appAlreadySaved(who),
      kAskSent => l10n.helloSent,
      kAskBad => l10n.appInvalidUri,
      kAskOwn => l10n.appYourOwnInvite,
      kAskNobody when asked.startsWith('@') => l10n.handleNobodyHasClaimed(
        asked,
      ),
      kAskRegistry => l10n.handleRegistryFailed,
      _ => l10n.linkedDoOnPhone,
    };
    askSaid(line);
    return true;
  }

  // ---- on the phone ----

  // an ask moves nothing while the decoy or a quiet session is open, nor
  // while a vault is: the door would know its people then
  bool get _asksHeld => everydayHeld || lockState.inVault;

  // a device's ask, as own sync hands it
  Future<bool> _ownAskIn(int ident, OwnPeer from, OwnAsk ask) async {
    if (!linkedDevicesOn || linkedRole) return false;
    if (ident != kMainIdent) return false;
    if (!kOwnAskKinds.contains(ask.kind)) return false;
    final own = _ownSync;
    if (own == null) return false;
    // a device removed since is no device of mine: it gets no word at all
    if (!await own.asker(ident, from)) return false;
    // whether my list still names it: it does, as asker() just said. the
    // decoy, a quiet session or a vault open: no word and nothing kept, the
    // computer asks again later
    if (ask.kind == kAskStill &&
        (_asksHeld || !ownAskStands(ask, askClock()))) {
      return false;
    }
    final d = await live.open();
    final k = _askKey(ask);
    // one taken already does nothing more
    if (await _answerSeen(d, k) != null) return true;
    if (ask.kind == kAskStill) {
      await _answerNote(d, k);
      // with the version of my list: a computer holding an older one waits
      // for it, so nothing of it goes to a device removed meanwhile
      final v = await ownListVersion(d, ident);
      await _ownAskSay(
        from,
        ask,
        RemoteAdd()
          ..outcome = kAskOk
          ..who = v == null ? null : 'v$v',
      );
      return true;
    }
    // held: it waits in the everyday database with its device, says
    // nothing meanwhile, and runs once the pin opens the everyday side
    if (_asksHeld) {
      final held = await _askMap(d, kOwnAsksHeldMeta);
      if (held.length >= kOwnAsksHeldMost) return false;
      held[ask.id] = {
        'l': ask.text,
        't': ask.at,
        if (ask.kind != kAskAdd) 'k': ask.kind,
        'dev': from.id,
        'dkey': from.key,
        'reg': from.reg,
      };
      await _askMapPut(d, kOwnAsksHeldMeta, held);
      await _answerNote(d, k);
      return true;
    }
    await _answerNote(d, k);
    return _ownAskRun(d, from, ask);
  }

  // an ask that stands and is within its device's hour is run; any other
  // is answered as one for the phone, and adds no one
  Future<bool> _ownAskRun(Database d, OwnPeer from, OwnAsk ask) async {
    if (!ownAskStands(ask, askClock()) || !await _ownAskCounted(d, from)) {
      await _ownAskSay(from, ask, RemoteAdd());
      return false;
    }
    await _ownAskGo(from, ask);
    return true;
  }

  // a key of own_answers_seen for an ask: its id alone, whatever it says
  String _askKey(OwnAsk ask) => ownHash('q\n${ask.id}');

  // the add itself, and the word back. nothing opens here and nothing is
  // asked of the person at the phone
  Future<void> _ownAskGo(OwnPeer from, OwnAsk ask) async {
    if (kOwnGroupAsks.contains(ask.kind)) return _ownGroupAskGo(from, ask);
    final out = RemoteAdd();
    try {
      await askDoor(ask.text, out, this);
    } catch (e) {
      dlog('asks: an add failed (${e.runtimeType})');
      out
        ..outcome = kAskOnPhone
        ..who = null;
    }
    // their row first, so the computer has them when it hears the word
    if (out.outcome == kAskOk || out.outcome == kAskSent) await _ownPass();
    await _ownAskSay(from, ask, out);
  }

  // a group ask: made here, on this phone's keys, as if made on its own
  // screen; the group goes to every device first, then the word
  Future<void> _ownGroupAskGo(OwnPeer from, OwnAsk ask) async {
    final out = RemoteAdd();
    try {
      final (x, who) = await _ownGroupAskRun(from, ask);
      out
        ..outcome = x
        ..who = who;
    } on GroupFull {
      out.outcome = kAskFull;
    } catch (e) {
      dlog('asks: a group ask failed (${e.runtimeType})');
      out.outcome = kAskOnPhone;
    }
    if (out.outcome == kAskOk) await _ownPass();
    await _ownAskSay(from, ask, out);
  }

  // what a group ask asks, checked against this phone's own: people who
  // are contacts my devices hold and none blocked, a group of mine that
  // runs, is no room and my devices hold. anything else is the phone's
  Future<(String, String?)> _ownGroupAskRun(OwnPeer from, OwnAsk ask) async {
    const phone = (kAskOnPhone, null);
    final g = ownGroupAskOf(ask);
    if (g == null || sessionQuiet || _asksHeld) return phone;
    for (final m in g.members ?? const <String>[]) {
      if (m == myId || await live.getContact(m) == null) return phone;
      if (await blockedAnywhere(m)) return phone;
      if (!await _ownChatKnown((id: m, group: false))) return phone;
    }
    // the checks took a while: the decoy or a vault may be open now. what
    // is written goes to the everyday database by name, never the session's
    bool held() {
      groupAskBeforeWrite?.call();
      return _asksHeld || sessionQuiet;
    }

    if (ask.kind == kAskNewGroup) {
      if (_groupAsksCapped && !await _ownNewGroupCounted(from)) return phone;
      if (held()) return phone;
      final id = await createGroupAndAnnounce(g.name!, g.members!, on: live);
      // the person sees on the phone that a computer made it
      if (_groupAsksCapped) await _groupMadeNote(from, id, g.name!);
      return (kAskOk, id);
    }
    final id = g.group!;
    final row = await live.getGroup(id);
    if (row == null || groupEndOf(row) != null) return phone;
    if ((row['is_admin'] as int? ?? 0) != 1) return phone;
    if (!await _ownChatKnown((id: id, group: true))) return phone;
    if (ask.kind == kAskGroupName) {
      if (held()) return phone;
      await renameGroupAndAnnounce(id, g.name!, on: live);
      return (kAskOk, id);
    }
    // an add can pause the screenshot block for everyone, which the phone
    // asks the person about first: with the block on, adds are the phone's
    if (row['shots_on'] == 1) return phone;
    final there = await live.getGroupMembers(id);
    final add = [
      for (final m in g.members!)
        if (!there.contains(m)) m,
    ];
    if (add.isNotEmpty) {
      if (held()) return phone;
      await addMembersToGroup(id, add, on: live);
    }
    return (kAskOk, id);
  }

  // a group [from] had made: its line in the group and a notification, by
  // the computer's name when the person gave it one
  Future<void> _groupMadeNote(OwnPeer from, String groupId, String name) async {
    try {
      final d = await live.open();
      final r = await d.rawQuery(
        'SELECT d.name FROM own_devices d JOIN own_device_keys k ON '
        'k.uid = d.uid WHERE k.ident = ? AND k.dev_id = ? AND k.key = ? '
        'AND d.removed_at IS NULL LIMIT 1',
        [kMainIdent, from.id, from.key],
      );
      final n = r.isEmpty ? null : (r.first['name'] as String?)?.trim();
      final named = n == null || n.isEmpty || n == l10n.devicesNameComputer
          ? ''
          : n;
      await d.insert('signal_meta', {
        'k': '$kGroupMadeMeta$groupId',
        'v': named,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      await _io.notify(
        title: name,
        body: _groupMadeLine(named),
        payload: 'group:$groupId',
        on: live,
      );
    } catch (e) {
      dlog('asks: a made group not noted (${e.runtimeType})');
    }
  }

  String _groupMadeLine(String named) => named.isEmpty
      ? l10n.groupMadeFromComputer
      : l10n.groupMadeFromNamed(named);

  /// on the phone: the line a group a computer had made shows, or null
  Future<String?> groupMadeFrom(String groupId) async {
    if (linkedRole || sessionQuiet) return null;
    try {
      final v = await devMeta(await live.open(), '$kGroupMadeMeta$groupId');
      return v == null ? null : _groupMadeLine(v);
    } catch (_) {
      return null;
    }
  }

  /// the person closed the line: it does not come back
  Future<void> dropGroupMadeFrom(String groupId) async {
    try {
      await (await live.open()).delete(
        'signal_meta',
        where: 'k = ?',
        whereArgs: ['$kGroupMadeMeta$groupId'],
      );
    } catch (e) {
      dlog('asks: a made line not closed (${e.runtimeType})');
    }
  }

  // one more new group of [from]'s today, or none past the cap. read and
  // written in one go, as the hourly count is
  Future<bool> _ownNewGroupCounted(OwnPeer from) async {
    final d = await live.open();
    final k = 'own_newgroups:${from.id}:${from.key}';
    final now = askClock();
    const day = 86400000;
    return d.transaction((t) async {
      final r = await t.query(
        'signal_meta',
        columns: ['v'],
        where: 'k = ?',
        whereArgs: [k],
        limit: 1,
      );
      var at = <int>[];
      if (r.isNotEmpty) {
        try {
          at = [
            for (final x in jsonDecode(r.first['v'] as String) as List)
              if (x is int && x <= now && now - x < day) x,
          ];
        } catch (_) {
          // a count that does not read starts again
        }
      }
      if (at.length >= kOwnNewGroupsADay) return false;
      at.add(now);
      await t.insert('signal_meta', {
        'k': k,
        'v': jsonEncode(at),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return true;
    });
  }

  // the word on [ask], to the device that asked and no other
  Future<void> _ownAskSay(OwnPeer from, OwnAsk ask, RemoteAdd out) async {
    try {
      await _ownSync?.op(kMainIdent, 'asked', null, {
        'a': ask.id,
        'x': out.outcome,
        'h': ?out.who,
      }, only: from);
    } catch (e) {
      dlog('asks: a word not sent (${e.runtimeType})');
    }
  }

  // what waited while the decoy was open runs now, for the devices still
  // on my list
  Future<void> _ownAsksHeldGo() async {
    final own = _ownSync;
    if (own == null || linkedRole || !_ownSends || _asksHeld) return;
    final d = await live.open();
    final held = await _askMap(d, kOwnAsksHeldMeta);
    if (held.isEmpty) return;
    // taken out first: one that fails is not run twice
    await _askMapPut(d, kOwnAsksHeldMeta, {});
    for (final e in held.entries) {
      final w = e.value;
      if (w is! Map) continue;
      final l = w['l'], t = w['t'], dev = w['dev'], dkey = w['dkey'];
      if (l is! String || t is! int || dev is! int || dkey is! String) {
        continue;
      }
      final from = (id: dev, key: dkey, reg: (w['reg'] as num?)?.toInt() ?? 0);
      final k = w['k'];
      final kind = k is String && kOwnAskKinds.contains(k) && k != kAskStill
          ? k
          : kAskAdd;
      final ask = (id: e.key, kind: kind, text: l, at: t);
      // a device removed meanwhile asks nothing, held or not
      if (!await own.asker(kMainIdent, from)) continue;
      // the decoy came back up between two of them: the rest wait again
      if (_asksHeld) {
        final again = await _askMap(d, kOwnAsksHeldMeta);
        again[e.key] = w;
        await _askMapPut(d, kOwnAsksHeldMeta, again);
        continue;
      }
      await _ownAskRun(d, from, ask);
    }
  }

  // one more add of [from]'s this hour, or none past the cap. read and
  // written in one go, so two at once cannot both take the last place
  Future<bool> _ownAskCounted(Database d, OwnPeer from) async {
    final k = 'own_asks:${from.id}:${from.key}';
    final now = askClock();
    return d.transaction((t) async {
      final r = await t.query(
        'signal_meta',
        columns: ['v'],
        where: 'k = ?',
        whereArgs: [k],
        limit: 1,
      );
      var at = <int>[];
      if (r.isNotEmpty) {
        try {
          at = [
            for (final x in jsonDecode(r.first['v'] as String) as List)
              if (x is int && x <= now && now - x < 3600000) x,
          ];
        } catch (_) {
          // a count that does not read starts again
        }
      }
      if (at.length >= kOwnAsksAnHour) return false;
      at.add(now);
      await t.insert('signal_meta', {
        'k': k,
        'v': jsonEncode(at),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return true;
    });
  }
}

/// what waited while the decoy was open, run now, for the tests
@visibleForTesting
Future<void> ownAsksHeldGoForTest() async => _madeApp?._ownAsksHeldGo();
