// SPDX-License-Identifier: GPL-3.0-or-later
// find someone by their public handle: one registry read turns @wren into
// the invite wren published. the request carries the handle and nothing else.
import 'dart:convert';

const kHandleRegistry = 'https://relay.kryfo.app';

final _handleRe = RegExp(r'^[a-z0-9_]{3,20}$');

// "@wren" or the page link "relay.kryfo.app/@wren". a bare "wren" is not
// enough, three words look like that too. null lets the caller try the
// text as an invite.
String? handleFromInput(String raw) {
  var s = raw.trim().toLowerCase();
  if (s.isEmpty) return null;
  for (final p in ['https://', 'http://']) {
    if (s.startsWith(p)) s = s.substring(p.length);
  }
  final host = kHandleRegistry.replaceFirst('https://', '');
  if (s.startsWith('$host/@')) s = s.substring(host.length + 1);
  if (!s.startsWith('@')) return null;
  s = s.substring(1);
  while (s.endsWith('/')) {
    s = s.substring(0, s.length - 1);
  }
  return _handleRe.hasMatch(s) ? s : null;
}

// the registry answer is {"names": {handle: pubkey}, "invite": "kryfo://..."}.
// only a kryfo invite for the handle we asked about is accepted. with
// [idOf], only one whose id is the three words of the key that claimed it.
// a v4 invite only when [v4FaceOf] reads it with every reader check and
// its face is the key that claimed the handle
String? inviteFromRegistryJson(
  String body,
  String handle, {
  String Function(String pub)? idOf,
  String? Function(String invite)? v4FaceOf,
}) {
  try {
    final j = jsonDecode(body);
    if (j is! Map) return null;
    final names = j['names'];
    if (names is! Map || !names.containsKey(handle)) return null;
    final inv = j['invite'];
    if (inv is! String || !inv.startsWith('kryfo://share')) return null;
    if (Uri.parse(inv).queryParameters['v'] == '4') {
      final pub = names[handle];
      final face = v4FaceOf?.call(inv);
      if (pub is! String || face == null || face != pub.toLowerCase()) {
        return null;
      }
      return inv;
    }
    if (idOf != null) {
      final pub = names[handle];
      final id = Uri.parse(inv).queryParameters['id'];
      if (pub is! String || id == null || idOf(pub) != id) return null;
    }
    return inv;
  } catch (_) {
    return null;
  }
}

/// what one exact registry read gave: an invite, or why there is none.
/// typed, so no caller reads it off the words of an error line
enum HandleRead { invite, nobody, busy, unreached, notHandle }

/// one exact read of [handle]: the invite, or why there is none. fetch is
/// passed in so tests can hand in a canned answer
Future<({HandleRead read, String? invite})> readHandle(
  String handle,
  Future<String> Function(String url) fetch, {
  String Function(String pub)? idOf,
  String? Function(String invite)? v4FaceOf,
}) async {
  final h = handle.toLowerCase();
  if (!_handleRe.hasMatch(h)) return (read: HandleRead.notHandle, invite: null);
  final String body;
  try {
    body = await fetch('$kHandleRegistry/.well-known/kryfo.json?name=$h');
  } catch (_) {
    return (read: HandleRead.unreached, invite: null);
  }
  if (body.startsWith('error:')) {
    // the engine's own line, never the registry's words
    final status = _statusRe.firstMatch(body)?.group(1);
    final read = status == '404'
        ? HandleRead.nobody
        : status == '429'
        ? HandleRead.busy
        : HandleRead.unreached;
    return (read: read, invite: null);
  }
  final inv = inviteFromRegistryJson(body, h, idOf: idOf, v4FaceOf: v4FaceOf);
  return inv == null
      ? (read: HandleRead.nobody, invite: null)
      : (read: HandleRead.invite, invite: inv);
}

final _statusRe = RegExp(r'\bstatus (\d{3})\b');

// the invite, or a toast line prefixed 'error: '
Future<String> resolveHandle(
  String handle,
  Future<String> Function(String url) fetch, {
  String Function(String pub)? idOf,
  String? Function(String invite)? v4FaceOf,
}) async {
  final h = handle.toLowerCase();
  final r = await readHandle(h, fetch, idOf: idOf, v4FaceOf: v4FaceOf);
  return switch (r.read) {
    HandleRead.invite => r.invite!,
    HandleRead.notHandle => 'error: that is not a handle',
    HandleRead.nobody => 'error: nobody has claimed @$h',
    HandleRead.busy => 'error: the registry is busy',
    HandleRead.unreached => "error: couldn't reach the registry",
  };
}
