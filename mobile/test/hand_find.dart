// SPDX-License-Identifier: GPL-3.0-or-later
// finds a hand-drawn icon the way find.byIcon finds a material one
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/widgets/hand_icons.dart';

Finder findHand(HandGlyph g) =>
    find.byWidgetPredicate((w) => w is HandIcon && identical(w.glyph, g));
