// SPDX-License-Identifier: GPL-3.0-or-later
// light cover traffic: the engine sends now and then a dummy to one of this
// phone's own mailboxes while it is connected anyway (engine/cover.go). the
// app only says when that may be. nothing of it ever reaches the app: no
// row, no notification, no count, nothing for a linked computer.
//
// always-on only: check-ins are too short to matter, and in the helper and
// google modes the relay knocks for every wrap an address registered with
// it gets, so a dummy would wake the phone. registrations left from such a
// mode count too, until their forgets went out. a linked computer has no
// pair of its own to send one on. the engine checks the route at every
// draw: private, our stores only, the route up.

import 'delivery_mode.dart';

/// whether the engine may send cover now
bool coverWanted({
  required DeliveryMode mode,
  required bool linked,
  required bool forgetsLeft,
}) => mode == DeliveryMode.always && !linked && !forgetsLeft;
