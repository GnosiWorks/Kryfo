// SPDX-License-Identifier: GPL-3.0-or-later
// the menu's Translate for a message too short to offer by itself: chinese
// has no spaces, so a few characters read by their script and their chat
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/translate/catalog.dart' show builtInCatalog;
import 'package:kryfo/translate/chat_translation.dart';
import 'package:kryfo/translate/detect.dart';
import 'package:kryfo/translate/foreign.dart';
import 'package:kryfo/translate/settings.dart';

import 'translate_fakes.dart';

const _like = '我很开心😊';

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 5));

void main() {
  test('我很开心😊 is short: no line under it, Translate in the menu', () async {
    expect(wordyEnough(_like), isFalse);
    final f = fakeHub(installed: true, words: {'我很开心': 'I am very happy'});
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    expect(c.offer(_like), isNull);
    for (final side in [
      ['我今天在外面所以没有看手机哈哈哈哈', _like],
      ['好的', '哈哈', _like],
      [_like],
      <String>[],
    ]) {
      final a = c.menuAsk(_like, side);
      expect(a?.offer, const Offer('zh', 'en'), reason: '$side');
      expect(a!.lang, 'zh');
    }
    await c.toggle('u-like', _like, asked: c.menuAsk(_like, const [])!.offer);
    expect(c.of('u-like').text, 'I am very happy😊');
    c.dispose();
  });

  test('a reader of chinese, or chinese as the target: no Translate', () async {
    for (final s in const [
      TranslateSettings(wifiOnly: false, mine: ['zh']),
      TranslateSettings(wifiOnly: false, target: 'zh'),
    ]) {
      final f = fakeHub(installed: true, settings: s);
      final c = ChatTranslation(f.hub, 'heron');
      await settle();
      expect(c.menuAsk(_like, const ['好的']), isNull);
      expect(c.menuAsk(_like, const []), isNull);
      c.dispose();
    }
  });

  test('han alone in a japanese chat reads as japanese, kana always '
      'does', () async {
    final f = fakeHub(installed: true);
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    const ja = ['明日は駅で会いましょうね', 'ありがとうございました'];
    expect(c.menuAsk('大丈夫', ja)?.lang, 'ja');
    expect(c.menuAsk('はいはい', const ['你好，我们明天见吧'])?.lang, 'ja');
    expect(detectLanguage('はいはい').lang, 'ja');
    c.dispose();
  });

  test('a word or two of latin still goes by the chat', () async {
    final f = fakeHub(installed: true);
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    // in an english chat: the reader's own, no row
    expect(
      c.menuAsk('ok', const ['see you at the station then, okay']),
      isNull,
    );
    // in a chinese chat: the chat's language
    expect(c.menuAsk('ok 好', const ['你好，我们明天见吧'])?.lang, 'zh');
    // nothing to go by
    final none = c.menuAsk('ok', const []);
    expect(none?.lang, isNull);
    expect(none?.offer, isNull);
    c.dispose();
  });

  test('short polish by its own letters or words: Translate pl to en, in '
      'any chat', () async {
    final f = fakeHub(installed: true, catalog: builtInCatalog);
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    for (final line in ['jesteś tutaj', 'część', 'jestem tutaj i czekam']) {
      for (final side in [
        const ['see you at the station then, okay'],
        const <String>[],
        [line],
      ]) {
        final a = c.menuAsk(line, side);
        expect(a?.lang, 'pl', reason: '$line in $side');
        expect(a!.offer, const Offer('pl', 'en'), reason: '$line in $side');
      }
    }
    // four words: offered under the bubble by itself too
    expect(c.offer('jestem tutaj i czekam'), const Offer('pl', 'en'));
    // no guess: still the chat's language, or nothing
    expect(
      c.menuAsk('ok', const ['see you at the station then, okay']),
      isNull,
    );
    expect(c.menuAsk('lol', const [])?.offer, isNull);
    // short english in a polish chat, for an english reader: no row
    expect(
      c.menuAsk('see you', const ['jestem tutaj i czekam, ale się uczę']),
      isNull,
    );
    // a reader of polish: no row
    final r = fakeHub(
      installed: true,
      catalog: builtInCatalog,
      settings: const TranslateSettings(wifiOnly: false, mine: ['pl']),
    );
    final rc = ChatTranslation(r.hub, 'heron');
    await settle();
    expect(rc.menuAsk('jesteś tutaj', const []), isNull);
    c.dispose();
    rc.dispose();
  });

  test('the app language not ticked: Translate into a ticked one', () async {
    const de = 'Hallo, wir sehen uns morgen am Bahnhof';
    // learning german: english ticked
    final f = fakeHub(
      installed: true,
      app: 'de',
      catalog: builtInCatalog,
      settings: const TranslateSettings(wifiOnly: false, mine: ['en']),
    );
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    expect(c.offer(de), const Offer('de', 'en'));
    expect(c.menuAsk('danke schön', const [])?.offer, const Offer('de', 'en'));
    // nothing ticked: nowhere to go, no row
    final n = fakeHub(installed: true, app: 'de', catalog: builtInCatalog);
    final nc = ChatTranslation(n.hub, 'heron');
    await settle();
    expect(nc.offer(de), isNull);
    expect(nc.menuAsk('danke schön', const []), isNull);
    // german ticked: as before
    final t = fakeHub(
      installed: true,
      app: 'de',
      catalog: builtInCatalog,
      settings: const TranslateSettings(wifiOnly: false, mine: ['de', 'en']),
    );
    final tc = ChatTranslation(t.hub, 'heron');
    await settle();
    expect(tc.offer(de), isNull);
    expect(tc.menuAsk('danke schön', const []), isNull);
    for (final x in [c, nc, tc]) {
      x.dispose();
    }
  });

  test('a reader of another language with the default target: Translate '
      'into what they read', () async {
    // an english app being learnt, arabic ticked: english goes into arabic
    final f = fakeHub(
      installed: true,
      catalog: builtInCatalog,
      settings: const TranslateSettings(wifiOnly: false, mine: ['ar']),
    );
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    const en = 'Are you coming to the station tomorrow';
    expect(c.offer(en), const Offer('en', 'ar'));
    expect(c.menuAsk(en, const [])?.offer, const Offer('en', 'ar'));
    expect(c.menuAsk('see you', const [])?.offer, const Offer('en', 'ar'));
    // arabic itself: theirs, nothing
    expect(c.offer('مرحبا، كيف حالك اليوم؟'), isNull);
    final g = fakeHub(
      installed: true,
      app: 'de',
      catalog: builtInCatalog,
      settings: const TranslateSettings(wifiOnly: false, mine: ['fr']),
    );
    final gc = ChatTranslation(g.hub, 'heron');
    await settle();
    // a german app, french ticked: german into french, through english
    const de = 'Hallo, wir sehen uns morgen am Bahnhof';
    expect(gc.offer(de), const Offer('de', 'fr'));
    expect(gc.menuAsk(de, const [])?.offer, const Offer('de', 'fr'));
    c.dispose();
    gc.dispose();
  });
}
