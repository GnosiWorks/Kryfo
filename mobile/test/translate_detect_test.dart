// SPDX-License-Identifier: GPL-3.0-or-later
// the language guess, and no guess rather than a wrong one
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/translate/detect.dart';

void main() {
  test('short polish: its letters, and i as its and', () {
    for (final s in ['jesteś tutaj', 'część', 'jestem tutaj i czekam']) {
      expect(detectLanguage(s).lang, 'pl', reason: s);
    }
    // english keeps its i
    expect(detectLanguage('i think so too').lang, 'en');
    expect(detectLanguage('i am new here').lang, 'en');
  });

  test('scripts, mixes, links and short words', () {
    const cases = {
      '你好，我们明天见吧': 'zh',
      '这个问题我还没想好怎么说': 'zh',
      '我們明天見吧，這個問題還沒說': 'zh_hant',
      '今天天气很好': 'zh',
      '明天のミーティングは何時ですか': 'ja',
      '오늘 저녁에 시간 있어요?': 'ko',
      'Are you coming to the meeting tomorrow?': 'en',
      'thanks!': 'en',
      "I'll be there in 5 minutes": 'en',
      '我在 https://example.org/a/b/c/d/e 看到的': 'zh',
      'ok 好的，我知道了': 'zh',
      'Ich komme morgen nicht ins Büro': 'de',
      'Je ne sais pas encore': 'fr',
      'Привет, как дела?': 'ru',
      'ok': '',
      'lol': '',
      '👍👍': '',
      '12345 !!!': '',
      '': '',
      'https://example.org/only/a/link': '',
    };
    for (final e in cases.entries) {
      expect(detectLanguage(e.key).lang, e.value, reason: e.key);
    }
  });

  test('share: whole, and part of a mixed message', () {
    expect(detectLanguage('我们走吧').share, 1);
    final g = detectLanguage('我们走吧 see you at the station');
    expect(g.lang, isNotEmpty);
    expect(g.share, greaterThan(0));
    expect(g.share, lessThan(1));
  });

  test('short ukrainian without its own letters is not russian', () {
    // everyday lines with no і, ї, є or ґ, and their russian twins
    const uk = [
      'Глянь, який вид з вершини',
      'Чекаю на тебе вдома',
      'Я вже йду',
      'Ти де зараз?',
      'Можеш подзвонити?',
      'Мама каже, що вечеря готова',
      'Добре, до завтра',
      'Котра година?',
      'Хочу спати',
      'Гарного вечора',
      'Я трохи запізнюсь',
      'Що робиш?',
      'Ще не знаю, напишу тобі',
      'Ти теж прийдеш?',
    ];
    const ru = [
      'Посмотри, какой вид с вершины',
      'Жду тебя дома',
      'Я уже иду',
      'Ты где сейчас?',
      'Можешь позвонить?',
      'Мама говорит, что ужин готов',
      'Хорошо, до завтра',
      'Который час?',
      'Хочу спать',
      'Хорошего вечера',
      'Я немного опоздаю',
      'Что делаешь?',
      'Еще не знаю, напишу тебе',
      'Ты тоже придешь?',
      'именно интел процессор',
      'Давай потом',
      'Пока, до встречи',
    ];
    for (final s in uk) {
      expect(detectLanguage(s).lang, 'uk', reason: s);
    }
    for (final s in ru) {
      expect(detectLanguage(s).lang, 'ru', reason: s);
    }
  });

  test('every language with packs', () {
    const cases = {
      // russian and ukrainian, by letters and by words
      'Привет, увидимся завтра на вокзале': 'ru',
      'вы реальный человек или просто бот?': 'ru',
      'я позову больше людей в этот мессенджер': 'ru',
      'у вас есть версия для мак?': 'ru',
      'именно интел процессор': 'ru',
      'Привіт, побачимося завтра на вокзалі': 'uk',
      'Як справи, що робиш?': 'uk',
      'Дякую, все добре': 'uk',
      // arabic and persian
      'مرحبا، كيف حالك اليوم؟': 'ar',
      'شكرا جزيلا على المساعدة': 'ar',
      'سلام، حالت چطوره؟ فردا می‌بینمت': 'fa',
      'من فردا به دانشگاه می‌روم': 'fa',
      'नमस्ते, आप कैसे हैं? कल मिलते हैं': 'hi',
      // latin
      'Was machst du heute Abend?': 'de',
      'Hallo, wir sehen uns morgen am Bahnhof': 'de',
      'Merci, cela me fait plaisir': 'fr',
      "Bonjour, comment ça va aujourd'hui ?": 'fr',
      '¿Dónde estás? Te espero en la estación': 'es',
      'Hola, gracias por todo, nos vemos mañana': 'es',
      'Vamos a la playa mañana': 'es',
      'Obrigado, tudo bem com você?': 'pt',
      'Ciao, come stai? Ci vediamo domani': 'it',
      'Dziękuję bardzo, do zobaczenia jutro': 'pl',
      'Merhaba, nasılsın? Yarın görüşürüz': 'tr',
      'Saya tidak tahu apa yang terjadi': 'id',
      'Xin chào, bạn có khỏe không?': 'vi',
      // english stays english
      'I thought it was a few people who leaked it': 'en',
      'Was it you who sent the photo?': 'en',
    };
    for (final e in cases.entries) {
      expect(detectLanguage(e.key).lang, e.value, reason: e.key);
    }
  });

  test('no guess for a language the app does not speak, or one too unsure', () {
    const cases = [
      // bulgarian, serbian, belarusian, kazakh
      'Благодаря, ще се видим утре',
      'Хвала, видимо се сутра ујутру',
      'Дзякуй, убачымся заўтра',
      'Рақмет, ертең кездесеміз',
      // marathi, assamese, tigrinya, shan, pashto
      'तुम्ही कसे आहात? उद्या भेटूळ',
      'আপুনি কেনে আছে? কাইলৈ লগ পাম, ধন্যবাদ ৰাতিপুৱা',
      'ከመይ ኣለኻ? ጽባሕ ክንራኸብ ኢና ቐልጢፍካ ምጻእ',
      'ႁဵတ်းသင်ႇ ယူႇလီ ၸဝ်ႈ ၶႃႈ မိူဝ်ႈၽုၵ်ႈ',
      'ته څنګه یې؟ سبا به ګورو',
      // dutch, czech, swedish, romanian, hungarian
      'Hallo, ik zie je morgen op het station',
      'Děkuji, uvidíme se zítra ráno',
      'Tack så mycket, vi ses i morgon',
      'Mulțumesc, ne vedem mâine dimineață',
      'Köszönöm szépen, holnap találkozunk',
      // greek, hebrew, thai
      'Ευχαριστώ, τα λέμε αύριο',
      'תודה, נתראה מחר',
      'ขอบคุณครับ แล้วพบกันพรุ่งนี้',
      // russian and ukrainian letters both
      'привіт, ты где',
    ];
    for (final s in cases) {
      expect(detectLanguage(s).lang, '', reason: s);
    }
  });

  test('the languages the app speaks without packs are told by script', () {
    const cases = {
      'آپ کیسے ہیں؟ کل ملتے ہیں': 'ur',
      'আপনি কেমন আছেন? কাল দেখা হবে': 'bn',
      'နေကောင်းလား။ မနက်ဖြန် တွေ့ကြမယ်': 'my',
      'እንዴት ነህ? ነገ እንገናኛለን': 'am',
      'お元気ですか？明日また会いましょう': 'ja',
      '잘 지내세요? 내일 만나요': 'ko',
    };
    for (final e in cases.entries) {
      expect(detectLanguage(e.key).lang, e.value, reason: e.key);
    }
  });

  test(
    'typed without its marks: still the language, english stays english',
    () {
      const cases = {
        // polish
        'Pada od rana, wiec chyba nie pojade dzisiaj rowerem do pracy': 'pl',
        'nie wiem czy bedzie dzisiaj': 'pl',
        'juz jestem w domu': 'pl',
        'moze jutro zobaczymy ten film': 'pl',
        'kolacja bedzie o siodmej, wszystko jest gotowe': 'pl',
        // spanish
        'Hola, como estas? Manana no puedo, tal vez despues de las cinco': 'es',
        'aqui tambien hace frio, ya lo se': 'es',
        // portuguese
        'Oi, tudo bem? Voce vai estar em casa amanha? Nao sei ainda': 'pt',
        'entao voces tambem vao amanha': 'pt',
        // turkish
        'Merhaba, nasilsin? Bugun cok yorgunum ama yarin gorusuruz': 'tr',
        'tesekkurler, simdi degil': 'tr',
        // vietnamese
        'Chao ban, hom nay ban co khoe khong? Minh rat vui duoc gap ban': 'vi',
        // german and french
        'vielen dank fuer alles, schoen dass du da bist': 'de',
        'merci, ca va tres bien': 'fr',
        // german and portuguese lines with words the folded lists share
        'sie kommt gleich': 'de',
        'Sie haben recht': 'de',
        'este livro é bom': 'pt',
        // english, with words that look like the folded ones
        'I think we should meet at the station tomorrow': 'en',
        'Can you send me the file please': 'en',
        'Is there a bus to the city center from here?': 'en',
        'My cat ate my homework again': 'en',
        'Do you want to go see a movie tonight?': 'en',
        'Thanks so much for the help yesterday': 'en',
      };
      for (final e in cases.entries) {
        expect(detectLanguage(e.key).lang, e.value, reason: e.key);
      }
    },
  );

  test('czech and slovak without their marks are not taken for polish', () {
    for (final s in [
      'Ahoj, jak se mas? Zitra nemuzu, mam hodne prace',
      'Dakujem, uvidime sa zajtra rano',
      'jsem doma, proc se ptas',
      'diky moc, taky jsem rad',
    ]) {
      expect(detectLanguage(s).lang, '', reason: s);
    }
  });

  test('a mention or a link is not counted', () {
    expect(detectLanguage('@wren 你好').lang, 'zh');
    expect(detectLanguage('www.example.org').lang, '');
  });

  test('arabic and persian without their own letters: common words', () {
    const cases = {
      // arabic
      'مرحبا': 'ar',
      'مرحبًا': 'ar',
      'شكرًا جزيلًا': 'ar',
      'مرحبا انا هنا': 'ar',
      'هل انت هنا؟': 'ar',
      'نعم لماذا': 'ar',
      'انا بخير والحمد لله، وانت؟': 'ar',
      'صباح الخير': 'ar',
      'مساء النور يا صديقي': 'ar',
      'مرحبا، انا ذاهب الى السوق مع اخي ثم نعود': 'ar',
      // persian
      'ممنون': 'fa',
      'سلام، ممنون': 'fa',
      'سلام خوب': 'fa',
      'مرسی، ممنون': 'fa',
      'سلام خوبی؟': 'fa',
      'خوبم، تو چطوری؟': 'fa',
      'من خوب هستم': 'fa',
      'سلام دوست من': 'fa',
      'ممنون از تو، خوب است': 'fa',
      'این کتاب را از او گرفتم و با خودم به خانه بردم': 'fa',
      'او اینجا نیست، فردا هست': 'fa',
      // urdu by its letters, as before
      'شکریہ، آپ کیسے ہیں؟': 'ur',
      'میں ٹھیک ہوں': 'ur',
    };
    for (final e in cases.entries) {
      expect(detectLanguage(e.key).lang, e.value, reason: e.key);
    }
  });

  test('arabic script words both languages use: no guess', () {
    const cases = [
      // a word in both, alone
      'سلام',
      'سلامت',
      'تمام',
      'عالم',
      // one word each way: a tie
      'مرحبا ممنون',
      'نعم خوب',
      // pashto and kurdish keep their own rule
      'ته څنګه یې؟ سبا به ګورو',
      'سڵاو، چۆنی؟',
    ];
    for (final s in cases) {
      expect(detectLanguage(s).lang, '', reason: s);
    }
  });
}
