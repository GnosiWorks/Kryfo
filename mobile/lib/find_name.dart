// SPDX-License-Identifier: GPL-3.0-or-later
// find by @name (0.6.4, a mockup for now): its own row on the add sheet, and
// people as you type in search with the exact @name on top. the exact one is
// a lookup of that one name, never a browse of names that are not listed
import 'dart:convert';

import 'handle_lookup.dart' show inviteFromRegistryJson, kHandleRegistry;
import 'handle_search.dart';

/// off: today's look and today's asks. on: the add sheet's own row and
/// people as you type. stays off until picked
bool findNameNew = false;

/// with [findNameNew]: under All a plain word asks for people too, not only
/// @name. off: plain words wait for the tap, as today, and People asks
bool findNameOnWords = true;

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

/// one exact lookup. no one by that name: who null, error none
Future<({PublicHandle? who, PeopleError error})> lookupExact(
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
    return (
      who: null,
      error: body.contains('status 429')
          ? PeopleError.busy
          : body.contains('tor')
          ? PeopleError.offline
          : PeopleError.unreachable,
    );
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
