// SPDX-License-Identifier: GPL-3.0-or-later
// the page the person getting kryfo opens in their browser: one per app
// language, picked by the browser's own. no script, no picture to load, no
// font from anywhere, nothing about the person sharing. the css is pinned by
// its hash, as on the site
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';

import '../app_version.dart' show kAppVersion;
import '../l10n/app_localizations.dart';

/// one button on the page
class PageFile {
  final String id;
  final int size;
  const PageFile(this.id, this.size);
}

const _rtl = {'ar', 'fa', 'ur'};

/// the arb tag a locale's page goes under: "de", "zh_Hant"
String pageTag(Locale l) =>
    l.scriptCode == null ? l.languageCode : '${l.languageCode}_${l.scriptCode}';

String _esc(String s) => const HtmlEscape().convert(s);

/// megabytes as the page and the screens say them
int megabytes(int bytes) => (bytes / 1000000).round();

const _css = '''
:root{--ink:#F2ECDF;--surface:#EBE4D5;--s2:#E2DAC8;--line:#CBBFA8;--line2:#BAAC90;--text:#1C1813;--amber:#A45D14;--amberSoft:rgba(164,93,20,.12);--amberText:#7E4407;--onAmber:#FFFBF4;color-scheme:light}
@media (prefers-color-scheme:dark){:root{--ink:#0D0B09;--surface:#161310;--s2:#201C17;--line:#2F2922;--line2:#3D3629;--text:#F5F1EA;--amber:#E58A2B;--amberSoft:rgba(229,138,43,.14);--amberText:#E58A2B;--onAmber:#1A0F04;color-scheme:dark}}
*{box-sizing:border-box}
body{margin:0;background:var(--surface);color:var(--text);font:15px/1.5 system-ui,-apple-system,Roboto,'Segoe UI',sans-serif;-webkit-text-size-adjust:100%}
main{max-width:440px;margin:0 auto;padding:28px 22px 30px;display:flex;flex-direction:column;align-items:center;text-align:center;gap:12px}
.k{width:76px;height:76px;border-radius:21px;background:#E58A2B;display:flex;align-items:center;justify-content:center;color:#1A0F04;font:italic 600 42px/1 Georgia,'Noto Serif',serif}
h1{font:400 30px/1 Georgia,'Noto Serif',serif;margin:0}
p{margin:0;font-size:14.5px}
.sm{font-size:12.5px;line-height:1.45}
.btn{display:flex;align-items:center;justify-content:center;gap:9px;width:100%;min-height:52px;padding:9px 12px;border-radius:13px;background:var(--amber);color:var(--onAmber);font-size:15px;font-weight:600;text-decoration:none}
.btn.g{background:transparent;border:1px solid var(--line);color:var(--text);min-height:46px;font-size:14px}
.btn svg{width:20px;height:20px;flex-shrink:0}
.card{width:100%;text-align:start;background:var(--s2);border:.5px solid var(--line);border-radius:16px;padding:14px}
.lbl{font:500 10px ui-monospace,Menlo,'Roboto Mono',monospace;margin-bottom:10px}
ol{list-style:none;margin:0;padding:0;display:flex;flex-direction:column;gap:10px}
li{display:flex;gap:12px;align-items:flex-start;font-size:14px;line-height:1.4}
li b{width:24px;height:24px;border-radius:99px;background:var(--amberSoft);color:var(--amberText);font:500 12px ui-monospace,Menlo,monospace;display:flex;align-items:center;justify-content:center;flex-shrink:0}
.w{display:grid;grid-template-columns:repeat(4,1fr);gap:6px;direction:ltr}
.w span{background:var(--s2);border:1px solid var(--line2);border-radius:10px;padding:9px 2px;text-align:center;font-size:13.5px;font-weight:600;overflow-wrap:anywhere}
.card p+p{margin-top:6px}
.card .w+p{margin-top:10px}
.mono{font-family:ui-monospace,Menlo,'Roboto Mono',monospace;direction:ltr;unicode-bidi:isolate}
.code{display:block;margin:6px 0;padding:8px 10px;border-radius:8px;background:var(--surface);border:.5px solid var(--line);font:500 12.5px ui-monospace,Menlo,'Roboto Mono',monospace;word-break:break-all;direction:ltr;text-align:left}
.hex{font:600 13px ui-monospace,Menlo,'Roboto Mono',monospace;color:var(--amberText);direction:ltr;unicode-bidi:isolate}
li .w{margin-top:8px}
a.also{color:var(--amberText);font-weight:600}
''';

/// the page's content security policy: nothing loads, only this css runs
String pageCsp() {
  final h = base64.encode(sha256.convert(utf8.encode(_css)).bytes);
  return "default-src 'none'; style-src 'sha256-$h'; img-src 'none'; "
      "form-action 'none'; base-uri 'none'; frame-ancestors 'none'";
}

const _down =
    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 3v12M7 10l5 5 5-5M5 21h14"/></svg>';

String _shell(String tag, String body) {
  final lang = tag.replaceAll('_', '-');
  final dir = _rtl.contains(tag) ? 'rtl' : 'ltr';
  return '<!doctype html><html lang="$lang" dir="$dir"><head><meta charset="utf-8">'
      '<meta name="viewport" content="width=device-width,initial-scale=1">'
      '<meta name="referrer" content="no-referrer"><title>Kryfo</title>'
      '<style>$_css</style></head><body><main>'
      '<div class="k" aria-hidden="true">K</div><h1>Kryfo</h1>$body</main></body></html>';
}

/// both apps the same way on every share screen, off by default: "Kryfo"
/// and "Kryfo for older phones", the first one first, one line under them
bool shareBothOn = const bool.fromEnvironment('KRYFO_SHARE_BOTH');

/// the android page in [l]'s words. [main] is the file most phones get,
/// [older] the one for older phones when this phone has it
String androidPage(
  AppLocalizations l,
  String tag, {
  required PageFile main,
  PageFile? older,
  required List<String> words,
  required String cert,
}) {
  final newerOnly = older == null && main.id == 'arm64';
  final both = shareBothOn && older != null;
  final b = StringBuffer()..write('<p>${_esc(l.sharePageFriend)}</p>');
  if (both) {
    for (final (f, name) in [(main, 'Kryfo'), (older, l.shareKryfoOlder)]) {
      b.write(
        '<a class="btn" href="{base}f/${f.id}">$_down<span>'
        '${_esc(l.shareNameSize(name, l.shareMb(megabytes(f.size))))}</span></a>',
      );
    }
    b.write('<p class="sm">${_esc(l.sharePickFirst)}</p>');
  } else {
    b.write(
      '<a class="btn" href="{base}f/${main.id}">$_down<span>'
      '${_esc(l.sharePageDownload(l.shareMb(megabytes(main.size))))}</span></a>',
    );
  }
  if (older != null && !both) {
    b.write(
      '<a class="btn g" href="{base}f/${older.id}">'
      '${_esc(l.sharePageOlder(l.shareMb(megabytes(older.size))))}</a>',
    );
  }
  b
    ..write(
      '<p class="sm">${_esc(newerOnly ? l.sharePageForAndroidNewer : l.sharePageForAndroid)}</p>',
    )
    ..write(
      '<div class="card"><div class="lbl">${_esc(l.sharePageThen)}</div><ol>',
    )
    ..write('<li><b>1</b><span>${_esc(l.sharePageStep1)}</span></li>')
    ..write('<li><b>2</b><span>${_esc(l.sharePageStep2)}</span></li>')
    ..write('<li><b>3</b><span>${_esc(l.sharePageStep3)}</span></li>')
    ..write('</ol></div>')
    ..write(
      '<div class="card"><div class="lbl">${_esc(l.sharePageWordsLabel)}</div>',
    )
    ..write('<div class="w" lang="en">')
    ..write([for (final w in words) '<span>${_esc(w)}</span>'].join())
    ..write('</div><p class="sm">${_esc(l.sharePageWordsLine)}</p>')
    ..write('<p class="sm">${_esc(l.sharePageVersion(kAppVersion))}</p>')
    ..write(
      '<p class="sm">${_esc(l.sharePageVerifier('\u0000', '\u0001')).replaceFirst('\u0000', '<span class="mono">${cert.substring(0, 8)}</span>').replaceFirst('\u0001', '<span class="mono">${cert.substring(56)}</span>')}</p>',
    )
    ..write('</div>')
    // fewer traces on the phone that got it
    ..write('<p class="sm">${_esc(l.sharePageAfter)}</p>');
  return _shell(tag, b.toString());
}

/// what an iphone sees: this is for android, and nothing is promised
String iosPage(AppLocalizations l, String tag) => _shell(
  tag,
  '<p>${_esc(l.sharePageIosA)}</p><p>${_esc(l.sharePageIosB)}</p>',
);

/// every page, by tag, for the server: "de" and "ios:de"
Map<String, String> allPages({
  required PageFile main,
  PageFile? older,
  required List<String> words,
  required String cert,
}) {
  final out = <String, String>{};
  for (final loc in AppLocalizations.supportedLocales) {
    final l = lookupAppLocalizations(loc);
    final tag = pageTag(loc);
    out[tag] = androidPage(
      l,
      tag,
      main: main,
      older: older,
      words: words,
      cert: cert,
    );
    out['ios:$tag'] = iosPage(l, tag);
  }
  return out;
}

/// a computer's file on the page: what it is called, where it sits on the
/// page, its hash's start and its 4 words
class PageDesk {
  final String id;
  final String name;
  final String file;
  final int size;
  final String hexStart;
  final List<String> words;
  final bool windows;
  const PageDesk({
    required this.id,
    required this.name,
    required this.file,
    required this.size,
    required this.hexStart,
    required this.words,
    required this.windows,
  });
}

String _hexSpaced(String h) =>
    h.replaceAllMapped(RegExp('.{4}'), (m) => '${m[0]} ').trim();

/// what a computer's browser gets: the installer, the hash command as text
/// (the page has no script), the hash's start and the 4 words. [also] is
/// the android file, when this computer has it
String computerPage(
  AppLocalizations l,
  String tag, {
  required PageDesk own,
  PageFile? also,
}) {
  final cmd = own.windows
      ? 'Get-FileHash .\\${own.file}'
      : 'sha256sum ${own.file}';
  final b = StringBuffer()
    ..write('<p>${_esc(l.sharePageFriend)}</p>')
    ..write(
      '<a class="btn" href="{base}f/${own.id}">$_down<span>'
      '${_esc(l.sharePageDownloadNamed(own.name, l.shareMb(megabytes(own.size))))}</span></a>',
    );
  if (also != null) {
    b.write(
      '<p class="sm">${_esc(l.sharePageAlsoHere)} <a class="also" href="{base}f/${also.id}">'
      '${_esc(l.shareKryfoAndroid)} · ${_esc(l.shareMb(megabytes(also.size)))}</a></p>',
    );
  }
  b
    ..write(
      '<div class="card"><div class="lbl">${_esc(l.sharePageBeforeRun)}</div><ol>',
    )
    ..write(
      '<li><b>1</b><span>${_esc(own.windows ? l.sharePageCheckPs : l.sharePageCheckTerm)}'
      '<code class="code">${_esc(cmd)}</code></span></li>',
    )
    ..write(
      '<li><b>2</b><span>${_esc(l.sharePageHashStarts('\u0000')).replaceFirst('\u0000', '<span class="hex">${_esc(_hexSpaced(own.hexStart))}</span>')}'
      '<span class="w" lang="en">${[for (final w in own.words) '<span>${_esc(w)}</span>'].join()}</span></span></li>',
    );
  if (own.windows) {
    b.write('<li><b>3</b><span>${_esc(l.sharePageSmartScreen)}</span></li>');
  }
  b
    ..write('</ol></div>')
    ..write('<p class="sm">${_esc(l.sharePageDiffStart)}</p>');
  return _shell(tag, b.toString());
}

/// a phone or an iphone at a computer that has no file for it
String onlyPage(
  AppLocalizations l,
  String tag,
  String name, {
  bool ios = false,
}) => _shell(
  tag,
  '<p>${_esc(l.sharePageOnlyComputer(name))}</p>'
  '<p>${_esc(ios ? l.sharePageIosB : l.sharePageAskAndroid)}</p>',
);

/// an android phone on a shared network: the computer has the file but
/// hands it out only on its own wi-fi or a stick
String withheldPage(AppLocalizations l, String tag) =>
    _shell(tag, '<p>${_esc(l.sharePageAndroidLan)}</p>');

/// every page a computer serves, by tag: the computer page for its own
/// system and for anything unknown, the android page (or "only this"),
/// and the iphone's. [withheld]: android files exist but this share
/// doesn't hand them out
Map<String, String> deskPages({
  PageDesk? own,
  PageFile? main,
  PageFile? older,
  required List<String> words,
  required String cert,
  bool withheld = false,
}) {
  final out = <String, String>{};
  for (final loc in AppLocalizations.supportedLocales) {
    final l = lookupAppLocalizations(loc);
    final tag = pageTag(loc);
    final ownName = own == null
        ? ''
        : own.windows
        ? l.shareKryfoWindows
        : l.shareKryfoLinux;
    final phone = main == null
        ? (withheld ? withheldPage(l, tag) : onlyPage(l, tag, ownName))
        : androidPage(
            l,
            tag,
            main: main,
            older: older,
            words: words,
            cert: cert,
          );
    out[tag] = own == null
        ? phone
        : computerPage(
            l,
            tag,
            own: PageDesk(
              id: own.id,
              name: ownName,
              file: own.file,
              size: own.size,
              hexStart: own.hexStart,
              words: own.words,
              windows: own.windows,
            ),
            also: main,
          );
    out['android:$tag'] = phone;
    out['ios:$tag'] = main != null
        ? iosPage(l, tag)
        : onlyPage(l, tag, ownName, ios: true);
  }
  return out;
}
