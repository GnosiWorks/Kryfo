// SPDX-License-Identifier: GPL-3.0-or-later
// when the phone tells the registry where its handle points: only when the
// invite changed since the last claim the registry took, and after start at
// a random moment of its own. the handle page learns whose the handle is
// with a read, and claims only when the registry holds something else.
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

import 'handle_lookup.dart' show kHandleRegistry;
import 'l10n/l10n.dart';

// what the last claim the registry took pointed at, as a hash
const kHandleClaimedKey = 'my_handle_claimed';

/// what a restore check answers when the handle is gone from the registry
const kHandleLetGo = 'error: let go';

/// the handle this phone let go and when (ms), for the registry's 30 days:
/// only this key can take it back meanwhile
const kHandleReleasedKey = 'my_handle_released';

/// set as a restore lands, to when its file was made (ms, 1 unknown):
/// before any claim the registry is asked what it holds, so a file older
/// than a reset never claims my handle back for the old invite. cleared
/// once it answered
const kHandleRestoreCheckKey = 'handle_restore_check';

/// set as a restore of a file older than a reset on this phone lands: the
/// first start resets the link (AppState.resetOwedAfterRestore)
const kInviteResetOwedKey = 'invite_reset_owed';

/// how far the first-contact counter jumps at a reset after a restore when
/// the registry showed a newer v4 invite: past any address the resets since
/// the file used, whose number is not known
const kRestoreCounterJump = 1000;

/// how far past the counter a restore brought back a v3 address of mine
/// at the registry is looked for
const kV3LookAhead = 64;

/// the counter of [link], a v3 invite at the registry, when it is mine
/// ([myId], its address [fcAt] one) at a counter above [from], the one a
/// restore brought back: nobody else can make those addresses
int? v3CounterOf(
  String link, {
  required String myId,
  required String Function(int counter) fcAt,
  required int from,
  int ahead = kV3LookAhead,
}) {
  final Uri u;
  try {
    u = Uri.parse(link.trim());
  } catch (_) {
    return null;
  }
  final q = u.queryParameters;
  final fc = q['fc'];
  if (q['v'] != '3' || q['id'] != myId || fc == null || fc.isEmpty) {
    return null;
  }
  for (var c = from + 1; c <= from + ahead; c++) {
    if (fcAt(c) == fc) return c;
  }
  return null;
}

/// the mark of a claim: the handle and the invite it points at
String claimMark(String handle, String invite) =>
    sha256.convert(utf8.encode('$handle\n$invite')).toString();

/// how long after start a changed invite waits: a few seconds to a minute
Duration repointDelay(Random r) => Duration(seconds: 5 + r.nextInt(56));

/// the line a refused claim or release shows. the engine answers in a few
/// fixed words, never the registry's own, and each has a fixed line
String handleRefusalLine(String r, String h) => switch (r) {
  'error: taken' => l10n.handleThatHandleIsTaken,
  'error: not yours' => l10n.handleIsNotYoursOnShown(h),
  'error: clock' => l10n.handleCheckClockShown,
  'error: busy' => l10n.handleRegistryBusy,
  'error: no tor' => l10n.handleNeedsTor,
  // the registry answered no: said as its no, never as out of reach
  'error: full' => l10n.handleRefusedFull,
  'error: older' => l10n.handleRefusedOlder,
  'error: bad invite' => l10n.handleRefusedBadInvite,
  'error: invite not yours' => l10n.handleRefusedNotYourInvite,
  'error: update' => l10n.handleRefusedUpdate,
  'error: refused' => l10n.handleRefused,
  _ => l10n.handleRegistryFailed,
};

/// a claim that got no answer, or one that could not be read: it may have
/// landed all the same
bool claimUnanswered(String r) =>
    r.startsWith('error: no answer') ||
    r == 'error: bad answer from the registry';

/// [r], the engine's answer to a claim of [h] at [invite]. one that got no
/// answer is looked up once: a handle the registry shows at [myKey] and
/// [invite] was taken, and is 'ok'
Future<String> claimSeen(
  String h,
  String invite,
  String r, {
  required Future<String> Function(String url) lookup,
  required String Function() myKey,
}) async {
  if (!claimUnanswered(r)) return r;
  final String body;
  try {
    body = await lookup('$kHandleRegistry/.well-known/kryfo.json?name=$h');
  } catch (_) {
    return r;
  }
  final seen = judgeHandle(body, h, myKey: myKey(), myInvite: invite);
  return seen == HandleAtRegistry.mine ? 'ok' : r;
}

/// between two claims: the registry orders them by their second, and takes
/// no two in one
const repointApart = Duration(milliseconds: 1100);

/// the wait before a repoint that got no answer is tried again, after [n]
/// that failed: a minute, doubling to a quarter of an hour
Duration repointRetry(int n) =>
    Duration(minutes: min(15, 1 << min(max(n, 1) - 1, 4)));

/// when the phone puts its handle's invite to the registry: on private only
/// while tor carries traffic, since the registry is reached over tor there
/// (fast asks it straight), and until the registry has answered. a try that got no answer is never
/// taken as done
class RepointGate {
  bool _done = false;
  bool _going = false;
  int _fails = 0;

  /// whether a try may be armed now
  bool want({required bool torUp}) => !_done && !_going && torUp;

  /// a try is armed
  void going() => _going = true;

  /// a try that did not get going, a decoy open say: armed again later
  void putBack() => _going = false;

  /// what the try came to: null when nothing had to be sent, else the
  /// engine's answer. the wait before the next try, or null for none
  Duration? settled(String? r) {
    _going = false;
    // an answer the registry will give again is final too
    if (r == null ||
        r == 'ok' ||
        r.contains('taken') ||
        r.contains('not yours')) {
      _done = true;
      _fails = 0;
      return null;
    }
    _done = false;
    _fails++;
    return repointRetry(_fails);
  }

  /// the handle or the invite changed: the registry is asked again
  void reset() {
    _done = false;
    _going = false;
    _fails = 0;
  }
}

enum HandleAtRegistry { mine, stale, foreign, missing, unknown }

/// what a lookup answer says of our handle: held by our key at our invite,
/// by our key at another invite, by another key, by nobody, or no answer
HandleAtRegistry judgeHandle(
  String body,
  String handle, {
  required String myKey,
  required String myInvite,
}) {
  if (body.startsWith('error')) {
    return body.contains('status 404')
        ? HandleAtRegistry.missing
        : HandleAtRegistry.unknown;
  }
  try {
    final j = jsonDecode(body);
    if (j is! Map) return HandleAtRegistry.unknown;
    final names = j['names'];
    final key = names is Map ? names[handle] : null;
    if (key is! String || myKey.isEmpty) return HandleAtRegistry.unknown;
    if (key.toLowerCase() != myKey.toLowerCase()) {
      return HandleAtRegistry.foreign;
    }
    return j['invite'] == myInvite
        ? HandleAtRegistry.mine
        : HandleAtRegistry.stale;
  } catch (_) {
    return HandleAtRegistry.unknown;
  }
}

class HandleRepoint {
  HandleRepoint({
    required this.invite,
    required this.claim,
    required this.lookup,
    required this.myKey,
    required this.read,
    required this.write,
    this.newer,
    this.renew,
    this.gone,
  });

  // the invite as it is now, the engine's claim and read, our key's hex,
  // and secure storage by key (null removes)
  final Future<String> Function() invite;
  final Future<String> Function(String h, String invite, String bio) claim;
  final Future<String> Function(String url) lookup;
  final String Function() myKey;
  final Future<String?> Function(String key) read;
  final Future<void> Function(String key, String? value) write;

  /// after a restore of a file made at [landed] (ms, 1 unknown): whether
  /// the registry's invite is one of mine made after the file, null when
  /// that cannot be told now; and the reset that makes the invite newest
  /// again
  final Future<bool?> Function(String invite, int landed)? newer;
  final Future<void> Function(String invite)? renew;

  /// after a restore the registry holds the handle no more: it was let go
  /// after the file was made, and the phone forgets it rather than take a
  /// released name back
  final Future<void> Function()? gone;

  /// after a restore, before any claim: the registry asked what it holds.
  /// null when a claim may go, else why not (no answer, or one that cannot
  /// be judged yet: asked again later)
  Future<String?> restoreChecked(String h) async {
    final mark = await read(kHandleRestoreCheckKey);
    if (mark == null) return null;
    final landed = int.tryParse(mark) ?? 0;
    final String body;
    try {
      body = await lookup('$kHandleRegistry/.well-known/kryfo.json?name=$h');
    } catch (_) {
      return 'error: no answer from the registry';
    }
    final seen = judgeHandle(body, h, myKey: myKey(), myInvite: await invite());
    if (seen == HandleAtRegistry.unknown) {
      return 'error: no answer from the registry';
    }
    if (seen == HandleAtRegistry.missing) {
      await write(kHandleRestoreCheckKey, null);
      await gone?.call();
      return kHandleLetGo;
    }
    if (seen == HandleAtRegistry.stale) {
      final held = (jsonDecode(body) as Map)['invite'];
      final n = newer, r = renew;
      if (held is String && n != null && r != null) {
        final judged = await n(held, landed);
        if (judged == null) return 'error: not judged yet';
        if (judged) await r(held);
      }
    }
    await write(kHandleRestoreCheckKey, null);
    return null;
  }

  /// claims [h] when the invite is not the one the registry last took, or
  /// always with [force]. null when nothing was sent, else the engine's
  /// answer. [still] is asked just before the claim: a handle let go of
  /// meanwhile is not claimed again
  Future<String?> repoint(
    String h, {
    bool force = false,
    bool Function()? still,
  }) async {
    final held = await restoreChecked(h);
    if (held != null) return held;
    final inv = await invite();
    final mark = claimMark(h, inv);
    if (!force && await read(kHandleClaimedKey) == mark) return null;
    final bio = await read('my_handle_bio') ?? '';
    if (still != null && !still()) return null;
    final r = await claimSeen(
      h,
      inv,
      await claim(h, inv, bio),
      lookup: lookup,
      myKey: myKey,
    );
    if (r == 'ok') await write(kHandleClaimedKey, mark);
    return r;
  }

  /// asks the registry whose [h] is. one that lost it, or holds an older
  /// invite of ours, is claimed again straight away
  Future<HandleAtRegistry> check(String h) async {
    final held = await restoreChecked(h);
    if (held == kHandleLetGo) return HandleAtRegistry.missing;
    if (held != null) return HandleAtRegistry.unknown;
    final inv = await invite();
    final body = await lookup(
      '$kHandleRegistry/.well-known/kryfo.json?name=$h',
    );
    final seen = judgeHandle(body, h, myKey: myKey(), myInvite: inv);
    switch (seen) {
      case HandleAtRegistry.mine:
        await write(kHandleClaimedKey, claimMark(h, inv));
        return seen;
      case HandleAtRegistry.stale:
      case HandleAtRegistry.missing:
        final r = await repoint(h, force: true);
        if (r == 'ok') return HandleAtRegistry.mine;
        if (r != null && r.contains('taken')) return HandleAtRegistry.foreign;
        return HandleAtRegistry.unknown;
      case HandleAtRegistry.foreign:
      case HandleAtRegistry.unknown:
        return seen;
    }
  }

  /// a claim the handle screen made and the registry took
  Future<void> claimed(String h, String inv) =>
      write(kHandleClaimedKey, claimMark(h, inv));

  /// the handle is gone from this phone
  Future<void> forget() => write(kHandleClaimedKey, null);
}
