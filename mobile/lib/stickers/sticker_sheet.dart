// SPDX-License-Identifier: GPL-3.0-or-later
// the sticker picker: a house sheet with a tab per set (recent, then each
// pack), a grid that plays a few at a time, and a long press that shows one
// big, sliding from sticker to sticker while the finger stays down.
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../container.dart';
import '../dlog.dart';
import '../gifs/gif_fav_panel.dart';
import '../gifs/gif_favs.dart';
import '../gifs/gif_opt_in.dart';
import '../gifs/gif_panel.dart';
import '../gifs/gif_source.dart';
import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/menu_backdrop.dart';
import '../widgets/motion.dart' show houseSpring;
import '../widgets/press_scale.dart';
import '../widgets/sheet_handle.dart';
import '../widgets/hand_icons.dart';
import '../widgets/stroke_icon.dart';
import '../widgets/text_ground.dart';
import 'sticker_pack.dart';
import 'sticker_recents.dart';
import 'sticker_view.dart';
import '../widgets/entrance.dart';
import '../desktop/title_bar.dart' show deskBoxRect, deskToApp;

// a sticker: a rounded square with its corner peeled, and a smile
const stickerGlyph = [
  'M13 20H8a4 4 0 0 1-4-4V8a4 4 0 0 1 4-4h8a4 4 0 0 1 4 4v5',
  'M20 13l-7 7',
  'M20 13h-3.5a3.5 3.5 0 0 0-3.5 3.5V20',
  'M8.6 12.4c1.3 1.3 3.4 1.4 4.8.3',
  'M9.4 9.1v.01',
  'M14.4 9.1v.01',
];

// a clock: the recent tab
final _clockGlyph = [svgCircle(12, 12, 8), 'M12 8v4l2.6 2.2'];

const _holdFor = Duration(milliseconds: 320);
const _gridSlots = 6;
// a sticker in the picker plays this many loops, as in a chat, then rests
// on its still. every opening of the sheet plays them fresh
const kStickerPickLoops = 3;
const _gap = 6.0;
const _side = 12.0;
const _headerHeight = 40.0;

/// the button inside a composer's field that opens the sheet
class StickerButton extends StatelessWidget {
  const StickerButton({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      label: l10n.stickerOpen,
      onTap: onTap,
      scale: 0.86,
      // the sheet clicks as it opens
      haptic: false,
      child: SizedBox(
        width: 36,
        height: 36,
        child: Center(
          child: HandIcon(Hand.sticker, size: 22, color: HaloColors.text2),
        ),
      ),
    );
  }
}

/// what the picker hands back: a sticker, a found gif, or a gif to choose
/// from the phone
sealed class SheetPick {
  const SheetPick();
}

/// the sticker, and where it was drawn when it was picked, so it can fly
/// from there to its bubble
class StickerPick extends SheetPick {
  const StickerPick(this.ref, {this.from = Rect.zero, this.at = -1});
  final StickerRef ref;
  // global rect of the drawn sticker; empty when it could not be found
  final Rect from;
  // ms into its loop at that moment; -1 when it showed its still
  final double at;
}

/// a gif from the search, its bytes already through our relay
class GifPick extends SheetPick {
  const GifPick(this.bytes);
  final Uint8List bytes;
}

/// the person wants a gif saved on this phone
class PhoneGifPick extends SheetPick {
  const PhoneGifPick();
}

/// the picker's other tabs. without it the sheet is stickers only
class GifTabs {
  const GifTabs({
    required this.source,
    required this.route,
    required this.loadOn,
    required this.saveOn,
    required this.loadAsked,
    required this.markAsked,
    this.favs,
  });

  // a quiet session's refuses every question: nothing reaches the network
  final GifSource source;
  final GifRoute route;
  final Future<bool> Function() loadOn;
  final Future<void> Function(bool on) saveOn;
  // the one question about turning it on, asked once per identity
  final Future<bool> Function() loadAsked;
  final Future<void> Function() markAsked;
  // the favourites of the chat's side: the decoy's own, a hidden chat's in
  // the vault. none in tests that do not ask for them
  final GifFavStore? favs;
}

/// opens the picker. the pick comes back with the recents already updated;
/// sending it is the caller's.
Future<SheetPick?> showStickerSheet(
  BuildContext context, {
  required HaloContainer container,
  GifTabs? gifs,
}) {
  HapticFeedback.selectionClick();
  FocusScope.of(context).unfocus();
  return showHaloSheet<SheetPick>(
    context,
    scroll: true,
    builder: (_) =>
        StickerSheet(recents: StickerRecents(container), gifs: gifs),
  );
}

class StickerSheet extends StatefulWidget {
  const StickerSheet({
    super.key,
    required this.recents,
    this.library,
    this.gifs,
  });
  final StickerRecents recents;
  // for tests: packs already in hand
  final StickerLibrary? library;
  final GifTabs? gifs;

  @override
  State<StickerSheet> createState() => StickerSheetState();
}

class StickerSheetState extends State<StickerSheet>
    with TickerProviderStateMixin {
  StickerLibrary? _lib;
  List<StickerRef> _recent = const [];
  bool _ready = false;
  bool _failed = false;
  bool _routeDone = false;
  Animation<double>? _route;
  final _budget = StickerBudget(_gridSlots);
  final _keys = <String, GlobalKey>{};
  ScrollController? _scroll;
  bool _jumping = false;
  int _tab = 0;
  // where each section starts in the grid, one per tab
  List<double> _starts = const [];
  // favourites, gifs, stickers or on this phone. it opens on the
  // favourites, and goes to the stickers once they read as none
  late _Kind _kind = _favOn ? _Kind.favourites : _Kind.stickers;
  // the favourites, null until read
  List<GifFav>? _favs;
  bool _kindPicked = false;
  // null until read
  bool? _gifOn;
  bool? _gifAsked;
  // the question is up for this visit to the gifs tab
  bool _asking = false;
  final _drag = DraggableScrollableController();

  late final AnimationController _in = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );
  final _entrance = Entrance();
  late final AnimationController _pill = AnimationController.unbounded(
    vsync: this,
  );

  OverlayEntry? _previewEntry;
  final _previewKey = GlobalKey<_StickerPreviewState>();
  _Shown? _shown;

  bool get _reduce => MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  bool get previewOpen => _previewEntry != null;

  @visibleForTesting
  List<StickerRef> get recent => _recent;

  @override
  void initState() {
    super.initState();
    _load();
    _loadFavs();
    _loadTab();
    final g = widget.gifs;
    if (g != null) {
      Future.wait([g.loadOn(), g.loadAsked()]).then((v) {
        if (!mounted) return;
        setState(() {
          _gifOn = v[0];
          _gifAsked = v[1];
        });
        _maybeAsk();
        if (v[0]) _growSoon();
      });
    }
  }

  @visibleForTesting
  void showKind(int i) => _setKind(_kinds[i]);

  bool get _favOn => widget.gifs?.favs != null;

  List<_Kind> get _kinds => [
    if (_favOn) _Kind.favourites,
    if (widget.gifs != null) _Kind.gifs,
    _Kind.stickers,
    _Kind.phone,
  ];

  // read while the sheet rises: none, and the stickers take the place
  Future<void> _loadFavs() async {
    final store = widget.gifs?.favs;
    if (store == null) return;
    List<GifFav> got;
    try {
      got = await store.load();
    } catch (e) {
      dlog('gif favs: not read (${e.runtimeType})');
      got = const [];
    }
    if (!mounted) return;
    setState(() {
      _favs = got;
      if (got.isEmpty && !_kindPicked && _kind == _Kind.favourites) {
        _kind = _Kind.stickers;
      }
    });
  }

  // the tab it was last moved to, where it is still offered. a pick made
  // before this is read wins
  Future<void> _loadTab() async {
    String? name;
    try {
      name = await widget.recents.loadTab();
    } catch (e) {
      dlog('sticker tab: not read (${e.runtimeType})');
    }
    if (!mounted || _kindPicked || name == null) return;
    final k = _Kind.values.where((k) => k.name == name).firstOrNull;
    if (k == null || k == _kind || !_kinds.contains(k)) return;
    // none kept: the favourites read as none, and the stickers stay
    if (k == _Kind.favourites && (_favs?.isEmpty ?? false)) return;
    setState(() => _kind = k);
    if (k == _Kind.gifs) {
      _maybeAsk();
      if (_gifOn ?? false) _growSoon();
    }
  }

  void _setKind(_Kind k) {
    _kindPicked = true;
    if (k == _kind) return;
    unawaited(
      Future(() => widget.recents.saveTab(k.name)).catchError((Object e) {
        dlog('sticker tab: not kept (${e.runtimeType})');
      }),
    );
    HapticFeedback.selectionClick();
    FocusManager.instance.primaryFocus?.unfocus();
    _closePreviewNow();
    setState(() {
      _kind = k;
      _asking = false;
    });
    if (k == _Kind.gifs) {
      _maybeAsk();
      if (_gifOn ?? false) _growSoon();
    }
  }

  // the first visit to the gifs tab while search is off asks, once ever
  void _maybeAsk() {
    final g = widget.gifs;
    if (g == null || _kind != _Kind.gifs) return;
    if (_gifOn != false || _gifAsked != false) return;
    setState(() {
      _asking = true;
      _gifAsked = true;
    });
    g.markAsked();
  }

  // gifs want more of the grid. after the new tab is laid out, so its list
  // takes over the sheet first
  void _growSoon() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _kind == _Kind.gifs) _grow();
    });
  }

  Future<void> _turnGifsOn() async {
    setState(() {
      _gifOn = true;
      _asking = false;
    });
    _growSoon();
    await widget.gifs?.saveOn(true);
  }

  // the quiet line is shorter than the question: back to the top first, so
  // it is not left above the fold
  void _notNow() {
    final s = _scroll;
    if (s != null && s.hasClients && s.offset > 0) s.jumpTo(0);
    setState(() => _asking = false);
  }

  void _gifPicked(Uint8List b) {
    if (mounted) Navigator.of(context).pop(GifPick(b));
  }

  // a found gif held: kept in the favourites
  Future<bool> _keepGif(Uint8List b) async {
    final store = widget.gifs?.favs;
    if (store == null) return false;
    return store.add(b);
  }

  void _phonePicked() {
    HapticFeedback.lightImpact();
    if (mounted) Navigator.of(context).pop(const PhoneGifPick());
  }

  // the keyboard takes half the screen: the sheet goes up to keep the grid
  void _searchFocused() => _grow();

  void _grow() {
    if (!_drag.isAttached || _drag.size >= 0.9) return;
    if (_reduce) {
      _drag.jumpTo(0.92);
    } else {
      _drag.animateTo(
        0.92,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final a = ModalRoute.of(context)?.animation;
    if (a != _route) {
      _route?.removeStatusListener(_routeStatus);
      _route = a;
      _routeDone = a == null || a.status == AnimationStatus.completed;
      a?.addStatusListener(_routeStatus);
    }
  }

  // stickers start only once the sheet is up, so the rise stays light
  void _routeStatus(AnimationStatus s) {
    final done = s == AnimationStatus.completed;
    if (done != _routeDone && mounted) setState(() => _routeDone = done);
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final lib = widget.library ?? await StickerLibrary.load();
      var recent = <StickerRef>[];
      try {
        recent = await widget.recents.load();
      } catch (e) {
        dlog('sticker recents: $e');
      }
      if (!mounted) return;
      setState(() {
        _lib = lib;
        _recent = _known(lib, recent);
        _ready = true;
        _tab = 0;
      });
      _pill.value = 0;
      // motion off: the tiles at rest from their first frame
      if (entranceOff(context)) _in.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _entrance.play(context, _in, from: 0);
      });
    } catch (e) {
      dlog('sticker pack: $e');
      if (mounted) setState(() => _failed = true);
    }
  }

  // recents from any pack that can draw them and offers them
  List<StickerRef> _known(StickerLibrary lib, List<StickerRef> list) => [
    for (final r in list)
      if ((lib.pack(r.pack)?.offered.contains(r.id) ?? false) &&
          lib.sticker(r) != null)
        r,
  ];

  // the grid's sections in order, the same as the tabs: recent, then each
  // pack with something to offer
  List<_Section> _sections() {
    final lib = _lib;
    if (lib == null) return const [];
    return [
      if (_recent.isNotEmpty)
        _Section(null, [
          for (final r in _recent)
            if (lib.sticker(r) case final s?) ('r:${r.key}', r, s),
        ]),
      for (final p in lib.packs)
        _Section(p, [
          for (final id in p.offered)
            if (p.sticker(id) case final s?)
              ('p:${p.name}:$id', StickerRef(p.name, id), s),
        ]),
    ]..removeWhere((s) => s.items.isEmpty);
  }

  @override
  void dispose() {
    _route?.removeStatusListener(_routeStatus);
    _scroll?.removeListener(_scrolled);
    _previewEntry?.remove();
    _previewEntry = null;
    _entrance.dispose();
    _in.dispose();
    _pill.dispose();
    _drag.dispose();
    super.dispose();
  }

  // ---- tabs

  void _moveTab(int i) {
    if (i == _tab) return;
    setState(() => _tab = i);
    if (_reduce) {
      _pill.value = i.toDouble();
    } else {
      _pill
          .animateWith(houseSpring(_pill.value, i.toDouble(), _pill.velocity))
          .whenCompleteOrCancel(() {
            if (mounted && _tab == i) _pill.value = i.toDouble();
          });
    }
  }

  Future<void> _tapTab(int i) async {
    HapticFeedback.selectionClick();
    _moveTab(i);
    final sc = _scroll;
    if (sc == null || !sc.hasClients || i >= _starts.length) return;
    final to = math.min(_starts[i], sc.position.maxScrollExtent);
    _jumping = true;
    try {
      if (_reduce) {
        sc.jumpTo(to);
      } else {
        await sc.animateTo(
          to,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
        );
      }
    } finally {
      _jumping = false;
    }
  }

  void _scrolled() {
    final sc = _scroll;
    if (_kind != _Kind.stickers) return;
    if (_jumping || sc == null || !sc.hasClients || _starts.length < 2) return;
    // the last section whose start has scrolled up to the top; one that
    // cannot get there counts once the end is reached
    final max = sc.position.maxScrollExtent;
    var tab = 0;
    for (var i = 1; i < _starts.length; i++) {
      final edge = math.min(_starts[i], max) - 1;
      if (edge > 0 && sc.offset >= edge) tab = i;
    }
    _moveTab(tab);
  }

  // ---- picking

  // a cell tap names its cell; send in the preview names none
  void _pick(StickerRef ref, {String? cell}) {
    HapticFeedback.lightImpact();
    final drawn = drawnSticker(
      cell == null ? _previewKey.currentContext : _keys[cell]?.currentContext,
      _lib?.sticker(ref),
    );
    final pick = StickerPick(
      ref,
      from: drawn == null ? Rect.zero : deskBoxRect(drawn),
      at: drawn?.time ?? -1.0,
    );
    _closePreviewNow();
    unawaited(
      widget.recents.add(ref).catchError((Object e) {
        dlog('sticker recents: $e');
        return <StickerRef>[];
      }),
    );
    if (mounted) Navigator.of(context).pop(pick);
  }

  Future<void> _removeRecent(StickerRef ref) async {
    HapticFeedback.selectionClick();
    _previewKey.currentState?.close();
    try {
      final now = await widget.recents.remove(ref);
      if (mounted && _lib != null) {
        final had = _recent.isNotEmpty;
        setState(() => _recent = _known(_lib!, now));
        // the recent tab went: the rest move up one
        if (had && _recent.isEmpty) {
          _tab = math.max(0, _tab - 1);
          _pill.value = _tab.toDouble();
        }
      }
    } catch (e) {
      dlog('sticker recents: $e');
    }
  }

  // ---- the preview

  Rect? _cellRect(String key) {
    final box = _keys[key]?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    return deskBoxRect(box);
  }

  void _openPreview(_Shown s, {required bool held}) {
    if (_previewEntry != null) return;
    HapticFeedback.mediumImpact();
    _shown = s;
    final from = _cellRect(s.key) ?? Rect.zero;
    _previewEntry = OverlayEntry(
      builder: (_) => TextGround(
        child: _StickerPreview(
          key: _previewKey,
          shown: s,
          from: from,
          held: held,
          onSend: () => _pick(_shown!.ref),
          onRemove: () => _removeRecent(_shown!.ref),
          onClose: () => _previewKey.currentState?.close(),
          rectOf: () => _cellRect(_shown!.key),
          onGone: _previewGone,
        ),
      ),
    );
    Overlay.of(context, rootOverlay: true).insert(_previewEntry!);
    setState(() {});
  }

  void _slide(Offset global) {
    final cur = _shown;
    if (_previewEntry == null || cur == null) return;
    for (final e in _keys.entries) {
      if (e.key == cur.key) continue;
      final r = _cellRect(e.key);
      if (r == null || !r.contains(deskToApp(global))) continue;
      final s = _shownFor(e.key);
      if (s == null) return;
      HapticFeedback.selectionClick();
      _shown = s;
      _previewKey.currentState?.swap(s);
      return;
    }
  }

  void _lift() => _previewKey.currentState?.settle();

  void _previewGone() {
    _previewEntry?.remove();
    _previewEntry = null;
    _shown = null;
    if (mounted) setState(() {});
  }

  void _closePreviewNow() {
    if (_previewEntry == null) return;
    _previewEntry!.remove();
    _previewEntry = null;
    _shown = null;
  }

  _Shown? _shownFor(String key) {
    final ref = StickerRef.parse(key.substring(2));
    final s = ref == null ? null : _lib?.sticker(ref);
    if (s == null) return null;
    return _Shown(key, ref!, s, key.startsWith('r:'));
  }

  // ---- building

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // back closes the preview first
      canPop: _previewEntry == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _previewKey.currentState?.close();
      },
      child: DraggableScrollableSheet(
        controller: _drag,
        expand: false,
        initialChildSize: 0.55,
        minChildSize: 0.3,
        maxChildSize: 0.92,
        builder: (context, controller) {
          if (!identical(controller, _scroll)) {
            _scroll?.removeListener(_scrolled);
            _scroll = controller..addListener(_scrolled);
          }
          final sections = _ready ? _sections() : const <_Section>[];
          final g = widget.gifs;
          return Column(
            children: [
              const SheetHandle(),
              if (g != null) _kindTabs(),
              if (_kind == _Kind.stickers) ...[
                if (_ready) _tabs(sections),
                Expanded(child: _body(controller, sections)),
              ] else
                Expanded(
                  child: _FadeIn(
                    key: ValueKey(_kind),
                    child: switch (_kind) {
                      _Kind.phone => GifPhonePanel(
                        controller: controller,
                        onChoose: _phonePicked,
                      ),
                      _Kind.favourites =>
                        _favs == null
                            // a moment while they are read
                            ? ListView(controller: controller)
                            : GifFavPanel(
                                store: g!.favs!,
                                initial: _favs!,
                                controller: controller,
                                onPick: _gifPicked,
                              ),
                      _ => _gifBody(g!, controller),
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _gifBody(GifTabs g, ScrollController controller) {
    final on = _gifOn;
    if (on == null || _gifAsked == null) {
      return ListView(controller: controller);
    }
    if (!on) {
      // one list for both, so the sheet's controller has one view: the
      // question gives way to the quiet line inside it
      return ListView(
        controller: controller,
        children: [
          AnimatedSwitcher(
            duration: _reduce
                ? Duration.zero
                : const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [...previous, ?current],
            ),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, 0.06),
                  end: Offset.zero,
                ).animate(a),
                child: child,
              ),
            ),
            child: _asking
                ? GifAsk(
                    key: const ValueKey('ask'),
                    overTor: g.route == GifRoute.onion,
                    brand: kGifBrand,
                    onTurnOn: _turnGifsOn,
                    onNotNow: _notNow,
                  )
                : GifOff(
                    key: const ValueKey('off'),
                    onTurnOn: _turnGifsOn,
                    onPhone: () => _setKind(_Kind.phone),
                  ),
          ),
          SizedBox(height: MediaQuery.paddingOf(context).bottom),
        ],
      );
    }
    return _FadeIn(
      key: const ValueKey('gifs on'),
      child: GifPanel(
        source: g.source,
        controller: controller,
        route: g.route,
        onPick: _gifPicked,
        onSearchFocus: _searchFocused,
        onFavourite: g.favs == null ? null : _keepGif,
      ),
    );
  }

  // stickers, gifs, on this phone: pills that scroll sideways when a
  // language makes them long
  Widget _kindTabs() {
    final kinds = _kinds;
    final time = _reduce ? Duration.zero : const Duration(milliseconds: 180);
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 6),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: _side + 4),
          child: Row(
            children: [
              for (final k in kinds)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 6),
                  child: Semantics(
                    button: true,
                    selected: k == _kind,
                    child: PressScale(
                      onTap: () => _setKind(k),
                      haptic: false,
                      scale: 0.94,
                      child: AnimatedContainer(
                        duration: time,
                        curve: Curves.easeOutCubic,
                        constraints: const BoxConstraints(minHeight: 36),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: k == _kind
                              ? HaloColors.amberSoft
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: k == _kind
                                ? HaloColors.amber
                                : HaloColors.line,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (k == _Kind.favourites) ...[
                              Icon(
                                Icons.star_rounded,
                                size: 16,
                                color: k == _kind
                                    ? HaloColors.amber
                                    : HaloColors.text2,
                              ),
                              const SizedBox(width: 5),
                            ],
                            Flexible(
                              child: Text(
                                switch (k) {
                                  _Kind.favourites => l10n.gifFavTab,
                                  _Kind.stickers => l10n.stickerOpen,
                                  _Kind.gifs => l10n.gifTab,
                                  _Kind.phone => l10n.gifPhoneTabShown,
                                },
                                style: HaloType.sans(
                                  size: 14,
                                  height: 1.3,
                                  weight: k == _kind
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: k == _kind
                                      ? HaloColors.amberText
                                      : HaloColors.text,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabs(List<_Section> sections) {
    const size = 36.0, step = 44.0;
    Widget tab(int i, String label, Widget icon) => Semantics(
      button: true,
      selected: _tab == i,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _tapTab(i),
        child: SizedBox(
          width: step,
          height: 44,
          child: Center(child: ExcludeSemantics(child: icon)),
        ),
      ),
    );
    return SizedBox(
      height: 44,
      child: Stack(
        children: [
          // the pill slides behind the tab in view
          AnimatedBuilder(
            animation: _pill,
            builder: (_, _) => PositionedDirectional(
              start: _side + (step - size) / 2 + _pill.value * step,
              top: 4,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: HaloColors.amberSoft,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          PositionedDirectional(
            start: _side,
            top: 0,
            child: Row(
              children: [
                for (final (i, sec) in sections.indexed)
                  if (sec.pack case final p?)
                    // a pack is its first sticker's still
                    tab(
                      i,
                      p.title,
                      StickerView(
                        sticker: sec.items[0].$3,
                        size: 28,
                        play: false,
                      ),
                    )
                  else
                    tab(
                      i,
                      l10n.stickerRecent,
                      StrokeIcon(
                        _clockGlyph,
                        size: 21,
                        color: _tab == i ? HaloColors.amber : HaloColors.text2,
                      ),
                    ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(height: 0.5, color: HaloColors.line),
          ),
        ],
      ),
    );
  }

  Widget _body(ScrollController controller, List<_Section> sections) {
    if (_failed) {
      return ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
        children: [
          Text(
            l10n.stickerCouldNotLoad,
            textAlign: TextAlign.center,
            style: HaloType.sans(size: 14, color: HaloColors.text),
          ),
          const SizedBox(height: 16),
          Center(
            child: PressScale(
              label: l10n.commonTryAgain,
              onTap: _load,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: HaloColors.surface3,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  l10n.commonTryAgain,
                  style: HaloType.sans(size: 13.5, color: HaloColors.text),
                ),
              ),
            ),
          ),
        ],
      );
    }
    if (!_ready) {
      // the pack loads in a few ms: an empty sheet, then the grid pops in
      return ListView(controller: controller);
    }
    return LayoutBuilder(
      builder: (context, box) {
        final cols = box.maxWidth < 400 ? 4 : 5;
        final cell = (box.maxWidth - 2 * _side - (cols - 1) * _gap) / cols;
        // each section is its header and its rows: where the tabs scroll to
        final starts = <double>[];
        var at = 0.0;
        for (final sec in sections) {
          starts.add(at);
          final rows = (sec.items.length + cols - 1) ~/ cols;
          at += _headerHeight + rows * cell + math.max(0, rows - 1) * _gap;
        }
        _starts = starts;
        var n = 0;
        Widget grid(List<(String, StickerRef, Sticker)> items, int section) {
          return SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: _side),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                mainAxisSpacing: _gap,
                crossAxisSpacing: _gap,
              ),
              delegate: SliverChildListDelegate([
                for (final (i, (key, ref, s)) in items.indexed)
                  _pop(n++, _cell(key, ref, s, section * 1000 + i, cell)),
              ]),
            ),
          );
        }

        return TickerMode(
          enabled: _routeDone && _previewEntry == null,
          child: CustomScrollView(
            controller: controller,
            slivers: [
              for (final (i, sec) in sections.indexed) ...[
                _header(sec.pack?.title ?? l10n.stickerRecent),
                grid(sec.items, i),
              ],
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 16 + MediaQuery.paddingOf(context).bottom,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _header(String text) => SliverToBoxAdapter(
    child: SizedBox(
      height: _headerHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(_side + 4, 14, 16, 0),
        child: Semantics(
          header: true,
          child: Text(
            text,
            style: HaloType.sans(
              size: 12.5,
              weight: FontWeight.w600,
              color: HaloColors.text,
            ),
          ),
        ),
      ),
    ),
  );

  Widget _cell(String key, StickerRef ref, Sticker s, int order, double cell) {
    final gk = _keys.putIfAbsent(key, GlobalKey.new);
    final shown = _Shown(key, ref, s, key[0] == 'r');
    return _Cell(
      key: gk,
      sticker: s,
      size: cell - 12,
      order: order,
      budget: _budget,
      label: l10n.stickerA11y(s.emoji),
      onTap: () => _pick(shown.ref, cell: key),
      onHold: () => _openPreview(shown, held: true),
      onHoldForReader: () => _openPreview(shown, held: false),
      onSlide: _slide,
      onLift: _lift,
    );
  }

  // the first screenful pops in, one after another, like the attach grid
  Widget _pop(int i, Widget child) {
    if (i > 15) return child;
    final start = (i * 0.07).clamp(0.0, 0.5);
    final curve = Interval(start, start + 0.5, curve: Curves.easeOutBack);
    final fade = Interval(start, start + 0.4, curve: Curves.easeOut);
    return AnimatedBuilder(
      animation: _in,
      builder: (_, c) {
        final v = curve.transform(_in.value);
        return Opacity(
          opacity: fade.transform(_in.value),
          child: Transform.scale(scale: 0.82 + 0.18 * v, child: c),
        );
      },
      child: child,
    );
  }
}

enum _Kind { favourites, stickers, gifs, phone }

// a tab's content comes up over a few frames, or at once with reduced motion
class _FadeIn extends StatelessWidget {
  const _FadeIn({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      builder: (_, v, c) => Opacity(opacity: v, child: c),
      child: child,
    );
  }
}

// one run of the grid under its header: recent (no pack), or a pack. an
// item is its cell's key, the sticker's ref and the sticker
class _Section {
  const _Section(this.pack, this.items);
  final StickerPack? pack;
  final List<(String, StickerRef, Sticker)> items;
}

// what the preview shows: which cell, which sticker
class _Shown {
  final String key;
  final StickerRef ref;
  final Sticker sticker;
  final bool recent;
  const _Shown(this.key, this.ref, this.sticker, this.recent);
}

class _Cell extends StatefulWidget {
  const _Cell({
    super.key,
    required this.sticker,
    required this.size,
    required this.order,
    required this.budget,
    required this.label,
    required this.onTap,
    required this.onHold,
    required this.onHoldForReader,
    required this.onSlide,
    required this.onLift,
  });

  final Sticker sticker;
  final double size;
  final int order;
  final StickerBudget budget;
  final String label;
  final VoidCallback onTap;
  final VoidCallback onHold;
  final VoidCallback onHoldForReader;
  final void Function(Offset global) onSlide;
  final VoidCallback onLift;

  @override
  State<_Cell> createState() => _CellState();
}

class _CellState extends State<_Cell> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v && mounted) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.sticker;
    return Semantics(
      button: true,
      label: widget.label,
      onTap: widget.onTap,
      onLongPress: widget.onHoldForReader,
      child: RawGestureDetector(
        behavior: HitTestBehavior.opaque,
        gestures: {
          TapGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
                TapGestureRecognizer.new,
                (t) => t
                  ..onTapDown = ((_) => _set(true))
                  ..onTapUp = ((_) => _set(false))
                  ..onTapCancel = (() => _set(false))
                  ..onTap = widget.onTap,
              ),
          // a shorter hold than flutter's 500 ms, which feels slow here
          LongPressGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
                () => LongPressGestureRecognizer(duration: _holdFor),
                (r) => r
                  ..onLongPressStart = ((_) {
                    _set(false);
                    widget.onHold();
                  })
                  ..onLongPressMoveUpdate = ((d) =>
                      widget.onSlide(d.globalPosition))
                  ..onLongPressEnd = ((_) => widget.onLift())
                  ..onLongPressCancel = (() => _set(false)),
              ),
        },
        child: ExcludeSemantics(
          child: AnimatedScale(
            scale: _down ? 0.9 : 1,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            child: Center(
              child: StickerView(
                sticker: s,
                size: widget.size,
                fps: 30,
                budget: widget.budget,
                order: widget.order,
                loops: kStickerPickLoops,
                delay: s.loopMs == 0
                    ? 0
                    : (widget.order % 1000) * 370 % s.loopMs,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StickerPreview extends StatefulWidget {
  const _StickerPreview({
    super.key,
    required this.shown,
    required this.from,
    required this.held,
    required this.onSend,
    required this.onRemove,
    required this.onClose,
    required this.rectOf,
    required this.onGone,
  });

  final _Shown shown;
  final Rect from;
  // the finger is still down: no pills yet, sliding swaps
  final bool held;
  final VoidCallback onSend;
  final VoidCallback onRemove;
  final VoidCallback onClose;
  final Rect? Function() rectOf;
  final VoidCallback onGone;

  @override
  State<_StickerPreview> createState() => _StickerPreviewState();
}

class _StickerPreviewState extends State<_StickerPreview>
    with TickerProviderStateMixin {
  late _Shown _shown = widget.shown;
  late Rect _from = widget.from;
  late bool _settled = !widget.held;
  bool _closing = false;
  // a tap on the big one plays it again once it rests
  int _replay = 0;

  // 0 at the cell, 1 in the middle; the spring overshoots a little
  late final AnimationController _grow = AnimationController.unbounded(
    vsync: this,
  );
  late final AnimationController _dim = AnimationController(
    vsync: this,
    value: 1,
    duration: const Duration(milliseconds: 200),
  );
  late final AnimationController _pills = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );

  bool get _reduce => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_reduce || _from.isEmpty) {
        _grow.value = 1;
        _dim.value = 0;
        _dim.animateTo(1, duration: const Duration(milliseconds: 150));
      } else {
        _grow.animateWith(houseSpring(0, 1)).whenCompleteOrCancel(() {
          if (mounted && !_closing) _grow.value = 1;
        });
      }
      if (_settled) _pills.forward();
    });
  }

  @override
  void dispose() {
    _grow.dispose();
    _dim.dispose();
    _pills.dispose();
    super.dispose();
  }

  void swap(_Shown s) {
    if (_closing) return;
    setState(() {
      _shown = s;
      _from = widget.rectOf() ?? _from;
    });
  }

  void _again() {
    HapticFeedback.selectionClick();
    setState(() => _replay++);
  }

  void settle() {
    if (_settled || _closing) return;
    setState(() => _settled = true);
    _pills.forward();
  }

  // back into its cell, and the page comes back
  Future<void> close() async {
    if (_closing) return;
    setState(() => _closing = true);
    _from = widget.rectOf() ?? _from;
    unawaited(_pills.reverse());
    if (_reduce || _from.isEmpty) {
      await _dim.animateTo(0, duration: const Duration(milliseconds: 150));
    } else {
      unawaited(_dim.animateTo(0, duration: const Duration(milliseconds: 220)));
      await _grow.animateWith(houseSpring(_grow.value, 0, _grow.velocity));
    }
    widget.onGone();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width, h = mq.size.height;
    final side = math.min(240.0, w * 0.62);
    final target = Rect.fromCenter(
      center: Offset(w / 2, h * 0.44),
      width: side,
      height: side,
    );
    final swapTime = _reduce
        ? Duration.zero
        : const Duration(milliseconds: 120);
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _settled ? widget.onClose : null,
            child: FadeTransition(opacity: _dim, child: const MenuBackdrop()),
          ),
        ),
        AnimatedBuilder(
          animation: _grow,
          builder: (_, child) {
            final t = _grow.value;
            final r = Rect.lerp(_from, target, t)!;
            final k = r.width / side;
            return Positioned.fromRect(
              rect: target,
              child: Opacity(
                // the cell's own copy is under it, so a fade only at the
                // very end of the way back
                opacity: _closing ? t.clamp(0.0, 0.2) / 0.2 : 1,
                child: Transform(
                  transform: Matrix4.identity()
                    ..translateByDouble(
                      r.center.dx - target.center.dx,
                      r.center.dy - target.center.dy,
                      0,
                      1,
                    )
                    ..scaleByDouble(k, k, 1, 1),
                  alignment: Alignment.center,
                  child: child,
                ),
              ),
            );
          },
          child: AnimatedSwitcher(
            duration: swapTime,
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (c, a) => FadeTransition(
              opacity: a,
              child: ScaleTransition(
                scale: Tween(begin: 0.85, end: 1.0).animate(a),
                child: c,
              ),
            ),
            child: GestureDetector(
              key: ValueKey(_shown.key),
              onTap: _settled && !_closing ? _again : null,
              child: StickerView(
                sticker: _shown.sticker,
                size: side,
                loops: kStickerPickLoops,
                replay: _replay,
                label: l10n.stickerA11y(_shown.sticker.emoji),
              ),
            ),
          ),
        ),
        // the buttons come once the finger is off the glass
        if (_settled)
          Positioned(
            left: 16,
            right: 16,
            top: target.bottom + 22,
            child: FadeTransition(
              opacity: _pills,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, 0.25), end: Offset.zero)
                    .animate(
                      CurvedAnimation(parent: _pills, curve: Curves.easeOut),
                    ),
                child: IgnorePointer(
                  ignoring: !_settled || _closing,
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _pill(
                        l10n.commonSend,
                        HaloColors.amber,
                        HaloColors.onAmber,
                        widget.onSend,
                      ),
                      if (_shown.recent)
                        _pill(
                          l10n.stickerRemoveRecent,
                          HaloColors.surface3,
                          HaloColors.text,
                          widget.onRemove,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _pill(String text, Color bg, Color fg, VoidCallback onTap) {
    return PressScale(
      label: text,
      onTap: onTap,
      haptic: false,
      scale: 0.92,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          text,
          style: HaloType.sans(size: 14, weight: FontWeight.w600, color: fg),
        ),
      ),
    );
  }
}
