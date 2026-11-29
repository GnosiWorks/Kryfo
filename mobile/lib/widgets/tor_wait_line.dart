// SPDX-License-Identifier: GPL-3.0-or-later
// rooms and pairing codes go through tor on every route (engine
// laneKeepsTor). on fast they ask for it when used (torWanted); past a short
// wait with tor still not up they say so in one line instead of hanging
import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';
import '../main.dart' show AppState, appState, AppStateRoute;

/// the line, on fast once tor was asked for and has not come; null
/// otherwise. tor's own word counts, not the direct route's
String? torWaitLine([AppState? app]) {
  final a = app ?? appState;
  return torWaitLineFor(
    sendMode: a.sendMode,
    torUp: a.torCarries,
    overdue: a.torAskOverdue,
  );
}

String? torWaitLineFor({
  required String sendMode,
  required bool torUp,
  required bool overdue,
}) => sendMode != 'private' && !torUp && overdue ? l10n.torNeedsTrying : null;

/// the line in its place, shown once it is due and gone once tor comes
class TorWaitText extends StatelessWidget {
  const TorWaitText({super.key, required this.style, this.gap = 8, this.align});

  final TextStyle style;
  final double gap;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: appState,
    builder: (_, _) => switch (torWaitLine()) {
      final wait? => Padding(
        padding: EdgeInsets.only(top: gap),
        child: Text(wait, textAlign: align, style: style),
      ),
      null => const SizedBox.shrink(),
    },
  );
}
