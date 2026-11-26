// SPDX-License-Identifier: GPL-3.0-or-later
// both apps the same way, as kryfo.app offers them: "Kryfo" and "Kryfo for
// older phones", the first one first, one line under them. the one this
// phone lacks is got once, on a tap, then offered like the other
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/press_scale.dart';
import 'share_api.dart';
import 'share_fetch.dart';
import 'share_pick_screen.dart' show megabytesOf, reloadSharePack;
import 'share_page.dart' show PageFile;
import 'share_session.dart';
import 'share_widgets.dart';

class BothApps extends StatefulWidget {
  final SharePack pack;
  final ValueChanged<SharePack> onPack;
  const BothApps({super.key, required this.pack, required this.onPack});
  @override
  State<BothApps> createState() => _BothAppsState();
}

class _BothAppsState extends State<BothApps> {
  PhoneFetchJob? _job;
  // the size an earlier try in this run was told
  int _knownTotal = 0;

  @override
  void initState() {
    super.initState();
    final k = widget.pack.missing;
    if (k != null) {
      unawaited(
        phoneFetch.status().then((s) {
          final t = s.files[packageId(k)]?.total ?? 0;
          if (mounted && t > 0) setState(() => _knownTotal = t);
        }),
      );
    }
  }

  @override
  void dispose() {
    _job?.removeListener(_changed);
    _job?.dispose();
    super.dispose();
  }

  void _changed() {
    final j = _job;
    if (j == null || !mounted) return;
    setState(() {});
    if (j.done) unawaited(_got());
  }

  Future<void> _got() async {
    final p = await reloadSharePack();
    if (!mounted || p == null) return;
    HapticFeedback.lightImpact();
    _job?.removeListener(_changed);
    _job?.dispose();
    _job = null;
    widget.onPack(p);
  }

  void _get() {
    HapticFeedback.selectionClick();
    final j = _job ??= PhoneFetchJob(pack: widget.pack)..addListener(_changed);
    unawaited(j.start());
    setState(() {});
  }

  String _why(String why) => switch (why) {
    'sig' => l10n.shareDeskFetchSig,
    'hash' => l10n.shareDeskFetchHash,
    'space' => l10n.shareFetchSpacePhone,
    _ => l10n.shareDeskFetchNet,
  };

  Widget _row(String name, PageFile? file, {required bool missing}) {
    final j = _job;
    final Widget end;
    String? line;
    if (!missing) {
      line = l10n.shareSignedSize(l10n.shareMb(megabytesOf(file!.size)));
      end = const SizedBox.shrink();
    } else if (j != null && j.running) {
      final f = j.file;
      // no words while it connects: direct in fast, over tor in private
      line = f.total == 0
          ? null
          : l10n.shareDeskOf(
              megabytesOf(f.done),
              l10n.shareMb(megabytesOf(f.total)),
            );
      end = SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          value: f.total == 0 ? null : f.done / f.total,
          color: HaloColors.amber,
        ),
      );
    } else {
      if (j != null && j.failed) line = _why(j.file.why);
      // the real size once a try has told it, about the estimate before
      final known = j?.file.total ?? _knownTotal;
      end = _GetButton(
        label: known > 0
            ? l10n.shareGetFirst(l10n.shareMb(megabytesOf(known)))
            : l10n.shareGetFirstAbout(
                l10n.shareMb(megabytesOf(widget.pack.missingSize)),
              ),
        onTap: _get,
      );
    }
    final text = Column(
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
        if (line != null)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(line, style: shareSm()),
          ),
      ],
    );
    // a button too wide for the row goes under the name
    return LayoutBuilder(
      builder: (context, c) {
        final under = missing && (j == null || !j.running) && c.maxWidth < 330;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const KTile(size: 34),
            const SizedBox(width: 12),
            Expanded(
              child: under
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [text, const SizedBox(height: 10), end],
                    )
                  : text,
            ),
            if (!under) ...[const SizedBox(width: 10), end],
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pack;
    // one file and nothing to get: nothing to choose between
    if (p.older == null && p.missing == null) return const SizedBox.shrink();
    final first = p.missing == PackageKind.arm64 ? null : p.main;
    final second = p.missing == PackageKind.arm32
        ? null
        : (p.older ?? (first == null ? p.main : null));
    return ShareCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _row('Kryfo', first, missing: first == null),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Container(height: 0.5, color: HaloColors.line),
          ),
          _row(l10n.shareKryfoOlder, second, missing: second == null),
          const SizedBox(height: 12),
          Text(l10n.sharePickFirst, style: shareSm()),
        ],
      ),
    );
  }
}

class _GetButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _GetButton({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: PressScale(
      onTap: onTap,
      scale: 0.96,
      child: Container(
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: HaloColors.amberSoft,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: HaloType.sans(
            size: 13,
            weight: FontWeight.w600,
            color: HaloColors.amberText,
          ),
        ),
      ),
    ),
  );
}
