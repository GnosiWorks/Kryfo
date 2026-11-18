// SPDX-License-Identifier: GPL-3.0-or-later
// the window's own title bar on windows and gnome: the app's surface, the
// seal and the section's name in the middle, minimize, maximize and close
// in kryfo's shapes. the runner keeps the window's frame and answers the
// system's hit tests from what this bar lays out; with a contrast theme,
// on kde or with the system bar asked for, the system draws its own and
// this one is not built
import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show kSecondaryMouseButton;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;

import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/link_check_pill.dart';
import 'bar_seal.dart';
import 'desktop_mode.dart' show onDesktop;
import 'desktop_paths.dart' show desktopDataDir;

const _channel = MethodChannel('kryfo/desktop');
bool? _said;

void windowTitleDark(bool dark) {
  if (!Platform.isWindows || _said == dark) return;
  _said = dark;
  _channel.invokeMethod<void>('titleDark', dark).catchError((_) {
    _said = null;
  });
}

/// how the bar is drawn: windows' flat buttons or gnome's round ones
enum DeskBarStyle { windows, gnome }

/// one of the window's buttons
enum DeskBarButton { minimize, maximize, close }

/// the window as the runner last said it
class DeskWindow extends ChangeNotifier {
  /// the app draws the bar. false until the runner says so
  bool custom = false;
  bool maximized = false;
  bool active = true;
  DeskBarStyle style = DeskBarStyle.windows;

  /// the pointer on windows' maximize button, which flutter never sees:
  /// 0 away, 1 over it, 2 held down
  int maxButton = 0;

  /// gnome's buttons at the bar's start and end, in the person's order
  List<DeskBarButton> startButtons = const [];
  List<DeskBarButton> endButtons = const [DeskBarButton.close];

  /// what the runner says with 'window' and answers to 'windowState'
  void heard(Object? args) {
    if (args is! Map) return;
    custom = args['custom'] == true;
    maximized = args['max'] == true;
    active = args['active'] != false;
    style = args['style'] == 'gnome'
        ? DeskBarStyle.gnome
        : DeskBarStyle.windows;
    final layout = args['layout'];
    if (layout is String) {
      final sides = barLayoutOf(layout);
      startButtons = sides.$1;
      endButtons = sides.$2;
    }
    if (!custom) maxButton = 0;
    notifyListeners();
  }

  void heardMaxButton(Object? state) {
    final s = state is int ? state.clamp(0, 2) : 0;
    if (s == maxButton) return;
    maxButton = s;
    notifyListeners();
  }
}

final deskWindow = DeskWindow();

// the app's navigator and overlays start under kryfo's bar, the window's
// points do not: these turn the window's into the app's
Offset get _barShift => deskWindow.custom
    ? Offset(0, deskBarHeight(deskWindow.style))
    : Offset.zero;

/// a window point (a pointer's position) as the app's overlays see it
Offset deskToApp(Offset p) => p - _barShift;

/// [box] as the app's overlays see it
Rect deskBoxRect(RenderBox box) =>
    (box.localToGlobal(Offset.zero) & box.size).shift(-_barShift);

/// gtk's decoration layout ("appmenu:close", "close,minimize,maximize:")
/// as the buttons before and after the colon. words that are no button of
/// ours (menu, icon, appmenu) are left out
(List<DeskBarButton>, List<DeskBarButton>) barLayoutOf(String layout) {
  List<DeskBarButton> side(String words) => [
    for (final w in words.split(','))
      ...switch (w.trim()) {
        'minimize' => const [DeskBarButton.minimize],
        'maximize' => const [DeskBarButton.maximize],
        'close' => const [DeskBarButton.close],
        _ => const <DeskBarButton>[],
      },
  ];
  final at = layout.indexOf(':');
  if (at < 0) return (side(layout), const []);
  return (side(layout.substring(0, at)), side(layout.substring(at + 1)));
}

/// asks the runner how the window is framed. a runner without the call
/// keeps the system's bar
Future<void> deskWindowBegin() async {
  if (!onDesktop) return;
  try {
    deskWindow.heard(await _channel.invokeMethod<Object?>('windowState'));
  } catch (_) {}
}

/// the bar tells windows' hit tests where it is: windows only, a test
/// can say otherwise
@visibleForTesting
bool deskBarSaysRects = Platform.isWindows;

void _ask(String method, [Object? args]) {
  _channel.invokeMethod<void>(method, args).catchError((_) {});
}

// the sections on screen, the newest last. a page that names itself sits
// over the tab under it
final _sections = LinkedHashMap<Object, String>.identity();

/// the section's name in the bar: a tab's or the settings'. never a chat's
/// or a person's
final deskSection = ValueNotifier<String?>(null);

void _sectionsChanged() {
  final now = _sections.isEmpty ? null : _sections.values.last;
  // a build may be running: said after it
  scheduleMicrotask(() {
    if (deskSection.value != now &&
        now == (_sections.isEmpty ? null : _sections.values.last)) {
      deskSection.value = now;
    }
  });
}

/// a page names its section for as long as it is on screen: [token] is its
/// own, given again to [deskSectionLeave]
void deskSectionEnter(Object token, String name) {
  if (!onDesktop || _sections[token] == name) return;
  _sections[token] = name;
  _sectionsChanged();
}

void deskSectionLeave(Object token) {
  if (_sections.remove(token) != null) _sectionsChanged();
}

/// names the section for the bar while it is on screen
class DeskSection extends StatefulWidget {
  const DeskSection({super.key, required this.name, required this.child});
  final String name;
  final Widget child;

  @override
  State<DeskSection> createState() => _DeskSectionState();
}

class _DeskSectionState extends State<DeskSection> {
  final _token = Object();

  void _say() => deskSectionEnter(_token, widget.name);

  @override
  void initState() {
    super.initState();
    _say();
  }

  @override
  void didUpdateWidget(DeskSection old) {
    super.didUpdateWidget(old);
    _say();
  }

  @override
  void dispose() {
    deskSectionLeave(_token);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// the app under its bar. the phone gets [child] as it is. [plain] true
/// (the lock is up) leaves only the app's name in the bar
Widget deskFramed(Widget child, {Listenable? watch, bool Function()? plain}) {
  if (!onDesktop) return child;
  return _Framed(watch: watch, plain: plain, child: child);
}

class _Framed extends StatelessWidget {
  const _Framed({required this.child, this.watch, this.plain});
  final Widget child;
  final Listenable? watch;
  final bool Function()? plain;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: deskWindow,
      child: child,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final h = deskWindow.custom ? deskBarHeight(deskWindow.style) : 0.0;
        // the bar is last in the tree and first on the screen: a page's
        // barrier hides from a screen reader what was painted before it,
        // and the window's buttons stay theirs to press
        return Column(
          verticalDirection: VerticalDirection.up,
          children: [
            Expanded(
              child: MediaQuery(
                data: mq.copyWith(
                  size: Size(mq.size.width, mq.size.height - h),
                ),
                child: child!,
              ),
            ),
            if (deskWindow.custom)
              DeskTitleBar(watch: watch, plain: plain)
            else
              const SizedBox.shrink(),
          ],
        );
      },
    );
  }
}

double deskBarHeight(DeskBarStyle s) => s == DeskBarStyle.gnome ? 46 : 32;

const _closeHover = Color(0xFFC42B1C);
const _closePress = Color(0xFFA8251A);

class DeskTitleBar extends StatefulWidget {
  const DeskTitleBar({super.key, this.watch, this.plain});
  final Listenable? watch;
  final bool Function()? plain;

  @override
  State<DeskTitleBar> createState() => _DeskTitleBarState();
}

class _DeskTitleBarState extends State<DeskTitleBar> {
  final _barKey = GlobalKey();
  final _maxKey = GlobalKey();
  final _firstKey = GlobalKey();
  final _lastKey = GlobalKey();
  List<int>? _saidRects;

  // windows answers its hit tests from these: the bar's height, the
  // maximize button and the run of the three buttons, in the view's own
  // pixels
  void _sayRects() {
    if (!mounted || !deskBarSaysRects) return;
    final bar = _barKey.currentContext?.findRenderObject();
    final max = _maxKey.currentContext?.findRenderObject();
    final first = _firstKey.currentContext?.findRenderObject();
    final last = _lastKey.currentContext?.findRenderObject();
    if (bar is! RenderBox || max is! RenderBox) return;
    if (first is! RenderBox || last is! RenderBox) return;
    if (!bar.hasSize || !max.hasSize) return;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    int px(double v) => (v * dpr).round();
    final m = max.localToGlobal(Offset.zero) & max.size;
    final f = first.localToGlobal(Offset.zero);
    final l = last.localToGlobal(Offset.zero) & last.size;
    final rects = [
      px(bar.size.height),
      px(m.left),
      px(m.top),
      px(m.right),
      px(m.bottom),
      px(f.dx),
      px(l.right),
    ];
    if (listEquals(rects, _saidRects)) return;
    _saidRects = rects;
    _ask('titleBar', rects);
  }

  @override
  void dispose() {
    // no bar: the whole view is the app's again
    if (deskBarSaysRects) _ask('titleBar', const [0, 0, 0, 0, 0, 0, 0]);
    super.dispose();
  }

  String _name() {
    if (widget.plain?.call() ?? false) return 'Kryfo';
    return deskSection.value ?? 'Kryfo';
  }

  Widget _button(DeskBarButton b, DeskWindow w, {Key? key, bool edge = false}) {
    final String label = switch (b) {
      DeskBarButton.minimize => l10n.deskBarMinimize,
      DeskBarButton.maximize =>
        w.maximized ? l10n.deskBarRestore : l10n.deskBarMaximize,
      DeskBarButton.close => l10n.commonClose,
    };
    return _BarButton(
      key: key,
      button: b,
      label: label,
      style: w.style,
      active: w.active,
      maximized: w.maximized,
      atEdge: edge && w.maximized,
      // windows keeps the pointer over its maximize button to itself
      forced: b == DeskBarButton.maximize && deskBarSaysRects
          ? w.maxButton
          : null,
      onTap: () => _ask(switch (b) {
        DeskBarButton.minimize => 'windowMin',
        DeskBarButton.maximize => 'windowMax',
        DeskBarButton.close => 'windowClose',
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return ListenableBuilder(
      listenable: Listenable.merge([
        deskWindow,
        deskSection,
        if (widget.watch != null) widget.watch!,
      ]),
      builder: (context, _) {
        final w = deskWindow;
        final gnome = w.style == DeskBarStyle.gnome;
        SchedulerBinding.instance.addPostFrameCallback((_) => _sayRects());
        final name = _name();
        // a linked computer's start check, never over the lock
        final plain = widget.plain?.call() ?? false;
        final ink = w.active ? HaloColors.text : HaloColors.text3;
        final middle = ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Opacity(
                opacity: w.active ? 1 : 0.5,
                child: BarSeal(size: gnome ? 18 : 16),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: AnimatedSwitcher(
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 160),
                  transitionBuilder: (child, a) => FadeTransition(
                    opacity: a,
                    child: AnimatedBuilder(
                      animation: a,
                      builder: (_, c) => Transform.translate(
                        offset: Offset(0, 3 * (1 - a.value)),
                        child: c,
                      ),
                      child: child,
                    ),
                  ),
                  child: Text(
                    name,
                    key: ValueKey(name),
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textScaler: TextScaler.noScaling,
                    style:
                        HaloType.sans(
                          size: gnome ? 14 : 12.5,
                          weight: gnome ? FontWeight.w600 : FontWeight.w500,
                          color: ink,
                        ).copyWith(
                          letterSpacing: 0.12,
                          decoration: TextDecoration.none,
                        ),
                  ),
                ),
              ),
              if (!plain) Flexible(child: LinkCheckPill(small: !gnome, gap: 8)),
            ],
          ),
        );
        final List<Widget> start;
        final List<Widget> end;
        if (gnome) {
          start = [for (final b in w.startButtons) _button(b, w)];
          end = [for (final b in w.endButtons) _button(b, w)];
        } else {
          start = const [];
          end = [
            _button(DeskBarButton.minimize, w, key: _firstKey),
            _button(DeskBarButton.maximize, w, key: _maxKey),
            _button(DeskBarButton.close, w, key: _lastKey, edge: true),
          ];
        }
        // the room one side's buttons take; the name is centred between
        // equal sides
        final sideRoom = gnome
            ? 10.0 +
                  36.0 * (start.length > end.length ? start.length : end.length)
            : 138.0;
        Widget side(List<Widget> buttons) => Row(
          mainAxisSize: MainAxisSize.min,
          spacing: gnome ? 12 : 0,
          children: buttons,
        );
        final bar = Container(
          key: _barKey,
          height: deskBarHeight(w.style),
          color: HaloColors.surface,
          // the buttons keep their side in every language, as the
          // system's do
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Stack(
              children: [
                // behind the buttons: a click on one never meets the drag
                // or the double click
                if (gnome) const Positioned.fill(child: _GnomeDrag()),
                Positioned.fill(
                  left: sideRoom,
                  right: sideRoom,
                  child: IgnorePointer(child: Center(child: middle)),
                ),
                if (start.isNotEmpty)
                  Positioned(
                    left: gnome ? 10 : 0,
                    top: 0,
                    bottom: 0,
                    child: side(start),
                  ),
                Positioned(
                  right: gnome ? 10 : 0,
                  top: 0,
                  bottom: 0,
                  child: side(end),
                ),
              ],
            ),
          ),
        );
        return bar;
      },
    );
  }
}

// gnome leaves the bar's drag, double click and menu to the app: the
// runner does each the way the person set it
class _GnomeDrag extends StatelessWidget {
  const _GnomeDrag();

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (e) {
      if (e.buttons == kSecondaryMouseButton) _ask('windowMenu');
    },
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (_) => _ask('windowDrag'),
      onDoubleTap: () => _ask('windowDouble'),
    ),
  );
}

class _BarButton extends StatefulWidget {
  const _BarButton({
    super.key,
    required this.button,
    required this.label,
    required this.style,
    required this.active,
    required this.maximized,
    required this.atEdge,
    required this.onTap,
    this.forced,
  });
  final DeskBarButton button;
  final String label;
  final DeskBarStyle style;
  final bool active;
  final bool maximized;
  // the close button of a maximized window reaches the screen's corner
  final bool atEdge;
  final VoidCallback onTap;
  // hover (1) and press (2) as the runner says them
  final int? forced;

  @override
  State<_BarButton> createState() => _BarButtonState();
}

class _BarButtonState extends State<_BarButton> {
  bool _over = false;
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final gnome = widget.style == DeskBarStyle.gnome;
    final close = widget.button == DeskBarButton.close;
    final over = widget.forced != null ? widget.forced! >= 1 : _over;
    final down = widget.forced != null ? widget.forced! == 2 : _down;
    final light = HaloColors.isLight;
    Color tint(double dark, double lightA) =>
        HaloColors.text.withValues(alpha: light ? lightA : dark);
    final Color fill;
    if (close && (over || down)) {
      fill = down ? _closePress : _closeHover;
    } else if (gnome) {
      fill = down
          ? tint(0.24, 0.20)
          : over
          ? tint(0.16, 0.13)
          : tint(0.10, 0.08);
    } else {
      fill = down
          ? HaloColors.line2
          : over
          ? HaloColors.surface3
          : HaloColors.surface3.withValues(alpha: 0);
    }
    final ink = close && (over || down)
        ? Colors.white
        : widget.active
        ? HaloColors.text
        : HaloColors.text3;
    final still = MediaQuery.disableAnimationsOf(context);
    final glyph = CustomPaint(
      size: Size.square(gnome ? 16 : 10),
      painter: _Glyph(
        widget.button,
        restore: widget.maximized,
        color: ink,
        width: gnome ? 1.5 : 1.1,
        // gnome's glyphs sit in the middle half of their 16
        inset: gnome ? 4 : 0,
      ),
    );
    final pill = AnimatedContainer(
      duration: still ? Duration.zero : const Duration(milliseconds: 120),
      margin: gnome
          ? EdgeInsets.zero
          : EdgeInsets.fromLTRB(5, 4, widget.atEdge ? 0 : 5, 4),
      decoration: BoxDecoration(
        color: fill,
        shape: gnome ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: gnome
            ? null
            : widget.atEdge
            ? const BorderRadius.horizontal(left: Radius.circular(7))
            : BorderRadius.circular(7),
      ),
      alignment: Alignment.center,
      child: glyph,
    );
    final box = SizedBox(
      width: gnome ? 24 : 46,
      height: gnome ? 24 : 32,
      child: pill,
    );
    return Semantics(
      button: true,
      label: widget.label,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: MouseRegion(
        onEnter: (_) => setState(() => _over = true),
        onExit: (_) => setState(() {
          _over = false;
          _down = false;
        }),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => setState(() => _down = true),
          onTapCancel: () => setState(() => _down = false),
          onTapUp: (_) => setState(() => _down = false),
          onTap: widget.onTap,
          child: Center(child: box),
        ),
      ),
    );
  }
}

class _Glyph extends CustomPainter {
  _Glyph(
    this.button, {
    required this.restore,
    required this.color,
    required this.width,
    required this.inset,
  });
  final DeskBarButton button;
  final bool restore;
  final Color color;
  final double width;
  final double inset;

  @override
  void paint(Canvas canvas, Size size) {
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final r = (Offset.zero & size).deflate(inset + width / 2);
    switch (button) {
      case DeskBarButton.minimize:
        canvas.drawLine(r.centerLeft, r.centerRight, pen);
      case DeskBarButton.maximize:
        if (!restore) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(r, const Radius.circular(1.2)),
            pen,
          );
        } else {
          // the window in front, and the corner of the one behind it
          final d = r.width * 0.22;
          final front = Rect.fromLTRB(r.left, r.top + d, r.right - d, r.bottom);
          canvas.drawRRect(
            RRect.fromRectAndRadius(front, const Radius.circular(1.2)),
            pen,
          );
          canvas.drawPath(
            Path()
              ..moveTo(r.left + d, r.top + d)
              ..lineTo(r.left + d, r.top)
              ..lineTo(r.right, r.top)
              ..lineTo(r.right, r.bottom - d)
              ..lineTo(r.right - d, r.bottom - d),
            pen,
          );
        }
      case DeskBarButton.close:
        canvas.drawLine(r.topLeft, r.bottomRight, pen);
        canvas.drawLine(r.topRight, r.bottomLeft, pen);
    }
  }

  @override
  bool shouldRepaint(_Glyph old) =>
      old.button != button ||
      old.restore != restore ||
      old.color != color ||
      old.width != width ||
      old.inset != inset;
}

// linux: the appearance switch is a word in a file beside the vault, read
// by the runner before it makes the window. no file: gnome gets kryfo's
// bar, every other desktop its own
String _systemBarFile() => p.join(desktopDataDir(), 'system-title');

/// whether the appearance page offers the switch
bool get systemBarOffered => onDesktop && Platform.isLinux;

/// what the next start will do: the switch as set, else this start's frame
bool systemBarAsked() {
  try {
    final word = File(_systemBarFile()).readAsStringSync().trim();
    if (word == '1') return true;
    if (word == '0') return false;
  } catch (_) {}
  return !deskWindow.custom;
}

Future<void> setSystemBar(bool on) async {
  try {
    await File(_systemBarFile()).writeAsString(on ? '1' : '0', flush: true);
  } catch (_) {}
}
