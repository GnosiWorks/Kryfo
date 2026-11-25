// SPDX-License-Identifier: GPL-3.0-or-later
// a linked computer's start: its chats open at once from what it holds,
// and its phone's pair is read on the relays to the bottom beside tor's
// start. what came is opened, so a removal sent while it was closed wipes
// it. until then nothing leaves and the title bar says it is checking; a
// check that cannot finish says so there and goes on until it does
import 'dart:async';

import 'package:flutter/foundation.dart';

import '../dlog.dart';
import 'linked_lock.dart' show LinkedEnd;

/// where a linked computer's start check is: checking, or it could not
/// tell yet and goes on trying. null once its phone's list named it, and
/// on a phone
enum LinkCheckStage { checking, retrying }

/// the check of this start; nothing leaves while it is not null
final linkCheck = ValueNotifier<LinkCheckStage?>(null);

/// the check says it is retrying no sooner than this
const kLinkStuckLeast = Duration(seconds: 20);

/// once the route is up, the fetch gets this long
const kLinkStuckFetch = Duration(seconds: 20);

/// past this it says it is retrying whatever happens
const kLinkStuckMost = Duration(seconds: 45);

/// while it cannot tell, its phone's pair is listened on again and the
/// phone asked again this often
const kLinkHealEvery = Duration(minutes: 1);

/// how far my phone's pair was walked: by none of our stores, by some, or
/// by all of them with every line it brought opened
enum LinkCaught { none, some, all }

/// one store walked counts only after this: the phone's send ends at the
/// first store that took it, so the other may hold its last word while
/// this one is down or slow
const kLinkOneStore = Duration(minutes: 2);

/// whether the check says it could not tell yet: never before
/// [kLinkStuckLeast], at once then with no network or a turn that failed,
/// else once the route was up [kLinkStuckFetch], and at [kLinkStuckMost]
/// whatever happens
bool linkCheckStuck({
  required Duration since,
  required bool online,
  Duration? routeUpFor,
  bool failed = false,
}) {
  if (since >= kLinkStuckMost) return true;
  if (since < kLinkStuckLeast) return false;
  if (!online || failed) return true;
  return routeUpFor != null && routeUpFor >= kLinkStuckFetch;
}

class LinkCheck {
  LinkCheck({
    required this.stage,
    required this.standing,
    required this.caught,
    required this.drained,
    required this.removed,
    required this.confirmed,
    required this.over,
    required this.online,
    required this.routeUp,
    Future<bool> Function()? vouched,
    Future<void> Function()? heal,
    DateTime Function()? clock,
    Future<void> Function(Duration)? wait,
  }) : vouched = vouched ?? (() async => false),
       heal = heal ?? (() async {}),
       clock = clock ?? DateTime.now,
       wait = wait ?? ((d) => Future<void>.delayed(d));

  final ValueNotifier<LinkCheckStage?> stage;

  /// removed once my phone's list without this device was taken
  final Future<LinkedEnd?> Function() standing;

  /// how far my phone's pair was walked, every address of it
  final Future<LinkCaught> Function() caught;

  /// what the walk brought was opened; false when that did not finish
  final Future<bool> Function() drained;

  /// the removal: the wipe and the page that says so
  final Future<void> Function(LinkedEnd why) removed;

  /// still linked: what was held goes
  final void Function() confirmed;

  /// a wipe or an end under way: nothing left to check
  final bool Function() over;

  final bool Function() online;
  final bool Function() routeUp;

  /// my phone answered this start's ask: its list names this device now.
  /// the walk is not needed then, a removal it brought still wins
  final Future<bool> Function() vouched;

  /// the phone's pair listened on again and the phone asked again
  final Future<void> Function() heal;

  final DateTime Function() clock;
  final Future<void> Function(Duration) wait;

  /// how often it looks at first, and later
  static const every = Duration(seconds: 1);
  static const later = Duration(seconds: 5);
  static const laterAfter = Duration(minutes: 2);

  bool _again = false;

  /// the person asked to try again: checking from the start, the pair
  /// listened on again and the phone asked again at once
  void retry() => _again = true;

  Future<void> run() async {
    var start = clock();
    DateTime? routeAt;
    DateTime? healedAt;
    String? said;
    stage.value ??= LinkCheckStage.checking;
    while (true) {
      if (over()) return;
      if (_again) {
        _again = false;
        start = clock();
        healedAt = null;
        routeAt = null;
        stage.value = LinkCheckStage.checking;
      }
      var failed = false;
      try {
        final end = await standing();
        if (end != null) return await removed(end);
        final c = await caught();
        final enough =
            c == LinkCaught.all ||
            (c == LinkCaught.some &&
                clock().difference(start) >= kLinkOneStore);
        if ((enough && await drained()) || await vouched()) {
          // the walk may have brought the removal
          final after = await standing();
          if (after != null) return await removed(after);
          if (over()) return;
          stage.value = null;
          confirmed();
          return;
        }
      } catch (e) {
        // looked at again on the next turn; said once a kind
        failed = true;
        final why = e.runtimeType.toString();
        if (why != said) dlog('link check: turn failed ($why)');
        said = why;
      }
      final now = clock();
      if (routeUp()) {
        routeAt ??= now;
      } else {
        routeAt = null;
      }
      // asked at once and then each kLinkHealEvery while it cannot tell
      if (healedAt == null ||
          now.difference(healedAt) >= kLinkHealEvery ||
          now.isBefore(healedAt)) {
        healedAt = now;
        try {
          await heal();
        } catch (e) {
          dlog('link check: heal failed (${e.runtimeType})');
        }
      }
      if (stage.value == LinkCheckStage.checking &&
          linkCheckStuck(
            since: now.difference(start),
            online: online(),
            routeUpFor: routeAt == null ? null : now.difference(routeAt),
            failed: failed,
          )) {
        stage.value = LinkCheckStage.retrying;
      }
      await wait(now.difference(start) < laterAfter ? every : later);
    }
  }
}
