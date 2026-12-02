// SPDX-License-Identifier: GPL-3.0-or-later
// one chat's translations: which messages show translated, what each one
// says, and whether the chat translates on its own. what was made is kept
// beside its message in the chat's encrypted database, goes with the
// message or the chat, and is never sent or copied anywhere.
import 'dart:async';

import 'package:flutter/widgets.dart';

import 'catalog.dart';
import 'detect.dart';
import 'foreign.dart';
import 'hub.dart';
import 'settings.dart' show KeptTranslation, cutTakes;
import 'tidy.dart' show collapseRepeats;
import 'translator.dart';

// auto tries a message this many more times after a failure, waiting
// this long times the try's number before each
const kAutoTries = 2;
const kAutoAgainAfter = Duration(seconds: 2);

// what the chat knows a message by: its uid, or its arrival for one that
// has none yet, which is never kept
String trKeyOf(String? uid, int came) => uid ?? '~$came';
bool _keepable(String key) => !key.startsWith('~');

// the direction a kept translation was made in
String _wayOf(Offer o) => '${o.from}>${o.to}>${o.hant.name}';

enum MsgPhase { idle, working, shown, failed }

@immutable
class MsgTranslation {
  final MsgPhase phase;
  final String? text;
  final Offer? offer;
  const MsgTranslation(this.phase, {this.text, this.offer});
}

// what a tap on "translate" ran into: what the sheet that offers the pack
// shows
@immutable
class PackNeed {
  final Offer offer;
  final List<LangBundle> missing;
  final TranslateBlock why;
  const PackNeed(this.offer, this.missing, this.why);
}

class ChatTranslation extends ChangeNotifier {
  final TranslationHub hub;
  final String chatId;
  ChatTranslation(this.hub, this.chatId)
    : _seenWipes = hub.wipes,
      _seenCuts = hub.settings.cuts {
    hub.addListener(_hubChanged);
    unawaited(_load());
  }

  // the hub's lock count this chat last wiped for
  int _seenWipes;
  // the pack removals this chat last dropped for
  Map<String, int> _seenCuts;

  // a pack removed: what was made with it goes, kept or shown
  void _cut(Iterable<String> keys) {
    bool takes(String way) => keys.any((k) => cutTakes(k, way));
    _kept.removeWhere((_, k) => takes(k.way));
    for (final e in _msgs.entries.toList()) {
      final o = e.value.offer;
      if (o == null || e.value.text == null || !takes(_wayOf(o))) continue;
      _msgs.remove(e.key);
      _byAuto.remove(e.key);
      _autoTried.remove(e.key);
    }
  }

  // the app locked: nothing of what was translated or guessed stays
  void _wipe() {
    _stopAgain();
    _msgs.clear();
    _source.clear();
    _guesses.clear();
    _byAuto.clear();
    _keptOriginal.clear();
    _autoTried.clear();
    _burnt.clear();
    _offerAt.clear();
    _asked.clear();
    _kept = {};
    _keptRead = false;
  }

  // translations kept in the chat's database, by message uid: read when
  // the chat opens, and again once the lock opens
  Map<String, KeptTranslation> _kept = {};
  bool _keptRead = false;
  bool _keptReading = false;

  // none while translation is off: nothing would show them
  Future<void> _readKept() async {
    if (_keptReading || hub.locked || !hub.on) return;
    _keptReading = true;
    final w = hub.wipes;
    final k = await hub.kept(chatId);
    _keptReading = false;
    if (_gone || hub.wipes != w || hub.locked || !hub.on) return;
    // one made while it was read is newer
    _kept = {...k, ..._kept};
    _keptRead = true;
    notifyListeners();
  }

  bool? _auto;
  // null until read: no message translates on its own before then
  bool? get auto => _auto;
  bool _gone = false;

  final Map<String, MsgTranslation> _msgs = {};
  // ones the person turned back to the original: auto leaves them be
  final Set<String> _keptOriginal = {};
  // ones auto looked at already: a pack or a library that is not there is
  // not asked about again on every build
  final Set<String> _autoTried = {};

  Future<void> _load() async {
    await hub.ready();
    if (!_keptRead) await _readKept();
    final on = await hub.chatAuto(chatId);
    final hidden = await hub.barHidden(chatId);
    var lib = false;
    try {
      lib = await hub.translator.hasLibrary();
    } catch (_) {}
    if (_gone) return;
    _auto = on;
    _barHidden = hidden;
    _hasLib = lib;
    notifyListeners();
  }

  bool? _barHidden;
  bool? _hasLib;
  // false when this build cannot translate: no pack is offered then
  bool? get hasLib => _hasLib;

  // whether messages translate on their own here: the chat's own switch
  bool autoOn(Offer o) => _auto == true;

  // the language most of their recent messages are in, when the person
  // does not read it: what the bar at the top of the chat offers. two of
  // them at least, and at least half of those with words
  Offer? barOffer(Iterable<String> theirs) {
    if (_barHidden != false || _hasLib != true || _auto == null) return null;
    if (hub.locked) return null;
    final counts = <Offer, int>{};
    var seen = 0;
    for (final t in theirs) {
      if (t.trim().isEmpty) continue;
      seen++;
      final o = offer(t);
      if (o != null) counts[o] = (counts[o] ?? 0) + 1;
    }
    Offer? best;
    var most = 0;
    counts.forEach((o, n) {
      if (n > most) {
        best = o;
        most = n;
      }
    });
    return most >= 2 && most * 2 >= seen ? best : null;
  }

  // the newest message per language that would offer a download: the
  // offer shows once, under it, the way telegram offers a chat once and
  // not every message in it
  final Map<String, (int, String)> _offerAt = {};

  // whether [key], come at [came], is the one to carry the offer for
  // [lang]. a newer one takes it over, and the older folds its line away
  bool offerHere(String lang, String key, int came) {
    final at = _offerAt[lang];
    if (at != null && at.$2 == key) return true;
    if (at != null &&
        (at.$1 > came || (at.$1 == came && at.$2.compareTo(key) > 0))) {
      return false;
    }
    _offerAt[lang] = (came, key);
    // the one that had it rebuilds after this frame, not during it
    if (at != null) scheduleMicrotask(() => _gone ? null : notifyListeners());
    return true;
  }

  // the bar's tap: the whole chat in the reader's language from now on.
  // what it needs first when a pack or the library is not there
  Future<PackNeed?> translateAll(Offer o) async {
    if (hub.locked) return null;
    final block = await hub.blockFor(o);
    if (block != null) return PackNeed(o, hub.missing(o), block);
    await setAuto(true);
    return null;
  }

  // and back: every message as it came, tapped ones too
  Future<void> showOriginalAll() async {
    await setAuto(false);
    if (_gone) return;
    for (final e in _msgs.entries.toList()) {
      if (e.value.phase != MsgPhase.shown) continue;
      _msgs[e.key] = MsgTranslation(
        MsgPhase.idle,
        text: e.value.text,
        offer: e.value.offer,
      );
      _keptOriginal.add(e.key);
    }
    notifyListeners();
  }

  // put away for this chat: the bar goes and does not come back here
  Future<void> hideBar() async {
    _barHidden = true;
    notifyListeners();
    await hub.hideBar(chatId);
  }

  // a pack that came, settings that changed, or this chat set on its page:
  // auto may look again
  void _hubChanged() {
    if (_gone) return;
    if (hub.wipes != _seenWipes) {
      _seenWipes = hub.wipes;
      _wipe();
    }
    final cuts = hub.settings.cuts;
    if (!identical(cuts, _seenCuts)) {
      final now = [
        for (final e in cuts.entries)
          if (e.value > (_seenCuts[e.key] ?? 0)) e.key,
      ];
      _seenCuts = cuts;
      if (now.isNotEmpty) _cut(now);
    }
    // turned off: what was kept is deleted, so none of it stays here
    if (!hub.on && (_keptRead || _msgs.isNotEmpty)) {
      _kept = {};
      _keptRead = false;
      _msgs.clear();
      _byAuto.clear();
      _asked.clear();
    }
    if (!_keptRead && !hub.locked) unawaited(_readKept());
    final now = hub.chatAutoNow(chatId);
    if (now == null && _auto != null) {
      unawaited(_load());
    } else if (now != null && now != _auto) {
      _auto = now;
      _keptOriginal.clear();
    }
    // what auto translated and no longer would goes back; what was tapped
    // stays
    bool undone(String k) {
      final o = _msgs[k]?.offer;
      return _byAuto.contains(k) && (o == null || !autoOn(o));
    }

    final back = [
      for (final k in _byAuto)
        if (undone(k)) k,
    ];
    for (final k in back) {
      // the words go back; what was made stays for a tap or the next turn
      // on, in memory with the rest
      final m = _msgs[k]!;
      _msgs[k] = MsgTranslation(MsgPhase.idle, text: m.text, offer: m.offer);
      _byAuto.remove(k);
    }
    _autoTried.clear();
    notifyListeners();
  }

  // translated by auto, not by a tap
  final Set<String> _byAuto = {};

  Future<void> setAuto(bool on) => hub.setChatAuto(chatId, on);

  // with the message's words as they are now: one they edited since is
  // read as never translated, and what was made of the old words goes
  MsgTranslation of(String key, [String? text]) {
    if (text != null) {
      final was = _source[key];
      if (was != null && was != text) _dropEdited(key, was, text);
      if (_msgs[key] == null) _fromKept(key, text);
    }
    return _msgs[key] ?? const MsgTranslation(MsgPhase.idle);
  }

  // a kept translation of these very words, in the direction they would
  // go now: ready for a tap, or for auto, with no model asked
  void _fromKept(String key, String text) {
    final k = _kept[key];
    if (k == null) return;
    if (k.src != KeptTranslation.hashOf(text)) {
      _kept.remove(key);
      unawaited(hub.unkeep(chatId, key));
      return;
    }
    final o = offer(text);
    if (o == null || _wayOf(o) != k.way) return;
    // made with a pack taken off the phone since, here or in another
    // identity: it goes as a removal here would have taken it
    if (hub.packsGone(o)) {
      _unkeep(key);
      return;
    }
    // kept before runaway repeats were cut: shown and kept as they are now
    final words = collapseRepeats(text, k.text);
    if (words != k.text) {
      final now = KeptTranslation(k.src, k.way, words);
      _kept[key] = now;
      if (_keepable(key)) unawaited(hub.keep(chatId, key, now, text));
    }
    _msgs[key] = MsgTranslation(MsgPhase.idle, text: words, offer: o);
    _source[key] = text;
  }

  void _unkeep(String key) {
    _kept.remove(key);
    if (_keepable(key)) unawaited(hub.unkeep(chatId, key));
  }

  // the words each translation was made from
  final Map<String, String> _source = {};

  // the new words are kept as the key's source, so a translation of the
  // old ones that is still under way is not taken when it comes
  void _dropEdited(String key, String was, String now) {
    _msgs.remove(key);
    _source[key] = now;
    _byAuto.remove(key);
    _keptOriginal.remove(key);
    _autoTried.remove(key);
    _guesses.remove(was);
    _asked.remove(key);
    _unkeep(key);
  }

  // each text's guess, asked again on every build: kept here, so it goes
  // when the chat closes
  final Map<String, LangGuess> _guesses = {};

  // whether a message from them is offered a translation at all
  Offer? offer(String text) {
    if (text.trim().isEmpty || hub.locked || !hub.on) return null;
    if (!wordyEnough(text)) return null;
    return hub.offerOf(_guesses[text] ??= hub.guess(text), text);
  }

  // ones translated from the menu that would offer nothing by themselves:
  // short, mixed, or their own
  final Map<String, Offer> _asked = {};

  // the menu's Translate, on any message with words: what it offers by
  // itself, else its language when the guess is sure, else the language
  // most of [side] is in. null hides the row: translation is off, or the
  // message is in the language translations go into or one the person reads
  MenuAsk? menuAsk(String text, Iterable<String> side) {
    if (text.trim().isEmpty || hub.locked || !hub.on) return null;
    final now = offer(text);
    if (now != null) return MenuAsk(now.seen, now);
    final lang = _sure(text) ?? _shortLang(text, side);
    if (lang == null) return const MenuAsk(null, null);
    final base = baseLang(lang);
    if (hub.mine.contains(base)) return null;
    final o = hub.askedOffer(lang);
    // the language translations go into, not ticked as read (an app
    // language being learnt): only into another one they read
    if (base == hub.into) {
      return o != null && hub.mine.contains(o.to) ? MenuAsk(lang, o) : null;
    }
    return MenuAsk(lang, o);
  }

  // the language of [text] when there are words enough to tell
  String? _sure(String text) {
    if (!wordyEnough(text)) return null;
    final g = _guesses[text] ??= hub.guess(text);
    return g.lang.isEmpty || g.share < kForeignShare ? null : g.lang;
  }

  // a message too short to offer by itself: the chat's language when its
  // script fits it, else its own script's when that says (chinese has no
  // spaces, so 我很开心 is short however it is counted). latin alone goes by
  // its own sure guess (its letters or common words: jesteś tutaj), else by
  // the chat
  String? _shortLang(String text, Iterable<String> side) {
    final main = mainLanguage(side);
    final g = _guesses[text] ??= hub.guess(text);
    if (g.lang.isEmpty || g.share < kForeignShare) return main;
    if (_latinIn.hasMatch(text)) {
      return _otherScript.hasMatch(text) ? main : g.lang;
    }
    if (main != null && _sameScript(g.lang, main)) return main;
    return g.lang;
  }

  // the language most of [texts] are in, of those that say
  String? mainLanguage(Iterable<String> texts) {
    final counts = <String, int>{};
    for (final t in texts) {
      if (t.trim().isEmpty) continue;
      final l = _sure(t);
      if (l != null) counts[l] = (counts[l] ?? 0) + 1;
    }
    String? best;
    var most = 0;
    counts.forEach((l, n) {
      if (n > most) {
        best = l;
        most = n;
      }
    });
    return best;
  }

  // what the bubble shows a line for: the offer, or the one the menu took.
  // [offers] false for their own: only what the menu took
  Offer? offerAt(String key, String text, {bool offers = true}) {
    if (hub.locked || !hub.on) return null;
    return (offers ? offer(text) : null) ?? _asked[key];
  }

  // the language of a foreign message no pack reads yet, or null
  String? notYet(String text) {
    if (text.trim().isEmpty || hub.locked || !hub.on) return null;
    if (!wordyEnough(text)) return null;
    return hub.notYetOf(_guesses[text] ??= hub.guess(text), text);
  }

  bool shown(String key, [String? text]) =>
      of(key, text).phase == MsgPhase.shown;

  // a message that burned or was taken back: its translation and its guess
  // go now, not when the chat closes
  void forget(String key, String text) {
    _byAuto.remove(key);
    _keptOriginal.remove(key);
    _autoTried.remove(key);
    _guesses.remove(text);
    _burnt.add(key);
    _asked.remove(key);
    _source.remove(key);
    _unkeep(key);
    if (_msgs.remove(key) != null && !_gone) notifyListeners();
  }

  // ones forgotten: a translation still under way for one is not kept
  final Set<String> _burnt = {};

  void _set(String key, String source, MsgTranslation m) {
    if (_gone || _burnt.contains(key)) return;
    // one made from words edited since it was asked for is not kept
    if (_source[key] case final was? when was != source) return;
    _msgs[key] = m;
    _source[key] = source;
    notifyListeners();
  }

  // the bubble's action and the menu's: translate, or back to the original.
  // what it needs first when a pack or the library is not there
  Future<PackNeed?> toggle(String key, String text, {Offer? asked}) async {
    if (hub.locked) return null;
    _byAuto.remove(key);
    final now = of(key, text);
    if (now.phase == MsgPhase.shown) {
      _keptOriginal.add(key);
      _set(
        key,
        text,
        MsgTranslation(MsgPhase.idle, text: now.text, offer: now.offer),
      );
      return null;
    }
    if (now.phase == MsgPhase.working) return null;
    final o = offer(text) ?? asked ?? _asked[key];
    if (o == null) return null;
    // the menu's: our own bubbles show only these
    if (asked != null || offer(text) == null) _asked[key] = o;
    _keptOriginal.remove(key);
    // made before and turned back: shown again at once
    if (now.text != null && now.offer == o) {
      _set(key, text, MsgTranslation(MsgPhase.shown, text: now.text, offer: o));
      return null;
    }
    return _run(key, text, o);
  }

  // a bubble on screen in a chat that translates on its own. a pack that is
  // not there is never fetched for it, and nothing is said
  void autoFor(String key, String text) {
    if (hub.locked || _keptOriginal.contains(key)) return;
    final now = of(key, text);
    if (now.phase != MsgPhase.idle) return;
    final o = offer(text);
    if (o == null || !autoOn(o) || !_autoTried.add(key)) return;
    // made before, here or kept: shown again at once, pack or not
    if (now.text != null && now.offer == o) {
      _set(key, text, MsgTranslation(MsgPhase.shown, text: now.text, offer: o));
      _byAuto.add(key);
      return;
    }
    if (hub.missing(o).isNotEmpty) return;
    unawaited(
      _run(key, text, o, auto: true).then((_) {
        if (shown(key)) _byAuto.add(key);
      }),
    );
  }

  // auto's tries that failed, by key: a model still opening or a worker
  // that went is tried again a little later, a few times, then shows failed
  final Map<String, int> _autoFails = {};
  final Map<String, Timer> _again = {};

  // whether auto tries [key] again, and when
  bool _autoAgain(String key) {
    final n = (_autoFails[key] ?? 0) + 1;
    _autoFails[key] = n;
    if (n > kAutoTries) return false;
    _again[key]?.cancel();
    _again[key] = Timer(kAutoAgainAfter * n, () {
      _again.remove(key);
      if (_gone) return;
      _autoTried.remove(key);
      notifyListeners();
    });
    return true;
  }

  void _stopAgain() {
    for (final t in _again.values) {
      t.cancel();
    }
    _again.clear();
    _autoFails.clear();
  }

  Future<PackNeed?> _run(
    String key,
    String text,
    Offer o, {
    bool auto = false,
  }) async {
    // a lock while it runs: what it made is not kept
    final w = hub.wipes;
    bool still() => hub.wipes == w && !hub.locked;
    final block = await hub.blockFor(o);
    if (!still()) return null;
    if (block != null) return PackNeed(o, hub.missing(o), block);
    _set(key, text, MsgTranslation(MsgPhase.working, offer: o));
    try {
      final out = await hub.translate(text, o);
      if (still() && !_gone && !_burnt.contains(key)) {
        _autoFails.remove(key);
        _set(key, text, MsgTranslation(MsgPhase.shown, text: out, offer: o));
        if (_keepable(key) && _source[key] == text && hub.on) {
          final k = KeptTranslation(
            KeptTranslation.hashOf(text),
            _wayOf(o),
            out,
          );
          _kept[key] = k;
          unawaited(hub.keep(chatId, key, k, text));
        }
      }
      return null;
    } on TranslateUnavailable catch (e) {
      if (!still()) return null;
      _set(key, text, const MsgTranslation(MsgPhase.idle));
      if (auto) _autoAgain(key);
      return PackNeed(o, hub.missing(o), e.why);
    } catch (_) {
      if (!still()) return null;
      _set(
        key,
        text,
        auto && _autoAgain(key)
            ? const MsgTranslation(MsgPhase.idle)
            : MsgTranslation(MsgPhase.failed, offer: o),
      );
      return null;
    }
  }

  @override
  void dispose() {
    _gone = true;
    _stopAgain();
    _guesses.clear();
    _msgs.clear();
    _source.clear();
    _burnt.clear();
    _asked.clear();
    _kept = {};
    hub.removeListener(_hubChanged);
    super.dispose();
  }
}

// what the menu's Translate does for a message: [offer] translates it,
// else [lang] is one no model reads yet, else its language is not told
class MenuAsk {
  final String? lang;
  final Offer? offer;
  const MenuAsk(this.lang, this.offer);
}

final _latinIn = RegExp(r'\p{Script=Latin}', unicode: true);
// a letter of any script but latin
final _otherScript = RegExp(r'(?!\p{Script=Latin})\p{L}', unicode: true);

// a short guess the chat's language fits: the same one, or han alone (read
// as chinese) in a japanese chat. kana says japanese by itself
bool _sameScript(String short, String main) =>
    baseLang(short) == baseLang(main) ||
    (baseLang(short) == 'zh' && baseLang(main) == 'ja');
