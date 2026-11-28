// SPDX-License-Identifier: GPL-3.0-or-later
// what sits behind every long-press menu: the page blurs and dims in one
// short fade.
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';

/// a long-press menu to a screen reader and a keyboard: one named layer
/// the chat behind cannot be reached through, focus inside it, and escape
/// closes it
class MenuScope extends StatefulWidget {
  final VoidCallback onDismiss;
  final Widget child;
  const MenuScope({super.key, required this.onDismiss, required this.child});

  @override
  State<MenuScope> createState() => _MenuScopeState();
}

class _MenuScopeState extends State<MenuScope> {
  final _scope = FocusScopeNode(debugLabel: 'message menu');

  @override
  void initState() {
    super.initState();
    // autofocus loses to anything that had focus before, the composer
    // first among them: the menu takes it outright once it is laid out
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scope.requestFocus();
    });
  }

  @override
  void dispose() {
    _scope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlockSemantics(
    child: Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: l10n.a11yMessageActions,
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.escape): widget.onDismiss,
        },
        child: FocusScope(node: _scope, child: widget.child),
      ),
    ),
  );
}

/// the backdrop's tap, named, so a screen reader can close the menu too
class MenuCloser extends StatelessWidget {
  final VoidCallback onDismiss;
  final Widget child;
  const MenuCloser({super.key, required this.onDismiss, required this.child});

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: l10n.commonClose,
    onTap: onDismiss,
    onDismiss: onDismiss,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onTap: onDismiss,
      child: child,
    ),
  );
}

class MenuBackdrop extends StatefulWidget {
  // the menu is going: the dim fades back out
  final bool closing;
  const MenuBackdrop({super.key, this.closing = false});

  @override
  State<MenuBackdrop> createState() => _MenuBackdropState();
}

class _MenuBackdropState extends State<MenuBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  )..forward();

  @override
  void didUpdateWidget(MenuBackdrop old) {
    super.didUpdateWidget(old);
    if (widget.closing && !old.closing) {
      _c.animateBack(0, duration: const Duration(milliseconds: 160));
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) {
        final t = Curves.easeOut.transform(_c.value);
        // only the dark overlay animates: an animated blur sigma recomputes
        // the whole blur every frame and janks on weaker phones
        final blur = BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(color: Colors.black.withValues(alpha: 0.42 * t)),
        );
        // on the way out the blur fades with the dim, or it cuts at the end
        return widget.closing ? Opacity(opacity: t, child: blur) : blur;
      },
    );
  }
}

// the menu itself: grows out of the bubble's corner,
// so it reads as coming from the thing you pressed, and shrinks back into
// it when it closes.
// the pressed bubble's lift as its menu opens
const kLiftTime = Duration(milliseconds: 220);

// how far the reactions bar rises as it fades in
const kBarRise = 6.0;

class MenuPop extends StatefulWidget {
  final bool fromRight;
  final bool closing;
  // px it rises into place as it grows: the reactions bar's lift
  final double rise;
  final Widget child;
  const MenuPop({
    super.key,
    required this.fromRight,
    this.closing = false,
    this.rise = 0,
    required this.child,
  });

  @override
  State<MenuPop> createState() => _MenuPopState();
}

class _MenuPopState extends State<MenuPop> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  )..forward();

  @override
  void didUpdateWidget(MenuPop old) {
    super.didUpdateWidget(old);
    if (widget.closing && !old.closing) {
      _c.animateBack(0, duration: const Duration(milliseconds: 160));
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (_, child) {
        final v = _c.value.clamp(0.0, 1.0);
        // no growing when the phone asks for no movement: a fade alone
        if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
          return Opacity(opacity: v, child: child);
        }
        // eased out, no overshoot; out it folds back into the corner
        final t = widget.closing
            ? Curves.easeInCubic.flipped.transform(v)
            : Curves.easeOutCubic.transform(v);
        final scaled = Transform.scale(
          scale: 0.8 + 0.2 * t,
          alignment: widget.fromRight
              ? AlignmentDirectional.bottomEnd
              : AlignmentDirectional.bottomStart,
          child: child,
        );
        return Opacity(
          opacity: v,
          child: widget.rise == 0
              ? scaled
              : Transform.translate(
                  offset: Offset(0, widget.rise * (1 - t)),
                  child: scaled,
                ),
        );
      },
    );
  }
}
