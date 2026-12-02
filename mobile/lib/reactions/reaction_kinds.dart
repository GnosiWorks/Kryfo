// SPDX-License-Identifier: GPL-3.0-or-later
// the reactions the bar offers, which of them have a big effect, their
// colours and what a screen reader calls them
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../message_envelope.dart' show kFokia;
import '../theme.dart';
import 'fokia_face.dart';

export '../message_envelope.dart' show kFokia;

/// the bar's reactions, in its order. fokia is the seventh
const kReactions = ['❤️', '👍', '😂', '😮', '😢', '🔥', kFokia];

/// held, these play one big effect across the chat. the rest act as a tap
const kBigReactions = {'❤️', '🔥', '😂', kFokia};

bool isBigReaction(String e) => kBigReactions.contains(e);

// the burst's colour on dark and on light
const _dark = {
  '❤️': Color(0xFFF472B6),
  '👍': Color(0xFFF59E0B),
  '😂': Color(0xFFFBBF24),
  '😮': Color(0xFFFBBF24),
  '😢': Color(0xFF60A5FA),
  '🔥': Color(0xFFFB923C),
  kFokia: Color(0xFFF3A52C),
};
const _light = {
  '❤️': Color(0xFFC93D80),
  '👍': Color(0xFFA55F06),
  '😂': Color(0xFFC2770A),
  '😮': Color(0xFFC2770A),
  '😢': Color(0xFF1B4FB0),
  '🔥': Color(0xFFD9530F),
  kFokia: Color(0xFFA55F06),
};

/// a reaction's own colour, amber for one not in the bar
Color reactionColour(String e) =>
    (HaloColors.isLight ? _light : _dark)[e] ?? HaloColors.amber;

/// what a screen reader says for a reaction
String reactionName(String e) => switch (e) {
  '❤️' => l10n.reactHeart,
  '👍' => l10n.reactThumbsUp,
  '😂' => l10n.reactLaughing,
  '😮' => l10n.reactSurprised,
  '😢' => l10n.reactSad,
  '🔥' => l10n.reactFire,
  kFokia => l10n.reactFokia,
  _ => e,
};

/// a reaction drawn [size] tall: fokia as her own face, any other as its
/// emoji
class ReactionGlyph extends StatelessWidget {
  final String emoji;
  final double size;
  // fokia's blink and bounce, 0 to 1 over one tap pop
  final Animation<double>? bounce;
  const ReactionGlyph(this.emoji, {super.key, required this.size, this.bounce});

  @override
  Widget build(BuildContext context) {
    if (emoji == kFokia) {
      return FokiaFace(size: size * 1.1, bounce: bounce);
    }
    return SizedBox(
      width: size * 1.2,
      height: size * 1.2,
      child: Center(
        child: Text(
          emoji,
          textScaler: TextScaler.noScaling,
          style: TextStyle(fontSize: size, height: 1),
        ),
      ),
    );
  }
}
