// SPDX-License-Identifier: GPL-3.0-or-later
// a linked device's ask to its phone (own_ask.dart): read only when its
// uid names its kind, id and text, when it carries its four words and no
// other, a kind a device may ask, an id of 32 hex, a text within the cap
// and a time; it stands three days and never from ahead of the clock. the
// phone's word back is one of the known ones and nothing else
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/devices/own_ask.dart';

void main() {
  const OwnAsk a = (
    id: '00112233445566778899aabbccddeeff',
    kind: kAskAdd,
    text: '@wren',
    at: 1_780_000_000_000,
  );

  test('an ask reads back as it was made, under its own uid alone', () {
    final u = ownAskUid(a);
    expect(u, startsWith('oq:'));
    expect(u.length, lessThanOrEqualTo(96));
    expect(ownAskOf(ownAskBody(a), u), a);
    // the uid names kind, id and text: none is swapped under it
    for (final OwnAsk other in [
      (id: a.id, kind: a.kind, text: '@robin', at: a.at),
      (id: 'ff' * 16, kind: a.kind, text: a.text, at: a.at),
    ]) {
      expect(ownAskUid(other), isNot(u));
      expect(ownAskOf(ownAskBody(other), u), isNull);
    }
    expect(ownAskOf(ownAskBody(a), 'oq:${'0' * 32}'), isNull);
    expect(ownAskOf(ownAskBody(a), ''), isNull);
  });

  test('anything else is no ask', () {
    Map<String, Object?> b(Map<String, Object?> over) => {
      ...ownAskBody(a),
      ...over,
    };
    OwnAsk? read(Map<String, Object?> body) {
      final k = body['k'], id = body['a'], l = body['l'];
      // under the uid its own words would give, so only the shape decides
      final u = k is String && id is String && l is String
          ? ownAskUid((id: id, kind: k, text: l, at: 1))
          : ownAskUid(a);
      return ownAskOf(body, u);
    }

    expect(read(ownAskBody(a)), a);
    for (final bad in <Object?>[
      null,
      'add',
      7,
      const <Object?>[],
      <String, Object?>{},
      b({'k': 'group'}),
      b({'k': 'accept'}),
      b({'k': 'verify'}),
      b({'k': 'ADD'}),
      b({'k': 1}),
      b({'a': ''}),
      b({'a': '0' * 31}),
      b({'a': '0' * 33}),
      b({'a': 'G' * 32}),
      b({'a': 'AB' * 16}),
      b({'a': 5}),
      b({'l': ''}),
      b({'l': ' \n\t'}),
      b({'l': 'x' * (kOwnAskTextMost + 1)}),
      b({'l': 9}),
      b({
        'l': ['@wren'],
      }),
      b({'t': 0}),
      b({'t': -5}),
      b({'t': '1780000000000'}),
      b({'t': 1.5}),
      b({'t': null}),
      // a word too many: nothing rides along with an ask
      b({'scanned': true}),
      b({'v': 1}),
      b({'name': 'someone'}),
      b({'h': 'cat-old-oak'}),
    ]) {
      expect(
        bad is Map<String, Object?> ? read(bad) : ownAskOf(bad, ownAskUid(a)),
        isNull,
        reason: '$bad',
      );
    }
    // the longest text that fits is one
    final most = (
      id: a.id,
      kind: a.kind,
      text: 'x' * kOwnAskTextMost,
      at: a.at,
    );
    expect(ownAskOf(ownAskBody(most), ownAskUid(most)), most);
  });

  test('an ask stands three days, and never from ahead of the clock', () {
    final t = a.at;
    expect(ownAskStands(a, t), isTrue);
    expect(ownAskStands(a, t + kOwnAskFor.inMilliseconds), isTrue);
    expect(ownAskStands(a, t + kOwnAskFor.inMilliseconds + 1), isFalse);
    // a little ahead is a clock a little off; more is not taken
    expect(ownAskStands(a, t - kOwnAskAhead.inMilliseconds), isTrue);
    expect(ownAskStands(a, t - kOwnAskAhead.inMilliseconds - 1), isFalse);
    expect(ownAskStands(a, 0), isFalse);
  });

  test('ask ids are 32 hex and do not repeat', () {
    final r = Random(1);
    final ids = {for (var i = 0; i < 200; i++) newAskId(r)};
    expect(ids, hasLength(200));
    for (final id in ids) {
      expect(RegExp(r'^[0-9a-f]{32}$').hasMatch(id), isTrue);
    }
    expect(newAskId(), isNot(newAskId()));
  });

  test('the phone\'s word reads only as one of the known ones', () {
    expect(ownAskedOf({'a': a.id, 'x': kAskOk, 'h': 'cat-old-oak'}), (
      id: a.id,
      outcome: kAskOk,
      who: 'cat-old-oak',
    ));
    expect(ownAskedOf({'a': a.id, 'x': kAskOnPhone}), (
      id: a.id,
      outcome: kAskOnPhone,
      who: null,
    ));
    for (final x in kOwnAskOutcomes) {
      expect(ownAskedOf({'a': a.id, 'x': x})?.outcome, x);
    }
    for (final bad in <Map<String, dynamic>>[
      {},
      {'a': a.id},
      {'x': kAskOk},
      {'a': 'short', 'x': kAskOk},
      {'a': a.id, 'x': 'verified'},
      {'a': a.id, 'x': 'OK'},
      {'a': a.id, 'x': 1},
      {'a': a.id, 'x': kAskOk, 'h': ''},
      {'a': a.id, 'x': kAskOk, 'h': 'x' * 129},
      {'a': a.id, 'x': kAskOk, 'h': 7},
    ]) {
      expect(ownAskedOf(bad), isNull, reason: '$bad');
    }
  });

  group('group asks', () {
    const id = '00112233445566778899aabbccddeeff';
    OwnAsk g(String kind, String text, {int at = 1_780_000_000_000}) =>
        (id: id, kind: kind, text: text, at: at);

    test('a new group, a rename and an add read back as made', () {
      final t = ownGroupAskText(name: ' Night shift ', members: ['b', 'c']);
      final n = g(kAskNewGroup, t);
      expect(ownAskOf(ownAskBody(n), ownAskUid(n)), n);
      // a record holds its list as it is: compared as words
      String read(OwnAsk x) {
        final r = ownGroupAskOf(x);
        return '${r?.group} ${r?.name} ${r?.members}';
      }

      expect(read(n), 'null Night shift [b, c]');
      final r = g(kAskGroupName, ownGroupAskText(group: 'g1', name: 'Day'));
      expect(read(r), 'g1 Day null');
      final a = g(kAskGroupAdd, ownGroupAskText(group: 'g1', members: ['d']));
      expect(read(a), 'g1 null [d]');
    });

    test('a group ask that does not fit its kind reads as none', () {
      for (final (kind, text) in [
        // a new group needs a name and someone besides me
        (kAskNewGroup, '{"m":["b"]}'),
        (kAskNewGroup, '{"n":"  ","m":["b"]}'),
        (kAskNewGroup, '{"n":"x","m":[]}'),
        (kAskNewGroup, '{"n":"x","m":["b","b"]}'),
        (kAskNewGroup, '{"n":"x","m":["b",7]}'),
        (kAskNewGroup, '{"n":"x","m":["b"],"g":"g1"}'),
        (kAskNewGroup, '{"n":"${'x' * (kGroupAskNameMost + 1)}","m":["b"]}'),
        (kAskNewGroup, '{"n":"x","m":["${'b' * 129}"]}'),
        // a rename names its group and a name, nothing else
        (kAskGroupName, '{"n":"x"}'),
        (kAskGroupName, '{"g":"g1","n":"x","m":["b"]}'),
        // an add names its group and who, nothing else
        (kAskGroupAdd, '{"g":"g1"}'),
        (kAskGroupAdd, '{"g":"g1","m":["b"],"n":"x"}'),
        (kAskGroupAdd, '{"g":"","m":["b"]}'),
        // not json, or not a map
        (kAskNewGroup, 'night shift'),
        (kAskNewGroup, '["b"]'),
        // an add of someone is no group ask
        (kAskAdd, '{"n":"x","m":["b"]}'),
      ]) {
        expect(ownGroupAskOf(g(kind, text)), isNull, reason: '$kind $text');
      }
    });

    test('a new group stands a day, a rename or an add ten minutes', () {
      const t = 1_780_000_000_000;
      final n = g(kAskNewGroup, ownGroupAskText(name: 'x', members: ['b']));
      expect(
        ownAskStands(n, t + const Duration(days: 1).inMilliseconds),
        isTrue,
      );
      expect(
        ownAskStands(n, t + const Duration(days: 1).inMilliseconds + 1),
        isFalse,
      );
      for (final k in [kAskGroupName, kAskGroupAdd]) {
        final c = g(k, '{}');
        final life = ownAskLife(k).inMilliseconds;
        expect(life, const Duration(minutes: 10).inMilliseconds);
        expect(ownAskStands(c, t + life), isTrue);
        expect(ownAskStands(c, t + life + 1), isFalse);
      }
      // an add of someone keeps its three days
      expect(ownAskLife(kAskAdd), kOwnAskFor);
    });

    test('a full group is a word the phone may say', () {
      expect(ownAskedOf({'a': id, 'x': kAskFull})?.outcome, kAskFull);
    });
  });
}
