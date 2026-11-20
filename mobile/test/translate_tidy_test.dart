// SPDX-License-Identifier: GPL-3.0-or-later
// a model's runaway answer: repeats held to the source's own, an answer
// far longer than its source cut at a word, and the rest left as it came
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/translate/chat_translation.dart';
import 'package:kryfo/translate/foreign.dart';
import 'package:kryfo/translate/settings.dart';
import 'package:kryfo/translate/tidy.dart';

import 'translate_fakes.dart';

const _sorry = '我今天在外面所以没有看手机哈哈哈哈';
const _runaway =
    "I was out today, so I didn't look at my phone "
    'hahahahahahahahahahahahahahahahahahahahahahahahahahahahahaha';
const _tidy =
    "I was out today, so I didn't look at my phone "
    'hahahaha';

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 5));

void main() {
  test('the laughter keeps as many as the message had', () async {
    final f = fakeHub(installed: true, words: {_sorry: _runaway});
    await f.hub.ready();
    final out = await f.hub.translate(_sorry, const Offer('zh', 'en'));
    expect(out, _tidy);
  });

  test('a chat translating it shows the tidy one', () async {
    final f = fakeHub(installed: true, words: {_sorry: _runaway});
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    await c.toggle('u-sorry', _sorry);
    expect(c.of('u-sorry').text, _tidy);
    c.dispose();
  });

  test('a runaway kept before is shown and kept tidy', () async {
    final store = MemoryTranslateStore(
      const TranslateSettings(wifiOnly: false),
    );
    await store.keep(
      'heron',
      'u-sorry',
      KeptTranslation(KeptTranslation.hashOf(_sorry), 'zh>en>none', _runaway),
      _sorry,
    );
    final f = fakeHub(installed: true, store: store);
    final c = ChatTranslation(f.hub, 'heron');
    await settle();
    await settle();
    expect(c.of('u-sorry', _sorry).text, _tidy);
    await settle();
    expect((await store.kept('heron'))['u-sorry']!.text, _tidy);
    // nothing asked of the model for it
    expect(f.translator.asked, isEmpty);
    c.dispose();
  });

  test('japanese and korean laughter, and the source\'s own count', () {
    expect(collapseRepeats('ははは', 'hahahahahahahahahaha'), 'hahaha');
    expect(collapseRepeats('ㅋㅋㅋㅋㅋ', 'kkkkkkkkkkkkkkkkkkkkkkk'), 'kkkkk');
    expect(collapseRepeats('哈哈', 'ha ha ha ha ha ha ha ha ha'), 'ha ha ha ha');
    expect(collapseRepeats('哈哈哈哈哈哈哈哈', 'hahahahahahahaha'), 'hahahahahahahaha');
    expect(collapseRepeats('不不不', 'No no no no no no no no'), 'No no no no');
    expect(collapseRepeats('好', 'Good!!!!!!!!!!!!'), 'Good!!!');
  });

  test('a longer phrase going round is cut back too', () {
    expect(
      collapseRepeats(
        '我很忙',
        "I'm busy, I'm busy, I'm busy, I'm busy, I'm busy, I'm busy, ",
      ),
      "I'm busy, I'm busy, I'm busy, ",
    );
  });

  test('numbers and spacing are never touched', () {
    for (final s in [
      'It costs 1000000 yuan',
      'Call 555-5555-5555-5555',
      'On 2026-11-11 at 11:11',
      'Line one\n\n\n\n\nline two',
      'word        word',
    ]) {
      expect(tidyAnswer('一', s), s);
    }
  });

  test('ordinary answers come back as they were', () {
    for (final (src, out) in [
      ('你好，我们明天见吧', 'Hello, see you tomorrow'),
      ('三点在车站等我', 'Wait for me at the station at three'),
      ('我很开心', 'I am very happy'),
      ('哈哈哈', 'Hahaha'),
      ('谢谢谢谢', 'Thank you, thank you'),
      ('Mississippi', 'Mississippi'),
      ('see you tomorrow', '明天见'),
      ('Wir sehen uns', 'See you, see you, see you'),
      ('oooh', 'Oooh'),
      ('bookkeeper', 'Buchhalter'),
      ('www.example.com', 'www.example.com'),
      ('...', '...'),
      ('啊啊啊啊啊啊', 'Ahhhhhh'),
    ]) {
      expect(tidyAnswer(src, out), out, reason: out);
    }
  });

  test('an answer far longer than its source is cut at a word', () {
    final long = List.filled(40, 'busy days and nights').join(' and ');
    final out = tidyAnswer('我很忙', long);
    expect(out.runes.length, lessThanOrEqualTo(kLengthFloor + 1));
    expect(out.endsWith('…'), isTrue);
    expect(long.startsWith(out.substring(0, out.length - 1)), isTrue);
    expect(out[out.length - 2], isNot(' '));
    // twice is the same
    expect(tidyAnswer('我很忙', out), out);
  });

  test('a pivot holds each leg to its own ask', () async {
    const ru = 'Ха-ха, до встречи';
    final f = fakeHub(
      installed: true,
      catalog: dirCatalog,
      words: {
        ru: 'hahahahahahahahahahahahahahahahaha, see you',
        'hahaha, see you': 'hahaha, bis dann',
      },
    );
    await f.hub.ready();
    final out = await f.hub.translate(ru, const Offer('ru', 'de'));
    expect(f.translator.asked.last, 'en-de:hahaha, see you');
    expect(out, 'hahaha, bis dann');
  });
}
