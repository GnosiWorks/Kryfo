// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo: pick how. phone to phone first, then the app file, a kryfo
// chat when that lane hooks in, and a usb stick or sd card. the 4 words are
// always one glance away
import 'dart:io' show Platform;

import 'package:flutter/material.dart';

import '../dlog.dart';
import '../l10n/l10n.dart';
import '../store.dart' show kPlayBuild;
import '../theme.dart';
import '../widgets/motion.dart' show haloRoute;
import 'share_api.dart';
import 'share_both.dart';
import 'share_chat.dart' show hookShareInChat;
import 'share_fetch.dart' show hookPhoneFetch;
import 'share_flow_screen.dart';
import 'share_sheets.dart';
import 'share_session.dart';
import 'share_widgets.dart';

/// "send in a kryfo chat", from the lane that sends files in chats. no
/// row while nothing is hooked in
class ShareChatHook {
  final String label;
  final String hint;
  final void Function(BuildContext context, SharePack pack) open;
  const ShareChatHook({
    required this.label,
    required this.hint,
    required this.open,
  });
}

ShareChatHook? shareInChat;

Future<SharePack?>? _pack;

/// this phone's shareable file, read once per process. null on the play
/// build, off android, and for any file that is not one whole signed copy
Future<SharePack?> sharePack() {
  if (kPlayBuild || !Platform.isAndroid && !_testPack) return Future.value();
  return _pack ??= loadPack(sharePlatform, shareServer);
}

bool _testPack = false;

/// for tests: read the pack again from the fakes
@visibleForTesting
void resetSharePack({bool anyPlatform = true}) {
  _pack = null;
  _testPack = anyPlatform;
}

/// whether the share entries show: android, not play, a file to give
final shareReady = ValueNotifier<bool>(false);

/// starts reading the pack; [shareReady] flips once it can be shared.
/// "send in a kryfo chat" hooks in with it
void warmSharePack() {
  hookShareInChat();
  hookPhoneFetch();
  sharePack().then(
    (p) => shareReady.value = p != null,
    onError: (Object e) => dlog('share: pack not read (${e.runtimeType})'),
  );
}

/// the pack read again, after the other file came
Future<SharePack?> reloadSharePack() {
  _pack = null;
  return sharePack();
}

class SharePickScreen extends StatefulWidget {
  final SharePack pack;
  const SharePickScreen({super.key, required this.pack});
  @override
  State<SharePickScreen> createState() => _SharePickScreenState();
}

class _SharePickScreenState extends State<SharePickScreen> {
  late SharePack pack = widget.pack;

  @override
  Widget build(BuildContext context) {
    final mb = l10n.shareMb(megabytesOf(pack.size));
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            ShareBar(
              title: l10n.sharePickTitle,
              onBack: () => Navigator.of(context).maybePop(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  kShareSide,
                  4,
                  kShareSide,
                  26,
                ),
                children: [
                  const SizedBox(height: 6),
                  ShareHead(l10n.sharePickHead, size: 30),
                  const SizedBox(height: 10),
                  Text(l10n.sharePickLine, style: shareP()),
                  const SizedBox(height: 28),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 2,
                      bottom: 10,
                    ),
                    child: ShareLabel(l10n.shareHow),
                  ),
                  _Ways(pack: pack),
                  const SizedBox(height: 16),
                  if (pack.older != null || pack.missing != null) ...[
                    BothApps(
                      pack: pack,
                      onPack: (p) => setState(() => pack = p),
                    ),
                    const SizedBox(height: 16),
                  ],
                  ShareCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShareLabel(l10n.shareYourWords),
                        const SizedBox(height: 9),
                        WordTiles(pack.words),
                        const SizedBox(height: 10),
                        Text(l10n.shareTheirsShowSame, style: shareSm()),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(2, 14, 2, 0),
                    child: Text(
                      l10n.sharePickFoot(pack.version, mb),
                      style: shareSm(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

int megabytesOf(int bytes) => (bytes / 1000000).round();

class _Ways extends StatefulWidget {
  final SharePack pack;
  const _Ways({required this.pack});
  @override
  State<_Ways> createState() => _WaysState();
}

class _WaysState extends State<_Ways> {
  bool? _canWifi;

  @override
  void initState() {
    super.initState();
    sharePlatform.canMakeWifi().then((v) {
      if (mounted) setState(() => _canWifi = v);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pack = widget.pack;
    final chat = shareInChat;
    final rows = <Widget>[
      _WayRow(
        icon: Icons.wifi_rounded,
        label: l10n.sharePhoneToPhone,
        best: true,
        hint: _canWifi == false ? l10n.sharePhoneHintOwn : l10n.sharePhoneHint,
        onTap: () => Navigator.of(context)
            .push<String>(haloRoute(ShareFlowScreen(pack: pack)))
            .then((r) {
              if (!context.mounted) return;
              if (r == 'close') Navigator.of(context).pop();
              if (r == 'file') showFileSheet(context, pack);
            }),
      ),
      _WayRow(
        icon: Icons.share_outlined,
        label: l10n.shareAppFile,
        hint: l10n.shareSendFileHint,
        onTap: () => showFileSheet(context, pack),
      ),
      if (chat != null)
        _WayRow(
          icon: Icons.chat_bubble_outline_rounded,
          label: chat.label,
          hint: chat.hint,
          onTap: () => chat.open(context, pack),
        ),
      _WayRow(
        icon: Icons.usb_rounded,
        label: l10n.shareUsb,
        hint: l10n.shareUsbHint,
        onTap: () => showUsbSheet(context, pack),
      ),
    ];
    return Material(
      clipBehavior: Clip.antiAlias,
      color: HaloColors.surface2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: HaloColors.line, width: 0.5),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 58),
                child: Container(height: 0.5, color: HaloColors.line),
              ),
            rows[i],
          ],
        ],
      ),
    );
  }
}

/// a row as the house rows look, with room for the best chip after the label
class _WayRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String hint;
  final bool best;
  final VoidCallback onTap;
  const _WayRow({
    required this.icon,
    required this.label,
    required this.hint,
    required this.onTap,
    this.best = false,
  });
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        splashColor: HaloColors.amber.withValues(alpha: 0.08),
        highlightColor: HaloColors.amber.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: HaloColors.amberSoft,
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 17, color: HaloColors.amber),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          label,
                          style: HaloType.sans(
                            size: 14,
                            color: HaloColors.text,
                          ),
                        ),
                        if (best) const BestChip(),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        top: 2,
                        end: 10,
                      ),
                      child: Text(
                        hint,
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
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.chevron_left
                    : Icons.chevron_right,
                size: 20,
                color: HaloColors.text3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// opens share kryfo, once the pack is read
Future<void> openShareKryfo(BuildContext context) async {
  final pack = await sharePack();
  if (pack == null || !context.mounted) return;
  await Navigator.of(context).push(haloRoute(SharePickScreen(pack: pack)));
}
