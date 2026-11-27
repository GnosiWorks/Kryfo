// SPDX-License-Identifier: GPL-3.0-or-later
// the helper app mode, put together: whether our relay can knock, the
// sixteen registrations with the helper app, and the registrations with the
// relay (helper_slots.dart says which address goes where). what each side
// learns is in PRIVACY.md.
//
// the relay would see registrations sent together as one phone's. so one
// group goes per round, new groups first, each item signed at its own time
// and renewed on a day of its own; a round runs with each check-in, and a
// few minutes apart while the app is open. forgets, when the mode is left,
// go the same way, one per round, over tor on any route.
import 'dart:convert';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import 'dlog.dart';
import 'helper_push.dart';
import 'helper_slots.dart';

// the slot book, see helper_slots.dart
const kHelperSlotsKey = 'helper_slots';
// what the relay took last: name -> [endpoint, sent ms, due ms]. names are
// the engine's ids, never an address
const kHelperSyncedKey = 'helper_synced';
// forgets still to send after the mode was left: [{"i":id} or {"k","s"}],
// each with "w", when its registration was sent
const kHelperForgetKey = 'helper_forget';
// slot -> when the helper app was last asked for it again
const kHelperAskedKey = 'helper_asked';
// name -> forgets the engine could not sign or the relay refused
const kHelperForgetTriedKey = 'helper_forget_tried';
// a registration the relay refuses is tried again an hour later, then two,
// up to a day; after this many in a row the getting messages screen says so
const kRefusedRetryMs = 60 * 60 * 1000;
const kRefusedRetryMaxMs = 24 * 60 * 60 * 1000;
const kRefusedLasting = 3;
// "yes" or "no" and when our relay last said so, as "yes@ms"
const kHelperRelayKey = 'helper_relay_knocks';
// the helper app was there and is gone, or the relay stopped knocking:
// said once, on the home screen
const kHelperGoneKey = 'helper_gone';

// the relay keeps a registration a month; each is sent again on a day of
// its own between four and six days on
const kRefreshMinMs = 4 * 24 * 60 * 60 * 1000;
const kRefreshSpanMs = 2 * 24 * 60 * 60 * 1000;
// how long our relay's answer to "can you knock" is kept
const kRelayAskEveryMs = 24 * 60 * 60 * 1000;
// how far back a registration's time may be set (engine/knock.go takes up
// to an hour)
const kSignedJitterS = 20 * 60;
// a registration the relay found not newer is tried again this much later
const kDupRetryMs = 20 * 60 * 1000;
// a slot the helper app dropped is asked again at most this often
const kAskAgainMs = 60 * 60 * 1000;
// a forget for an address the engine cannot sign for is tried this often
const kForgetTries = 3;
// slot -> [gen, tries, due ms]: a registration the relay took on an endpoint
// it had not seen, with no knock come on it since. the relay drops an
// endpoint it never reached after half an hour of failures, and knocks a
// new one within minutes. so without a knock the slot is registered again
// two hours on, then four, then eight, each with a part of its own on top;
// after that the renewal days take it. the first knock ends it
const kHelperQuietKey = 'helper_quiet';
const kQuietRetryMs = 2 * 60 * 60 * 1000;
const kQuietRetries = 3;

/// the engine calls the mode needs. the app's engine, or a stand-in in tests
abstract class KnockEngine {
  /// [{"i":id,"g":group}], leaving out the peers in [excludeJson]
  Future<String> knockAddresses(String excludeJson);

  /// {"done":[names],"dup":[names]}, or an error
  Future<String> knockRegister(String itemsJson);

  /// "yes", "no", or an error
  Future<String> knockCheck();

  /// a registration that may still live on the relay was let go without
  /// its forget: cover keeps its month (engine/cover.go)
  void coverKnocked();
}

class _Synced {
  final String endpoint;
  final int sent, due;
  const _Synced(this.endpoint, this.sent, this.due);
  static const dup = '!dup';
  // a refusal, with how many in a row and the endpoint refused:
  // '!refused:<n>:<endpoint>'
  static const refused = '!refused:';
  bool get waiting => endpoint.startsWith('!');
  int get refusals =>
      endpoint.startsWith(refused) ? int.tryParse(_refusal.$1) ?? 0 : 0;
  String get refusedEndpoint => endpoint.startsWith(refused) ? _refusal.$2 : '';
  (String, String) get _refusal {
    final rest = endpoint.substring(refused.length);
    final i = rest.indexOf(':');
    return i < 0 ? (rest, '') : (rest.substring(0, i), rest.substring(i + 1));
  }
}

class HelperDelivery {
  HelperDelivery({
    required this.engine,
    required HelperPush push,
    List<String> Function()? hidden,
    Random? rnd,
    int Function()? nowMs,
  }) : _push = push,
       _hidden = hidden ?? (() => const []),
       _rnd = rnd ?? Random.secure(),
       _now = nowMs ?? (() => DateTime.now().millisecondsSinceEpoch);

  final KnockEngine engine;
  // what hands out the slots' endpoints: the helper app, or google push
  HelperPush _push;
  HelperPush get push => _push;

  /// the slots get their endpoints from [p] from now on. the one before is
  /// let go with stop first
  void usePush(HelperPush p) => _push = p;
  // the hidden chats' peers: their addresses are never registered
  final List<String> Function() _hidden;
  final Random _rnd;
  final int Function() _now;
  Future<int>? _syncing;

  /// whether the last round left something still to send
  bool get more => _more;
  bool _more = false;

  /// whether the last round sent anything: one group a round, all told
  bool get sent => _sent;
  bool _sent = false;

  /// whether our relay said it can knock. [ask] asks it again when the
  /// answer is a day old: over tor, so only when tor is up
  Future<bool> relayKnocks({bool ask = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final kept = prefs.getString(kHelperRelayKey) ?? '';
    final at = int.tryParse(kept.split('@').last) ?? 0;
    final fresh = at > 0 && _now() - at < kRelayAskEveryMs && at <= _now();
    if (!ask || fresh) return kept.startsWith('yes@');
    final r = await engine.knockCheck();
    // a relay that could not be asked keeps its last answer
    if (r != 'yes' && r != 'no') {
      dlog('helper: relay not asked: $r');
      return kept.startsWith('yes@');
    }
    await prefs.setString(kHelperRelayKey, '$r@${_now()}');
    return r == 'yes';
  }

  /// our relay's last answer: yes, no, or null when it never answered
  Future<String?> relayAnswer() async {
    final prefs = await SharedPreferences.getInstance();
    final kept = prefs.getString(kHelperRelayKey) ?? '';
    if (kept.startsWith('yes@')) return 'yes';
    if (kept.startsWith('no@')) return 'no';
    return null;
  }

  Future<SlotBook> _book() async {
    final prefs = await SharedPreferences.getInstance();
    return SlotBook.read(prefs.getString(kHelperSlotsKey));
  }

  Future<void> _saveBook(SlotBook b) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(kHelperSlotsKey, b.write());
  }

  Future<Map<String, _Synced>> _synced() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final j = jsonDecode(prefs.getString(kHelperSyncedKey) ?? '{}');
      if (j is! Map) return {};
      return {
        for (final e in j.entries)
          if (e.value is List &&
              (e.value as List).length == 3 &&
              (e.value as List)[0] is String &&
              (e.value as List)[1] is int &&
              (e.value as List)[2] is int)
            '${e.key}': _Synced(
              (e.value as List)[0] as String,
              (e.value as List)[1] as int,
              (e.value as List)[2] as int,
            ),
      };
    } catch (_) {
      return {};
    }
  }

  Future<void> _saveSynced(Map<String, _Synced> m) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      kHelperSyncedKey,
      jsonEncode({
        for (final e in m.entries)
          e.key: [e.value.endpoint, e.value.sent, e.value.due],
      }),
    );
  }

  /// registers the sixteen slots with [package] and waits for their
  /// endpoints. true once at least one came back
  Future<bool> setUp(
    String package, {
    Duration wait = const Duration(seconds: 12),
  }) async {
    final book = await _book();
    final asked = await push.register(package, [
      for (var s = 0; s < kHelperSlots; s++) book.instance(s),
    ]);
    // nothing was asked for: no endpoint is on its way
    if (asked == 0) return false;
    final until = DateTime.now().add(wait);
    var got = 0;
    while (true) {
      got = slotEndpoints(book, await push.endpoints()).length;
      if (got >= kHelperSlots || !DateTime.now().isBefore(until)) break;
      await Future.delayed(const Duration(milliseconds: 300));
    }
    dlog('helper: $got endpoints from the helper app');
    return got > 0;
  }

  /// one round: the book brought up to date, and one group's registrations
  /// sent, new groups first. returns how many the relay took; [more] says
  /// whether anything is left for another round
  Future<int> sync({String? package}) {
    final running = _syncing;
    if (running != null) return running;
    final f = _sync(package).whenComplete(() => _syncing = null);
    _syncing = f;
    return f;
  }

  Future<int> _sync(String? package) async {
    _sent = false;
    final now = _now();
    final live = [
      for (final a in knockAddressesOf(
        await engine.knockAddresses(jsonEncode(_hidden())),
      ))
        if (!(lastingGroup(a.group) && restsNow(a.address, now))) a,
    ];
    final before = await _book();
    final plan = planSlots(before, live, _rnd);
    var book = plan.book;
    // a slot let go gets a new registration, so a new endpoint, before it
    // serves anyone else. the old one goes first, then the book is kept
    final pkg = package ?? await push.chosen();
    for (final s in plan.renew) {
      await push.unregisterOne(slotInstance(s, (book.gen[s] ?? 1) - 1));
    }
    await _saveBook(book);
    if (pkg != null && plan.renew.isNotEmpty) {
      await push.register(pkg, [for (final s in plan.renew) book.instance(s)]);
    }
    var endpoints = slotEndpoints(book, await push.endpoints());
    // a registration the helper app dropped or never answered is asked
    // again, at most once an hour per slot: same group, same slot
    final prefs = await SharedPreferences.getInstance();
    final asked = _asked(prefs);
    final missing = [
      for (var s = 0; s < kHelperSlots; s++)
        if (!endpoints.containsKey(s) &&
            !plan.renew.contains(s) &&
            now - (asked[s] ?? 0) >= kAskAgainMs)
          s,
    ];
    if (pkg != null && missing.isNotEmpty) {
      for (final s in missing) {
        asked[s] = now;
      }
      await prefs.setString(
        kHelperAskedKey,
        jsonEncode({for (final e in asked.entries) '${e.key}': e.value}),
      );
      await push.register(pkg, [for (final s in missing) book.instance(s)]);
      endpoints = slotEndpoints(book, await push.endpoints());
    }

    final synced = await _synced();
    final wanted = wantedItems(book, endpoints);
    final names = {for (final it in wanted) it.name};
    // an address gone, hidden, replaced or resting is never forgotten: a
    // forget then would tell the relay what happened. its registration
    // lapses within the month
    synced.removeWhere((k, _) => !names.contains(k));
    // forgets still queued from leaving the mode must not undo what is
    // about to be registered again
    final queued = _forgets(prefs);
    final keep = [
      for (final f in queued)
        if (f['i'] == null || !names.contains(f['i'])) f,
    ];
    if (keep.length != queued.length) {
      await prefs.setString(kHelperForgetKey, jsonEncode(keep));
    }

    // a slot quiet too long goes again with its group. only what the relay
    // took as it is: a refused or not newer one keeps its own wait. when
    // android cannot say what was knocked, nothing is counted quiet
    final knocked = await push.knocked();
    final quiet = _quiet(prefs, book);
    final quietBefore = quiet.length;
    if (knocked != null) {
      quiet.removeWhere((s, _) => knocked.contains(book.instance(s)));
    }
    final overdue = {
      if (knocked != null)
        for (final e in quiet.entries)
          // a due further off than any wait: the clock was set back
          if (now >= e.value.$2 ||
              e.value.$2 - now > (kQuietRetryMs << e.value.$1) * 3 ~/ 2)
            e.key,
    };
    bool again(KnockItem it) {
      final had = synced[it.name];
      return overdue.contains(it.slot) &&
          it.endpoint.isNotEmpty &&
          had != null &&
          !had.waiting &&
          had.endpoint == it.endpoint;
    }

    String groupOf(KnockItem it) =>
        it.address != null ? 'g:${book.owner[it.slot]}' : 's${it.slot}';
    final due = [
      for (final it in wanted)
        if (_due(synced[it.name], it.endpoint, now) || again(it)) it,
    ];
    if (due.isEmpty) {
      _more = false;
      await _saveSynced(synced);
      if (quiet.length != quietBefore) await _saveQuiet(prefs, book, quiet);
      return 0;
    }
    final groups = <String, List<KnockItem>>{};
    for (final it in due) {
      (groups[groupOf(it)] ??= []).add(it);
    }
    // groups the relay has never seen first, then the rest, at random
    final fresh = [
      for (final e in groups.entries)
        if (e.value.any((it) => synced[it.name] == null)) e.key,
    ];
    final pool = fresh.isNotEmpty ? fresh : groups.keys.toList();
    final pick = pool[_rnd.nextInt(pool.length)];
    final batch = groups[pick]!;
    _more = groups.length > 1;

    _sent = true;
    final r = await engine.knockRegister(
      jsonEncode({
        'items': [
          for (final it in batch)
            {...it.toJson(), 't': _signedAt(synced[it.name]?.sent, now)},
        ],
        'hidden': _hidden(),
      }),
    );
    final done = _namesOf(r, 'done');
    final dup = _namesOf(r, 'dup') ?? const {};
    if (done == null) {
      dlog('helper: registrations not sent: $r');
      await _saveSynced(synced);
      return 0;
    }
    final refused = _namesOf(r, 'refused') ?? const {};
    final tried = _tried(prefs);
    final standIn = Map<int, String>.from(book.standIn);
    // slot -> whether the relay took one on an endpoint new to it, and
    // whether the endpoint changed
    final took = <int, (bool, bool)>{};
    for (final it in batch) {
      if (it.endpoint.isEmpty && !done.contains(it.name)) {
        // a stand-in's forget: the relay holding something newer is as
        // good as done; one it refuses is given up after a few
        var drop = dup.contains(it.name);
        if (refused.contains(it.name)) {
          final tries = (tried[it.name] ?? 0) + 1;
          tried[it.name] = tries;
          drop = drop || tries >= kForgetTries;
        }
        if (drop) {
          tried.remove(it.name);
          synced.remove(it.name);
          standIn.remove(it.slot);
          // let go unforgotten: it may live on the relay
          engine.coverKnocked();
        }
        continue;
      }
      if (refused.contains(it.name)) {
        // refused: tried again later, longer each time, and the others go
        // on meanwhile. a new endpoint starts the count again
        final had = synced[it.name];
        final n =
            (had != null && had.refusedEndpoint == it.endpoint
                ? had.refusals
                : 0) +
            1;
        final wait = min(
          kRefusedRetryMs << (min(n, 6) - 1),
          kRefusedRetryMaxMs,
        );
        synced[it.name] = _Synced(
          '${_Synced.refused}$n:${it.endpoint}',
          now,
          now + wait,
        );
        continue;
      }
      if (dup.contains(it.name)) {
        // the relay keeps one at least as new: again a little later, newer
        synced[it.name] = _Synced(_Synced.dup, now, now + kDupRetryMs);
        continue;
      }
      if (!done.contains(it.name)) continue;
      if (it.endpoint.isEmpty) {
        // a stand-in forgotten: its slot carries an address now
        synced.remove(it.name);
        standIn.remove(it.slot);
      } else {
        final had = synced[it.name];
        final fresh = had == null || had.waiting || had.endpoint != it.endpoint;
        final moved =
            had != null && !had.waiting && had.endpoint != it.endpoint;
        final t = took[it.slot] ?? (false, false);
        took[it.slot] = (t.$1 || fresh, t.$2 || moved);
        synced[it.name] = _Synced(
          it.endpoint,
          now,
          now + kRefreshMinMs + _rnd.nextInt(kRefreshSpanMs),
        );
      }
    }
    if (knocked != null) {
      for (final e in took.entries) {
        final s = e.key;
        final w = quiet[s];
        if (knocked.contains(book.instance(s))) {
          quiet.remove(s);
        } else if (e.value.$2 || (w == null && e.value.$1)) {
          // a new endpoint, or one the relay may never have reached
          quiet[s] = (0, now + _quietWait(0));
        } else if (w != null && overdue.contains(s)) {
          // sent again for being quiet: one more step, or the renewal days
          final n = w.$1 + 1;
          if (n >= kQuietRetries) {
            quiet.remove(s);
          } else {
            quiet[s] = (n, now + _quietWait(n));
          }
        }
      }
    }
    await _saveQuiet(prefs, book, quiet);
    if (standIn.length != book.standIn.length) {
      await _saveBook(book.copyWith(standIn: standIn));
    }
    await _saveTried(prefs, tried);
    await _saveSynced(synced);
    dlog('helper: relay took ${done.length} of ${batch.length}');
    return done.length;
  }

  // the time a registration or a forget is signed with, in seconds: its
  // own, up to twenty minutes back, and always after the one before it for
  // the same name
  int _signedAt(int? sentMs, int nowMs) {
    final now = nowMs ~/ 1000;
    final back = now - _rnd.nextInt(kSignedJitterS + 1);
    final after = sentMs == null ? 0 : sentMs ~/ 1000 + 1;
    return min(now, max(back, after));
  }

  /// whether some registration has been refused several times in a row:
  /// the getting messages screen says so
  Future<bool> refusedLasting() async =>
      (await _synced()).values.any((s) => s.refusals >= kRefusedLasting);

  Map<String, int> _tried(SharedPreferences prefs) {
    try {
      final j =
          jsonDecode(prefs.getString(kHelperForgetTriedKey) ?? '{}') as Map;
      return {
        for (final e in j.entries)
          if (e.value is int) '${e.key}': e.value as int,
      };
    } catch (_) {
      return {};
    }
  }

  Future<void> _saveTried(SharedPreferences prefs, Map<String, int> m) =>
      prefs.setString(kHelperForgetTriedKey, jsonEncode(m));

  Map<int, int> _asked(SharedPreferences prefs) {
    try {
      final j = jsonDecode(prefs.getString(kHelperAskedKey) ?? '{}') as Map;
      return {
        for (final e in j.entries)
          if (int.tryParse('${e.key}') != null && e.value is int)
            int.parse('${e.key}'): e.value as int,
      };
    } catch (_) {
      return {};
    }
  }

  // how long a slot may stay quiet at step [n], with a part of its own
  int _quietWait(int n) {
    final base = kQuietRetryMs << n;
    return base + _rnd.nextInt(base ~/ 2);
  }

  // the quiet slots of the book's generations, slot -> (tries, due ms)
  Map<int, (int, int)> _quiet(SharedPreferences prefs, SlotBook book) {
    try {
      final j = jsonDecode(prefs.getString(kHelperQuietKey) ?? '{}') as Map;
      final out = <int, (int, int)>{};
      for (final e in j.entries) {
        final s = int.tryParse('${e.key}');
        final v = e.value;
        if (s == null || s < 0 || s >= kHelperSlots) continue;
        if (v is! List || v.length != 3 || v.any((x) => x is! int)) continue;
        if (v[0] != (book.gen[s] ?? 0)) continue;
        out[s] = (v[1] as int, v[2] as int);
      }
      return out;
    } catch (_) {
      return {};
    }
  }

  Future<void> _saveQuiet(
    SharedPreferences prefs,
    SlotBook book,
    Map<int, (int, int)> m,
  ) => prefs.setString(
    kHelperQuietKey,
    jsonEncode({
      for (final e in m.entries)
        '${e.key}': [book.gen[e.key] ?? 0, e.value.$1, e.value.$2],
    }),
  );

  bool _due(_Synced? had, String endpoint, int now) {
    if (had == null) return true;
    // a refused one whose endpoint changed is tried at once
    if (had.refusals > 0 && had.refusedEndpoint != endpoint) return true;
    if (had.waiting) return now >= had.due;
    if (had.endpoint != endpoint) return true;
    return now >= had.due || had.sent > now;
  }

  Set<String>? _namesOf(String r, String key) {
    try {
      final j = jsonDecode(r);
      if (j is! Map || j[key] is! List) return null;
      return {for (final d in j[key] as List) '$d'};
    } catch (_) {
      return null;
    }
  }

  /// leaving the mode: the helper app, or google push, lets every
  /// registration go now ([from], the one left), so the relay's next knock
  /// to each finds it gone. what the relay holds is
  /// queued to be forgotten, a round at a time (forgetRound)
  Future<void> stop({HelperPush? from}) async {
    final book = await _book();
    final synced = await _synced();
    final prefs = await SharedPreferences.getInstance();
    final queued = _forgets(prefs);
    // each with when its registration went, so its forget is signed after
    for (final e in synced.entries) {
      final n = e.key;
      final w = e.value.sent;
      if (n.startsWith('s')) {
        final s = int.tryParse(n.substring(1));
        final k = s == null ? null : book.standIn[s];
        if (k != null) queued.add({'k': k, 's': s!, 'w': w});
      } else {
        queued.add({'i': n, 'w': w});
      }
    }
    await prefs.setString(kHelperForgetKey, jsonEncode(queued));
    await (from ?? push).unregister();
    await prefs.remove(kHelperSyncedKey);
    await prefs.remove(kHelperQuietKey);
    // the next set-up starts on new endpoints: every slot one generation on
    await _saveBook(
      SlotBook(
        gen: {for (var s = 0; s < kHelperSlots; s++) s: (book.gen[s] ?? 0) + 1},
      ),
    );
  }

  List<Map<String, Object>> _forgets(SharedPreferences prefs) {
    try {
      final j = jsonDecode(prefs.getString(kHelperForgetKey) ?? '[]');
      return [
        for (final e in j as List)
          if (e is Map)
            {for (final f in e.entries) '${f.key}': f.value as Object},
      ];
    } catch (_) {
      return [];
    }
  }

  /// whether forgets are still queued
  Future<bool> forgetsLeft() async =>
      _forgets(await SharedPreferences.getInstance()).isNotEmpty;

  /// one queued forget, signed at its own time, after its registration.
  /// one registered again since is dropped, never sent
  Future<int> forgetRound() async {
    final prefs = await SharedPreferences.getInstance();
    var queued = _forgets(prefs);
    if (queued.isEmpty) return 0;
    final synced = await _synced();
    queued = [
      for (final f in queued)
        if (f['i'] == null || !synced.containsKey(f['i'])) f,
    ];
    await prefs.setString(kHelperForgetKey, jsonEncode(queued));
    if (queued.isEmpty) return 0;
    // the engine signs only for what it lists now
    await engine.knockAddresses(jsonEncode(_hidden()));
    final f = queued[_rnd.nextInt(queued.length)];
    final now = _now();
    final item = {
      for (final e in f.entries)
        if (e.key != 'w') e.key: e.value,
      'e': '',
      't': _signedAt(f['w'] as int?, now),
    };
    _sent = true;
    final r = await engine.knockRegister(
      jsonEncode({
        'items': [item],
        'hidden': _hidden(),
      }),
    );
    final done = _namesOf(r, 'done');
    final unknown = _namesOf(r, 'unknown') ?? const {};
    final dup = _namesOf(r, 'dup') ?? const {};
    final refused = _namesOf(r, 'refused') ?? const {};
    // nothing went: tor down, or the relay unreached. tried again later,
    // and not counted
    if (done == null) return 0;
    final name = f['i'] as String? ?? 's${f['s']}';
    // the relay holding something newer is as good as done
    var drop = done.contains(name) || dup.contains(name);
    final tried = _tried(prefs);
    if (unknown.contains(name) || refused.contains(name)) {
      // an address no longer listened on is never signed for, and a forget
      // the relay refuses is not sent for ever
      final tries = (tried[name] ?? 0) + 1;
      tried[name] = tries;
      drop = drop || tries >= kForgetTries;
    }
    if (drop) {
      queued.remove(f);
      tried.remove(name);
      await prefs.setString(kHelperForgetKey, jsonEncode(queued));
      // let go unforgotten: it may live on the relay
      if (!done.contains(name)) engine.coverKnocked();
    }
    await _saveTried(prefs, tried);
    return done.length;
  }

  /// a phone moving away: the helper app has let go, so the relay's next
  /// knock finds each endpoint gone. nothing more is sent from here
  Future<void> dropForgets() async {
    final prefs = await SharedPreferences.getInstance();
    final had = prefs.containsKey(kHelperForgetKey);
    await prefs.remove(kHelperForgetKey);
    // what they would have forgotten may live on the relay
    if (had) engine.coverKnocked();
  }

  /// whether the helper app registered with is still on the phone. null
  /// when none was ever chosen
  Future<bool?> helperThere() async {
    final pkg = await push.chosen();
    if (pkg == null) return null;
    final apps = await push.apps();
    return apps.any((a) => a.package == pkg);
  }
}
