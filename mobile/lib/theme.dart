// SPDX-License-Identifier: GPL-3.0-or-later
// kryfo design tokens: colour and type, in one place.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dlog.dart';
import 'l10n/l10n.dart';

class _Palette {
  final Color ink, surface, surface2, surface3, line, line2;
  final Color text, text2, text3, warm;
  final Color green, greenSoft, violet, rose, sky;
  final Color bubbleIn;
  const _Palette({
    required this.ink,
    required this.surface,
    required this.surface2,
    required this.surface3,
    required this.line,
    required this.line2,
    required this.text,
    required this.text2,
    required this.text3,
    required this.warm,
    required this.green,
    required this.greenSoft,
    required this.violet,
    required this.rose,
    required this.sky,
    required this.bubbleIn,
  });
}

const _dark = _Palette(
  ink: Color(0xFF0D0B09),
  surface: Color(0xFF161310),
  surface2: Color(0xFF201C17),
  surface3: Color(0xFF2A251F),
  line: Color(0xFF2F2922),
  line2: Color(0xFF3D3629),
  text: Color(0xFFF5F1EA),
  text2: Color(0xFFC8C0B5),
  text3: Color(0xFFA79E92),
  warm: Color(0xFFD6CCBE),
  green: Color(0xFF34D399),
  greenSoft: Color(0x2434D399),
  violet: Color(0xFFA78BFA),
  rose: Color(0xFFF472B6),
  // relay's colour, the pill and the chat header
  sky: Color(0xFF4BB8C9),
  bubbleIn: Color(0xFF3B332A),
);

const _light = _Palette(
  ink: Color(0xFFF2ECDF),
  surface: Color(0xFFEBE4D5),
  surface2: Color(0xFFE2DAC8),
  surface3: Color(0xFFD8CEB9),
  line: Color(0xFFCBBFA8),
  line2: Color(0xFFBAAC90),
  text: Color(0xFF1C1813),
  text2: Color(0xFF57503F),
  text3: Color(0xFF554E44),
  warm: Color(0xFF5F4E38),
  green: Color(0xFF0E9D6C),
  greenSoft: Color(0x1F0E9D6C),
  violet: Color(0xFF6F4FD1),
  rose: Color(0xFFCE3F84),
  // 5.4:1 on surface, mono 10 needs 4.5
  sky: Color(0xFF0A5F95),
  bubbleIn: Color(0xFFDDD3BE),
);

/// one accent in one theme: the colour, a deeper one for gradients and
/// presses, a faint wash, what is written on it, and the tone it takes as
/// words of its own (4.5:1 on every ground a line of it sits on)
class AccentTones {
  final Color accent, deep, soft, on, text;
  const AccentTones(this.accent, this.deep, this.soft, this.on, this.text);
}

/// the colour buttons, own bubbles, links and the nav pill wear: chrome
/// only. a status or a warning never takes it (HaloColors.warn). the app
/// icon and notifications keep the wax whatever is picked.
/// every tone is held to its contrast, and kept clear of the status
/// colours, in accent_contrast_test.
enum HaloAccent {
  // the brand wax. the name stays yellow: it is what settings saved
  yellow(
    dark: AccentTones(
      Color(0xFFE58A2B),
      Color(0xFFC8701A),
      Color(0x24E58A2B),
      Color(0xFF1A0F04),
      Color(0xFFE58A2B),
    ),
    // the wax itself is ~2.2:1 on the light pages, so light wears its
    // deeper shade with the cream on it
    light: AccentTones(
      Color(0xFFA45D14),
      Color(0xFF8E5011),
      Color(0x1FA45D14),
      Color(0xFFFFFBF4),
      Color(0xFF7E4407),
    ),
  ),
  grey(
    dark: AccentTones(
      Color(0xFFC9C3B9),
      Color(0xFFA39D93),
      Color(0x24C9C3B9),
      Color(0xFF1A1714),
      Color(0xFFC9C3B9),
    ),
    light: AccentTones(
      Color(0xFF5C564C),
      Color(0xFF45403A),
      Color(0x1F5C564C),
      Color(0xFFFFFBF4),
      Color(0xFF5B554B),
    ),
  ),
  // a deep purple that leans to orchid, away from the violet tor and
  // groups wear
  purple(
    dark: AccentTones(
      Color(0xFF9D4ED1),
      Color(0xFF8837BA),
      Color(0x249D4ED1),
      Color(0xFFFFFBF4),
      Color(0xFFF55AFD),
    ),
    light: AccentTones(
      Color(0xFFAA30BA),
      Color(0xFF930DA3),
      Color(0x1FAA30BA),
      Color(0xFFFFFBF4),
      Color(0xFF930DA3),
    ),
  ),
  lime(
    dark: AccentTones(
      Color(0xFFABDB47),
      Color(0xFF9CCA32),
      Color(0x24ABDB47),
      Color(0xFF1A1418),
      Color(0xFFABDB47),
    ),
    light: AccentTones(
      Color(0xFF4D7800),
      Color(0xFF3E6204),
      Color(0x1F4D7800),
      Color(0xFFFFFBF4),
      Color(0xFF3D6002),
    ),
  ),
  // a wine red, kept apart from the rose that errors and warnings wear
  velvet(
    dark: AccentTones(
      Color(0xFFC83E4E),
      Color(0xFF9C2B39),
      Color(0x1FC83E4E),
      Color(0xFFFFF7F5),
      Color(0xFFEF7E60),
    ),
    light: AccentTones(
      Color(0xFF92202E),
      Color(0xFF721824),
      Color(0x1F92202E),
      Color(0xFFFFFBF4),
      Color(0xFF92202E),
    ),
  ),
  // a royal blue, apart from the sky relay wears and tor's violet
  blue(
    dark: AccentTones(
      Color(0xFF359CFC),
      Color(0xFF1F8CEB),
      Color(0x24359CFC),
      Color(0xFF1A1418),
      Color(0xFF97CEFF),
    ),
    light: AccentTones(
      Color(0xFF1B3FCC),
      Color(0xFF0E24B4),
      Color(0x1F1B3FCC),
      Color(0xFFFFFBF4),
      Color(0xFF1B3FCC),
    ),
  );

  final AccentTones dark, light;
  const HaloAccent({required this.dark, required this.light});

  AccentTones tones(bool light) => light ? this.light : dark;

  static HaloAccent byName(String? name) {
    for (final a in values) {
      if (a.name == name) return a;
    }
    return yellow;
  }
}

/// the old yellow: warnings and someone's look (avatars, the gold tier),
/// never the brand accent
const _gold = (
  dark: AccentTones(
    Color(0xFFF59E0B),
    Color(0xFFD97706),
    Color(0x24F59E0B),
    Color(0xFF1A0F04),
    Color(0xFFF59E0B),
  ),
  light: AccentTones(
    Color(0xFFA55F06),
    Color(0xFF8F5205),
    Color(0x1FA55F06),
    Color(0xFFFFFBF4),
    Color(0xFF824900),
  ),
);

class HaloColors {
  static const Color amberInk = Color(0xFF1A0F04);
  static const Color qrPaper = Color(0xFFF5F1EA);
  static const Color qrInk = Color(0xFF161310);
  static const Color qrAmber = Color(0xFF8A4B0E);
  static const Color qrViolet = Color(0xFF4C2F9E);

  static _Palette _p = _dark;
  static HaloAccent _accent = HaloAccent.yellow;
  static AccentTones _a = HaloAccent.yellow.dark;
  static bool get isLight => identical(_p, _light);
  static HaloAccent get accent => _accent;
  static void setLight(bool v) {
    _p = v ? _light : _dark;
    _a = _accent.tones(v);
  }

  static void setAccent(HaloAccent a) {
    _accent = a;
    _a = a.tones(isLight);
  }

  static Color get ink => _p.ink;
  static Color get surface => _p.surface;
  static Color get surface2 => _p.surface2;
  static Color get surface3 => _p.surface3;
  static Color get line => _p.line;
  static Color get line2 => _p.line2;
  static Color get text => _p.text;
  static Color get text2 => _p.text2;
  static Color get text3 => _p.text3;
  static Color get warm => _p.warm;
  static Color get bubbleIn => _p.bubbleIn;
  static Color get green => _p.green;
  static Color get greenSoft => _p.greenSoft;
  static Color get violet => _p.violet;
  static Color get rose => _p.rose;
  static Color get sky => _p.sky;

  // the picked accent
  static Color get amber => _a.accent;
  static Color get amberDeep => _a.deep;
  static Color get amberSoft => _a.soft;
  static Color get onAmber => _a.on;
  // the accent as a line of words: a mention, a small label
  static Color get amberText => _a.text;
  // the accent's words on its own on colour (a chip or a button inside your
  // bubble): the accent itself, 4.5:1 there as its on colour is to it
  static Color get amberOnOn => _a.accent;

  // the yellow, whatever the accent: avatars and the gold tier are
  // someone's look, not the app's
  static AccentTones get _y => isLight ? _gold.light : _gold.dark;
  static AccentTones get gold => _y;
  static Color get yellow => _y.accent;
  static Color get yellowDeep => _y.deep;
  static Color get onYellow => _y.on;

  // a status that needs a look (offline, connecting, a key that changed, a
  // name not checked): the yellow, never the accent, so it reads the same
  // whatever is picked and no accent passes for it
  static Color get warn => _y.accent;
  // status words: tor ready and fast. light needs darker ink for 4.5:1
  static Color get greenText =>
      isLight ? const Color(0xFF096545) : const Color(0xFF34D399);
  static Color get violetText =>
      isLight ? const Color(0xFF5E3BCC) : const Color(0xFFB79CFF);
  // error words: light rose needs darker ink for 4.5:1, dark rose passes
  static Color get roseText =>
      isLight ? const Color(0xFF9F2962) : const Color(0xFFF472B6);
  static Color get warnText => _y.text;

  /// the tone words take when they wear [c]: a status accent's text twin,
  /// anything else as it is
  static Color wordsIn(Color c) {
    if (c == rose) return roseText;
    if (c == green) return greenText;
    if (c == violet) return violetText;
    if (c == warn) return warnText;
    if (c == amber) return amberText;
    return c;
  }

  static Color get onWarn => _y.on;

  /// a video file's tile, apart from the sky that code wears
  static Color get fileBlue =>
      isLight ? const Color(0xFF1B4FB0) : const Color(0xFF60A5FA);

  /// the extension written on a file's tile
  static Color get onFileBadge => isLight ? const Color(0xFFFFFFFF) : amberInk;

  /// words on a filled violet button: the dark ink is ~3.3:1 on the light
  /// theme's violet, white is 5.6:1
  static Color get onViolet => isLight ? const Color(0xFFFFFFFF) : amberInk;

  /// a rose button's fill: a shade under the light rose, so white on it
  /// reaches 4.5:1
  static Color get roseFill => isLight ? const Color(0xFFC93D80) : rose;
  static Color get onRose => isLight ? const Color(0xFFFFFFFF) : amberInk;
}

// persian, arabic and urdu join their letters. letter spacing pulls the
// joins apart, and their fonts have no italic, so a slant would be faked: in
// those languages text is set with no tracking and upright (the accent
// words keep their colour).
bool get _joinedScript =>
    const {'fa', 'ar', 'ur'}.contains(l10nLocale.languageCode);

// devanagari and bengali hang a word from one line along its top, which
// tracking breaks into pieces; burmese stacks its letters and marks. their
// fonts have no italic either
bool get _stacked => const {'hi', 'bn', 'my'}.contains(l10nLocale.languageCode);

// japanese, korean and amharic have no italic: a slant would be faked
bool get _noItalic =>
    _joinedScript ||
    _stacked ||
    const {'ja', 'ko', 'am'}.contains(l10nLocale.languageCode);

/// letter spacing, or none where the script joins its letters
double track(double v) => _joinedScript || _stacked ? 0 : v;

/// italic, or upright where the script has no italic
FontStyle slant() => _noItalic ? FontStyle.normal : FontStyle.italic;

// the japanese or korean subset, in that language only: elsewhere a han
// character it has would come out in a different hand from the phone's
// next to it
List<String> get _cjk => switch (l10nLocale.languageCode) {
  'ja' => const ['Noto Sans JP'],
  'ko' => const ['Noto Sans KR'],
  _ => const [],
};

class HaloType {
  // what draws the letters our own fonts do not have. flutter asks these,
  // in order, for any character the family lacks, before the phone's fonts;
  // they carry only cyrillic, arabic, devanagari, bengali, burmese and
  // ethiopic, so latin never reaches them. jetbrains mono has cyrillic
  // itself; nothing monospaced has the others.
  static const serifFallback = [
    'Noto Serif Cyrillic',
    'Noto Naskh Arabic',
    ..._indic,
  ];
  static const sansFallback = [
    'Noto Sans Cyrillic',
    'Noto Sans Arabic',
    ..._indic,
  ];
  static const monoFallback = ['Noto Sans Arabic', ..._indic];
  static const _indic = [
    'Noto Sans Devanagari',
    'Noto Sans Bengali',
    'Noto Sans Myanmar',
    'Noto Sans Ethiopic',
  ];

  // instrument sans has no vietnamese letters with stacked or hooked accents
  // (ế, ự, ỹ...), and a fallback letter mid-word shows in another typeface,
  // so vietnamese uses noto sans throughout. fraunces and jetbrains mono
  // have them.
  static String get sansFamily => _joinedScript
      ? 'Noto Sans Arabic'
      : l10nLocale.languageCode == 'vi'
      ? 'Noto Sans Vietnamese'
      : 'Instrument Sans';

  // in persian, arabic and urdu the arabic-script font leads and ours follow
  // for the latin words. led by fraunces, a zero-width non-joiner leaves the
  // letters after it unjoined.
  static String get serifFamily =>
      _joinedScript ? 'Noto Naskh Arabic' : 'Fraunces';
  static String get monoFamily =>
      _joinedScript ? 'Noto Sans Arabic' : 'JetBrains Mono';
  static List<String> get serifFallbackNow => _joinedScript
      ? const ['Fraunces', 'Noto Serif Cyrillic', ..._indic]
      : [..._cjk, ...serifFallback];
  // vietnamese's noto subset has no arrows (continue →): instrument sans
  // draws them
  static List<String> get sansFallbackNow => _joinedScript
      ? const ['Instrument Sans', 'Noto Sans Cyrillic', ..._indic]
      : l10nLocale.languageCode == 'vi'
      ? const ['Instrument Sans', ...sansFallback]
      : [..._cjk, ...sansFallback];
  static List<String> get monoFallbackNow => _joinedScript
      ? const ['JetBrains Mono', ..._indic]
      : [..._cjk, ...monoFallback];

  // devanagari's and bengali's vowel signs stand above and below the
  // letters, burmese stacks higher still: a line set as tight as a latin
  // headline would touch the next one
  static double _lineHeight(double h) {
    if (!_stacked) return h;
    final least = l10nLocale.languageCode == 'my' ? 1.45 : 1.3;
    return h < least ? least : h;
  }

  static TextStyle serif({
    double size = 26,
    FontWeight weight = FontWeight.w400,
    Color? color,
    bool italic = false,
    double height = 1.05,
    double letter = -0.015,
  }) => TextStyle(
    fontFamily: serifFamily,
    fontFamilyFallback: serifFallbackNow,
    fontSize: size,
    fontWeight: weight,
    fontStyle: italic ? slant() : FontStyle.normal,
    color: color ?? HaloColors.text,
    height: _lineHeight(height),
    letterSpacing: track(letter),
  );

  // a pushed page's title, in its app bar or its own header row
  static TextStyle pageTitle() =>
      serif(size: 18, italic: true, color: HaloColors.text);

  static TextStyle sans({
    double size = 13,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double height = 1.5,
    double letter = 0,
  }) => TextStyle(
    fontFamily: sansFamily,
    fontFamilyFallback: sansFallbackNow,
    fontSize: size,
    fontWeight: weight,
    color: color ?? HaloColors.text,
    height: _lineHeight(height),
    letterSpacing: track(letter),
  );

  // a message's words, in a bubble or under its photo: one style for both,
  // dark only on the amber of ours
  static TextStyle message({required bool onAmber, double height = 1.4}) =>
      sans(
        size: 14,
        color: onAmber ? HaloColors.onAmber : HaloColors.text,
        height: height,
      );

  static TextStyle mono({
    double size = 11,
    FontWeight weight = FontWeight.w500,
    Color? color,
    double letter = 0.12,
  }) => TextStyle(
    fontFamily: monoFamily,
    fontFamilyFallback: monoFallbackNow,
    fontSize: size,
    fontWeight: weight,
    color: color ?? HaloColors.text,
    letterSpacing: track(letter),
  );
}

// bar icons by theme. the bars stay transparent from MainActivity: a colour
// here makes the engine call window setters android 15 deprecates.
// [underNav] false: the app stops above the navigation bar (android 9 and
// older are not edge to edge), which is then dark whatever the theme.
// [buttons]: three buttons, which some phones (one ui) draw on a black bar
// of their own: light buttons there in both themes
SystemUiOverlayStyle haloOverlayStyle({
  bool underNav = true,
  bool buttons = false,
}) {
  final pale = HaloColors.isLight;
  return SystemUiOverlayStyle(
    statusBarIconBrightness: pale ? Brightness.dark : Brightness.light,
    statusBarBrightness: pale ? Brightness.light : Brightness.dark,
    systemNavigationBarIconBrightness: pale && underNav && !buttons
        ? Brightness.dark
        : Brightness.light,
  );
}

/// a three-button bar is at least this tall; a gesture handle's is shorter
const kButtonBarMin = 40.0;

/// the bar icons for where [context] sits: above or under the navigation
/// bar, and whether that bar holds three buttons
SystemUiOverlayStyle haloOverlayFor(BuildContext context) {
  final nav = MediaQuery.viewPaddingOf(context).bottom;
  return haloOverlayStyle(underNav: nav > 0, buttons: nav >= kButtonBarMin);
}

/// light icons, for screens that are black in both themes
const haloOverlayOnDark = SystemUiOverlayStyle(
  statusBarIconBrightness: Brightness.light,
  statusBarBrightness: Brightness.dark,
  systemNavigationBarIconBrightness: Brightness.light,
);

ThemeData buildHaloTheme() {
  final base = HaloColors.isLight
      ? ThemeData.light(useMaterial3: true)
      : ThemeData.dark(useMaterial3: true);
  final scheme =
      (HaloColors.isLight
              ? const ColorScheme.light()
              : const ColorScheme.dark())
          .copyWith(
            surface: HaloColors.surface,
            onSurface: HaloColors.text,
            primary: HaloColors.amberText,
            onPrimary: HaloColors.onAmber,
            secondary: HaloColors.violet,
            error: HaloColors.rose,
          );
  return base.copyWith(
    materialTapTargetSize: MaterialTapTargetSize.padded,
    scaffoldBackgroundColor: HaloColors.surface,
    canvasColor: HaloColors.surface,
    colorScheme: scheme,
    textTheme: base.textTheme.apply(
      fontFamily: HaloType.sansFamily,
      fontFamilyFallback: HaloType.sansFallbackNow,
      bodyColor: HaloColors.text,
      displayColor: HaloColors.text,
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    // a page scrolled under a bar leaves it plain: material would tint it
    // with the amber and lift it
    appBarTheme: AppBarThemeData(
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: haloOverlayStyle(),
    ),
    // every app bar's back is the same chevron the custom bars draw
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (_) => const Icon(Icons.chevron_left, size: 26),
    ),
  );
}

// ids and crypto addresses are worth stealing, and any app the user pastes
// into can read the clipboard, so they come back out after a minute. only
// if they are still what we put there: the user may have copied since.
Timer? _clipTimer;

// what kryfo put on the clipboard last, and whether a hidden chat or the
// decoy was open then
String? _ourClip;
bool _ourClipQuiet = false;

/// true while what is copied comes from a hidden chat or the decoy: the app
/// sets it
bool Function() clipGoesWithLock = () => false;

/// [value] on the clipboard, marked sensitive for the keyboard's history and
/// the android 13 preview. [kept]: a message's words, which stay until the
/// next lock or a switch of pin, not a minute
Future<void> copySensitive(String value, {bool kept = false}) async {
  // the plain clipboard is the fallback
  var done = false;
  try {
    done =
        await const MethodChannel(
          'halo/platform',
        ).invokeMethod<bool>('copySensitive', {'text': value}) ??
        false;
  } catch (_) {
    // no such call here: the plain clipboard below
  }
  if (!done) await Clipboard.setData(ClipboardData(text: value));
  _ourClip = value;
  _ourClipQuiet = clipGoesWithLock();
  _clipTimer?.cancel();
  if (kept) return;
  _clipTimer = Timer(const Duration(seconds: 60), () => _clearIfOurs(value));
}

Future<void> _clearIfOurs(
  String? value, {
  bool force = false,
  bool any = false,
}) async {
  try {
    final cleared = await const MethodChannel('halo/platform')
        .invokeMethod<bool>('clearClip', {
          'text': value ?? '',
          'force': force,
          'any': any,
        });
    if (cleared != null) {
      if (_ourClip == value) _ourClip = null;
      return;
    }
  } catch (_) {
    // no such call here: the plain clipboard below
  }
  try {
    final now = await Clipboard.getData(Clipboard.kTextPlain);
    if (any || now?.text == value || (force && now == null)) {
      await Clipboard.setData(const ClipboardData(text: ''));
    }
    if (_ourClip == value) _ourClip = null;
  } catch (e) {
    dlog('clipboard: not cleared (${e.runtimeType})');
  }
}

/// what kryfo copied comes off the clipboard if it is still there.
/// [quietOnly]: only a copy from a hidden chat or the decoy, which goes with
/// a lock or the hidden chats' close as their shared files do; a switch of
/// pin takes any. such a copy goes even when android hides the clipboard
/// from the background. [all]: whatever is on it, as a hidden chats or
/// decoy session ends (a field's own copy or cut is not ours to track, and
/// the person is leaving kryfo). a [wipe] the same
Future<void> dropOurClip({
  bool quietOnly = false,
  bool all = false,
  bool wipe = false,
}) async {
  final any = all || wipe;
  final v = _ourClip;
  if (!any && (v == null || (quietOnly && !_ourClipQuiet))) return;
  _clipTimer?.cancel();
  await _clearIfOurs(v, force: any || _ourClipQuiet, any: any);
  if (any) _ourClip = null;
}

/// a clip kryfo put there in an earlier run, known by its label: off as the
/// decoy opens, when nothing of this run remembers it
Future<void> dropLabelledClip() async {
  try {
    await const MethodChannel(
      'halo/platform',
    ).invokeMethod<bool>('clearOurClip');
  } catch (_) {
    // no such call here: nothing is labelled
  }
}

@visibleForTesting
({String? value, bool quiet}) get ourClipForTest =>
    (value: _ourClip, quiet: _ourClipQuiet);

// the app's scaffold messenger, set on the MaterialApp. toasts use the root
// overlay below
final GlobalKey<ScaffoldMessengerState> haloMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

/// the root overlay, set at start. a toast lives there, over every route
/// and sheet, so it never depends on the screen that asked for it
OverlayState? Function()? haloToastOverlay;

OverlayEntry? _toastEntry;
// every toast on the overlay, drawn yet or not, until it is off it
final _toastKeys = <OverlayEntry, GlobalKey<_ToastState>>{};

void _dropToast(OverlayEntry e) {
  if (_toastKeys.remove(e) != null) e.remove();
}

/// the app lock's say, set at start: a toast shown while it is up waits
/// for it to lift
Future<void> Function(Future<void> Function() act)? haloWhenOpen;

/// [still], when given, is asked again right before it shows: one that
/// waited for the lock is dropped if it no longer fits where it lands
void showHaloToast(
  BuildContext context,
  String message, {
  bool Function()? still,
}) => _toastWhenOpen(context, message, still);

/// [showHaloToast] for work that outlives the screen that began it: shown
/// wherever the person is, once the lock is not up
void showHaloToastAnywhere(String message, {bool Function()? still}) =>
    _toastWhenOpen(null, message, still);

void _toastWhenOpen(
  BuildContext? context,
  String message,
  bool Function()? still,
) {
  // nothing to say, nothing shown: a link that opened a chat says it so
  if (message.isEmpty) return;
  void show() {
    if (still == null || still()) _showHaloToast(context, message);
  }

  final later = haloWhenOpen;
  if (later == null) {
    show();
  } else {
    unawaited(later(() async => show()));
  }
}

/// the in-app banner's own clear, set at start
void Function()? haloClearBanner;

/// the lock is going up: no toast or banner stays on screen
void haloClearToasts() {
  _toastEntry = null;
  for (final e in List.of(_toastKeys.keys)) {
    _dropToast(e);
  }
  haloMessengerKey.currentState?.clearSnackBars();
  haloClearBanner?.call();
}

void _showHaloToast(BuildContext? context, String message) {
  var overlay = haloToastOverlay?.call();
  if (overlay == null) {
    if (context == null || !context.mounted) return;
    try {
      overlay = Overlay.maybeOf(context, rootOverlay: true);
    } catch (_) {
      return;
    }
  }
  if (overlay == null) return;
  final prev = _toastEntry;
  if (prev != null) {
    final shown = _toastKeys[prev]?.currentState;
    if (shown != null) {
      shown.leave();
    } else {
      _dropToast(prev);
    }
  }
  final key = GlobalKey<_ToastState>();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _Toast(
      key: key,
      message: message,
      onGone: () {
        _dropToast(entry);
        if (identical(_toastEntry, entry)) _toastEntry = null;
      },
    ),
  );
  _toastKeys[entry] = key;
  _toastEntry = entry;
  overlay.insert(entry);
}

class _Toast extends StatefulWidget {
  final String message;
  final VoidCallback onGone;
  const _Toast({super.key, required this.message, required this.onGone});
  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    reverseDuration: const Duration(milliseconds: 180),
  );
  Timer? _timer;
  bool _leaving = false;
  double _drag = 0;

  @override
  void initState() {
    super.initState();
    _c.forward();
    _timer = Timer(const Duration(milliseconds: 3500), leave);
  }

  void leave() {
    if (_leaving || !mounted) return;
    _leaving = true;
    _timer?.cancel();
    _c.reverse().whenComplete(widget.onGone);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final still = mq.disableAnimations;
    return Positioned(
      left: 16,
      right: 16,
      top: mq.padding.top + 58,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, child) {
          final t = _c.value;
          if (still) return Opacity(opacity: t, child: child);
          // in: a drop with a little overshoot. out: up and gone
          final e = _leaving
              ? Curves.easeIn.transform(t)
              : Curves.easeOutBack.transform(t);
          return Opacity(
            opacity: t.clamp(0.0, 1.0),
            child: Transform.translate(
              offset: Offset(0, (1 - e) * -14 + _drag),
              child: Transform.scale(scale: 0.96 + 0.04 * e, child: child),
            ),
          );
        },
        child: GestureDetector(
          onTap: leave,
          onVerticalDragUpdate: (d) =>
              setState(() => _drag = (_drag + d.delta.dy).clamp(-80.0, 0.0)),
          onVerticalDragEnd: (d) {
            if (_drag < -24 || d.velocity.pixelsPerSecond.dy < -300) {
              leave();
            } else {
              setState(() => _drag = 0);
            }
          },
          child: Semantics(
            container: true,
            liveRegion: true,
            child: HaloToastBox(widget.message),
          ),
        ),
      ),
    );
  }
}

/// a toast's card: its words on the raised surface, a thin amber edge
class HaloToastBox extends StatelessWidget {
  final String message;
  const HaloToastBox(this.message, {super.key});

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: HaloColors.amber.withValues(alpha: 0.4),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: HaloColors.ink.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Text(
        message,
        style: HaloType.sans(size: 13, color: HaloColors.text),
      ),
    ),
  );
}
