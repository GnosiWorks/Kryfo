// eight digits read out loud, for when holding two phones together is
// awkward. the code matching on both phones is what lets each take the
// other's invite; the last six digits never leave either phone. the code
// burns after ten minutes.
import 'package:flutter/material.dart';

import '../main.dart' hide live;
import '../pair_flow.dart' show PairRun;
import '../theme.dart';
import '../widgets/motion.dart' show motionStill;
import '../widgets/press_scale.dart';
import '../widgets/stagger_in.dart';
import '../widgets/pair_code_panel.dart';
import '../widgets/pair_join.dart';
import '../widgets/swap.dart';
import '../l10n/l10n.dart';

class PairCodeScreen extends StatefulWidget {
  // open on the entering side: the other person read their code out
  final bool entering;
  const PairCodeScreen({super.key, this.entering = false});
  @override
  State<PairCodeScreen> createState() => _PairCodeScreenState();
}

class _PairCodeScreenState extends State<PairCodeScreen> {
  late bool _sharing = !widget.entering;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 20, 0),
              child: Row(
                children: staggerAll([
                  IconButton(
                    tooltip: l10n.commonBack,
                    icon: Icon(
                      Icons.chevron_left,
                      color: HaloColors.text2,
                      size: 26,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Text(l10n.pairCodePairingCode, style: HaloType.pageTitle()),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              // the second goes under the first when large text needs it
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _Tab(
                    label: l10n.pairCodeShowACode,
                    on: _sharing,
                    onTap: () => setState(() => _sharing = true),
                  ),
                  _Tab(
                    label: l10n.pairCodeEnterOne,
                    on: !_sharing,
                    onTap: () => setState(() => _sharing = false),
                  ),
                ],
              ),
            ),
            Expanded(
              child: FadeSwap(
                child: KeyedSubtree(
                  key: ValueKey(_sharing),
                  child: _sharing ? const _ShareSide() : const _JoinSide(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final bool on;
  final VoidCallback onTap;
  const _Tab({required this.label, required this.on, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final d = motionStill(context)
        ? Duration.zero
        : const Duration(milliseconds: 180);
    // one node: the name, a button, chosen or not
    return Semantics(
      container: true,
      button: true,
      selected: on,
      label: label,
      // as wide as its word, in the wrap as it was in a row
      child: IntrinsicWidth(
        child: PressScale(
          onTap: onTap,
          scale: 0.96,
          child: ExcludeSemantics(
            child: AnimatedContainer(
              duration: d,
              curve: Curves.easeOutCubic,
              constraints: const BoxConstraints(minHeight: 40),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: HaloColors.amber.withValues(alpha: on ? 0.14 : 0),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: on
                      ? HaloColors.amber.withValues(alpha: 0.4)
                      : HaloColors.line,
                ),
              ),
              child: AnimatedDefaultTextStyle(
                duration: d,
                curve: Curves.easeOutCubic,
                style: HaloType.mono(
                  size: 11,
                  color: on ? HaloColors.amberText : HaloColors.text,
                ),
                child: Text(label),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---- show a code ----

class _ShareSide extends StatelessWidget {
  const _ShareSide();
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      children: [PairCodePanel(onAdded: (_) => Navigator.of(context).pop())],
    );
  }
}

// ---- enter one ----

class _JoinSide extends StatelessWidget {
  const _JoinSide();

  @override
  Widget build(BuildContext context) {
    return PairJoin(
      // a quiet session answers as unreachable relays would (pairHooks)
      run: () => PairRun.join(pairHooks()),
      onAdded: (status) {
        if (status.isNotEmpty) showHaloToast(context, status);
        Navigator.of(context).pop();
      },
    );
  }
}
