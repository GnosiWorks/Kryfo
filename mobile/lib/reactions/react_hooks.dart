// SPDX-License-Identifier: GPL-3.0-or-later
// what arrivals hand to the reactions and formatting kept beside a row
import '../dlog.dart';
import '../format/format_rows.dart';
import '../format/format_spans.dart';
import '../main.dart' show HaloDb;
import '../message_envelope.dart' show ReactionFrame;
import 'replay_rows.dart';
import 'replay_store.dart';

/// a reaction came in: a held one is owed one play of its effect, anything
/// else drops what [reactor] owed on that message
Future<void> oweReplay(HaloDb db, ReactionFrame r, String reactor) async {
  try {
    await noteReplay(db, r.targetUid, reactor, r.emoji, big: r.big);
    if (r.big && r.emoji.isNotEmpty) replayStore.owe(r.targetUid, r.emoji);
  } catch (e) {
    dlog('replay: not kept (${e.runtimeType})');
  }
}

/// a message came in with formatting: kept beside its row, under its
/// sender's key [k] alone
Future<void> keepArrivedFormat(
  HaloDb db,
  FormatKey? k,
  List<FormatSpan> spans,
) async {
  if (k == null || spans.isEmpty) return;
  try {
    await saveFormatOn(db, k, spans);
  } catch (e) {
    dlog('format: not kept (${e.runtimeType})');
  }
}
