// SPDX-License-Identifier: GPL-3.0-or-later
// home header layouts side by side, to pick one (0.6.4). renders
// only with KRYFO_MOCKS=1 and --update-goldens, into test/mock/, which is
// never committed. each shot also writes how big the date and the words
// really are after their fit, to test/mock/home_head_sizes.tsv
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/l10n/dates.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_state.dart';
import 'package:kryfo/main.dart' show AppStateRoute, appState;
import 'package:kryfo/screens/home_screen.dart';
import 'package:kryfo/theme.dart';
import 'package:kryfo/widgets/motion.dart' show TorStatus;
import 'package:shared_preferences/shared_preferences.dart';

import 'dev_chat_fakes.dart';
import 'narrow_settings.dart' show loadAppFonts;

const _id = 'pearl-mushroom-cabin';
// the longest weekday and month in german
final _day = DateTime(2026, 9, 24, 10);

Future<void> _icons() async {
  final f = File(
    '${Platform.environment['FLUTTER_ROOT'] ?? '${Platform.environment['HOME']}/flutter'}'
    '/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  final l = FontLoader('MaterialIcons')
    ..addFont(f.readAsBytes().then((b) => ByteData.sublistView(b)));
  await l.load();
}

// the shown size of [text]: its font size, the text scale it was given and
// the fit around it
String _shown(WidgetTester t, String text, double font) {
  final f = find.text(text);
  if (f.evaluate().isEmpty) return '-';
  final para = t.renderObject<RenderBox>(f.first);
  final fit = find.ancestor(of: f.first, matching: find.byType(FittedBox));
  var k = 1.0;
  if (fit.evaluate().isNotEmpty) {
    final box = t.renderObject<RenderBox>(fit.first);
    k = (box.size.width / para.size.width).clamp(0.0, 1.0);
  }
  final w = t.widget<Text>(f.first);
  final s =
      w.textScaler?.scale(1) ??
      MediaQuery.textScalerOf(t.element(f.first)).scale(1);
  return (font * s * k).toStringAsFixed(1);
}

void main() {
  final on = Platform.environment['KRYFO_MOCKS'] == '1';
  final out = File('test/mock/home_head_sizes.tsv');
  setUpAll(() async {
    if (!on) return;
    await loadAppFonts();
    await _icons();
    out.parent.createSync(recursive: true);
    out.writeAsStringSync(
      'look\twidth\ttheme\tlang\tscale\tweekday\tdate\twords\n',
    );
  });

  for (final look in HomeHeadLook.values) {
    for (final w in [360.0, 412.0]) {
      for (final (theme, light) in [('light', true), ('dark', false)]) {
        for (final lang in ['en', 'de', 'ar']) {
          for (final scale in [1.0, 2.0]) {
            final name =
                '${look.name}_${w.toInt()}_${theme}_${lang}_${(scale * 100).toInt()}';
            testWidgets(name, skip: !on, (t) async {
              SharedPreferences.setMockInitialValues({
                'battery_opt_prompt_seen': true,
                'miui_autostart_prompt_seen': true,
              });
              FlutterSecureStorage.setMockInitialValues({
                'send_mode': 'private',
              });
              HaloColors.setLight(light);
              addTearDown(() => HaloColors.setLight(false));
              homeHeadLook = look;
              addTearDown(() => homeHeadLook = HomeHeadLook.now);
              homeClock = () => _day;
              addTearDown(() => homeClock = DateTime.now);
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
              appState.sendModeForTest = 'private';
              appState.setTorStatusForTest(TorStatus.reachable);
              await devOpen(
                t,
                ListenableBuilder(
                  listenable: appState,
                  builder: (_, _) => HomeScreen(
                    haloId: _id,
                    contacts: appState.contacts,
                    devRow: appState.devRow,
                    onAddContact: () {},
                    onNewGroup: () {},
                    onNewRoom: () {},
                    onOpenDev: () {},
                    onOpenSettingsDirect: () {},
                    onOpenChat: (_) {},
                    onOpenGroup: (_) {},
                  ),
                ),
                size: Size(w * 2, (w == 360 ? 780 : 892) * 2),
                ratio: 2,
                still: true,
                locale: Locale(lang),
                scale: scale,
              );
              for (var i = 0; i < 6; i++) {
                await t.runAsync(
                  () => Future<void>.delayed(const Duration(milliseconds: 20)),
                );
                await t.pump(const Duration(milliseconds: 300));
              }
              await t.pump(const Duration(seconds: 2));
              out.writeAsStringSync(
                '${look.name}\t${w.toInt()}\t$theme\t$lang\t$scale\t'
                '${_shown(t, l10n.homeDateWeekday(weekday(_day)), 26)}\t'
                '${_shown(t, dayMonthLong(_day), 26)}\t'
                '${_shown(t, _id, 20)}\n',
                mode: FileMode.append,
              );
              await expectLater(
                find.byType(HomeScreen),
                matchesGoldenFile('mock/home_$name.png'),
              );
              await devClose(t);
            });
          }
        }
      }
    }
  }
}
