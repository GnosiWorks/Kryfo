// SPDX-License-Identifier: GPL-3.0-or-later
// the first start of a copy that came from a friend: is this the real
// kryfo? the 4 words come from the signing key this copy runs with. a copy
// not signed with kryfo's key says so in rose and offers no "they match".
// never "verified": an app can only say what it reads about itself
import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_version.dart' show kAppVersion;
import '../l10n/l10n.dart';
import '../store.dart' show kPlayBuild;
import '../theme.dart';
import 'share_api.dart';
import 'share_widgets.dart';

/// installers that are a store: their copies need no check from a friend
const _stores = {
  'org.fdroid.fdroid',
  'org.fdroid.basic',
  'com.android.vending',
  'com.looker.droidify',
  'com.machiav3lli.fdroid',
  'dev.imranr.obtainium',
  'dev.imranr.obtainium.fdroid',
  'com.aurora.store',
  'dev.zapstore.app',
  'app.accrescent.client',
  'in.sunilpaulmathew.izzyondroid',
  'com.samsung.android.app.galaxyapps',
};

const _answered = 'share_check_answered';

enum ReceiverCheck { unknown, show, skip }

/// whether this first start shows the check before the onboarding
final receiverCheck = ValueNotifier<ReceiverCheck>(
  kPlayBuild || !Platform.isAndroid
      ? ReceiverCheck.skip
      : ReceiverCheck.unknown,
);

/// the words this copy shows, and whether its key is kryfo's
class OwnWords {
  final List<String> words;
  final bool kryfo;
  const OwnWords(this.words, this.kryfo);
}

OwnWords? _own;

/// decides once: a fresh copy that a browser, a files app or bluetooth put
/// on the phone (no store, not adb) shows the check
Future<void> decideReceiverCheck({required bool onboarded}) =>
    _deciding ??= _decide(onboarded);

Future<void>? _deciding;

/// for tests: decide again, on any platform
@visibleForTesting
void resetReceiverCheck() {
  _deciding = null;
  _own = null;
  receiverCheck.value = ReceiverCheck.unknown;
}

/// the words the check shows, once decided
OwnWords? get receiverWords => _own;

Future<void> _decide(bool onboarded) async {
  if (receiverCheck.value != ReceiverCheck.unknown) return;
  var show = false;
  try {
    if (!onboarded) {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_answered) != true) {
        const ch = MethodChannel('halo/platform');
        final m = await ch.invokeMapMethod<String, Object?>('installSource');
        final by = (m?['initiator'] ?? m?['installer']) as String?;
        // adb and the system have no initiator a person tapped
        final sideloaded =
            by != null && by != 'com.android.shell' && !_stores.contains(by);
        if (sideloaded) {
          final pack = await sharePlatform.ownPackage();
          final cert = pack?.cert;
          if (cert != null) {
            final words = shareServer.words(cert);
            if (words.length == 4) {
              // a debug build carries its own key: never rose there
              _own = OwnWords(words, cert == kReleaseCert || !kReleaseMode);
              show = true;
            }
          }
        }
      }
    }
  } catch (_) {
    show = false;
  }
  receiverCheck.value = show ? ReceiverCheck.show : ReceiverCheck.skip;
}

/// the check was answered: never again on this copy
Future<void> receiverCheckDone() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_answered, true);
  } catch (_) {}
  receiverCheck.value = ReceiverCheck.skip;
}

enum _Rx { compare, matched, welcome, bad }

class ReceiverCheckScreen extends StatefulWidget {
  final OwnWords? words;
  final VoidCallback? onDone;
  const ReceiverCheckScreen({super.key, this.words, this.onDone});
  @override
  State<ReceiverCheckScreen> createState() => _ReceiverCheckScreenState();
}

class _ReceiverCheckScreenState extends State<ReceiverCheckScreen> {
  _Rx _at = _Rx.compare;
  OwnWords get _w =>
      widget.words ?? _own ?? const OwnWords(kReleaseWords, true);

  void _match() {
    setState(() => _at = _Rx.matched);
    // the ticks land on all four, then set-up comes up
    Future.delayed(const Duration(milliseconds: 1300), () {
      if (mounted) setState(() => _at = _Rx.welcome);
    });
  }

  Future<void> _done() async {
    final f = widget.onDone;
    if (f != null) return f();
    await receiverCheckDone();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HaloColors.surface,
      body: SafeArea(
        child: shareSwitch(
          context,
          KeyedSubtree(
            key: ValueKey(
              _w.kryfo ? (_at == _Rx.matched ? _Rx.compare : _at) : 'red',
            ),
            child: !_w.kryfo ? _red() : _body(),
          ),
        ),
      ),
    );
  }

  Widget _page(
    List<Widget> c,
    List<Widget> foot, {
    bool row = false,
    double top = 22,
    bool centre = false,
  }) => Column(
    children: [
      Expanded(
        child: ListView(
          padding: EdgeInsets.fromLTRB(kShareSide, top, kShareSide, 26),
          children: [
            Column(
              crossAxisAlignment: centre
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: c,
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(kShareSide, 12, kShareSide, 18),
        child: row
            ? Row(
                children: [
                  for (var i = 0; i < foot.length; i++) ...[
                    if (i > 0) const SizedBox(width: 10),
                    Expanded(child: foot[i]),
                  ],
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < foot.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    foot[i],
                  ],
                ],
              ),
      ),
    ],
  );

  Widget _body() {
    switch (_at) {
      case _Rx.compare || _Rx.matched:
        return _page(
          [
            ShareLabel(l10n.shareRxIsReal),
            const SizedBox(height: 8),
            ShareHead(l10n.shareRxCompare),
            const SizedBox(height: 8),
            Text(l10n.shareRxLine, style: shareP()),
            const SizedBox(height: 16),
            WordTiles(_w.words, row: false, ok: _at == _Rx.matched),
            const SizedBox(height: 10),
            Text(l10n.shareRxVersionLine(kAppVersion), style: shareSm()),
            const SizedBox(height: 16),
            ShareCard(
              tone: CardTone.green,
              child: Row(
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 20,
                    color: HaloColors.greenText,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.shareRxSigned,
                      style: HaloType.sans(size: 13.5, color: HaloColors.text),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 12, 2, 0),
              child: Text(l10n.shareRxDifferent, style: shareSm()),
            ),
          ],
          [
            ShareButton(
              label: l10n.shareRxTheyDont,
              kind: ShareButtonKind.ghost,
              onTap: _at == _Rx.matched
                  ? null
                  : () => setState(() => _at = _Rx.bad),
            ),
            ShareButton(
              label: l10n.shareRxTheyMatch,
              onTap: _at == _Rx.matched ? null : _match,
            ),
          ],
          row: true,
        );
      case _Rx.welcome:
        return _page(
          [
            const DoneMark(),
            const SizedBox(height: 10),
            ShareHead(l10n.shareRxWelcome, size: 30, align: TextAlign.center),
            const SizedBox(height: 10),
            Text(
              l10n.shareRxWelcomeLine,
              textAlign: TextAlign.center,
              style: shareP(),
            ),
          ],
          [ShareButton(label: l10n.shareRxSetUp, onTap: _done)],
          top: 60,
          centre: true,
        );
      case _Rx.bad:
        return _page(
          [
            const StatusTile(Icons.warning_amber_rounded, tone: CardTone.rose),
            const SizedBox(height: 16),
            ShareHead(
              l10n.shareRxBadHead,
              align: TextAlign.center,
              color: HaloColors.roseText,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.shareRxBadLine,
              textAlign: TextAlign.center,
              style: shareP(),
            ),
          ],
          [
            ShareButton(
              label: l10n.shareRxDelete,
              icon: Icons.delete_outline_rounded,
              kind: ShareButtonKind.rose,
              onTap: () => unawaited(sharePlatform.uninstallSelf()),
            ),
            ShareButton(
              label: l10n.shareRxCompareAgain,
              kind: ShareButtonKind.ghost,
              onTap: () => setState(() => _at = _Rx.compare),
            ),
          ],
          top: 50,
          centre: true,
        );
    }
  }

  Widget _red() {
    final rose = HaloColors.roseText;
    final card = HaloType.sans(
      size: 12.5,
      color: HaloColors.text,
      height: 1.45,
    );
    return _page(
      [
        ShareLabel(l10n.shareRxIsReal, color: rose),
        const SizedBox(height: 8),
        ShareHead(l10n.shareRxRedHead, color: rose),
        const SizedBox(height: 8),
        Text(l10n.shareRxRedLine, style: shareP()),
        const SizedBox(height: 16),
        WordTiles(_w.words, row: false, bad: true),
        const SizedBox(height: 16),
        ShareCard(
          tone: CardTone.rose,
          child: Text.rich(
            TextSpan(
              style: card,
              children: _bold(
                l10n.shareRxRedCard(kReleaseWords.join(' ')),
                card.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
      [
        ShareButton(
          label: l10n.shareRxDelete,
          icon: Icons.delete_outline_rounded,
          kind: ShareButtonKind.rose,
          onTap: () => unawaited(sharePlatform.uninstallSelf()),
        ),
      ],
    );
  }
}

// the release words in bold inside the sentence
List<TextSpan> _bold(String msg, TextStyle b) {
  final w = kReleaseWords.join(' ');
  final i = msg.indexOf(w);
  if (i < 0) return [TextSpan(text: msg)];
  return [
    TextSpan(text: msg.substring(0, i)),
    TextSpan(text: w, style: b),
    TextSpan(text: msg.substring(i + w.length)),
  ];
}
