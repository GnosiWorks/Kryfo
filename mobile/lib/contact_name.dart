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
  final q = fold(query.trim());
  if (q.isEmpty) return true;
  if (fold(id).contains(q)) return true;
  final n = nickname?.trim();
  return n != null && n.isNotEmpty && fold(n).contains(q);
}
