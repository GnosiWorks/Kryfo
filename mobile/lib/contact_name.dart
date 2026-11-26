// SPDX-License-Identifier: GPL-3.0-or-later
// how a person reads in a list: the name you gave them first with their
// three words under it, or the three words alone. every picker uses this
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
}

/// the names rule, off by default: the name you gave them, else their
/// @name, else their three words. off, a list shows what it always did
bool namesRuleOn = const bool.fromEnvironment('KRYFO_NAMES_RULE');

/// their @name, when this phone knows it. nothing keeps one yet: the
/// mockups fill it, a later change keeps the one an add by @name found
String? Function(String id)? contactHandleOf;

final _handleShape = RegExp(r'^[a-z0-9_]{3,20}$');

/// [id]'s @name under the rule, null when off or unknown
String? handleFor(String id) {
  if (!namesRuleOn) return null;
  final h = contactHandleOf?.call(id);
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

/// the first line a row shows: today's nickname-or-words with the rule off
String shownName(String id, String? nickname) =>
    namesRuleOn ? contactName(id, nickname).main : (nickname ?? id);

// a search hits the name you gave them or their three words
bool contactMatches(String query, String id, String? nickname) {
  if (fold(query.trim()).isEmpty) return true;
  if (nameMatches(query, id)) return true;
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
