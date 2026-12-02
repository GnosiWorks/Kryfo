// SPDX-License-Identifier: GPL-3.0-or-later
// no language promises what the decoy and the wipe pin cannot keep: nothing
// here is undetectable, invisible, deniable or safe from anyone. each
// language's own words for those, checked in every string it has.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _banned = {
  'en': [
    'undetectable',
    'invisible',
    'plausible deniability',
    'safe from anyone',
    'untraceable',
    'hidden from anyone',
  ],
  'de': [
    'unsichtbar',
    'unauffindbar',
    'nicht nachweisbar',
    'abstreitbarkeit',
    'vor jedem sicher',
  ],
  'es': [
    'indetectable',
    'invisible',
    'negación plausible',
    'a salvo de cualquiera',
  ],
  'fr': [
    'indétectable',
    'invisible',
    'déni plausible',
    'à l’abri de tous',
    "à l'abri de tous",
  ],
  'it': [
    'invisibile',
    'non rilevabile',
    'negazione plausibile',
    'al sicuro da chiunque',
  ],
  'pt': [
    'indetectável',
    'invisível',
    'negação plausível',
    'a salvo de qualquer',
  ],
  'ru': ['невидим', 'необнаружим', 'правдоподобное отрицание'],
  'uk': ['невидим', 'невиявлен', 'правдоподібне заперечення'],
  'tr': ['görünmez', 'tespit edilemez', 'makul inkâr', 'makul inkar'],
  'id': [
    'tak terlihat',
    'tidak terlihat',
    'tak terdeteksi',
    'tidak terdeteksi',
    'penyangkalan yang masuk akal',
  ],
  'vi': ['vô hình', 'không thể phát hiện', 'phủ nhận hợp lý'],
  'zh': ['隐形', '无法检测', '不可察觉', '合理推诿'],
  'zh_Hant': ['隱形', '無法偵測', '不可察覺', '合理推諉'],
  'ar': ['غير مرئي', 'لا يمكن اكتشاف', 'الإنكار المعقول'],
  'fa': ['نامرئی', 'غیرقابل شناسایی', 'انکار موجه'],
  'hi': [
    'अदृश्य',
    'पकड़ में नहीं आ',
    'पता नहीं लगाया जा सकता',
    'इनकार की गुंजाइश',
    'किसी से भी सुरक्षित',
    'ट्रेस नहीं',
  ],
  'bn': [
    'অদৃশ্য',
    'শনাক্ত করা যায় না',
    'ধরা পড়বে না',
    'অস্বীকারযোগ্যতা',
    'সবার থেকে নিরাপদ',
    'ট্রেস করা যায় না',
  ],
  'ur': [
    'غیر مرئی',
    'پکڑا نہیں جا سکتا',
    'سراغ نہیں لگایا جا سکتا',
    'قابل تردید',
    'ہر کسی سے محفوظ',
    'ٹریس نہیں کیا جا سکتا',
  ],
  'my': [
    'မမြင်နိုင်သော',
    'ရှာမတွေ့နိုင်သော',
    'ခြေရာခံ၍မရ',
    'ငြင်းဆိုနိုင်ခွင့်',
    'မည်သူ့ထံမှမဆို လုံခြုံ',
  ],
  'am': ['የማይታይ', 'ሊታወቅ የማይችል', 'ሊገኝ የማይችል', 'ሊካድ የሚችል', 'ከማንም የተጠበቀ'],
  'ja': [
    '検出不可能',
    '検出できない',
    '見破られない',
    'もっともらしい否認',
    '誰からも安全',
    '追跡不可能',
    '痕跡を残さない',
  ],
  'ko': [
    '탐지 불가',
    '탐지할 수 없',
    '들키지 않',
    '그럴듯한 부인',
    '누구로부터도 안전',
    '추적 불가',
    '추적할 수 없',
  ],
  'pl': [
    'niewidzialn',
    'niewykrywaln',
    'nie do wykrycia',
    'wiarygodnego zaprzeczenia',
    'bezpieczne przed każdym',
    'nie do wyśledzenia',
  ],
};

void main() {
  for (final e in _banned.entries) {
    test('${e.key} promises nothing the app cannot keep', () {
      final arb =
          jsonDecode(File('lib/l10n/app_${e.key}.arb').readAsStringSync())
              as Map<String, dynamic>;
      final bad = <String>[];
      for (final kv in arb.entries) {
        if (kv.key.startsWith('@') || kv.value is! String) continue;
        // names what stays in a cleaned photo, a limit and not a promise
        if (kv.key == 'cantStopCleanMarks') continue;
        final v = (kv.value as String).toLowerCase();
        for (final w in e.value) {
          if (v.contains(w)) bad.add('${kv.key}: $w');
        }
      }
      expect(bad, isEmpty);
    });
  }

  test('every language has a list', () {
    final locales = Directory('lib/l10n')
        .listSync()
        .map((f) => f.path.split('/').last)
        .where((n) => n.startsWith('app_') && n.endsWith('.arb'))
        .map((n) => n.substring(4, n.length - 4))
        .toSet();
    expect(locales, _banned.keys.toSet());
  });
}
