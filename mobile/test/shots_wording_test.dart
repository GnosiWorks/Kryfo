// SPDX-License-Identifier: GPL-3.0-or-later
// the screenshot blocking lines say what they block, in every language, and
// never promise more. what they can't stop lives in the threat model
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/l10n.dart';

Map<String, dynamic> _arb(String lang) =>
    jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
        as Map<String, dynamic>;

const _explains = [
  'chatShotsBothPhones',
  'chatShotsBlocksBoth',
  'roomShotsBlocked',
  'groupShotsBlocksAll',
];

// the photo toast, the explaining lines and the capture lines
const _shotLines = [
  'chatTheNextPhotoYou',
  ..._explains,
  'captureShotTaken',
  'captureRecording',
];

// camera words per language, lowercase
const _cameraWords = {
  'ar': ['كاميرا', 'الكاميرا'],
  'de': ['kamera', 'fotograf'],
  'en': ['camera', 'photograph'],
  'es': ['cámara', 'camara', 'fotograf'],
  'fa': ['دوربین', 'کامیرا'],
  'fr': ['appareil photo', 'caméra', 'camera', 'photographi'],
  'id': ['kamera', 'memotret'],
  'it': ['fotocamera', 'videocamera', 'camera', 'fotograf'],
  'pt': ['câmera', 'câmara', 'camera', 'fotograf'],
  'ru': ['камер', 'фотоаппарат', 'сфотограф'],
  'tr': ['kamera', 'fotoğraf makine', 'fotoğrafını çek'],
  'uk': ['камер', 'фотоапарат', 'сфотограф'],
  'vi': ['máy ảnh', 'camera'],
  'zh': ['相机', '摄像头', '拍照'],
  'zh_Hant': ['相機', '攝影機', '拍照'],
};

const _langs = [
  'ar', 'de', 'en', 'es', 'fa', 'fr', 'id', 'it', //
  'pt', 'ru', 'tr', 'uk', 'vi', 'zh', 'zh_Hant',
];

void main() {
  test('the english lines say what blocking does, nothing more', () {
    for (final v in [
      l10n.chatShotsBothPhones,
      l10n.chatShotsBlocksBoth,
      l10n.roomShotsBlocked,
      l10n.groupShotsBlocksAll,
    ]) {
      expect(v, endsWith('copying, forwarding or saving each other’s messages.'));
      expect(v, isNot(contains('can’t stop')));
    }
    expect(
      l10n.chatTheNextPhotoYou,
      'The next photo you send opens protected · Kryfo blocks screenshots of '
      'it',
    );
  });

  test('every language keeps each explaining line to one sentence', () {
    final all = [
      for (final f in Directory('lib/l10n').listSync())
        if (RegExp(r'app_(\w+)\.arb$').firstMatch(f.path) case final m?)
          m.group(1)!,
    ];
    expect(all, hasLength(23));
    for (final lang in all) {
      final m = _arb(lang);
      for (final k in _explains) {
        final v = (m[k] as String).trim();
        final ends = RegExp('[.።।။۔。]').allMatches(v).length;
        expect(ends, 1, reason: '$lang $k');
        expect(v, matches(RegExp(r'[.።।။۔。]$')), reason: '$lang $k');
      }
    }
  });

  test('no screenshot blocking line mentions a camera, in any language', () {
    expect(_cameraWords.keys.toSet(), _langs.toSet());
    for (final lang in _langs) {
      final m = _arb(lang);
      for (final k in _shotLines) {
        final v = (m[k] as String).toLowerCase();
        for (final w in _cameraWords[lang]!) {
          expect(v, isNot(contains(w)), reason: '$lang $k');
        }
      }
    }
  });

  test('no english line promises capture is impossible', () {
    final en = _arb('en');
    final absolute = RegExp(
      r"(cannot|can't|can’t|unable to) (screenshot|capture|record)|"
      r'screenshots? (is|are) impossible|no one can (screenshot|capture)',
      caseSensitive: false,
    );
    final bad = [
      for (final e in en.entries)
        if (!e.key.startsWith('@') &&
            e.value is String &&
            absolute.hasMatch(e.value as String))
          e.key,
    ];
    expect(bad, isEmpty);
  });
}
