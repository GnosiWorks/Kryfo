// SPDX-License-Identifier: GPL-3.0-or-later
// the menu's Translate for a message too short to offer by itself: chinese
// has no spaces, so a few characters read by their script and their chat
import 'package:flutter_test/flutter_test.dart';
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
}
