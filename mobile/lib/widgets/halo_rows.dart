// SPDX-License-Identifier: GPL-3.0-or-later
import 'package:flutter/material.dart';

import '../theme.dart';
import 'halo_switch.dart';
import 'motion.dart' show motionStill;
import 'swap.dart';

// a section's title, the same on every settings page and sheet. it brings
// its own gaps, so a page puts no spacer before it
class HaloSection extends StatelessWidget {
  final String label;
  // the words start where flush content does, not at a group's tiles
  final bool flush;
  const HaloSection(this.label, {super.key, this.flush = false});

  static const double above = 28;
  static const double below = 10;
  // where a group's row tiles start
  static const double inset = 12;

  // the rows' size, set apart by weight and the accent's text tone, which
  // holds 4.5:1 on every ground. the fonts are variable: the weight goes on
  // their axis too
  static TextStyle style() => HaloType.sans(
    size: 14,
    weight: FontWeight.w600,
    color: HaloColors.amberText,
    height: 1.3,
    letter: 0.1,
  ).copyWith(fontVariations: const [FontVariation.weight(600)]);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        flush ? 0 : inset,
        above,
        flush ? 0 : inset,
        below,
      ),
      child: Semantics(header: true, child: Text(label, style: style())),
    );
  }
}

// one rounded surface holding a section's rows, a hairline between each
class HaloGroup extends StatelessWidget {
  final List<Widget> children;
  final bool rose;
  const HaloGroup({super.key, required this.children, this.rose = false});
  @override
  Widget build(BuildContext context) {
    final line = rose
        ? HaloColors.rose.withValues(alpha: 0.35)
        : HaloColors.line;
    // a material, not a painted box: a row's press ink is drawn on it, and
    // under an opaque box it would land on the page and never be seen
    return Material(
      clipBehavior: Clip.antiAlias,
      color: rose
          ? HaloColors.rose.withValues(alpha: 0.05)
          : HaloColors.surface2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: line, width: 0.5),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 58),
                child: Container(height: 0.5, color: line),
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

class HaloRow extends StatelessWidget {
  final String label;
  final String? value;
  // one plain line under the label saying what the switch does
  final String? hint;
  // the hint's colour: the text colour unless a page asks for another
  final Color? hintColor;
  // a line under the hint while the setting does nothing where the phone
  // is now, as off the route it needs
  final String? note;
  final VoidCallback? onTap;
  final IconData? icon;
  // drawn in the tile in place of the icon
  final Widget? mark;
  final bool rose;
  // an on or off setting: a switch stands in for the value and the chevron
  final bool? toggled;
  // the saved value is still being read: the switch's place is kept empty
  // and it fades in where it belongs, never sliding from a default. a value
  // given meanwhile holds the place unseen, so nothing moves when the real
  // one fades in
  final bool pending;
  // what a screen reader says a tap does, when the label alone does not
  final String? tapHint;
  // the label's own look, for a row whose label is an identifier
  final TextStyle? labelStyle;
  const HaloRow({
    super.key,
    required this.label,
    this.value,
    this.hint,
    this.hintColor,
    this.note,
    this.onTap,
    this.icon,
    this.mark,
    this.rose = false,
    this.toggled,
    this.pending = false,
    this.tapHint,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    // once the 14pt label renders past ~19 two columns stop fitting on a
    // phone, so a long value goes under the label instead of wrapping. so
    // does one that takes more than about a third of the screen
    final on = toggled;
    final v = on != null ? '' : value ?? '';
    final scaler = MediaQuery.textScalerOf(context);
    final valueStyle = HaloType.sans(size: 13, color: HaloColors.text);
    final stacked =
        v.length > 16 ||
        scaler.scale(14) > 19 ||
        (v.isNotEmpty &&
            _width(v, valueStyle, scaler, Directionality.of(context)) >
                MediaQuery.sizeOf(context).width * 0.35);
    final fg = rose ? HaloColors.roseText : HaloColors.text;
    final tile = rose
        ? HaloColors.rose.withValues(alpha: 0.12)
        : HaloColors.amberSoft;
    final ink = rose ? HaloColors.rose : HaloColors.amber;
    final row = InkWell(
      onTap: pending ? null : onTap,
      splashColor: ink.withValues(alpha: 0.08),
      highlightColor: ink.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: tile,
                borderRadius: BorderRadius.circular(9),
              ),
              alignment: Alignment.center,
              child:
                  mark ??
                  Icon(icon ?? Icons.circle_outlined, size: 17, color: ink),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: labelStyle ?? HaloType.sans(size: 14, color: fg),
                  ),
                  if (hint != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        top: 3,
                        end: 10,
                      ),
                      child: Text(
                        hint!,
                        style: HaloType.sans(
                          size: 12.5,
                          color: hintColor ?? HaloColors.text,
                          height: 1.35,
                        ),
                      ),
                    ),
                  if (note != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        top: 4,
                        end: 10,
                      ),
                      child: Text(
                        note!,
                        style: HaloType.sans(
                          size: 12,
                          color: HaloColors.text,
                          height: 1.3,
                        ),
                      ),
                    ),
                  if (v.isNotEmpty && stacked)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        top: 4,
                        end: 10,
                      ),
                      child: _shown(context, Text(v, style: valueStyle)),
                    ),
                ],
              ),
            ),
            if (v.isNotEmpty && !stacked) ...[
              const SizedBox(width: 8),
              _shown(context, Text(v, style: valueStyle)),
            ],
            if (on != null) ...[
              const SizedBox(width: 10),
              ExcludeSemantics(
                child: FadeSwap(
                  child: pending
                      ? const SizedBox(
                          key: ValueKey('pending'),
                          width: 46,
                          height: 26,
                        )
                      : HaloSwitch(
                          key: const ValueKey('switch'),
                          value: on,
                          onChanged: onTap == null ? null : (_) => onTap!(),
                        ),
                ),
              ),
            ] else if (onTap != null) ...[
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right,
                color: rose ? ink : HaloColors.text3,
                size: 18,
              ),
            ],
          ],
        ),
      ),
    );
    if (on == null) {
      return tapHint == null ? row : Semantics(onTapHint: tapHint, child: row);
    }
    return Semantics(toggled: on, onTapHint: tapHint, child: row);
  }
}

extension on HaloRow {
  Widget _shown(BuildContext context, Widget value) => ExcludeSemantics(
    excluding: pending,
    child: AnimatedOpacity(
      opacity: pending ? 0 : 1,
      duration: motionStill(context)
          ? Duration.zero
          : const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      child: value,
    ),
  );
}

double _width(String s, TextStyle style, TextScaler scaler, TextDirection dir) {
  final p = TextPainter(
    text: TextSpan(text: s, style: style),
    textDirection: dir,
    textScaler: scaler,
    maxLines: 1,
  )..layout();
  final w = p.width;
  p.dispose();
  return w;
}
