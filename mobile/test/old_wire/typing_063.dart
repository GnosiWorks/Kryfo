// SPDX-License-Identifier: GPL-3.0-or-later
// how 0.6.2 and 0.6.3 read a typing frame and a list of what a phone
// understands, kept to check what a newer phone sends. the lines of
// lib/typing.dart and lib/message_envelope.dart as they were (the same in
// both), the linked devices word aside
import 'dart:convert';

const kTypingWire = 'ty';
const kCapsWire = 'cp';

const kKnownCaps = {'ty', 'gs', 'fb', 'pp', 'pq', 'sv'};
const kCapsMost = 16;

List<String>? capsFromWire(Object? raw) {
  if (raw is! List || raw.length > kCapsMost) return null;
  if (raw.any((e) => e is! String)) return null;
  return [
    for (final e in raw)
      if (kKnownCaps.contains(e)) e as String,
  ];
}

// the frame as unwrapMessage reads it: 'ty' 1 is a typing frame, which
// shows "Typing" or nothing; every other word in it goes unread
({bool typing, String message, List<String>? caps}) unwrapTyping(
  String wrapped,
) {
  final json =
      jsonDecode(wrapped.substring('halo/1:'.length)) as Map<String, dynamic>;
  return (
    typing: json[kTypingWire] == 1,
    message: (json['m'] as String?) ?? '',
    caps: capsFromWire(json[kCapsWire]),
  );
}
