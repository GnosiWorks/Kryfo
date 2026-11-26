// SPDX-License-Identifier: GPL-3.0-or-later
// find by @name: its own row on the add sheet, and people in search once the
// typing rests, the exact @name on top. the exact one is a lookup of that one
// name, never a browse of names that are not listed. it goes in the search's
// body; a registry that does not answer it yet is asked the old way, by url
import 'dart:convert';

import 'handle_lookup.dart' show inviteFromRegistryJson, kHandleRegistry;
import 'handle_search.dart';

/// the pause after the last key before anything is asked
const kFindNameWait = Duration(milliseconds: 400);

final _nameRe = RegExp(r'^[a-z0-9_]{3,20}$');

/// the one name an exact lookup asks for, or null when the text can't be one
String? exactName(String raw) {
  var s = raw.trim().toLowerCase();
  if (s.startsWith('@')) s = s.substring(1);
  return _nameRe.hasMatch(s) ? s : null;
}

/// typed toward a name but not long enough to ask yet
bool tooShortToAsk(String raw) {
  var s = raw.trim();
  if (s.startsWith('@')) s = s.substring(1);
  return s.isNotEmpty && peopleQuery(raw) == null && s.runes.length < 3;
}

/// the key's first eight, as the registry's own page shows them
String keyPrint(String pub) {
  final p = pub.toUpperCase();
  return p.length < 8 ? '' : '${p.substring(0, 4)} ${p.substring(4, 8)}';
}

/// the registry's exact answer as a person: the name and the key's print,
/// only when the invite behind it is the claimer's own
PublicHandle? exactFromRegistryJson(
  String body,
  String name, {
  String Function(String pub)? idOf,
  String? Function(String invite)? v4FaceOf,
}) {
  final inv = inviteFromRegistryJson(
    body,
    name,
    idOf: idOf,
    v4FaceOf: v4FaceOf,
  );
  if (inv == null) return null;
  try {
    final pub = (jsonDecode(body) as Map)['names'][name];
    return PublicHandle(handle: name, fp: pub is String ? keyPrint(pub) : '');
  } catch (_) {
    return null;
  }
}

/// a registry card as a person, or null when it is not a card for [name]
PublicHandle? cardOf(Object? e, String name) {
  if (e is! Map || e['handle'] != name || !_nameRe.hasMatch(name)) return null;
  final cards = parsePeople(
    jsonEncode({
      'results': [e],
    }),
  );
  return cards.isEmpty ? null : cards.first;
}

/// the exact part of a search answer: answered false when the registry
/// does not know the field yet
({bool answered, PublicHandle? who}) exactOf(String body, String name) {
  try {
    final j = jsonDecode(body);
    if (j is! Map || !j.containsKey('exact')) {
      return (answered: false, who: null);
    }
    return (answered: true, who: cardOf(j['exact'], name));
  } catch (_) {
    return (answered: false, who: null);
  }
}

PeopleError _errorOf(String body) => body.contains('status 429')
    ? PeopleError.busy
    : body.contains('tor')
    ? PeopleError.offline
    : PeopleError.unreachable;

/// one exact lookup, in the search's body. a registry that refuses the field
/// (status 400) is asked by url instead. no one by that name: who null
Future<({PublicHandle? who, PeopleError error})> lookupExact(
  String name, {
  required Future<String> Function(String url, String body) post,
  required Future<String> Function(String url) fetch,
  String Function(String pub)? idOf,
  String? Function(String invite)? v4FaceOf,
}) async {
  final h = exactName(name);
  if (h == null) return (who: null, error: PeopleError.none);
  final String body;
  try {
    body = await post(
      '$kHandleRegistry/handle/search',
      jsonEncode({'exact': h}),
    );
  } catch (_) {
    return (who: null, error: PeopleError.unreachable);
  }
  if (body.startsWith('error:') && !body.contains('status 400')) {
    return (who: null, error: _errorOf(body));
  }
  final e = body.startsWith('error:')
      ? (answered: false, who: null)
      : exactOf(body, h);
  if (e.answered) return (who: e.who, error: PeopleError.none);
  return exactByUrl(h, fetch, idOf: idOf, v4FaceOf: v4FaceOf);
}

/// the old exact lookup, by url: for a registry without the exact field
Future<({PublicHandle? who, PeopleError error})> exactByUrl(
  String name,
  Future<String> Function(String url) fetch, {
  String Function(String pub)? idOf,
  String? Function(String invite)? v4FaceOf,
}) async {
  final h = exactName(name);
  if (h == null) return (who: null, error: PeopleError.none);
  final String body;
  try {
    body = await fetch('$kHandleRegistry/.well-known/kryfo.json?name=$h');
  } catch (_) {
    return (who: null, error: PeopleError.unreachable);
  }
  if (body.startsWith('error:')) {
    if (body.contains('status 404')) {
      return (who: null, error: PeopleError.none);
    }
    return (who: null, error: _errorOf(body));
  }
  return (
    who: exactFromRegistryJson(body, h, idOf: idOf, v4FaceOf: v4FaceOf),
    error: PeopleError.none,
  );
}

/// the exact one first, then the listed ones without it again. a listed
/// exact one keeps its name and bio
List<PublicHandle> exactFirst(PublicHandle? exact, List<PublicHandle> listed) {
  if (exact == null) return listed;
  final same = listed.where((p) => p.handle == exact.handle);
  return [
    same.isEmpty ? exact : same.first,
    for (final p in listed)
      if (p.handle != exact.handle) p,
  ];
}
