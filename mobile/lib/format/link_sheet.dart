// SPDX-License-Identifier: GPL-3.0-or-later
// a link whose words are not its address always asks first: a sheet with
// the full address, its domain in bold, and Open or Copy. one whose words
// are its address opens as a bare link would
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../lock_guard.dart';
import '../open_outside.dart';
import '../theme.dart';
import '../widgets/confirm_sheet.dart' show ShutOnLock;
import '../widgets/halo_buttons.dart';
import '../widgets/halo_sheet.dart';
import '../widgets/sheet_handle.dart';

/// whether the words of a link say where it goes: the address itself, with
/// or without its scheme or a closing slash
bool linkWordsAreAddress(String words, String url) {
  String bare(String s) {
    var t = s.trim().toLowerCase();
    t = t.replaceFirst(RegExp(r'^[a-z][a-z0-9+.-]*://'), '');
    t = t.replaceFirst(RegExp(r'^www\.'), '');
    while (t.endsWith('/')) {
      t = t.substring(0, t.length - 1);
    }
    return t;
  }

  return bare(words) == bare(url);
}

/// a link in a message tapped: asked first when its words hide the address
Future<void> openFormattedLink(
  BuildContext context,
  String words,
  String url, {
  LockGuard? guard,
}) async {
  final g = guard ?? lockGuard;
  if (g.isLocked()) return;
  final u = Uri.tryParse(url);
  if (u == null) return;
  if (!linkWordsAreAddress(words, url)) {
    final go = await showLinkSheet(context, words, u, guard: g);
    if (go != true || !context.mounted || g.isLocked()) return;
  }
  final ok = await openOutside(u);
  if (!ok && context.mounted) showHaloToast(context, l10n.linkNoAppOpensShown);
}

/// the sheet: true to open, null otherwise
Future<bool?> showLinkSheet(
  BuildContext context,
  String words,
  Uri url, {
  LockGuard? guard,
}) {
  return showHaloSheet<bool>(
    context,
    builder: (ctx) {
      final body = Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 12),
              Text(
                l10n.fmtLinkSheetTitle,
                style: HaloType.serif(size: 20, color: HaloColors.text),
              ),
              const SizedBox(height: 8),
              // a link over a long text: its first lines, so Open and Copy
              // stay on the sheet
              Text(
                l10n.fmtLinkSheetLine(words.trim()),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: HaloType.sans(
                  size: 13,
                  color: HaloColors.text,
                  height: 1.45,
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 14),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: HaloColors.surface3,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: LinkAddress(url: url),
              ),
              HaloPrimaryButton(
                label: l10n.fmtLinkOpen,
                onTap: () => Navigator.pop(ctx, true),
              ),
              const SizedBox(height: 6),
              HaloGhostButton(
                label: l10n.fmtLinkCopy,
                onTap: () {
                  Clipboard.setData(ClipboardData(text: url.toString()));
                  Navigator.pop(ctx);
                  showHaloToast(context, l10n.fmtLinkCopied);
                },
              ),
            ],
          ),
        ),
      );
      return guard == null ? body : ShutOnLock(guard: guard, child: body);
    },
  );
}

/// the whole address in mono, its host in bold amber
class LinkAddress extends StatelessWidget {
  final Uri url;
  const LinkAddress({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final full = url.toString();
    final host = url.host;
    final at = host.isEmpty ? -1 : full.indexOf(host);
    final base = HaloType.mono(size: 13, color: HaloColors.text);
    return Text.rich(
      TextSpan(
        style: base,
        children: at < 0
            ? [TextSpan(text: full)]
            : [
                TextSpan(text: full.substring(0, at)),
                TextSpan(
                  text: host,
                  style: TextStyle(
                    color: HaloColors.amberText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(text: full.substring(at + host.length)),
              ],
      ),
      // an address reads left to right in every language
      textDirection: TextDirection.ltr,
    );
  }
}
