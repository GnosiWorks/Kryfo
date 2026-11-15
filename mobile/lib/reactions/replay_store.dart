// SPDX-License-Identifier: GPL-3.0-or-later
// the effects owed in the open session, in memory: a chip whose effect is
// owed claims it the first time it is drawn in a chat in front, plays it,
// and it is gone for good
import 'dart:async';

import 'package:flutter/foundation.dart';

import '../dlog.dart';
import '../lock_state.dart' show lockState;
import 'replay_rows.dart';

class ReplayStore extends ChangeNotifier {
  ReplayStore({this.read = owedReplays, this.played = playedReplay});

  final Future<List<(String, String)>> Function() read;
  final Future<void> Function(String uid, String emoji) played;

  final Set<String> _owed = {};
  Future<void>? _loading;
  bool _watching = false;

  static String _key(String uid, String emoji) => '$uid|$emoji';

  /// read once per unlock: what is owed from before
  Future<void> load() => _loading ??= () async {
    _watch();
    try {
      for (final (uid, e) in await read()) {
        _owed.add(_key(uid, e));
      }
      if (_owed.isNotEmpty) notifyListeners();
    } catch (e) {
      dlog('replay: not read (${e.runtimeType})');
    }
  }();

  /// a held reaction came in: owed from now
  void owe(String uid, String emoji) {
    _watch();
    if (_owed.add(_key(uid, emoji))) notifyListeners();
  }

  bool owes(String uid, String emoji) => _owed.contains(_key(uid, emoji));

  /// true once: the caller plays it. it is owed no more, here or on disk
  bool claim(String uid, String emoji) {
    if (!_owed.remove(_key(uid, emoji))) return false;
    unawaited(
      played(uid, emoji).catchError((Object e) {
        dlog('replay: not cleared (${e.runtimeType})');
      }),
    );
    return true;
  }

  void _watch() {
    if (_watching) return;
    _watching = true;
    lockState.addListener(() {
      if (!lockState.locked) return;
      _owed.clear();
      _loading = null;
    });
  }
}

final replayStore = ReplayStore();
