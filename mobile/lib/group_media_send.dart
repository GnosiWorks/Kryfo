// SPDX-License-Identifier: GPL-3.0-or-later
// the chunked sender for a group: every slice goes to each other member in
// an envelope of its own. a slice is landed per member, not per group, so a
// member one slice missed is sent that slice again and the rest are not.
// one send per row at a time, through the same in-flight set as the 1:1
// sender, and the progress strip ends with the send however it ends.

import 'dart:async';

import 'package:flutter/foundation.dart' show ValueNotifier;

import 'dlog.dart';
import 'image_strip.dart' show cleanSavedPhoto;
import 'media_progress.dart';
import 'media_send.dart'
    show
        kMediaStallLooks,
        kMediaStalled,
        mediaCancelled,
        mediaChunkSize,
        mediaInflight,
        mediaSendsTick,
        mediaSlice,
        mediaSliceCount,
        mediaStallAfter,
        releaseMedia;

// msgUid -> member -> slices that member has, while the row has not gone
// yet: a retry of it resumes from there. dropped once a send went, when
// what a member still lacks is on disk, or when old enough that a member
// may have restarted without it
final Map<String, Map<String, Set<int>>> groupSliceDone = {};
final Map<String, int> groupSliceDoneAt = {};

// sends to every member that still lacks it while nobody has it yet
const kGroupSliceTries = 3;
// rounds at the end for the members a slice missed while others got it,
// one that took nothing included: a session that was still being set up
// may be there by now
const kGroupCatchUpPasses = 2;
// a member that fails this many in a row is left for the next round
const kGroupMemberMisses = 3;

// the row reads sent once every slice has reached someone, so a member
// still short then is owed the rest. what each holds is kept on disk and
// the outbox sends the missing slices on its tick: a session that needs
// the far side's answer first takes minutes or days, not seconds
const kGroupOwedGap = 45000;
const kGroupOwedGapMost = 1800000;
// about three days of trying at the longest wait. only a pass that runs
// counts, so days with no route or no phone online cost no member a try
const kGroupOwedTries = 150;

// a create parked on the relay for one who has not added me back goes again
// after this, inside the relays' two weeks, or at once when they add me
const kGroupCtlParked = Duration(days: 7);

// an admin text carries the member list again after this, unchanged or not
const kRosterRidesAgain = Duration(hours: 24);

/// the wait after [tries] tries, doubling up to the longest
int groupOwedGap(int tries) {
  final g = kGroupOwedGap << (tries < 6 ? tries : 6);
  return g < kGroupOwedGapMost ? g : kGroupOwedGapMost;
}

/// slices as runs, "0-41,43": short for a member that has most or none
String packSlices(Iterable<int> slices) {
  final s = slices.toSet().toList()..sort();
  final out = <String>[];
  var i = 0;
  while (i < s.length) {
    var j = i;
    while (j + 1 < s.length && s[j + 1] == s[j] + 1) {
      j++;
    }
    out.add(i == j ? '${s[i]}' : '${s[i]}-${s[j]}');
    i = j + 1;
  }
  return out.join(',');
}

/// the other way. a part it cannot read, or past [total], is left out
Set<int> unpackSlices(String? packed, int total) {
  final out = <int>{};
  for (final part in (packed ?? '').split(',')) {
    final ends = part.split('-');
    final a = int.tryParse(ends.first);
    final b = ends.length == 2 ? int.tryParse(ends.last) : a;
    if (a == null || b == null || ends.length > 2 || a < 0 || b < a) continue;
    for (var k = a; k <= b && k < total; k++) {
      out.add(k);
    }
  }
  return out;
}

/// one member still short of one file
class GroupOwed {
  const GroupOwed({
    required this.msgUid,
    required this.groupId,
    required this.member,
    required this.total,
    required this.have,
    required this.since,
    required this.tries,
  });

  GroupOwed.fromRow(Map<String, Object?> r)
    : msgUid = r['msg_uid'] as String,
      groupId = r['group_id'] as String,
      member = r['member'] as String,
      total = r['total'] as int,
      have = unpackSlices(r['have'] as String?, r['total'] as int),
      since = r['since'] as int,
      tries = r['tries'] as int? ?? 0;

  final String msgUid;
  final String groupId;
  final String member;
  final int total;
  final Set<int> have;
  final int since;
  final int tries;
}

/// where what is owed is kept: a container's database
abstract interface class GroupOwedStore {
  /// every member whose wait is up at [now]
  Future<List<GroupOwed>> dueGroupOwed(int now);

  /// a try is starting: its count goes up and the next wait is set
  Future<void> triedGroupOwed(String msgUid, Iterable<String> members, int now);

  /// let go of a file
  Future<void> dropGroupOwed(String msgUid);
}

/// bumped when what some member is owed changes, so an open chat redraws
final groupOwedTick = ValueNotifier<int>(0);

/// sends again what [store] holds owed and due, one file at a time. [send]
/// gets one file's members with the slices each has, and answers as a send
/// does: 'gone' when the row, its file, its chat or its members are
Future<void> resendGroupOwed(
  GroupOwedStore store, {
  required int now,
  required Future<String> Function(
    String msgUid,
    String groupId,
    Map<String, Set<int>> have,
    int total,
  )
  send,
  // a member whose key is held: what they are owed waits, using no try
  Future<bool> Function(String member)? held,
  // a decoy open: nothing goes and no try is used
  bool Function()? hold,
}) async {
  final byFile = <String, List<GroupOwed>>{};
  final heldNow = <String, bool>{};
  for (final o in await store.dueGroupOwed(now)) {
    if (held != null && (heldNow[o.member] ??= await held(o.member))) {
      continue;
    }
    byFile.putIfAbsent(o.msgUid, () => []).add(o);
  }
  for (final MapEntry(key: uid, value: owed) in byFile.entries) {
    // another send has the row: the next tick sees what it left
    if (mediaInflight.contains(uid)) continue;
    // a member past its tries is tried no more. its row stays, so the line
    // under the bubble still counts it, as one that did not get the file
    final go = [
      for (final o in owed)
        if (o.tries < kGroupOwedTries) o,
    ];
    if (go.isEmpty) continue;
    if (hold?.call() ?? false) return;
    // stamped before it goes: a send takes a while, and the tick it ends
    // on must not start the same one again
    await store.triedGroupOwed(uid, [for (final o in go) o.member], now);
    String r;
    try {
      r = await send(uid, go.first.groupId, {
        for (final o in go) o.member: o.have,
      }, go.first.total);
    } catch (e) {
      r = 'error: ${e.runtimeType}';
    }
    if (r == 'gone') {
      await store.dropGroupOwed(uid);
      groupOwedTick.value++;
      continue;
    }
    // the last try for some: their line turns to did not get it, whatever
    // this one answered. a later or a busy says nothing else
    final last = go.any((o) => o.tries + 1 >= kGroupOwedTries);
    if (last) groupOwedTick.value++;
    if (r == 'error: quiet') return;
    if (r != 'ok') {
      dlog('grp media $uid: still owed ($r)');
      if (last) dlog('grp media $uid: no more tries for some members');
    }
  }
}

/// the envelope for slice [i] of [total]
typedef GroupSliceWrap =
    Future<String> Function(String slice, int i, int total);

/// true when [member] took the envelope
typedef GroupDeliver = Future<bool> Function(String member, String wrapped);

// a send's watch: looks with no member answering, and whether the send
// has ended while a delivery still hangs
class _Watch {
  int quiet = 0;
  bool ended = false;
}

/// 'ok', 'busy' when another send has the row, 'cancelled', or an error.
/// [members] are the ones to send to, this phone left out. one with no
/// member answering for [mediaStallAfter] ends as [kMediaStalled]: the row
/// is let go, and what landed stays for the next send
Future<String> sendGroupSlices({
  required String path,
  required String msgUid,
  required List<String> members,
  required GroupSliceWrap wrap,
  required GroupDeliver deliver,
  // the chat's key for the progress strip
  String? progressKey,
  // a photo, cleaned before it goes
  bool photo = false,
  // sequential on purpose: parallel waves drop slices on the circuit
  Duration gap = const Duration(milliseconds: 150),
  Duration retryPause = const Duration(seconds: 1),
  // the members still short and what each has, when a send that went ends
  // or a send to the owed stops on a slice
  Future<void> Function(Map<String, Set<int>> short, int total)? onShort,
  // a send to members owed the file: the slices each has already
  Map<String, Set<int>>? owed,
  // a decoy open: the send stops where it is and says 'parked'
  bool Function()? hold,
  // one frame in place of the slices, the file being on the files
  // service: nothing is read from [path]
  bool single = false,
  // a gif: no share shows
  bool quiet = false,
}) async {
  if (!mediaInflight.add(msgUid)) return 'busy';
  mediaSendsTick.value++;
  final run = _Watch();
  final stop = Completer<String>();
  final watch = Timer.periodic(mediaStallAfter ~/ kMediaStallLooks, (_) {
    // a stop asked while a delivery hangs ends it now
    final String r;
    if (mediaCancelled.contains(msgUid)) {
      r = 'cancelled';
    } else if (++run.quiet >= kMediaStallLooks) {
      dlog('grp media $msgUid: no answer in ${mediaStallAfter.inSeconds}s');
      r = kMediaStalled;
    } else {
      return;
    }
    if (!stop.isCompleted) stop.complete(r);
  });
  try {
    final r = await Future.any([
      _send(
        run: run,
        path: path,
        msgUid: msgUid,
        members: members,
        wrap: wrap,
        deliver: deliver,
        progressKey: progressKey,
        photo: photo,
        gap: gap,
        retryPause: retryPause,
        onShort: onShort,
        owed: owed,
        hold: hold ?? () => false,
        single: single,
        quiet: quiet,
      ),
      stop.future,
    ]);
    // what landed is kept, unstamped, however long until the next send
    if (r == kMediaStalled && owed == null) groupSliceDoneAt.remove(msgUid);
    return r;
  } finally {
    watch.cancel();
    run.ended = true;
    mediaCancelled.remove(msgUid);
    mediaProgressEnd(msgUid);
    releaseMedia(msgUid);
  }
}

Future<String> _send({
  required _Watch run,
  required String path,
  required String msgUid,
  required List<String> members,
  required GroupSliceWrap wrap,
  required GroupDeliver deliver,
  required String? progressKey,
  required bool photo,
  required Duration gap,
  required Duration retryPause,
  required Future<void> Function(Map<String, Set<int>> short, int total)?
  onShort,
  required Map<String, Set<int>>? owed,
  required bool Function() hold,
  required bool single,
  required bool quiet,
}) async {
  // nobody to send to is not a send that went
  if (members.isEmpty) return 'error: no members';
  // a photo is cleaned on every send, retries and the outbox included
  var fresh = false;
  if (photo) {
    final cleaned = await cleanSavedPhoto(path);
    if (cleaned == null) return 'error: not clean';
    // the slices out so far were of other bytes
    if (cleaned) groupSliceDone.remove(msgUid);
    fresh = cleaned;
  }
  final int total;
  try {
    total = single ? 1 : await mediaSliceCount(path);
  } catch (e) {
    return 'error: read';
  }
  // the watch ended it while the file was read: no strip, no stamp
  if (run.ended) return 'cancelled';
  // an empty file has nothing to send, and is not a send that went
  if (total == 0) return 'error: empty';
  final showProgress = total > 1 && progressKey != null;
  if (showProgress) {
    mediaProgressStart(
      msgUid,
      chatKey: progressKey,
      bytes: total * mediaChunkSize ~/ 4 * 3,
      quiet: quiet,
    );
  }
  final Map<String, Set<int>> done;
  if (owed != null) {
    // what the owed hold is on disk, not here
    done = {
      for (final m in members)
        m: fresh ? <int>{} : {...?owed[m]?.where((i) => i < total)},
    };
  } else {
    final now = DateTime.now().millisecondsSinceEpoch;
    // rows whose send stopped and never came back
    groupSliceDoneAt.removeWhere((k, at) {
      final old = now - at > 240000 && !mediaInflight.contains(k);
      if (old) groupSliceDone.remove(k);
      return old;
    });
    if (now - (groupSliceDoneAt[msgUid] ?? now) > 240000) {
      groupSliceDone.remove(msgUid);
    }
    groupSliceDoneAt[msgUid] = now;
    done = groupSliceDone.putIfAbsent(msgUid, () => {});
  }
  Set<int> has(String m) => done.putIfAbsent(m, () => <int>{});
  bool anyHas(int i) => members.any((m) => has(m).contains(i));
  int landed() {
    var n = 0;
    for (var i = 0; i < total; i++) {
      if (anyHas(i)) n++;
    }
    return n;
  }

  // a send the watch ended goes no further and touches nothing
  bool cancelled() => run.ended || mediaCancelled.contains(msgUid);

  Map<String, Set<int>> shortNow() => {
    for (final m in members)
      if (has(m).length < total) m: {...has(m)},
  };

  // stopped by a hold: what landed is kept however long it lasts, and the
  // owed keep what they took
  Future<String> parked() async {
    if (run.ended) return 'parked';
    if (owed == null) {
      groupSliceDoneAt.remove(msgUid);
    } else {
      await onShort?.call(shortNow(), total);
    }
    return 'parked';
  }

  // the members of [to] that did not take it
  Future<List<String>> push(int i, String wrapped, List<String> to) async {
    final ok = await Future.wait([
      for (final m in to)
        deliver(m, wrapped).catchError((Object e) {
          dlog('grp media chunk $i: ${e.runtimeType}');
          return false;
        }),
    ]);
    // every member answered: the send is moving. what landed is kept even
    // after the watch ended it, for the next send
    run.quiet = 0;
    final left = <String>[];
    for (var k = 0; k < to.length; k++) {
      if (ok[k]) {
        has(to[k]).add(i);
      } else {
        left.add(to[k]);
      }
    }
    if (owed == null && !run.ended) {
      groupSliceDoneAt[msgUid] = DateTime.now().millisecondsSinceEpoch;
    }
    return left;
  }

  Future<String?> envelope(int i) async {
    try {
      return await wrap(single ? '' : await mediaSlice(path, i), i, total);
    } catch (e) {
      dlog('grp media chunk $i/$total unreadable: ${e.runtimeType}');
      return null;
    }
  }

  final before = landed();
  if (before > 0 && showProgress) {
    dlog('grp media resume $msgUid: $before/$total already out');
    mediaProgressUpdate(msgUid, before / total);
  }
  for (var i = 0; i < total; i++) {
    if (cancelled()) return 'cancelled';
    if (hold()) return parked();
    var left = [
      for (final m in members)
        if (!has(m).contains(i)) m,
    ];
    if (left.isEmpty) continue;
    final wrapped = await envelope(i);
    if (cancelled()) return 'cancelled';
    if (wrapped == null) return 'error: read';
    // tried again only while nobody has it: a member it missed while
    // others got it waits for the rounds at the end, not every slice
    for (var tryN = 0; tryN < kGroupSliceTries; tryN++) {
      if (tryN > 0) {
        await Future.delayed(retryPause);
        if (cancelled()) return 'cancelled';
      }
      left = await push(i, wrapped, left);
      if (cancelled()) return 'cancelled';
      if (left.isEmpty || anyHas(i)) break;
      dlog('grp media chunk $i/$total try ${tryN + 1} failed');
    }
    if (!anyHas(i)) {
      dlog('grp media chunk $i/$total gave up');
      // the owed keep what they took on the way
      if (owed != null) await onShort?.call(shortNow(), total);
      return 'error: chunk $i undeliverable';
    }
    if (showProgress) mediaProgressUpdate(msgUid, landed() / total);
    if (total > 1 && i < total - 1) await Future.delayed(gap);
  }

  // every slice has reached someone: the strip is done, the rounds below
  // are for the few that missed one
  if (showProgress) mediaProgressEnd(msgUid);
  Future<void> catchUp(String m) async {
    var misses = 0;
    for (var i = 0; i < total && misses < kGroupMemberMisses; i++) {
      if (has(m).contains(i) || cancelled() || hold()) continue;
      final wrapped = await envelope(i);
      if (wrapped == null || cancelled()) return;
      final left = await push(i, wrapped, [m]);
      misses = left.isEmpty ? 0 : misses + 1;
      await Future.delayed(gap);
    }
  }

  for (var pass = 0; pass < kGroupCatchUpPasses; pass++) {
    final short = [
      for (final m in members)
        if (has(m).length < total) m,
    ];
    if (short.isEmpty) break;
    await Future.delayed(retryPause * (2 * (pass + 1)));
    if (cancelled()) return 'cancelled';
    if (hold()) return parked();
    // one member at a time would make everyone wait on the slowest
    await Future.wait([for (final m in short) catchUp(m)]);
    if (cancelled()) return 'cancelled';
  }
  final short = shortNow();
  if (short.isNotEmpty) {
    dlog('grp media $msgUid: ${short.length} member(s) owed the file');
  }
  await onShort?.call(short, total);
  // the row reads sent now, and what the short still lack is on disk
  if (owed == null) {
    groupSliceDone.remove(msgUid);
    groupSliceDoneAt.remove(msgUid);
  }
  return 'ok';
}
