// SPDX-License-Identifier: GPL-3.0-or-later
// the two other ways: the app file through android's share sheet, and a
// usb stick or sd card through android's folder picker. neither needs a
// storage permission or the internet
import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/motion.dart' show haloRoute, motionStill;
import '../widgets/sheet_handle.dart';
import 'share_api.dart' show SaveOutcome, sharePlatform;
import 'share_page.dart' show PageFile;
import 'share_pick_screen.dart' show megabytesOf;
import 'share_session.dart';
import 'share_widgets.dart';

Widget _sheetTitle(String t) => Text(
  t,
  style: HaloType.serif(size: 22, italic: true, color: HaloColors.text),
);

/// one app file as the sheets show it: its tile, its name, its size
Widget _appCard(String name, int size) => ShareCard(
  child: Row(
    children: [
      const KTile(size: 42),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: HaloType.sans(
                size: 14.5,
                weight: FontWeight.w600,
                color: HaloColors.text,
              ),
            ),
            Text(
              l10n.shareSignedSize(l10n.shareMb(megabytesOf(size))),
              style: shareSm(),
            ),
          ],
        ),
      ),
    ],
  ),
);

/// both apps the same way: kryfo, then kryfo for older phones, each with a
/// button of its own to send it, and the one line under them
Future<void> _showBothSheet(BuildContext context, SharePack pack) {
  final older = pack.older!;
  Widget send(BuildContext ctx, String label, PageFile f) => ShareButton(
    label: label,
    icon: Icons.share_outlined,
    onTap: () async {
      Navigator.of(ctx).pop();
      final file = pack.fileOf(f);
      await sharePlatform.shareApk(file.path, file.name);
    },
  );
  return showHaloSheet<void>(
    context,
    builder: (ctx) => SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kShareSide, 0, kShareSide, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            _sheetTitle(l10n.shareAppFile),
            const SizedBox(height: 14),
            _appCard('Kryfo', pack.main.size),
            const SizedBox(height: 8),
            _appCard(l10n.shareKryfoOlder, older.size),
            const SizedBox(height: 12),
            Text(l10n.sharePickFirst, style: shareSm()),
            const SizedBox(height: 14),
            Text(l10n.shareFileLine, style: shareSm()),
            const SizedBox(height: 12),
            WordTiles(pack.words),
            const SizedBox(height: 16),
            send(ctx, 'Kryfo', pack.main),
            const SizedBox(height: 8),
            send(ctx, l10n.shareKryfoOlder, older),
          ],
        ),
      ),
    ),
  );
}

/// the app file, then android's own share sheet. both apps once the other
/// one is on the phone
Future<void> showFileSheet(BuildContext context, SharePack pack) {
  if (pack.older != null) return _showBothSheet(context, pack);
  return showHaloSheet<void>(
    context,
    builder: (ctx) => SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kShareSide, 0, kShareSide, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            _sheetTitle(l10n.shareAppFile),
            const SizedBox(height: 14),
            ShareCard(
              child: Row(
                children: [
                  const KTile(size: 42),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pack.fileName,
                          style: HaloType.sans(
                            size: 14.5,
                            weight: FontWeight.w600,
                            color: HaloColors.text,
                          ),
                        ),
                        Text(
                          l10n.shareSignedSize(
                            l10n.shareMb(megabytesOf(pack.size)),
                          ),
                          style: shareSm(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(l10n.shareFileLine, style: shareSm()),
            const SizedBox(height: 12),
            WordTiles(pack.words),
            const SizedBox(height: 16),
            ShareButton(
              label: l10n.shareChooseApp,
              icon: Icons.share_outlined,
              onTap: () async {
                Navigator.of(ctx).pop();
                await sharePlatform.shareApk(pack.own.path, pack.fileName);
              },
            ),
          ],
        ),
      ),
    ),
  );
}

/// what gets saved, then android's folder picker
Future<void> showUsbSheet(BuildContext context, SharePack pack) async {
  final go = await showHaloSheet<bool>(
    context,
    builder: (ctx) => SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kShareSide, 0, kShareSide, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            _sheetTitle(l10n.shareUsb),
            const SizedBox(height: 8),
            Text(l10n.shareUsbLine, style: shareSm()),
            const SizedBox(height: 14),
            _SavedFiles(pack: pack, hints: true),
            if (pack.older != null) ...[
              const SizedBox(height: 12),
              Text(l10n.sharePickFirst, style: shareSm()),
            ],
            const SizedBox(height: 16),
            ShareButton(
              label: l10n.shareChooseWhere,
              icon: Icons.folder_outlined,
              onTap: () => Navigator.of(ctx).pop(true),
            ),
          ],
        ),
      ),
    ),
  );
  if (go != true || !context.mounted) return;
  await pickAndSave(context, pack);
}

/// android's picker, then the copy screen
Future<void> pickAndSave(BuildContext context, SharePack pack) async {
  final picked = await sharePlatform.pickFolder();
  if (picked == null || !context.mounted) return;
  await Navigator.of(context).push(
    haloRoute(UsbSaveScreen(pack: pack, uri: picked.$1, place: picked.$2)),
  );
}

/// the two files, as a house group
class _SavedFiles extends StatelessWidget {
  final SharePack pack;
  final bool hints;
  const _SavedFiles({required this.pack, this.hints = false});
  @override
  Widget build(BuildContext context) {
    Widget row(Widget tile, String l, String? h) => Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          tile,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l, style: HaloType.sans(size: 14, color: HaloColors.text)),
                if (h != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      h,
                      style: HaloType.sans(
                        size: 12.5,
                        color: HaloColors.text,
                        height: 1.35,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    return Container(
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HaloColors.line, width: 0.5),
      ),
      child: Column(
        children: [
          // both apps once the other one is on the phone, as they are named
          // on the stick
          for (final f in [pack.main, ?pack.older]) ...[
            row(
              const KTile(size: 34),
              pack.older == null ? pack.fileName : pack.fileOf(f).name,
              pack.older == null
                  ? l10n.shareMb(megabytesOf(pack.size))
                  : l10n.shareNameSize(
                      f == pack.main ? 'Kryfo' : l10n.shareKryfoOlder,
                      l10n.shareMb(megabytesOf(f.size)),
                    ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 58),
              child: Container(height: 0.5, color: HaloColors.line),
            ),
          ],
          row(
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: HaloColors.amberSoft,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(
                Icons.info_outline_rounded,
                size: 17,
                color: HaloColors.amber,
              ),
            ),
            kNoteName,
            hints ? l10n.shareUsbNoteHint : null,
          ),
        ],
      ),
    );
  }
}

const kNoteName = 'README-CHECK.txt';

/// the note saved next to the app file: the words in the sharer's language,
/// and the two sums for anyone who checks by hand
String shareNote(SharePack pack, {String? olderSum}) {
  final main = pack.older == null ? pack.fileName : pack.fileOf(pack.main).name;
  final b = StringBuffer()
    ..writeln(l10n.shareNoteTitle(pack.version))
    ..writeln();
  if (pack.older != null) {
    b
      ..writeln(l10n.sharePickFirst)
      ..writeln();
  }
  b
    ..writeln(l10n.shareNoteHow(main))
    ..writeln()
    ..writeln('    ${pack.words.join(' ')}')
    ..writeln()
    ..writeln(l10n.shareNoteSame)
    ..writeln()
    ..writeln('SHA-256 $main:')
    // the copy fills this in as it writes the file
    ..writeln('    {sha256}');
  if (pack.older != null && olderSum != null) {
    b
      ..writeln('SHA-256 ${pack.fileOf(pack.older!).name}:')
      ..writeln('    $olderSum');
  }
  b
    ..writeln('SHA-256 signing certificate:')
    ..writeln('    ${pack.cert}');
  return b.toString();
}

enum _Save { copying, done, space, failed }

class UsbSaveScreen extends StatefulWidget {
  final SharePack pack;
  final String uri;
  final String? place;
  const UsbSaveScreen({
    super.key,
    required this.pack,
    required this.uri,
    this.place,
  });
  @override
  State<UsbSaveScreen> createState() => _UsbSaveScreenState();
}

class _UsbSaveScreenState extends State<UsbSaveScreen> {
  _Save _state = _Save.copying;
  int _pct = 0;
  int _free = 0;
  int _need = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_copy());
  }

  String get _place => widget.place ?? l10n.shareUsbPlace;

  // a file's path for the copy: null for this app's own
  String? _pathOf(PageFile f) {
    final path = widget.pack.fileOf(f).path;
    return path == widget.pack.own.path ? null : path;
  }

  bool _failed(SaveOutcome out) {
    if (!mounted || out.cancelled) return true;
    if (out.ok) return false;
    setState(() {
      _state = out.space ? _Save.space : _Save.failed;
      _free = out.free;
      _need = out.need;
    });
    return true;
  }

  Future<void> _copy() async {
    final pack = widget.pack;
    final older = pack.older;
    // both apps: the older phones' one first, its sum goes in the note
    // written beside the other
    final total = pack.main.size + (older?.size ?? 0);
    String? olderSum;
    if (older != null) {
      final out = await sharePlatform.saveToFolder(
        uri: widget.uri,
        name: pack.fileOf(older).name,
        note: '',
        path: _pathOf(older),
        progress: (p) {
          if (mounted) setState(() => _pct = p * older.size ~/ total);
        },
      );
      if (_failed(out)) return;
      olderSum = out.sum;
    }
    final before = older?.size ?? 0;
    final out = await sharePlatform.saveToFolder(
      uri: widget.uri,
      name: older == null ? pack.fileName : pack.fileOf(pack.main).name,
      note: shareNote(pack, olderSum: olderSum),
      path: _pathOf(pack.main),
      progress: (p) {
        if (mounted) {
          setState(() => _pct = (before * 100 + p * pack.main.size) ~/ total);
        }
      },
    );
    if (!mounted || out.cancelled) return;
    if (out.ok) {
      setState(() => _pct = 100);
      // the full bar is seen for a beat before the tick
      if (!motionStill(context)) {
        await Future.delayed(const Duration(milliseconds: 350));
      }
      if (mounted) setState(() => _state = _Save.done);
    } else {
      setState(() {
        _state = out.space ? _Save.space : _Save.failed;
        _free = out.free;
        _need = out.need;
      });
    }
  }

  void _close() => Navigator.of(context).pop();

  Future<void> _back() async {
    if (_state == _Save.copying) await sharePlatform.cancelSave();
    if (mounted) _close();
  }

  Future<void> _again() async {
    final picked = await sharePlatform.pickFolder();
    if (picked == null || !mounted) return;
    await Navigator.of(context).pushReplacement(
      haloRoute(
        UsbSaveScreen(pack: widget.pack, uri: picked.$1, place: picked.$2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final done = _state == _Save.done;
    return PopScope(
      canPop: _state != _Save.copying,
      onPopInvokedWithResult: (did, _) {
        if (!did) unawaited(_back());
      },
      child: Scaffold(
        backgroundColor: HaloColors.surface,
        body: SafeArea(
          child: Column(
            children: [
              ShareBar(
                title: done ? '' : l10n.shareSaveToUsb,
                onBack: done ? null : _back,
                onClose: done ? _close : null,
              ),
              Expanded(
                child: shareSwitch(
                  context,
                  KeyedSubtree(key: ValueKey(_state), child: _body()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _foot(List<Widget> b) => Padding(
    padding: const EdgeInsets.fromLTRB(kShareSide, 12, kShareSide, 18),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < b.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          b[i],
        ],
      ],
    ),
  );

  Widget _page(
    List<Widget> c, {
    double top = 40,
    List<Widget> foot = const [],
  }) => Column(
    children: [
      Expanded(
        child: ListView(
          padding: EdgeInsets.fromLTRB(kShareSide, top, kShareSide, 26),
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.center, children: c),
          ],
        ),
      ),
      if (foot.isNotEmpty) _foot(foot),
    ],
  );

  Widget _body() {
    switch (_state) {
      case _Save.copying:
        final big = HaloType.serif(
          size: 44,
          color: HaloColors.amberText,
          height: 1,
        );
        return _page([
          const StatusTile(Icons.usb_rounded),
          const SizedBox(height: 18),
          Semantics(
            liveRegion: true,
            label: '$_pct%',
            child: ExcludeSemantics(
              child: Text.rich(
                TextSpan(
                  style: big,
                  children: [
                    TextSpan(text: '$_pct'),
                    TextSpan(text: '%', style: big.copyWith(fontSize: 26)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.shareCopyingTo(_place),
            textAlign: TextAlign.center,
            style: shareP(),
          ),
          const SizedBox(height: 14),
          _Bar(_pct / 100),
          const SizedBox(height: 12),
          Text(
            l10n.shareKeepPlugged,
            textAlign: TextAlign.center,
            style: shareSm(),
          ),
        ]);
      case _Save.done:
        return _page(
          [
            const DoneMark(),
            const SizedBox(height: 8),
            ShareHead(
              l10n.shareSavedTo(_place),
              size: 30,
              align: TextAlign.center,
            ),
            const SizedBox(height: 14),
            _SavedFiles(pack: widget.pack),
            const SizedBox(height: 14),
            ShareCard(child: Text(l10n.shareSavedLater, style: shareSm())),
          ],
          top: 10,
          foot: [ShareButton(label: l10n.commonDone, onTap: _close)],
        );
      case _Save.space || _Save.failed:
        final space = _state == _Save.space;
        return _page(
          [
            const StatusTile(Icons.warning_amber_rounded, tone: CardTone.warn),
            const SizedBox(height: 16),
            ShareHead(
              space ? l10n.shareNoSpace(_place) : l10n.shareSaveFailed,
              align: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              space
                  ? l10n.shareNoSpaceLine(
                      l10n.shareMb(megabytesOf(_need)),
                      l10n.shareMb(megabytesOf(_free)),
                    )
                  : l10n.shareSaveFailedLine,
              textAlign: TextAlign.center,
              style: shareP(),
            ),
          ],
          foot: [
            ShareButton(label: l10n.shareChooseAnother, onTap: _again),
            ShareButton(
              label: l10n.commonCancel,
              kind: ShareButtonKind.ghost,
              onTap: _close,
            ),
          ],
        );
    }
  }
}

class _Bar extends StatelessWidget {
  final double v;
  const _Bar(this.v);
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: SizedBox(
        height: 6,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: HaloColors.surface3),
            TweenAnimationBuilder<double>(
              tween: Tween(end: v.clamp(0.0, 1.0)),
              duration: motionStill(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 250),
              builder: (_, f, _) => FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: f,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: HaloColors.amber,
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
