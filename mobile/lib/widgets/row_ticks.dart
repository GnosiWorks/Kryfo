// SPDX-License-Identifier: GPL-3.0-or-later
// one row of a chat drawn again on its own when only it changed (a
// reaction, its ring), so a long thread is not built again for one bubble
import 'package:flutter/widgets.dart';

class RowTicks {
  final _ticks = <String, _Tick>{};

  /// what row [id] listens to
  Listenable of(String id) {
    // rows scrolled far away hold nothing: let them go now and then
    if (_ticks.length > 400) {
      _ticks.removeWhere((_, t) => !t.heard);
    }
    return _ticks.putIfAbsent(id, _Tick.new);
  }

  /// row [id] drawn again. false when no row of that id is built
  bool redraw(String id) {
    final t = _ticks[id];
    if (t == null || !t.heard) return false;
    t.bump();
    return true;
  }

  void dispose() {
    for (final t in _ticks.values) {
      t.dispose();
    }
    _ticks.clear();
  }
}

class _Tick extends ChangeNotifier {
  bool get heard => hasListeners;
  void bump() => notifyListeners();
}
