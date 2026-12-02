// SPDX-License-Identifier: GPL-3.0-or-later
// AppState: a group's photo, set by its admin, and how it reaches each
// member (group_photo.dart)

part of '../main.dart';

// when the admin last answered each member's ask, per app
final _photoAnswers = Expando<Map<String, int>>();

/// the clock the asks and answers read, for tests
@visibleForTesting
int Function() groupPhotoNow = () => DateTime.now().millisecondsSinceEpoch;

extension AppStateGroupPhotos on AppState {
  Map<String, int> get _answeredAt => _photoAnswers[this] ??= {};

  // a group's screenshot block moved: its photo shows or goes
  Future<void> _groupPhotoShotsMoved() => reloadPhotos().catchError((Object e) {
    dlog('photo: book not read (${e.runtimeType})');
  });

  /// [picked] as the group's photo, or none when null. the admin's alone,
  /// in a group that runs and is no room. kept only when it reads clean as
  /// a member's phone would take it in. in a decoy it stays on this phone
  Future<bool> setGroupPhoto(String groupId, Uint8List? picked) async {
    if (linkedRole) return false;
    final d = session.groupDb(groupId);
    final row = await d.getGroup(groupId);
    final members = await d.getGroupMembers(groupId);
    if (!mayGroupPhoto(row, sessionId, members)) return false;
    Uint8List? fit;
    if (picked != null) {
      fit = await photoTakeInOffUi(picked);
      if (fit == null) return false;
    }
    final held = await d.groupPhotoOf(groupId);
    // nothing to take back
    if (fit == null && held.photo == null) return true;
    // a version past tomorrow came from a clock that ran ahead: members
    // refuse it, and everything stamped above it, until that day. so the
    // next one goes under today's minute
    final now = groupPhotoNow();
    final was = held.ver > now + kPhotoAheadMost.inMilliseconds ? 0 : held.ver;
    final ver = photoStamp(was, now);
    if (!await d.putGroupPhoto(groupId, ver, fit)) return false;
    // the quiet line in the chat, on this phone only: nothing on the wire
    await d.putGroupPhotoLine(
      groupId,
      at: groupPhotoNow(),
      mine: true,
      removed: fit == null,
    );
    await reloadPhotos();
    _bumpChatRev('group:$groupId');
    notifyListeners();
    // a quiet session keeps it on this phone: nothing leaves
    if (d.container.quiet || sessionQuiet) return true;
    await _queueGroupPhoto(d, groupId);
    return true;
  }

  // the photo, or its take-back, into the lanes of [to] or every other
  // member. one known to run an app without it gets none unless it asked.
  // what an older photo still had waiting there goes first
  Future<void> _queueGroupPhoto(
    HaloDb d,
    String groupId, {
    List<String>? to,
    bool asked = false,
  }) async {
    try {
      final held = await d.groupPhotoOf(groupId);
      if (held.ver == 0) return;
      final members = await d.getGroupMembers(groupId);
      final caps = await d.capsOfPeople(members);
      final targets = [
        for (final m in await _othersIn(d, groupId, to ?? members))
          if (members.contains(m) && (asked || groupPhotoGoesTo(caps, m))) m,
      ];
      if (targets.isEmpty) return;
      await d.dropQueuedGroupPhoto(groupId, members: targets);
      final photo = held.photo;
      final frames = photo == null
          ? [GroupPhotoFrame.drop(held.ver)]
          : groupPhotoSlices(photo, held.ver);
      final now = DateTime.now().millisecondsSinceEpoch;
      for (final f in frames) {
        await d.queueGroupCtl(
          groupId,
          targets,
          GroupControl(type: kGroupPhotoCtl, photo: f),
          now: now,
        );
      }
      if (!haloWiping && !everydayHeld) unawaited(_drainGroupCtl());
    } catch (e) {
      dlog('group photo: not queued (${e.runtimeType})');
    }
  }

  // a slice as it goes: its bytes read now from the photo the group shows.
  // null when a newer photo or take-back replaced it, and it goes nowhere
  Future<GroupControl?> _groupPhotoFilled(
    HaloDb d,
    String groupId,
    GroupControl gc,
  ) async {
    final f = gc.photo;
    if (f == null) return null;
    final held = await d.groupPhotoOf(groupId);
    if (held.ver != f.version) return null;
    final photo = held.photo;
    if (f.drop) return photo == null ? gc : null;
    if (photo == null || groupPhotoHash(photo) != f.hash) return null;
    final b = groupPhotoSliceOf(photo, f.index);
    if (b == null) return null;
    return GroupControl(type: kGroupPhotoCtl, photo: f.withBytes(b));
  }

  /// the version the admin's group messages carry: none for a room, a
  /// group of someone else's, or one that never had a photo
  Future<int?> _groupPhotoVerOnWire(HaloDb d, String groupId) async {
    try {
      final row = await d.getGroup(groupId);
      if (row == null || row['room_pub'] != null) return null;
      final v = (await d.groupPhotoOf(groupId)).ver;
      return v > 0 ? v : null;
    } catch (e) {
      dlog('group photo: version not read (${e.runtimeType})');
      return null;
    }
  }

  // a slice or the take-back from [sender]: kept from the admin on record
  // who is still in the group, and only when the slices join to the hash
  // they all carry and read clean. a decoy takes none in
  Future<void> _takeGroupPhoto(
    String groupId,
    String sender,
    GroupPhotoFrame f,
    HaloDb db,
  ) async {
    if (db.container.quiet) return;
    try {
      final row = await db.getGroup(groupId);
      final members = await db.getGroupMembers(groupId);
      if (!groupPhotoFrom(sender, row, members)) return;
      bool moved;
      if (f.drop) {
        moved = await db.takeGroupPhotoDrop(groupId, f.version);
      } else {
        final whole = await db.takeGroupPhotoSlice(groupId, f);
        if (whole == null) return;
        final fit = groupPhotoHash(whole) == f.hash
            ? await photoTakeInOffUi(whole)
            : null;
        if (fit == null) dlog('group photo: one did not read clean');
        moved = await db.takeGroupPhotoWhole(groupId, f.version, fit);
      }
      if (!moved) return;
      // the line in the chat: a take-back of one shown, or a new photo
      // made while this phone was in the group (a new member's first one,
      // older than its place there, is the group's and says nothing). one
      // missed and asked for later says so too: it changed meanwhile
      final joined = row?['created_at'] as int? ?? 0;
      if (f.drop || groupPhotoLineFor(f.version, joined)) {
        await db.putGroupPhotoLine(
          groupId,
          at: groupPhotoNow(),
          mine: false,
          removed: f.drop,
        );
      }
      // only the book of a session that shows this container
      final s = session;
      if (identical(s.primary, db) || identical(s.vault, db)) {
        await reloadPhotos();
      }
      _bumpChatRev('group:$groupId');
      notifyListeners();
    } catch (e) {
      dlog('group photo: not taken (${e.runtimeType})');
    }
  }

  // the admin's message names a newer version than this phone holds: it
  // missed one, or ran an app without photos when it went. it asks the
  // admin once, again only after a while. a hidden group asks at its next
  // message after the opening, never at the opening itself
  Future<void> _groupPhotoHeard(
    String sender,
    UnwrappedMessage env,
    HaloDb db,
  ) async {
    final heard = env.groupPhotoVer;
    final groupId = env.groupId;
    if (heard == null || groupId == null) return;
    if (db.container.quiet || linkedRole) return;
    if (_unsealing && !identical(db, live)) return;
    try {
      final row = await db.getGroup(groupId);
      final members = await db.getGroupMembers(groupId);
      if (!groupPhotoFrom(sender, row, members)) return;
      if (!await db.groupPhotoAskNow(groupId, heard, now: groupPhotoNow())) {
        return;
      }
      await _queueControl(
        groupId,
        GroupControl(type: kGroupPhotoAskCtl, stamp: heard),
        to: [sender],
        on: db,
      );
    } catch (e) {
      dlog('group photo: no ask (${e.runtimeType})');
    }
  }

  // a member asks for the photo: the admin's phone sends what it holds,
  // to a member still in the group, at most once in a while each
  Future<void> _answerGroupPhotoAsk(
    String groupId,
    String sender,
    HaloDb db,
  ) async {
    if (db.container.quiet || linkedRole || sender == myId) return;
    try {
      final row = await db.getGroup(groupId);
      final members = await db.getGroupMembers(groupId);
      if (!mayGroupPhoto(row, myId, members)) return;
      if (!members.contains(sender)) return;
      if ((await db.groupPhotoOf(groupId)).ver == 0) return;
      final key = '${db.container.id}|$groupId|$sender';
      final now = groupPhotoNow();
      final last = _answeredAt[key];
      if (last != null && now - last < kGroupPhotoAnswerGap.inMilliseconds) {
        return;
      }
      if (await db.groupPhotoQueuedFor(groupId, sender)) return;
      _answeredAt[key] = now;
      await _queueGroupPhoto(db, groupId, to: [sender], asked: true);
    } catch (e) {
      dlog('group photo: ask not answered (${e.runtimeType})');
    }
  }
}
