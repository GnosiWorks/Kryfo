// SPDX-License-Identifier: GPL-3.0-or-later
// AppState: the contact and group lists home shows

part of '../main.dart';

// a run of arrivals (a relay batch, an onion drain) rebuilds home once at
// its start, at most every [_HomeBatch.every] after, and once at its end:
// not once per message. open chats still hear of each one
final Object _homeBatchKey = Object();

class _HomeBatch {
  static const every = Duration(milliseconds: 400);
  bool contacts = false;
  bool groups = false;
  final Stopwatch contactsAt = Stopwatch();
  final Stopwatch groupsAt = Stopwatch();
  static bool due(Stopwatch w) => !w.isRunning || w.elapsed >= every;
}

extension AppStateRefresh on AppState {
  // [body] with home's refreshes gathered (see _homeBatchKey)
  Future<T> _homeOnce<T>(Future<T> Function() body) async {
    if (Zone.current[_homeBatchKey] != null) return body();
    final b = _HomeBatch();
    try {
      return await runZoned(body, zoneValues: {_homeBatchKey: b});
    } finally {
      // a list that will not read leaves what the batch kept as it is
      try {
        if (b.contacts) await _refreshContactsNow();
        if (b.groups) await _refreshGroupsNow();
      } catch (e) {
        dlog('home: not rebuilt after the batch (${e.runtimeType})');
      }
    }
  }

  // inside a batch: true when this one is left for later
  bool _homeLater(_HomeBatch? b, {required bool groups}) {
    if (b == null) return false;
    final w = groups ? b.groupsAt : b.contactsAt;
    if (_HomeBatch.due(w)) {
      w
        ..reset()
        ..start();
      // the trailing one covers what comes after this
      if (groups) {
        b.groups = false;
      } else {
        b.contacts = false;
      }
      return false;
    }
    if (groups) {
      b.groups = true;
    } else {
      b.contacts = true;
    }
    // an open chat follows its rows on each notify
    notifyListeners();
    return true;
  }

  Future<void> refreshContacts() async {
    final b = Zone.current[_homeBatchKey] as _HomeBatch?;
    if (_homeLater(b, groups: false)) return;
    await _refreshContactsNow();
  }

  Future<void> _refreshContactsNow() async {
    final s = session;
    final (list, pending, dev) = await _contactsOf(s);
    final asked = await _requestHandlesOf(s);
    final waiting = _devModeIn(s) ? await s.support.waiting() : null;
    // a session swapped while this read keeps what it was given
    if (!identical(s, _session)) return;
    _photosFollow(s);
    contacts = list;
    contactHandles = {
      ...asked,
      for (final c in list)
        if (c.handle != null) c.haloId: c.handle!,
    };
    pendingCount = pending;
    devRow = dev;
    if (waiting != null) supportWaiting = waiting;
    notifyListeners();
    _ownPassSoon();
  }

  // developer mode as a session has it: his own phone, never its decoy
  bool _devModeIn(Session s) =>
      (_devIdentity || devInboxHere) && !s.container.quiet;

  // how a row says its last message, and when it was sent
  (String?, DateTime?) _lastLine(Map<String, Object?>? last) {
    if (last == null) return (null, null);
    final dir = last['direction'] as String?;
    final (body, at) = _lastBody(last);
    return (
      body == null ? null : (dir == 'out' ? l10n.appYou(body) : body),
      at,
    );
  }

  // what the last message was, in a row's words, and when
  (String?, DateTime?) _lastBody(Map<String, Object?> last) {
    final text = (last['plaintext'] as String?) ?? '';
    final media = last['media_path'] as String?;
    final fileName = last['file_name'] as String?;
    String body;
    // a timed message not read yet says only that it is one: its words show
    // in the chat, where reading them starts its clock
    if (burnWaitsRow(last)) {
      body = l10n.timedMessageLabel;
    } else if (last['sticker'] != null) {
      // a sticker's text is its emoji; the row says what it is
      body = l10n.stickerLabel;
    } else if (last['poll'] != null) {
      body = l10n.pollPreview(text);
    } else if (text.isNotEmpty) {
      body = text;
    } else if (isVoiceName(fileName)) {
      body = l10n.appVoiceMessage2;
    } else if (fileName != null) {
      body = mediaWordOf(fileName);
    } else if (media != null) {
      body = l10n.appPhoto;
    } else {
      body = '';
    }
    final at = last['written_at'] ?? last['sent_at'];
    return (
      body.isEmpty ? null : body,
      at is! num ? null : DateTime.fromMillisecondsSinceEpoch(at.toInt()),
    );
  }

  // the checked @names of requests, for their chat's header: a request is
  // not in the contacts list
  Future<Map<String, String>> _requestHandlesOf(Session s) async {
    try {
      return {...await _memberHandlesOf(s), ...await s.requestHandles()};
    } catch (e) {
      dlog('request names: not read (${e.runtimeType})');
      return const {};
    }
  }

  // the checked @names of group members who are no contact
  // (state_names.dart)
  Future<Map<String, String>> _memberHandlesOf(Session s) async {
    try {
      return await s.primary.memberHandles();
    } catch (e) {
      dlog('member names: not read (${e.runtimeType})');
      return const {};
    }
  }

  Future<(List<ContactPreview>, int, DevRow?)> _contactsOf(Session s) async {
    final rows = await s.contacts();
    final lasts = await s.lastMessages();
    // an answered support chat stays in support: out of this list, the
    // pickers and the introductions
    final apart = _devModeIn(s) ? await s.support.ids() : const <String>{};
    final list = <ContactPreview>[];
    final devRows = <String, Map<String, Object?>>{};
    for (final r in rows) {
      final haloId = r['halo_id'] as String;
      if (apart.contains(haloId)) continue;
      // the developer chat has a row of its own: kept out of this list, it
      // stays out of every picker, count and loop that reads it
      if (isDevChat(haloId)) {
        devRows[haloId] = r;
        continue;
      }
      final shots = ChatShots.ofRow(r, quiet: s.container.quiet).blocking;
      final (line, sent) = _lastLine(lasts[haloId]);
      // a chat that blocks screenshots shows none of itself in the list
      final preview = shots && line != null
          ? l10n.notificationsNewMessage
          : line;
      // default to the contact's last_seen; a real message overrides it.
      final when =
          sent ?? DateTime.fromMillisecondsSinceEpoch(r['last_seen'] as int);
      list.add(
        ContactPreview(
          haloId: haloId,
          nickname: r['nickname'] as String?,
          handle: r['handle'] as String?,
          avatarSeed: haloId,
          avatar: (r['avatar'] as num?)?.toInt(),
          preview: preview,
          when: when,
          blocked: (r['blocked'] as int? ?? 0) == 1,
          archived: (r['archived'] as int? ?? 0) == 1,
          muted: (r['muted'] as int? ?? 0) == 1,
          verified: (r['verified'] as int? ?? 0) == 1,
          unread: (r['unread'] as int? ?? 0),
          pinned: (r['pinned'] as int? ?? 0) == 1,
          supporterBadge: r['supporter_badge'] as String?,
          hidden: s.isHidden(haloId),
          shotsBlocking: shots,
        ),
      );
    }
    // most-recent conversation floats to the top
    list.sort((a, b) {
      if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
      return (b.when ?? DateTime(0)).compareTo(a.when ?? DateTime(0));
    });
    return (
      list,
      await s.pendingRequestCount(),
      await _devRowOf(s, devRows, lasts),
    );
  }

  // the session's own row, never a vault's. a row that will not read is no
  // row: home still shows everything else
  Future<DevRow?> _devRowOf(
    Session s,
    Map<String, Map<String, Object?>> rows,
    Map<String, Map<String, Object?>> lasts,
  ) async {
    // going: off home now, though its rows go only once the take-back ends
    if (devGoing != null && !s.container.quiet) return null;
    try {
      final r = await s.devChat.load();
      final id = r?.chatId;
      final (preview, sent) = _lastLine(id == null ? null : lasts[id]);
      return devRowOf(
        r,
        contact: id == null ? null : rows[id],
        preview: preview,
        when: sent,
        // the developer's own phone has none. its decoy does
        devMode: _devModeIn(s),
      );
    } catch (e) {
      dlog('dev row: $e');
      return null;
    }
  }

  // ---- groups ----

  Future<void> refreshGroups() async {
    final b = Zone.current[_homeBatchKey] as _HomeBatch?;
    if (_homeLater(b, groups: true)) return;
    await _refreshGroupsNow();
  }

  Future<void> _refreshGroupsNow() async {
    final s = session;
    final list = await _groupsOf(s);
    if (!identical(s, _session)) return;
    groups = list;
    notifyListeners();
    _ownPassSoon();
  }

  Future<List<GroupPreview>> _groupsOf(Session s) async {
    final rows = await s.loadGroups();
    // last lines that will not read are no lines: home still shows the groups
    Map<String, Map<String, Object?>> lasts;
    try {
      lasts = await s.lastGroupMessages();
    } catch (e) {
      dlog('group lines: $e');
      lasts = const {};
    }
    final list = <GroupPreview>[];
    for (final r in rows) {
      final gid = r['group_id'] as String;
      if (_leavingRooms.contains(gid)) continue;
      // an ended group counts no one: its members are kept for its end
      final members = groupEndOf(r) != null
          ? const <String>[]
          : await s.getGroupMembers(gid);
      final shots = GroupShots.ofRow(r, quiet: s.container.quiet);
      final last = lasts[gid];
      var (body, at) = last == null ? (null, null) : _lastBody(last);
      // a group that blocks screenshots shows none of itself in the list:
      // a new message while unread, then only that there was one
      if (shots.blocking && body != null) {
        body = (r['unread'] as int? ?? 0) > 0
            ? l10n.notificationsNewMessage
            : l10n.homeGroupShotsLine;
      }
      final from = last == null || last['direction'] == 'out'
          ? null
          : last['peer_id'] as String?;
      list.add(
        GroupPreview(
          groupId: gid,
          name: r['name'] as String,
          memberCount: members.length,
          isAdmin: (r['is_admin'] as int? ?? 0) == 1,
          createdAt: DateTime.fromMillisecondsSinceEpoch(
            r['created_at'] as int,
          ),
          unread: (r['unread'] as int? ?? 0),
          mentioned: (r['mentioned'] as int? ?? 0) == 1,
          expiresAt: r['expires_at'] as int?,
          joiningAt: r['joining_at'] as int?,
          hidden: s.isHidden(gid),
          endedBy: groupEndOf(r)?.by,
          shotsBlocking: shots.blocking,
          shotsForAll: shots.forAll,
          lastBody: body,
          lastOut:
              !shots.blocking && last != null && last['direction'] == 'out',
          lastFrom: shots.blocking ? null : from,
          lastAt: at,
        ),
      );
    }
    return list;
  }

  // the tier to advertise to contacts, or null when sharing is off.
  Future<String?> sharedBadge() async {
    if (!await loadShareBadge()) return null;
    final t = await loadSupporterTier();
    if (t == SupporterTier.none) return null;
    return t.name;
  }
}
