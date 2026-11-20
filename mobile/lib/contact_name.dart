// SPDX-License-Identifier: GPL-3.0-or-later
// how a person reads in a list: the name you gave them first with their
// three words under it, or the three words alone. every picker uses this
import 'text_fold.dart';

class ContactName {
  // the first line
  final String main;
  // the three words under it, null when they are already the first line
  final String? words;
  const ContactName._(this.main, this.words);
  bool get named => words != null;
}

// a blank name counts as none
ContactName contactName(String id, String? nickname) {
  final n = nickname?.trim();
  if (n == null || n.isEmpty) return ContactName._(id, null);
  return ContactName._(n, id);
}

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
