// SPDX-License-Identifier: GPL-3.0-or-later
// what arrivals hand to the reactions and formatting kept beside a row
import 'package:flutter/foundation.dart' show visibleForTesting;

import '../dlog.dart';
import '../lock_state.dart' show lockState;
import '../format/format_rows.dart';
import '../format/format_spans.dart';
import '../format/format_store.dart' show formatCache;
import '../main.dart' show HaloDb;
import '../message_envelope.dart' show ReactionFrame;
import 'replay_rows.dart';
import 'replay_store.dart';

/// one big effect from a reactor in this long: held ones past it are taps,
/// so swapping held reactions never keeps the chat covered
const kBigEffectGap = Duration(seconds: 10);

// when each reactor's last big effect was owed
final _lastBig = <String, int>{};

@visibleForTesting
int Function() bigEffectClock = () => DateTime.now().millisecondsSinceEpoch;

@visibleForTesting
void forgetBigEffects() => _lastBig.clear();

var _watching = false;

bool _bigAllowed(String reactor) {
  // who reacted when is not kept behind the lock
  if (!_watching) {
    _watching = true;
    lockState.addListener(() {
      if (lockState.locked) _lastBig.clear();
    });
  }
  final now = bigEffectClock();
  final last = _lastBig[reactor];
  if (last != null &&
      now - last >= 0 &&
      now - last < kBigEffectGap.inMilliseconds) {
    return false;
  }
  if (_lastBig.length > 500) _lastBig.clear();
  _lastBig[reactor] = now;
  return true;
}

/// a reaction came in: a held one is owed one play of its effect, anything
/// else drops what [reactor] owed on that message
Future<void> oweReplay(HaloDb db, ReactionFrame r, String reactor) async {
  try {
    final big = r.big && r.emoji.isNotEmpty && _bigAllowed(reactor);
    await noteReplay(db, r.targetUid, reactor, r.emoji, big: big);
    if (big) replayStore.owe(r.targetUid, r.emoji);
  } catch (e) {
    dlog('replay: not kept (${e.runtimeType})');
  }
}

/// a message came in with formatting: kept beside its row, under its
/// sender's key [k] alone
Future<void> keepArrivedFormat(
  HaloDb db,
  FormatKey? k,
  String text,
  List<FormatSpan> spans,
) async {
  if (k == null || spans.isEmpty) return;
  try {
    await saveFormatOn(db, k, spans);
    // an open chat draws it at once, with no wait
    formatCache.arrived(
      k,
      text,
      spansWhole(normalizeSpans(spans, text.length), text),
    );
  } catch (e) {
    dlog('format: not kept (${e.runtimeType})');
  }
}
