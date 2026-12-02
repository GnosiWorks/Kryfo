// SPDX-License-Identifier: GPL-3.0-or-later
// how a person reads: the name you gave them, else their @name, else their
// three words. the words stay under a name, and a search finds the @name
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/contact_name.dart';

void main() {
  setUp(() => contactHandles = const {'storm-owl-flint': 'wren_k'});
  tearDown(() {
    contactHandles = const {};
    contactHandleOf = null;
  });

  test('your name first, the words under it, the @name kept beside', () {
    final n = contactName('storm-owl-flint', 'Wren');
    expect(n.main, 'Wren');
    expect(n.words, 'storm-owl-flint');
    expect(n.handle, 'wren_k');
    expect(shownName('storm-owl-flint', 'Wren'), 'Wren');
  });

  test('no name of yours: their @name, the words under it', () {
    final n = contactName('storm-owl-flint', null);
    expect(n.main, '@wren_k');
    expect(n.words, 'storm-owl-flint');
    expect(n.named, isTrue);
    expect(shownName('storm-owl-flint', '  '), '@wren_k');
  });

  test('neither: the three words alone', () {
    final n = contactName('amber-river-stone', null);
    expect(n.main, 'amber-river-stone');
    expect(n.words, isNull);
    expect(shownName('amber-river-stone', null), 'amber-river-stone');
  });

  test('a list shows the @name under a name you gave, the words only with '
      'no @name, and nothing under an @name', () {
    expect(contactName('storm-owl-flint', 'Wren').under, '@wren_k');
    expect(contactName('amber-river-stone', 'Ana').under, 'amber-river-stone');
    expect(contactName('storm-owl-flint', null).under, isNull);
    expect(contactName('amber-river-stone', null).under, isNull);
  });

  test('a kept name that is not an @name shows nothing of it', () {
    contactHandles = const {'storm-owl-flint': 'Wren K!'};
    expect(shownName('storm-owl-flint', null), 'storm-owl-flint');
    expect(handleFor('storm-owl-flint'), isNull);
  });

  test('a search finds them by their @name, with or without the @', () {
    expect(contactMatches('@wren', 'storm-owl-flint', null), isTrue);
    expect(contactMatches('wren_k', 'storm-owl-flint', null), isTrue);
    expect(contactMatches('lena', 'storm-owl-flint', null), isFalse);
  });
}
