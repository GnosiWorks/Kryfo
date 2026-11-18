// SPDX-License-Identifier: GPL-3.0-or-later
// the app's MaterialApp, shared with the lock's tests so they pump exactly
// what the app runs
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_icon.dart';
import 'back_on_top.dart';
import 'desktop/title_bar.dart';
import 'l10n/app_localizations.dart';
import 'lock_layer.dart';
import 'lock_state.dart' show lockState;
import 'theme.dart';
import 'widgets/side_band.dart';

MaterialApp haloAppShell({
  required GlobalKey<NavigatorState> navigatorKey,
  required Widget home,
  // the lock, around the navigator
  required Widget Function(Widget navigator) lock,
  Locale? locale,
  // the icon the home screen shows: the app switcher's title and colour
  // follow it. null while it is read
  AppFace? face,
  // the launcher's label for it, in the phone's language
  String? faceLabel,
}) {
  return MaterialApp(
    navigatorKey: navigatorKey,
    // a chat under one that closes takes the screen back
    navigatorObservers: [pageRoutes, routeStack],
    // back reaches android through the lock, which keeps it while it is up
    onNavigationNotification: lockBack.navigation,
    scaffoldMessengerKey: haloMessengerKey,
    // android's recents card and a screen reader read this as the app's
    // name, over what the screen set when it opened
    title: switcherTitle(face, faceLabel),
    color: switcherColor(face),
    // the debug banner is drawn above everything, the lock too
    debugShowCheckedModeBanner: false,
    theme: buildHaloTheme(),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    // one place for the two accessibility settings everything else should
    // obey. up to 2x, the largest android offers; display type keeps its
    // own caps
    // on a computer the window's own bar sits over all of it, the lock too
    builder: (_, child) => deskFramed(
      watch: lockState,
      plain: () => lockState.locked,
      Builder(
        builder: (ctx) {
          final mq = MediaQuery.of(ctx);
          windowTitleDark(!HaloColors.isLight);
          // bar icons by theme, for screens without an app bar. read again on
          // every theme switch, as the whole app rebuilds then
          // a cutout or the buttons at a side (on its side, edge to edge):
          // everything stays clear of them, with the page colour behind, or
          // the black of a viewer in front. always in the tree, so a turn
          // keeps every state
          final side = EdgeInsets.only(
            left: mq.padding.left,
            right: mq.padding.right,
          );
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: haloOverlayStyle(underNav: mq.viewPadding.bottom > 0),
            child: SideBandPaint(
              page: HaloColors.surface,
              side: side,
              child: Padding(
                padding: side,
                child: MediaQuery(
                  data: mq
                      .removePadding(removeLeft: true, removeRight: true)
                      .removeViewPadding(removeLeft: true, removeRight: true)
                      .copyWith(
                        textScaler: mq.textScaler.clamp(
                          minScaleFactor: 0.85,
                          maxScaleFactor: 2.0,
                        ),
                      ),
                  // the lock sits here, above the navigator, so it covers
                  // every screen, sheet, menu and toast. nothing may go
                  // between this MediaQuery and the lock.
                  child: lock(child ?? const SizedBox.shrink()),
                ),
              ),
            ),
          );
        },
      ),
    ),
    // one scroll feel everywhere: ios-style rubber-band on every platform,
    // no stretch-glow
    scrollBehavior: const HaloScrollBehavior(),
    home: home,
  );
}

/// builds the app again whenever android's answer about the icon comes in
/// or changes, so the app switcher's title follows it
class FacedShell extends StatelessWidget {
  final Widget Function(AppFace? face, String? label) builder;
  const FacedShell({super.key, required this.builder});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([appFaceNow, appFaceLabel]),
    builder: (_, _) => builder(appFaceNow.value, appFaceLabel.value),
  );
}

class HaloScrollBehavior extends ScrollBehavior {
  const HaloScrollBehavior();
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, _) =>
      child; // no glow, the bounce is the feedback
}
