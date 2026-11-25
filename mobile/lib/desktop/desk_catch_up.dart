// SPDX-License-Identifier: GPL-3.0-or-later
// a computer opening takes in what came while it was off, quietly: no
// toast or banner per message. once it has caught up, one toast says how
// many are new and in how many chats. what was read on the phone meanwhile
// is not counted, nor a chat read here, nor a message taken back
import 'dart:async';
import 'dart:math' show min;

import 'package:flutter/foundation.dart' show visibleForTesting;

import '../dlog.dart';

/// the longest a start holds its toasts back
const kCatchUpMost = Duration(minutes: 3);

/// what is held for one chat: its database and the messages that came
class _Held {
  _Held(this.on);
  final Object on;
  final Set<String> uids = {};
}

class DeskCatchUp {
  DeskCatchUp({
    required this.unreadOf,
    required this.show,
    this.most = kCatchUpMost,
  });

  /// how many of a chat's messages are still unread, as its row says
  final Future<int> Function(Object on, String chat) unreadOf;

  /// the one toast: messages, chats
  final Future<void> Function(int messages, int chats) show;
  final Duration most;

  bool _holding = false;
  final _held = <String, _Held>{};

  /// toasts and banners wait while this is true
  bool get holding => _holding;

  /// from now until [run]'s wait is over, nothing pops up
  void begin() {
    _holding = true;
    _held.clear();
  }

  /// a message that would have rung: kept for the count instead. false
  /// once caught up, and the message rings as any does
  bool hold(String chat, Object on, String? msgUid) {
    if (!_holding) return false;
    final h = _held.putIfAbsent(chat, () => _Held(on));
    // one with no uid still counts as one
    h.uids.add(msgUid ?? 'n${h.uids.length}');
    return true;
  }

  /// the chat was read, here or on the phone
  void read(String chat) => _held.remove(chat);

  /// a message taken back, or gone with its chat
  void gone(String msgUid) {
    for (final h in _held.values) {
      h.uids.remove(msgUid);
    }
  }

  /// waits for [caughtUp], [most] at the longest, then says the one line
  Future<void> run(Future<void> Function() caughtUp) async {
    try {
      await caughtUp().timeout(most);
    } on TimeoutException {
      dlog('catch up: not done in time');
    } catch (e) {
      dlog('catch up: ${e.runtimeType}');
    }
    await end();
  }

  /// the toasts go on as usual, and the count is said once
  @visibleForTesting
  Future<void> end() async {
    if (!_holding) return;
    _holding = false;
    final held = Map.of(_held);
    _held.clear();
    var messages = 0;
    var chats = 0;
    for (final e in held.entries) {
      if (e.value.uids.isEmpty) continue;
      int unread;
      try {
        unread = await unreadOf(e.value.on, e.key);
      } catch (e) {
        dlog('catch up: unread not read (${e.runtimeType})');
        continue;
      }
      // read on the phone or here: the row says none. older ones still
      // unread are not new
      final n = min(unread, e.value.uids.length);
      if (n <= 0) continue;
      messages += n;
      chats++;
    }
    if (messages == 0) return;
    try {
      await show(messages, chats);
    } catch (e) {
      dlog('catch up: not shown (${e.runtimeType})');
    }
  }
}
