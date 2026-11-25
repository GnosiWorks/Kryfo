// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer adds someone by asking its phone ('oq', own_ask.dart).
// the computer hands over the link or the @name the person gave and holds
// no key that could add anyone; the phone runs it through the door a link
// pasted there goes through, on its own keys, and the contact comes back
// as every contact of the phone's does. the phone takes an ask only from a
// device still on its list, once, so many an hour, never while the decoy
// is open, and never asks the person at the phone anything for it

part of '../main.dart';

/// on a linked device, signal_meta: '1' once its phone said it takes asks
const kOwnPhoneAsksMeta = 'own_phone_asks';

/// on a linked device, signal_meta: its asks the phone has not answered
const kOwnAsksMeta = 'own_asks';

/// on the phone, signal_meta: the asks that wait while the decoy is open
const kOwnAsksHeldMeta = 'own_asks_held';

/// on a linked device: its phone adds people for it. the add button shows
/// with it
final phoneAdds = ValueNotifier<bool>(false);

@visibleForTesting
set phoneAddsForTest(bool on) => phoneAdds.value = on;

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
    final d = await live.open();
    final now = askClock();
    final waits = await _askMap(d, kOwnAsksMeta);
    // what the phone never answered in time waits no more
    waits.removeWhere((_, w) {
      final t = w is Map ? w['t'] : null;
      return t is! int || now - t > kOwnAskFor.inMilliseconds || t > now;
    });
    // the same one asked already: it is on its way
    if (waits.values.any((w) => w is Map && w['l'] == text)) {
      await _askMapPut(d, kOwnAsksMeta, waits);
      return l10n.linkedAskSent;
    }
    if (waits.length >= kOwnAsksWaitMost) return l10n.linkedDoOnPhone;
    final ask = (id: newAskId(), kind: kAskAdd, text: text, at: now);
    // kept before it goes, so the phone's word finds it
    waits[ask.id] = {'l': text, 't': now};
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
      return linkSendsHeld ? l10n.linkCheckWaitLine : l10n.linkedAddOnPhone;
    }
    return l10n.linkedAskSent;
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
    if (ask.kind != kAskAdd && ask.kind != kAskStill) return false;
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
      final ask = (id: e.key, kind: kAskAdd, text: l, at: t);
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
