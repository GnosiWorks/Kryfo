// SPDX-License-Identifier: GPL-3.0-or-later
// share kryfo offline: send in a kryfo chat. the sheet that picks the
// contact, and the app file's card in the chat on both sides. only a
// contact whose phone takes it can be picked; the card says "signed by
// Kryfo" and shows the words only once this phone checked the file itself
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../contact_name.dart';
import '../dlog.dart';
import '../file_save.dart' show saveReceivedFile;
import '../l10n/l10n.dart';
import '../main.dart' show appState, session;
import '../media_progress.dart' show mediaProgressTick, mediaSendProgress;
import '../screens/chat_screen.dart' show ChatScreen;
import '../theme.dart';
import '../transfers.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/kryfo_avatar.dart';
import '../widgets/motion.dart' show haloRoute, motionStill;
import '../widgets/press_scale.dart';
import '../widgets/sheet_handle.dart';
import 'app_file.dart';
import 'share_api.dart';
import 'share_page.dart' show PageFile;
import 'share_pick_screen.dart';
import 'share_session.dart';
import 'share_widgets.dart';

/// someone the app file may go to
class AppFileTarget {
  final String id;
  final String? nickname;
  final int? avatar;
  final AppFileReach reach;
  const AppFileTarget({
    required this.id,
    this.nickname,
    this.avatar,
    required this.reach,
  });
}

/// the contacts the sheet lists, each with what their phone takes. read
/// from the contacts' rows; a test hands its own in
Future<List<AppFileTarget>> Function() appFileTargets = _targetsNow;

Future<List<AppFileTarget>> _targetsNow() async {
  final out = <AppFileTarget>[];
  for (final c in appState.contacts) {
    if (c.blocked || c.hidden || c.haloId.startsWith('dev:')) continue;
    final row = await session.getContact(c.haloId);
    if (row == null) continue;
    out.add(
      AppFileTarget(
        id: c.haloId,
        nickname: c.nickname,
        avatar: c.avatar,
        reach: appFileReachOf(
          row['caps'] as String? ?? '',
          (row['caps_at'] as num?)?.toInt() ?? 0,
        ),
      ),
    );
  }
  return out;
}

/// opens [id]'s chat sending [a]. a test stands its own in
void Function(BuildContext context, String id, AppFileSend a) openAppFileChat =
    _openChat;

Future<void> _openChat(BuildContext context, String id, AppFileSend a) async {
  final row = await session.getContact(id);
  if (row == null || !context.mounted) return;
  await Navigator.of(context).push(
    haloRoute<void>(
      ChatScreen(
        peerHaloId: id,
        peerOnion: (row['onion'] as String?) ?? '',
        peerXPub: (row['xpub'] as String?) ?? '',
        avatarSeed: id,
        avatarChoice: (row['avatar'] as num?)?.toInt(),
        nickname: row['nickname'] as String?,
        appFile: a,
      ),
    ),
  );
}

/// "send in a kryfo chat" on the pick screen, with a debug build's own key
/// standing in for the release key there. a pass-on copy a stop left is
/// cleared once
void hookShareInChat() {
  shareInChat = ShareChatHook(
    label: l10n.shareInChat,
    hint: l10n.shareInChatHint,
    open: showSendInChatSheet,
  );
  if (!kReleaseMode) {
    appFilePin = () async => (await sharePack())?.cert ?? kReleaseCert;
    appFileWords = (c) =>
        c == kReleaseCert ? kReleaseWords : shareServer.words(c);
  }
  if (!_swept) {
    _swept = true;
    unawaited(_sweepPassed());
  }
}

bool _swept = false;

String _title(String version) => l10n.shareChatAppTitle(version);
String _mb(int bytes) => l10n.shareMb(megabytesOf(bytes));

// ---- the sheet ----

/// the app file and who it may go to
Future<void> showSendInChatSheet(BuildContext context, SharePack pack) {
  return showHaloSheet<void>(
    context,
    builder: (ctx) => SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kShareSide, 0, kShareSide, 22),
        child: _ChatSheet(pack: pack, pickContext: context, sheet: ctx),
      ),
    ),
  );
}

class _ChatSheet extends StatefulWidget {
  final SharePack pack;
  final BuildContext pickContext;
  final BuildContext sheet;
  const _ChatSheet({
    required this.pack,
    required this.pickContext,
    required this.sheet,
  });
  @override
  State<_ChatSheet> createState() => _ChatSheetState();
}

class _ChatSheetState extends State<_ChatSheet> {
  List<AppFileTarget>? _targets;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    appFileTargets().then((t) {
      // who can take it first, the rest after, each group as listed
      final ready = [
        for (final x in t)
          if (x.reach == AppFileReach.ready) x,
      ];
      final rest = [
        for (final x in t)
          if (x.reach != AppFileReach.ready) x,
      ];
      if (mounted) setState(() => _targets = [...ready, ...rest]);
    });
  }

  // checked again here, against the pinned key, before any chat opens
  Future<void> _pick(AppFileTarget t) async {
    if (_busy) return;
    final name = contactName(t.id, t.nickname).main;
    if (t.reach != AppFileReach.ready) {
      showHaloToast(context, switch (t.reach) {
        AppFileReach.cant => l10n.shareChatCantTake,
        AppFileReach.old => l10n.shareChatNeedsLatestLine(name),
        _ => l10n.shareChatUnknownLine(name),
      });
      return;
    }
    setState(() => _busy = true);
    final pack = widget.pack;
    final info = await appFileOk(pack.own.path);
    if (!mounted) return;
    setState(() => _busy = false);
    if (info == null || info.version != pack.version) {
      showHaloToast(context, l10n.shareChatNotSent);
      return;
    }
    final sheet = widget.sheet, pick = widget.pickContext;
    if (!sheet.mounted || !pick.mounted) return;
    Navigator.of(sheet).pop();
    openAppFileChat(
      pick,
      t.id,
      AppFileSend(
        path: pack.own.path,
        version: info.version,
        size: pack.own.size,
        cert: info.cert,
        words: pack.words,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pack = widget.pack;
    final t = _targets;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SheetHandle(),
        const SizedBox(height: 16),
        Text(
          l10n.shareInChat,
          style: HaloType.serif(size: 22, italic: true, color: HaloColors.text),
        ),
        const SizedBox(height: 14),
        ShareCard(
          child: _AppRow(
            title: _title(pack.version),
            line: l10n.shareSignedSize(_mb(pack.own.size)),
            size: 42,
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Text(l10n.shareChatLimit, style: shareSm()),
        ),
        const SizedBox(height: 14),
        if (t == null)
          const SizedBox(height: 120)
        else if (t.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Text(
              l10n.shareNoChats,
              textAlign: TextAlign.center,
              style: shareP(),
            ),
          )
        else
          Flexible(
            child: Material(
              clipBehavior: Clip.antiAlias,
              color: HaloColors.surface2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: HaloColors.line, width: 0.5),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: t.length,
                separatorBuilder: (_, _) => Padding(
                  padding: const EdgeInsetsDirectional.only(start: 58),
                  child: Container(height: 0.5, color: HaloColors.line),
                ),
                itemBuilder: (_, i) =>
                    _TargetRow(target: t[i], onTap: () => _pick(t[i])),
              ),
            ),
          ),
      ],
    );
  }
}

class _TargetRow extends StatelessWidget {
  final AppFileTarget target;
  final VoidCallback onTap;
  const _TargetRow({required this.target, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final n = contactName(target.id, target.nickname);
    final ready = target.reach == AppFileReach.ready;
    final hint = switch (target.reach) {
      AppFileReach.ready => null,
      AppFileReach.cant => l10n.shareChatCantTake,
      AppFileReach.old => l10n.shareChatNeedsLatest,
      AppFileReach.unknown => l10n.shareChatUnknown,
    };
    return Semantics(
      button: true,
      enabled: ready,
      child: InkWell(
        onTap: onTap,
        splashColor: HaloColors.amber.withValues(alpha: 0.08),
        highlightColor: HaloColors.amber.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Opacity(
                opacity: ready ? 1 : 0.45,
                child: KryfoAvatar(
                  seed: target.id,
                  size: 34,
                  choice: target.avatar,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      n.main,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: n.named
                          ? HaloType.sans(size: 14, color: HaloColors.text)
                          : HaloType.mono(size: 13, color: HaloColors.text),
                    ),
                    if (hint != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          hint,
                          style: HaloType.sans(
                            size: 12.5,
                            color: HaloColors.warnText,
                            height: 1.35,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// the K tile, the title and the line under it
class _AppRow extends StatelessWidget {
  final String title;
  final String line;
  final double size;
  final Color? color;
  const _AppRow({
    required this.title,
    required this.line,
    this.size = 40,
    this.color,
  });
  @override
  Widget build(BuildContext context) {
    final c = color ?? HaloColors.text;
    return Row(
      children: [
        KTile(size: size),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: HaloType.sans(
                  size: 14,
                  weight: FontWeight.w600,
                  color: c,
                ),
              ),
              Text(
                line,
                style: HaloType.sans(size: 12, color: c, height: 1.35),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ---- the card in the chat ----

/// the app file's card stands in for its file card: ours once kept, theirs
/// while it waits and once it passed the check
bool appFileShown(String? uid, bool isOut) {
  final f = appFileOf(uid);
  if (f != null) return f.out == isOut;
  return !isOut && (fileWaitOf(uid)?.app ?? false);
}

class AppFileCard extends StatelessWidget {
  final String uid;
  final bool isOut;
  final String? path;
  final bool sending;
  final void Function(String uid) onGet;
  final void Function(String uid) onPause;
  final VoidCallback? onCancel;
  const AppFileCard({
    super.key,
    required this.uid,
    required this.isOut,
    required this.path,
    required this.onGet,
    required this.onPause,
    this.sending = false,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: (w * 0.72).clamp(220.0, 320.0)),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: AnimatedSize(
          duration: motionStill(context)
              ? Duration.zero
              : const Duration(milliseconds: 260),
          curve: kShareEase,
          alignment: Alignment.topCenter,
          child: isOut ? _out(context) : _in(context),
        ),
      ),
    );
  }

  Widget _out(BuildContext context) {
    final f = appFileOf(uid);
    final ink = HaloColors.onAmber;
    final size = f?.size ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AppRow(
          title: _title(f?.version ?? ''),
          line: l10n.shareSignedSize(_mb(size)),
          color: ink,
        ),
        if (sending)
          ValueListenableBuilder<int>(
            valueListenable: mediaProgressTick,
            builder: (context, _, _) {
              final v = (mediaSendProgress[uid] ?? 0).clamp(0.0, 1.0);
              final done = megabytesOf((size * v).round());
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),
                  _Bar(value: v, fill: ink, track: ink.withValues(alpha: 0.25)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.shareChatSending(done, megabytesOf(size)),
                          textAlign: TextAlign.end,
                          style: HaloType.sans(size: 11, color: ink),
                        ),
                      ),
                      if (onCancel != null)
                        _IconTap(
                          icon: Icons.close_rounded,
                          color: ink,
                          label: l10n.chatStopSending,
                          onTap: onCancel!,
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
      ],
    );
  }

  Widget _in(BuildContext context) {
    final f = appFileOf(uid);
    if (f != null && !f.out) return _checked(context, f);
    return ValueListenableBuilder<Map<String, FileWait>>(
      valueListenable: fileWaits,
      builder: (context, waits, _) {
        final w = waits[uid];
        if (w == null) return const SizedBox.shrink();
        final coming = w.state == WaitState.coming;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // nothing of it is checked yet: no version, no "signed"
            _AppRow(title: l10n.shareChatAppPlain, line: _mb(w.size)),
            const SizedBox(height: 10),
            if (coming) ...[
              _Bar(
                value: w.share,
                fill: HaloColors.amber,
                track: HaloColors.amber.withValues(alpha: 0.22),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.shareChatProgress(
                        megabytesOf((w.size * w.share).round()),
                        megabytesOf(w.size),
                      ),
                      style: shareSm(),
                    ),
                  ),
                  _IconTap(
                    icon: Icons.pause_rounded,
                    color: HaloColors.text,
                    label: l10n.transferPauseDownload,
                    onTap: () => onPause(uid),
                  ),
                ],
              ),
            ] else if (w.full)
              Text(
                l10n.shareChatNoSpace(_mb(w.size), _mb(appFileFree[uid] ?? 0)),
                style: HaloType.sans(
                  size: 12.5,
                  color: HaloColors.warnText,
                  height: 1.4,
                ),
              )
            else
              _SmallButton(
                label: l10n.shareChatDownload(_mb(w.size)),
                icon: Icons.download_rounded,
                onTap: () => onGet(uid),
              ),
          ],
        );
      },
    );
  }

  Widget _checked(BuildContext context, AppFileFacts f) {
    final p = path;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AppRow(
          title: _title(f.version),
          line: l10n.shareSignedSize(_mb(f.size)),
        ),
        if (f.words.length == 4) ...[
          const SizedBox(height: 8),
          Text(
            l10n.shareChatWords(f.words.join(' ')),
            style: HaloType.sans(size: 12, color: HaloColors.text, height: 1.4),
          ),
        ],
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _SmallButton(
                label: l10n.shareChatSave,
                icon: Icons.download_rounded,
                ghost: true,
                onTap: p == null
                    ? null
                    : () =>
                          saveReceivedFile(context, p, appFileName(f.version)),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _SmallButton(
                label: l10n.shareChatPass,
                icon: Icons.share_outlined,
                onTap: p == null ? null : () => passAppFileOn(context, p),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(l10n.shareChatInstallLine, style: shareSm()),
      ],
    );
  }
}

// a small icon that stops or pauses, with room enough for a thumb
class _IconTap extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;
  const _IconTap({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => PressScale(
    label: label,
    onTap: onTap,
    scale: 0.9,
    child: SizedBox(
      width: 40,
      height: 40,
      child: Center(child: Icon(icon, size: 18, color: color)),
    ),
  );
}

class _Bar extends StatelessWidget {
  final double value;
  final Color fill;
  final Color track;
  const _Bar({required this.value, required this.fill, required this.track});
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(9),
    child: SizedBox(
      height: 5,
      child: Stack(
        children: [
          Positioned.fill(child: ColoredBox(color: track)),
          FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: value.clamp(0.0, 1.0),
            heightFactor: 1,
            child: ColoredBox(color: fill),
          ),
        ],
      ),
    ),
  );
}

// the card's buttons: the house button, a little lower
class _SmallButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final bool ghost;
  const _SmallButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.ghost = false,
  });
  @override
  Widget build(BuildContext context) {
    final fg = ghost ? HaloColors.text : HaloColors.onAmber;
    return PressScale(
      label: label,
      onTap: onTap,
      scale: 0.97,
      child: Container(
        constraints: const BoxConstraints(minHeight: 40),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: ghost ? Colors.transparent : HaloColors.amber,
          borderRadius: BorderRadius.circular(13),
          border: ghost ? Border.all(color: HaloColors.line) : null,
        ),
        child: ExcludeSemantics(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: fg),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: HaloType.sans(
                    size: 13.5,
                    weight: FontWeight.w600,
                    color: fg,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---- pass it on ----

// a plain copy of a received app file waits here while share kryfo hands
// it on: the share server and android's share sheet read it by path
Future<Directory> _passDir() async => Directory(
  p.join((await getApplicationSupportDirectory()).path, 'share-recv'),
);

// a pass-on copy a stop left, gone at the next start
Future<void> _sweepPassed() async {
  try {
    await _clear(await _passDir());
  } catch (_) {
    // no folder to ask for: nothing was left
  }
}

Future<void> _clear(Directory d) async {
  try {
    if (await d.exists()) await d.delete(recursive: true);
  } catch (_) {}
}

/// stands in for the copy and check in tests
@visibleForTesting
Future<SharePack?> Function(String path)? passPackForTest;

/// share kryfo with the received file at [path]: a plain copy, checked
/// again against the pinned key, then the pick screen with it
Future<void> passAppFileOn(BuildContext context, String path) async {
  final pack = passPackForTest != null
      ? await passPackForTest!(path)
      : await _passPack(path);
  if (!context.mounted) return;
  if (pack == null) {
    showHaloToast(context, l10n.shareChatNotSent);
    return;
  }
  await Navigator.of(context).push(haloRoute(SharePickScreen(pack: pack)));
  // a download still running gets the share's grace before the copy goes
  if (passPackForTest == null) {
    Timer(const Duration(minutes: 3), () => unawaited(_sweepPassed()));
  }
}

Future<SharePack?> _passPack(String path) async {
  final d = await _passDir();
  await _clear(d);
  await d.create(recursive: true);
  final plain = p.join(d.path, 'kryfo.apk');
  try {
    // read through the seal, written plain outside the media folders
    await File(path).openRead().pipe(File(plain).openWrite());
    final info = await appFileOk(plain);
    if (info == null) {
      await _clear(d);
      return null;
    }
    return packOfFile(plain, await File(plain).length(), info);
  } catch (e) {
    dlog('share: pass-on copy failed (${e.runtimeType})');
    await _clear(d);
    return null;
  }
}

/// a share pack of a checked file that is not this phone's own install
SharePack? packOfFile(String path, int size, AppFileInfo info) {
  final own = OwnPackage(
    package: kOwnPackage,
    path: path,
    size: size,
    version: info.version,
    cert: info.cert,
    fileCert: info.cert,
    filePackage: kOwnPackage,
    fileVersion: info.version,
    abis: info.abis,
  );
  final words = appFileWords(info.cert);
  if (words.length != 4) return null;
  final id = switch (own.kind) {
    PackageKind.arm64 => 'arm64',
    PackageKind.universal => 'universal',
    PackageKind.arm32 => 'arm32',
    PackageKind.x86 => 'x86',
  };
  return SharePack(
    own: own,
    version: info.version,
    cert: info.cert,
    words: words,
    files: [ShareFile(id: id, path: path, name: appFileName(info.version))],
    main: PageFile(id, size),
  );
}
