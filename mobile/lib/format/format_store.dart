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

  // the session's rows for these uids and their words
  final Future<Map<String, List<FormatSpan>>> Function(Map<String, String>)
  read;

  final Map<String, (String, List<FormatSpan>)> _kept = {};
  final Map<String, String> _want = {};
  bool _asking = false;
  bool _watching = false;

  /// the ranges for [uid] as drawn over [text], or none. a first ask reads
  /// them, and the cache tells its listeners when they are in
  List<FormatSpan> of(String? uid, String text) {
    if (uid == null || uid.isEmpty || text.isEmpty) return const [];
    final k = _kept[uid];
    if (k != null && k.$1 == text) return k.$2;
    if (k == null || k.$1 != text) {
      _want[uid] = text;
      _ask();
    }
    return const [];
  }

  /// what a send of ours just kept, so the bubble draws it at once
  void put(String uid, String text, List<FormatSpan> spans) {
    _watch();
    _kept[uid] = (text, spans);
    notifyListeners();
  }

  /// the ranges of a message of ours, for the wire
  List<FormatSpan>? peek(String uid) => _kept[uid]?.$2;

  void _ask() {
    if (_asking) return;
    _asking = true;
    _watch();
    scheduleMicrotask(() async {
      try {
        while (_want.isNotEmpty) {
          final batch = Map<String, String>.of(_want);
          _want.clear();
          final got = await read(batch);
          var changed = false;
          for (final e in batch.entries) {
            final spans = got[e.key] ?? const <FormatSpan>[];
            final had = _kept[e.key];
            _kept[e.key] = (e.value, spans);
            if (spans.isNotEmpty || (had != null && had.$2.isNotEmpty)) {
              changed = true;
            }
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
    if (_kept.isEmpty && _want.isEmpty) return;
    _kept.clear();
    _want.clear();
    notifyListeners();
  }
}

final formatCache = FormatCache();

/// the wire's look-up of a message's ranges: the cache, else the row
void hookFormatWire() {
  formatForWire = (uid) async => formatCache.peek(uid) ?? await formatOf(uid);
}

/// keeps the formatting of a message we send, in the cache and on its row
Future<void> keepSentFormat(
  String chatId,
  String uid,
  String text,
  List<FormatSpan> spans,
) async {
  if (spans.isEmpty) return;
  formatCache.put(uid, text, spans);
  try {
    await saveFormat(chatId, uid, spans);
  } catch (_) {}
}

@visibleForTesting
void resetFormatWire() => formatForWire = null;
