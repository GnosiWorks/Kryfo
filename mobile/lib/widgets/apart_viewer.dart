// SPDX-License-Identifier: GPL-3.0-or-later
// a heic or an avif shown in kryfo: drawn in the parse process when it is
// tapped (picture_apart.dart), its pixels zoomed here, with the file's head
// and its way out. one that cannot be drawn here says so calmly and offers
// another app. dropped as the lock goes up and drawn again once it lifts
import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../file_kind.dart';
import '../file_save.dart';
import '../l10n/l10n.dart';
import '../l10n/numbers.dart' show whole;
import '../picture_apart.dart';
import '../picture_lock.dart' show picturesShut;
import '../theme.dart';
import 'file_actions.dart';
import 'file_viewer_parts.dart';
import 'media_bubbles.dart' show humanFileSize;
import 'motion.dart' show motionStill;
import 'text_viewer.dart' show FileCalmLine;

Future<void> openApartFile(
  BuildContext context, {
  required String path,
  required String? name,
  required FileFacts facts,
  bool kept = false,
  String? from,
  Object? heroTag,
}) => openFileViewer(
  context,
  secure: kept,
  (_) => ApartViewer(
    path: path,
    name: name,
    facts: facts,
    kept: kept,
    from: from,
    heroTag: heroTag,
  ),
);

class ApartViewer extends StatefulWidget {
  final String path;
  final String? name;
  final FileFacts facts;
  final bool kept;
  final String? from;
  final Object? heroTag;
  const ApartViewer({
    super.key,
    required this.path,
    required this.name,
    required this.facts,
    this.kept = false,
    this.from,
    this.heroTag,
  });

  @override
  State<ApartViewer> createState() => ApartViewerState();
}

class ApartViewerState extends State<ApartViewer> {
  ui.Image? _image;
  bool _failed = false;
  int? _size;

  @visibleForTesting
  ui.Image? get image => _image;

  @override
  void initState() {
    super.initState();
    picturesShut.addListener(_lock);
    _read();
  }

  @override
  void dispose() {
    picturesShut.removeListener(_lock);
    _image?.dispose();
    super.dispose();
  }

  void _lock() {
    if (picturesShut.value) {
      if (mounted) {
        setState(() {
          _image?.dispose();
          _image = null;
        });
      }
    } else {
      _read();
    }
  }

  Future<void> _read() async {
    int? size;
    try {
      size = await File(widget.path).length();
    } catch (_) {}
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final edge = math.max(view.physicalSize.width, view.physicalSize.height);
    final img = await drawPictureApart(
      widget.path,
      math.min(edge * 1.5, 4096).round(),
    );
    if (!mounted || picturesShut.value) {
      img?.dispose();
      return;
    }
    setState(() {
      _size = size;
      _image?.dispose();
      _image = img;
      _failed = img == null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final facts = widget.facts;
    final shown = safeFileName(widget.name, facts: facts);
    final img = _image;
    final sub = [
      if (widget.from != null) l10n.fileFrom(widget.from!),
      if (img != null) '${whole(img.width)} × ${whole(img.height)}',
      if (_size != null) humanFileSize(_size!),
    ].join(' · ');
    final kept = widget.kept;
    final still = motionStill(context);
    return ColoredBox(
      color: HaloColors.ink,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            FileViewerHead(
              shown: shown,
              facts: facts,
              sub: sub,
              heroTag: widget.heroTag,
            ),
            Expanded(
              child: _failed
                  ? FileCalmLine(
                      l10n.filePictureNotHere,
                      icon: Icons.image_outlined,
                    )
                  : AnimatedSwitcher(
                      duration: still
                          ? Duration.zero
                          : const Duration(milliseconds: 220),
                      child: img == null
                          ? const SizedBox.expand(key: ValueKey('none'))
                          : InteractiveViewer(
                              key: const ValueKey('picture'),
                              maxScale: 6,
                              child: Center(
                                child: Semantics(
                                  image: true,
                                  label: shown,
                                  child: RawImage(
                                    image: img,
                                    fit: BoxFit.contain,
                                    filterQuality: FilterQuality.medium,
                                  ),
                                ),
                              ),
                            ),
                    ),
            ),
            FileViewerBar(
              onForward: canForwardFile(widget.path, widget.name, kept: kept)
                  ? () => forwardFile(context, widget.path, widget.name)
                  : null,
              onSave: kept
                  ? null
                  : () => saveReceivedFile(context, widget.path, widget.name),
              onOpenWith: openWithTap(
                context,
                widget.path,
                widget.name,
                kept: kept,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
