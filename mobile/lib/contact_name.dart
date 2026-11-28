// SPDX-License-Identifier: GPL-3.0-or-later
// how a person reads in a list: the name you gave them, else their @name,
// else their three words, with the words under a name. every list uses this
import 'package:flutter/foundation.dart' show visibleForTesting;

import 'text_fold.dart';

class ContactName {
  // the first line
  final String main;
  // the three words under it, null when they are already the first line
  final String? words;
  // their @name without the @, when the names rule knows one
  final String? handle;
  const ContactName._(this.main, this.words, [this.handle]);
  bool get named => words != null;

  /// the line a list shows under a name you gave: their @name, else their
  /// words. none under an @name: the words show in contact info only
  String? get under => !named || main == '@$handle'
      ? null
      : handle != null
      ? '@$handle'
      : words;
}

/// the @names this session's contacts were added by, by id. refreshContacts
/// fills it from the rows; a decoy has its own rows and so its own names
Map<String, String> contactHandles = const {};

/// a stand-in for [contactHandles] in tests
@visibleForTesting
String? Function(String id)? contactHandleOf;

final _handleShape = RegExp(r'^[a-z0-9_]{3,20}$');

/// [id]'s @name without the @, null when none was kept
String? handleFor(String id) {
  final h = contactHandleOf != null ? contactHandleOf!(id) : contactHandles[id];
  return h != null && _handleShape.hasMatch(h) ? h : null;
}

// a blank name counts as none
ContactName contactName(String id, String? nickname) {
  final h = handleFor(id);
  final n = nickname?.trim();
  if (n == null || n.isEmpty) {
    return h == null ? ContactName._(id, null) : ContactName._('@$h', id, h);
  }
  return ContactName._(n, id, h);
}

/// the first line a row shows: the name you gave them, else their @name,
/// else their three words. never for a place that proves who someone is:
/// those keep [nickname] or the words
String shownName(String id, String? nickname) => contactName(id, nickname).main;

// a search hits the name you gave them or their three words
bool contactMatches(String query, String id, String? nickname) {
  if (fold(query.trim()).isEmpty) return true;
  if (nameMatches(query, id)) return true;
  final h = handleFor(id);
  if (h != null && nameMatches(query.trim().replaceFirst('@', ''), h)) {
    return true;
  }
  final n = nickname?.trim();
  return n != null && n.isNotEmpty && nameMatches(query, n);
}

// spaces, dashes and other punctuation between the words
final _gaps = RegExp(r'[\s\p{P}\p{Z}]+', unicode: true);

// a name holds what was typed with or without the gaps between its words,
// or every word typed starts one of its words: "storm owl", "stormowl",
// "owl fli" and "storm-owl" all find storm-owl-flint
bool nameMatches(String query, String name) {
  final q = fold(query.trim());
  if (q.isEmpty) return false;
  final h = fold(name);
  if (h.contains(q)) return true;
  final bare = q.replaceAll(_gaps, '');
  if (bare.isEmpty) return false;
  if (h.replaceAll(_gaps, '').contains(bare)) return true;
  final words = h.split(_gaps);
  final terms = q.split(_gaps).where((w) => w.isNotEmpty);
  return terms.every((t) => words.any((w) => w.startsWith(t)));
}
