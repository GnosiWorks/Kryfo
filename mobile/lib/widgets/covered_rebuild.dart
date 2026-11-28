// SPDX-License-Identifier: GPL-3.0-or-later
// the chat list rebuilds whole on every change to the app. under an open
// chat nobody sees it, so there it waits for a moment with nothing moving
// instead of taking a frame from the chat's own motion
import 'package:flutter/scheduler.dart';

class CoveredRebuild {
  CoveredRebuild({required this.covered, required this.rebuild});

  /// another page lies over this one
  final bool Function() covered;
  final VoidCallback rebuild;

  bool _owed = false;
  bool _gone = false;

  /// a change: drawn now when in sight, once things are still when covered
  void changed() {
    if (_gone) return;
    if (!covered()) {
      _owed = false;
      rebuild();
      return;
    }
    if (_owed) return;
    _owed = true;
    _afterFrame();
  }

  // looked at after each frame: once no animation asks for the next one.
  // a frame is asked for so a still screen looks at once
  void _afterFrame() {
    final b = SchedulerBinding.instance;
    b.addPostFrameCallback((_) {
      if (_gone || !_owed) return;
      if (b.transientCallbackCount > 0) {
        _afterFrame();
        return;
      }
      _owed = false;
      rebuild();
    });
    b.ensureVisualUpdate();
  }

  void dispose() => _gone = true;
}
