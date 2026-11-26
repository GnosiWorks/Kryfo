// SPDX-License-Identifier: GPL-3.0-or-later
// find by @name (0.6.4): today's add sheet and search next to the new ones,
// to pick from. renders only with KRYFO_MOCKS=1 and --update-goldens,
// into test/mock/, which is never committed. the last test puts each case's
// phones side by side in test/mock/sheets/
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:kryfo/find_name.dart';
import 'package:kryfo/handle_search.dart' show peoplePostForTest;
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart'
    show
        AppStateRefresh,
        AppStateRoute,
        appState,
        handleFetchForTest,
        nameIdOfForTest,
        showAddContact;
import 'package:kryfo/screens/search_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'narrow_settings.dart' show loadAppFonts;

Future<void> _icons() async {
  final f = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/flutter'}'
    '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  final l = FontLoader('MaterialIcons')
    ..addFont(f.readAsBytes().then((b) => ByteData.sublistView(b)));
  await l.load();
}

const _pub = '3f9ac21e7b4d0e65a1c88f2b9d47e3a0c5b61f08d2e94a7b3c1e6f5a0d9b8c27';
const _words = 'lantern-orbit-clay';

// the registry as the pictures need it: listed names by search, one exact
// name (marek) that is not listed
String _search(String q, bool busy) {
  if (busy) return 'error: status 429';
  final mar = [
    {
      'handle': 'mara_lens',
      'name': 'Mara',
      'bio': 'Film photos, mostly night',
      'fp': 'A0C4 19E2',
    },
    {
      'handle': 'marek_k',
      'name': 'Marek Kowalski',
      'bio': 'Bike repairs in Gdańsk',
      'fp': '7B21 E9C0',
      'verified': true,
    },
    {'handle': 'marco_r', 'name': 'Marco Rossi', 'fp': '55AD 0F31'},
    {'handle': 'omar_h', 'name': 'Omar', 'fp': 'C3E8 6B14'},
  ];
  final marek = [
    mar[1],
    {'handle': 'amarek', 'name': 'Ana Marek', 'fp': '9E07 2DB5'},
  ];
  final r = q.startsWith('marek')
      ? marek
      : q.startsWith('mar')
      ? mar
      : const [];
  return jsonEncode({'results': r});
}

String _exact(String url, bool busy) {
  if (busy) return 'error: status 429';
  final name = Uri.parse(url).queryParameters['name'];
  if (name != 'marek') return 'error: status 404';
  return jsonEncode({
    'names': {'marek': _pub},
    'invite': 'kryfo://share?id=$_words&xpub=x&bundle=b',
  });
}

enum _Where { add, find, search }

class _Case {
  final String name;
  final _Where where;
  final bool fresh;
  final String text;
  final bool torUp;
  final bool busy;
  final bool people;
  final bool onWords;
  const _Case(
    this.name,
    this.where, {
    this.fresh = true,
    this.text = '',
    this.torUp = true,
    this.busy = false,
    this.people = false,
    this.onWords = true,
  });
}

// each row of a sheet: its phones from left to right, and their labels
const _sheets = <String, List<(String, String)>>{
  'add-sheet': [('add_now', 'Current'), ('add_new', 'New')],
  'add-typed': [
    ('addtyped_now', 'Current: @marek in the link field'),
    ('find_found_new', 'New: Find by @name'),
  ],
  'find-states': [
    ('find_typing_new', 'Typing'),
    ('find_found_new', 'Found'),
    ('find_nobody_new', 'No match'),
    ('find_tor_new', 'Tor not ready'),
    ('find_busy_new', 'Too many searches'),
  ],
  'search-typing': [('s_typing_now', 'Current'), ('s_typing_new', 'New')],
  'search-results': [('s_results_now', 'Current'), ('s_results_new', 'New')],
  'search-nomatch': [('s_nomatch_now', 'Current'), ('s_nomatch_new', 'New')],
  'search-tor': [('s_tor_now', 'Current'), ('s_tor_new', 'New')],
  'search-busy': [('s_busy_now', 'Current'), ('s_busy_new', 'New')],
  'search-word': [
    ('s_word_now', 'Current'),
    ('s_word_new', 'New: asks as you type'),
    ('s_word_newtap', 'New: plain words wait for the tap'),
  ],
  'search-people': [
    ('s_people_now', 'Current: All'),
    ('s_people_new', 'New: People'),
  ],
};

final _cases = <_Case>[
  const _Case('add_now', _Where.add, fresh: false),
  const _Case('add_new', _Where.add),
  const _Case('addtyped_now', _Where.add, fresh: false, text: '@marek'),
  const _Case('find_typing_new', _Where.find, text: 'ma'),
  const _Case('find_found_new', _Where.find, text: 'marek'),
  const _Case('find_nobody_new', _Where.find, text: 'zqxwv'),
  const _Case('find_tor_new', _Where.find, text: 'marek', torUp: false),
  const _Case('find_busy_new', _Where.find, text: 'marek', busy: true),
  for (final fresh in [false, true]) ...[
    _Case(
      's_typing_${fresh ? 'new' : 'now'}',
      _Where.search,
      fresh: fresh,
      text: '@ma',
    ),
    _Case(
      's_results_${fresh ? 'new' : 'now'}',
      _Where.search,
      fresh: fresh,
      text: '@marek',
    ),
    _Case(
      's_nomatch_${fresh ? 'new' : 'now'}',
      _Where.search,
      fresh: fresh,
      text: '@zqxwv',
    ),
    _Case(
      's_tor_${fresh ? 'new' : 'now'}',
      _Where.search,
      fresh: fresh,
      text: '@marek',
      torUp: false,
    ),
    _Case(
      's_busy_${fresh ? 'new' : 'now'}',
      _Where.search,
      fresh: fresh,
      text: '@marek',
      busy: true,
    ),
    _Case(
      's_word_${fresh ? 'new' : 'now'}',
      _Where.search,
      fresh: fresh,
      text: 'marek',
    ),
    _Case(
      's_people_${fresh ? 'new' : 'now'}',
      _Where.search,
      fresh: fresh,
      text: 'mar',
      people: fresh,
    ),
  ],
  const _Case('s_word_newtap', _Where.search, text: 'marek', onWords: false),
];

// pictures: english at 360, light and dark, 100%. german, arabic and 200%
// only run as a check: no overflow, nothing thrown
const _widths = [360.0];
const _themes = [('light', true), ('dark', false)];
const _langs = ['en', 'de', 'ar'];
const _scales = [1.0, 2.0];

String _shot(String c, double w, String theme, String lang, double s) =>
    '${c}_${w.toInt()}_${theme}_${lang}_${(s * 100).toInt()}';

void main() {
  final on = Platform.environment['KRYFO_MOCKS'] == '1';
  late Directory docs;
  setUpAll(() async {
    if (!on) return;
    await loadAppFonts();
    await _icons();
    WidgetsApp.debugAllowBannerOverride = false;
    Directory('test/mock').createSync(recursive: true);
  });

  Future<void> rest(WidgetTester t, [int beats = 6]) async {
    for (var i = 0; i < beats; i++) {
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 160)),
      );
      await t.pump(const Duration(milliseconds: 300));
    }
  }

  for (final c in _cases) {
    for (final w in _widths) {
      for (final (theme, light) in _themes) {
        for (final lang in _langs) {
          for (final scale in _scales) {
            final picture = lang == 'en' && scale == 1;
            if (!picture && !light) continue;
            final name = _shot(c.name, w, theme, lang, scale);
            testWidgets(name, skip: !on, (t) async {
              SharedPreferences.setMockInitialValues({
                'battery_opt_prompt_seen': true,
                'miui_autostart_prompt_seen': true,
              });
              FlutterSecureStorage.setMockInitialValues({
                'send_mode': 'private',
              });
              docs = Directory.systemTemp.createTempSync('find_name_mock');
              final m = t.binding.defaultBinaryMessenger;
              m.setMockMethodCallHandler(
                const MethodChannel('plugins.flutter.io/path_provider'),
                (_) async => docs.path,
              );
              m.setMockMethodCallHandler(
                SystemChannels.textInput,
                (_) async => null,
              );
              addTearDown(() {
                m.setMockMethodCallHandler(
                  const MethodChannel('plugins.flutter.io/path_provider'),
                  null,
                );
                m.setMockMethodCallHandler(SystemChannels.textInput, null);
                docs.deleteSync(recursive: true);
              });
              // the search's canned answer, per case
              final q = c.text.replaceAll('@', '');
              peoplePostForTest = (url, body) async => _search(q, c.busy);
              addTearDown(() => peoplePostForTest = null);
              handleFetchForTest = (url) async => _exact(url, c.busy);
              nameIdOfForTest = (pub) => pub == _pub ? _words : 'no-such-id';
              addTearDown(() {
                handleFetchForTest = null;
                nameIdOfForTest = null;
              });
              HaloColors.setLight(light);
              addTearDown(() => HaloColors.setLight(false));
              findNameNew = c.fresh;
              findNameOnWords = c.onWords;
              addTearDown(() {
                findNameNew = false;
                findNameOnWords = true;
              });
              lockState.openForTest();
              await t.runAsync(
                () => devWorld(
                  chats: [
                    ('lamp-bridge-follow', 5, false),
                    ('pencil-rush-cloud', 4, false),
                    ('button-harvest-plume', 3, false),
                  ],
                ),
              );
              await t.runAsync(() async {
                for (final (id, nick) in [
                  ('lamp-bridge-follow', 'Marek'),
                  ('pencil-rush-cloud', 'Marta Nowak'),
                  ('button-harvest-plume', 'Jonas'),
                ]) {
                  await devMem.update(
                    'contacts',
                    {'nickname': nick},
                    where: 'halo_id = ?',
                    whereArgs: [id],
                  );
                }
                await appState.refreshContacts();
              });
              appState.sendModeForTest = 'private';
              appState.setTorStatusForTest(
                c.torUp ? TorStatus.reachable : TorStatus.starting,
              );
              appState.setRouteOKForTest(c.torUp);
              addTearDown(() {
                appState.setTorStatusForTest(TorStatus.off);
                appState.setRouteOKForTest(false);
                appState.sendModeForTest = 'balanced';
              });
              final homeKey = GlobalKey();
              await devOpen(
                t,
                c.where == _Where.search
                    ? const SearchScreen()
                    : KeyedSubtree(key: homeKey, child: devHome()),
                size: Size(w * 2, (w == 360 ? 780 : 892) * 2),
                ratio: 2,
                still: true,
                locale: Locale(lang),
                scale: scale,
              );
              await rest(t, 2);
              if (c.where == _Where.search) {
                if (c.people) {
                  await t.tap(find.text(l10n.searchPeople).first);
                  await t.pump(const Duration(milliseconds: 300));
                }
                await t.enterText(find.byType(TextField).first, c.text);
              } else {
                showAddContact(homeKey.currentContext!);
                await rest(t, 2);
                if (c.where == _Where.find) {
                  await t.tap(find.byKey(const ValueKey('findNameRow')));
                  await rest(t, 2);
                  await t.enterText(
                    find.byKey(const ValueKey('findNameField')),
                    c.text,
                  );
                } else if (c.text.isNotEmpty) {
                  await t.enterText(find.byType(TextField).first, c.text);
                }
              }
              await t.pump(const Duration(milliseconds: 700));
              await rest(t);
              // no caret in the picture
              FocusManager.instance.primaryFocus?.unfocus();
              await t.pump(const Duration(milliseconds: 400));
              expect(t.takeException(), isNull);
              if (picture) {
                await expectLater(
                  find.byType(Navigator).first,
                  matchesGoldenFile('mock/$name.png'),
                );
              }
              await devClose(t);
            });
          }
        }
      }
    }
  }

  // each case's phones side by side, a label over each
  test('sheets', skip: !on, () {
    final out = Directory('test/mock/sheets')..createSync(recursive: true);
    for (final e in _sheets.entries) {
      for (final w in _widths) {
        for (final (theme, _) in _themes) {
          for (final lang in ['en']) {
            for (final scale in [1.0]) {
              final shots = [
                for (final (c, label) in e.value)
                  (
                    img.decodePng(
                      File(
                        'test/mock/${_shot(c, w, theme, lang, scale)}.png',
                      ).readAsBytesSync(),
                    )!,
                    label,
                  ),
              ];
              const gap = 40;
              const head = 70;
              final pw = shots.first.$1.width;
              final ph = shots.first.$1.height;
              final sheet = img.Image(
                width: shots.length * pw + (shots.length + 1) * gap,
                height: ph + head + gap,
              );
              img.fill(sheet, color: img.ColorRgb8(236, 232, 226));
              for (var i = 0; i < shots.length; i++) {
                final x = gap + i * (pw + gap);
                img.drawString(
                  sheet,
                  shots[i].$2,
                  font: img.arial48,
                  x: x,
                  y: 12,
                  color: img.ColorRgb8(20, 20, 20),
                );
                img.compositeImage(sheet, shots[i].$1, dstX: x, dstY: head);
              }
              File(
                '${out.path}/${e.key}_${w.toInt()}dp_${theme}_${lang}_${(scale * 100).toInt()}pct.png',
              ).writeAsBytesSync(img.encodePng(sheet));
            }
          }
        }
      }
    }
  });
}
