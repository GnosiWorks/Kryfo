// SPDX-License-Identifier: GPL-3.0-or-later
// the parts of the computer's share screens: the content pane with its bar
// and its foot, a row with a tile, the package card with its 4 words, and
// the running bar. the rest comes from the phone's share_widgets
import 'package:flutter/material.dart';

import '../../app_version.dart' show kAppVersion;
import '../../l10n/l10n.dart';
import '../../theme.dart';
import '../../widgets/motion.dart' show motionStill;
import '../../widgets/press_scale.dart';
import '../share_widgets.dart';
import 'desk_api.dart';

/// the content pane: the bar, a column up to 560 wide, and a foot with the
/// buttons at the end
class DeskPane extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final List<Widget> body;
  final List<Widget> foot;
  // a short line at the foot's start
  final String? footText;
  final double maxWidth;
  final bool centered;
  const DeskPane({
    super.key,
    this.title = '',
    this.onBack,
    required this.body,
    this.foot = const [],
    this.footText,
    this.maxWidth = 560,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HaloColors.surface,
      child: Column(
        children: [
          ShareBar(title: title, onBack: onBack),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(32, 6, 32, 28),
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: Column(
                      crossAxisAlignment: centered
                          ? CrossAxisAlignment.center
                          : CrossAxisAlignment.stretch,
                      children: body,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (foot.isNotEmpty || footText != null)
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: HaloColors.line, width: 0.5),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: footText == null
                        ? const SizedBox.shrink()
                        : Text(footText!, style: shareSm()),
                  ),
                  for (var i = 0; i < foot.length; i++) ...[
                    if (i > 0) const SizedBox(width: 10),
                    foot[i],
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

enum DeskButtonKind { primary, ghost, amberGhost }

/// a foot button: its own width, the house shape
class DeskButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final DeskButtonKind kind;
  // as wide as its column, not its label
  final bool expand;
  const DeskButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.kind = DeskButtonKind.primary,
    this.expand = false,
  });
  @override
  Widget build(BuildContext context) {
    final (bg, fg, edge) = switch (kind) {
      DeskButtonKind.primary => (HaloColors.amber, HaloColors.onAmber, null),
      DeskButtonKind.ghost => (
        Colors.transparent,
        HaloColors.text,
        HaloColors.line,
      ),
      DeskButtonKind.amberGhost => (
        Colors.transparent,
        HaloColors.amberText,
        HaloColors.amber,
      ),
    };
    return PressScale(
      label: label,
      onTap: onTap,
      scale: 0.97,
      child: Container(
        constraints: const BoxConstraints(minHeight: 46),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(13),
          border: edge == null ? null : Border.all(color: edge),
        ),
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 19, color: fg),
                const SizedBox(width: 9),
              ],
              Text(
                label,
                style: HaloType.sans(
                  size: 14,
                  weight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// a group of rows on one surface, a line between them
class DeskGroup extends StatelessWidget {
  final List<Widget> children;
  const DeskGroup({super.key, required this.children});
  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.antiAlias,
      color: HaloColors.surface2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: HaloColors.line, width: 0.5),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 58),
                child: Container(height: 0.5, color: HaloColors.line),
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// a row: a 34 tile (or a lead of its own), the label, a hint, and what
/// ends it (a chevron when it opens something)
class DeskRow extends StatelessWidget {
  final IconData? icon;
  final Widget? lead;
  final String label;
  final bool best;
  final String? hint;
  final TextStyle? hintStyle;
  final Widget? end;
  final Widget? below;
  final VoidCallback? onTap;
  final bool chevron;
  const DeskRow({
    super.key,
    this.icon,
    this.lead,
    required this.label,
    this.best = false,
    this.hint,
    this.hintStyle,
    this.end,
    this.below,
    this.onTap,
    this.chevron = false,
  });
  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          lead ??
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
                      style: HaloType.sans(size: 14, color: HaloColors.text),
                    ),
                    if (best) const BestChip(),
                  ],
                ),
                if (hint != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 2, end: 10),
                    child: Text(
                      hint!,
                      style:
                          hintStyle ??
                          HaloType.sans(
                            size: 12.5,
                            color: HaloColors.text,
                            height: 1.35,
                          ),
                    ),
                  ),
                ?below,
              ],
            ),
          ),
          if (end != null) ...[const SizedBox(width: 10), end!],
          if (chevron)
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_left
                  : Icons.chevron_right,
              size: 20,
              color: HaloColors.text3,
            ),
        ],
      ),
    );
    if (onTap == null) return row;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        splashColor: HaloColors.amber.withValues(alpha: 0.08),
        highlightColor: HaloColors.amber.withValues(alpha: 0.08),
        child: row,
      ),
    );
  }
}

/// a small round label at a row's end: green "Ready", yellow "Next"
class DeskPill extends StatelessWidget {
  final String text;
  final bool warn;
  const DeskPill(this.text, {super.key, this.warn = false});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
    decoration: BoxDecoration(
      color: warn
          ? HaloColors.warn.withValues(alpha: HaloColors.isLight ? 0.12 : 0.14)
          : HaloColors.greenSoft,
      borderRadius: BorderRadius.circular(99),
    ),
    child: Text(
      text,
      style: HaloType.sans(
        size: 11.5,
        weight: FontWeight.w600,
        color: warn ? HaloColors.warnText : HaloColors.greenText,
      ),
    ),
  );
}

/// a tick box that fills amber
class DeskCheck extends StatelessWidget {
  final bool on;
  const DeskCheck(this.on, {super.key});
  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return AnimatedContainer(
      duration: still ? Duration.zero : const Duration(milliseconds: 160),
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: on ? HaloColors.amber : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: HaloColors.amber, width: 1.5),
      ),
      alignment: Alignment.center,
      child: on
          ? Icon(Icons.check_rounded, size: 14, color: HaloColors.onAmber)
          : null,
    );
  }
}

/// a bar that eases to [value], green while a download runs
class DeskBar extends StatelessWidget {
  final double value;
  final bool green;
  const DeskBar(this.value, {super.key, this.green = false});
  @override
  Widget build(BuildContext context) {
    final still = motionStill(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: SizedBox(
        height: 6,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: HaloColors.surface3),
            TweenAnimationBuilder<double>(
              tween: Tween(end: value.clamp(0.0, 1.0)),
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 250),
              builder: (_, v, _) => FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: v,
                child: ColoredBox(
                  color: green ? HaloColors.green : HaloColors.amber,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// the hash's start in fours: "3D0B 65BB CF4"
String hexSpaced(String h) =>
    h.replaceAllMapped(RegExp('.{4}'), (m) => '${m[0]} ').trim();

String deskName(DeskKind k) => switch (k) {
  DeskKind.windows => l10n.shareKryfoWindows,
  DeskKind.linux => l10n.shareKryfoLinux,
  _ => l10n.shareKryfoAndroid,
};

/// one package with its 4 words, and how to check it
class DeskPackage extends StatelessWidget {
  final DeskFile file;
  const DeskPackage(this.file, {super.key});
  @override
  Widget build(BuildContext context) {
    final cmd = file.kind == DeskKind.windows ? 'Get-FileHash' : 'sha256sum';
    final (before, after) = _around(l10n.shareDeskStartsWith(cmd, '\u0000'));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  deskName(file.kind),
                  style: HaloType.sans(size: 14, color: HaloColors.text),
                ),
              ),
              Text(
                l10n.shareMb(megabytesOfDesk(file.size)),
                style: HaloType.mono(size: 12.5, color: HaloColors.text),
              ),
            ],
          ),
          const SizedBox(height: 8),
          WordTiles(file.words),
          const SizedBox(height: 8),
          if (file.android) ...[
            Text(l10n.shareDeskSameAndroid, style: shareSm()),
            const SizedBox(height: 4),
            Text(l10n.shareCheckVersionLine(kAppVersion), style: shareSm()),
          ] else
            Text.rich(
              TextSpan(
                style: shareSm(),
                children: [
                  TextSpan(text: before),
                  TextSpan(
                    text: '\u2066${hexSpaced(file.hexStart)}\u2069',
                    style: HaloType.mono(size: 12, color: HaloColors.amberText),
                  ),
                  TextSpan(text: after),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

(String, String) _around(String s) {
  final i = s.indexOf('\u0000');
  if (i < 0) return (s, '');
  return (s.substring(0, i), s.substring(i + 1));
}

int megabytesOfDesk(int bytes) => (bytes / 1000000).round();

/// the section label above a group
class DeskSection extends StatelessWidget {
  final String text;
  const DeskSection(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 2, top: 22, bottom: 10),
    child: ShareLabel(text),
  );
}
