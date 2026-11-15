// SPDX-License-Identifier: GPL-3.0-or-later
// the formatting the open chats draw, read from format_rows in batches as
// bubbles ask for it. each entry keeps the words it was read against, so an
// edit, which changes them, is never drawn with the old ranges
import 'dart:async';

import 'package:flutter/foundation.dart';

import '../lock_state.dart' show lockState;
import '../message_envelope.dart' show formatForWire;
import 'format_rows.dart';
import 'format_spans.dart';

class FormatCache extends ChangeNotifier {
  FormatCache({this.read = formatsFor});

  // the session's rows for these messages and their words. a test may put
  // its own in
  Future<Map<FormatKey, List<FormatSpan>>> Function(Map<FormatKey, String>)
  read;

  // by message and the words it was read against: two bubbles that ask with
  // other words each keep theirs, so neither makes the other ask again
  final Map<(FormatKey, String), List<FormatSpan>> _kept = {};
  final Set<(FormatKey, String)> _want = {};
  // ours as they went, by uid, for the wire
  final Map<String, (String, List<FormatSpan>)> _sent = {};
  bool _asking = false;
  bool _watching = false;
  // something that shows words waits on a read: it is told when it lands
  bool _waits = false;

  /// the ranges for the message [k] as drawn over [text], or none. a first
  /// ask reads them, and the cache tells its listeners when they are in
  List<FormatSpan> of(FormatKey? k, String text) {
    if (k == null || text.isEmpty) return const [];
    final got = _kept[(k, text)];
    if (got != null) return got;
    if (_want.add((k, text))) _ask();
    return const [];
  }

  /// whether [k] over [text] was read: until then a spoiler in it is not
  /// known, and what shows its words waits
  bool known(FormatKey? k, String text) {
    if (k == null || text.isEmpty || _kept.containsKey((k, text))) return true;
    _waits = true;
    of(k, text);
    return false;
  }

  /// [text] with the spoilers of [k] hidden (maskSpoilers), or null while
  /// they are not read yet
  String? masked(FormatKey? k, String text) =>
      known(k, text) ? maskSpoilers(text, of(k, text)) : null;

  /// what a send of ours just kept, so the bubble draws it at once
  void put(FormatKey k, String text, List<FormatSpan> spans) {
    _watch();
    _kept[(k, text)] = spans;
    _sent[k.uid] = (text, spans);
    notifyListeners();
  }

  /// the ranges of a message of ours, for the wire: only while it still has
  /// the words they were put on (an edit before it went changes them)
  List<FormatSpan>? peek(String uid, String text) {
    final s = _sent[uid];
    return s != null && s.$1 == text ? s.$2 : null;
  }

  void _ask() {
    if (_asking) return;
    _asking = true;
    _watch();
    scheduleMicrotask(() async {
      try {
        while (_want.isNotEmpty) {
          // one text per message in a batch; another waits for the next
          final batch = <FormatKey, String>{};
          for (final w in _want) {
            batch.putIfAbsent(w.$1, () => w.$2);
          }
          _want.removeWhere((w) => batch[w.$1] == w.$2);
          final got = await read(batch);
          var changed = _waits;
          _waits = false;
          for (final e in batch.entries) {
            final spans = got[e.key] ?? const <FormatSpan>[];
            _kept[(e.key, e.value)] = spans;
            if (spans.isNotEmpty) changed = true;
          }
          if (changed) notifyListeners();
        }
      } catch (_) {
      } finally {
        _asking = false;
      }
    });
  }

  // nothing read stays in memory behind the lock
  void _watch() {
    if (_watching) return;
    _watching = true;
    lockState.addListener(() {
      if (lockState.locked) clear();
    });
  }

  void clear() {
    if (_kept.isEmpty && _want.isEmpty && _sent.isEmpty) return;
    _kept.clear();
    _want.clear();
    _sent.clear();
    notifyListeners();
  }
}

final formatCache = FormatCache();

/// the wire's look-up of a message's ranges: the cache, else the row
void hookFormatWire() {
  formatForWire = (uid, text) async =>
      formatCache.peek(uid, text) ?? await formatOf(uid, text);
}

/// keeps the formatting of a message we send, in the cache and on its row
Future<void> keepSentFormat(
  String chatId,
  String chat,
  String uid,
  String text,
  List<FormatSpan> spans,
) async {
  if (spans.isEmpty) return;
  // ours: no sender, and the chat as its rows name it
  final k = (uid: uid, chat: chat, from: '');
  formatCache.put(k, text, spans);
  try {
    await saveFormat(chatId, k, spans);
  } catch (_) {}
}

@visibleForTesting
void resetFormatWire() => formatForWire = null;
