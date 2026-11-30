// SPDX-License-Identifier: GPL-3.0-or-later
// the backing screen: tiers, custom amount, crypto addresses and a card
// page. only bitcoin can earn a badge, through the signed receipt the
// invoice screen checks against our pinned key. the other coins end at the
// address, the card at its page in the browser.
import 'dart:async';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../supporter.dart';
import '../widgets/supporter_mark.dart';
import '../widgets/tier_mark.dart';
import '../badge_client.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../widgets/confirm_sheet.dart';
import '../widgets/copied_mark.dart';
import '../widgets/ease_size.dart';
import '../widgets/halo_buttons.dart';
import '../widgets/press_scale.dart';
import '../widgets/fit_column.dart';
import '../widgets/motion.dart' show haloRoute, motionStill;
import '../widgets/qr_wipe.dart';
import '../address_text.dart';
import '../open_outside.dart';
import '../dlog.dart';
import '../main.dart' show appState, session, AppStateRoute;
import 'modes_screen.dart';
import 'package:flutter/services.dart';
import '../l10n/l10n.dart';
import '../l10n/marked.dart';
import '../l10n/numbers.dart';
import '../wide/wide_pane.dart';
import '../wide/read_width.dart' show DeskPage;

// the page about the audit backers help pay for. sent as is: no query, no tag
const kAuditUrl = 'https://kryfo.app/audit';

// the card page: the amount is picked there. sent as is, like the audit link
const kCardUrl =
    'https://checkout.revolut.com/pay/6153a006-b91f-42fa-b433-aa903b890840';

class DonateScreen extends StatefulWidget {
  const DonateScreen({super.key});
  @override
  State<DonateScreen> createState() => _DonateScreenState();
}

class _Coin {
  final String key, name, sym, note;
  final Color tint;
  final IconData? icon;
  const _Coin(this.key, this.name, this.sym, this.note, this.tint, {this.icon});
}

// one more way to give, after the coins: no address, a page in the browser.
// added by hand like the coins after bitcoin, and no badge
_Coin get _card => _Coin(
  'card',
  l10n.donateCard,
  '',
  kBadgeTiersShown ? l10n.donateManualNoBadge : '',
  HaloColors.text,
  icon: Icons.credit_card_rounded,
);

// only bitcoin unlocks a badge: we verify it with our own node. the others
// would need a third-party api that sees the payer's ip.
List<_Coin> get _coins => [
  _Coin(
    'btc',
    l10n.donateBitcoin,
    l10n.donateText,
    kBadgeTiersShown ? l10n.donateBadgeUnlocks : '',
    Color(0xFFF7931A),
  ),
  _Coin(
    'xmr',
    l10n.donateMonero,
    '\u0271',
    kBadgeTiersShown ? l10n.donateManualNoBadge : '',
    Color(0xFFFF6600),
  ),
  _Coin(
    'sol',
    l10n.donateSolana,
    '\u25CE',
    kBadgeTiersShown ? l10n.donateManualNoBadge : '',
    Color(0xFF9945FF),
  ),
  _Coin(
    'eth',
    l10n.donateEthereum,
    l10n.donateText2,
    kBadgeTiersShown ? l10n.donateManualNoBadge : '',
    Color(0xFF8AA0F0),
  ),
];

// the real backing wallets
const _addrs = {
  'btc': 'bc1qdewmhrwkh8elts8ldehfq5qaj68ymexfnzkk7j',
  'xmr':
      '4ApyZS72ZYCG3z8rtwwX6JgdjSdAcphHSFRxiKrL5yLnYYz8fvXQayWMyw79AxFoQ7BXLfzEExk5f7Z2xPdEPWyRBXtVwiD',
  'sol': 'DrxaQPM8wD63EErdGN9GrazGVnxwiCB9Pc6RYR3v2x4a',
  'eth': '0x55014AF792d54E4350b7f4bfc7be7D62EbbCfE43',
};

// each tier's orb: gradient and the mark's colour, as on the cards
({List<Color> grad, Color fg}) _look(SupporterTier t) => switch (t) {
  SupporterTier.patron => (
    grad: const [Color(0xFFA78BFA), Color(0xFF6D28D9)],
    fg: const Color(0xFF1E1B4B),
  ),
  SupporterTier.guardian => (
    grad: const [Color(0xFFF59E0B), Color(0xFFD97706)],
    fg: HaloColors.onYellow,
  ),
  _ => (
    grad: const [Color(0xFF60A5FA), Color(0xFF2563EB)],
    fg: const Color(0xFF0C1F3F),
  ),
};

// what a tier costs, in dollars, as the badge service prices it
int _usdOf(SupporterTier t) => switch (t) {
  SupporterTier.guardian => 100,
  SupporterTier.patron => 50,
  _ => 20,
};

// the card page leaves Kryfo, so it is said first, as other outside links
// do. no browser: the link goes on the clipboard
Future<void> _openCardPage(BuildContext context) async {
  HapticFeedback.selectionClick();
  // every card path passes here, so this is where the name is said
  final ok = await showConfirmSheet(
    context,
    title: l10n.donateCardPay,
    line: l10n.donateCardSeesName,
    detail: l10n.settingsFollowBrowserNote,
    yes: l10n.settingsFollowOpen,
    keep: l10n.commonCancel,
    rose: false,
  );
  if (!ok || !context.mounted) return;
  if (await openOutside(Uri.parse(kCardUrl))) return;
  await Clipboard.setData(const ClipboardData(text: kCardUrl));
  if (context.mounted) showHaloToast(context, l10n.settingsLinkCopied);
}

class _DonateScreenState extends State<DonateScreen> {
  int _amount = 20;

  @override
  void initState() {
    super.initState();
    // an invoice the screen gave up on last time may have been honoured
    // since. ask once, quietly, and say so if it was.
    if (appState.sendMode == 'private') {
      settleOpenInvoice(session.container).then((t) {
        if (t != null && mounted) {
          HapticFeedback.mediumImpact();
          showHaloToast(
            context,
            l10n.donateYourEarlierBitcoinPayment(tierKey(t)),
          );
        }
      });
    }
  }

  final _customCtl = TextEditingController();
  String _coin = 'btc';
  // the circuit to the payment service is started once a visit
  bool _warmed = false;

  // bitcoin or an amount picked: tor starts reaching the service now, so
  // "pay with bitcoin" finds the circuit built. it asks for no invoice
  void _warmBitcoin() {
    if (_warmed || !_onOnion || !kBadgeTiersShown) return;
    _warmed = true;
    unawaited(warmBadgeService());
  }

  // bumped on each copy, so the button shows a tick for a moment
  int _copies = 0;

  SupporterTier _tierFor(int amt) {
    if (amt >= 100) return SupporterTier.guardian;
    if (amt >= 50) return SupporterTier.patron;
    if (amt >= 20) return SupporterTier.supporter;
    return SupporterTier.none;
  }

  void _pickTier(int amt) {
    setState(() {
      _amount = amt;
      _customCtl.clear();
    });
  }

  @override
  void dispose() {
    _customCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HaloColors.ink,
      appBar: AppBar(
        backgroundColor: HaloColors.ink,
        elevation: 0,
        iconTheme: IconThemeData(color: HaloColors.text2),
        title: Text(
          l10n.donateSupport,
          style: HaloType.serif(size: 18, italic: true, color: HaloColors.text),
        ),
      ),
      body: DeskPage(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 4, 22, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _hero(),
                const SizedBox(height: 18),
                _auditRow(),
                const SizedBox(height: 22),
                if (kBadgeTiersShown) ...[
                  _tiers(),
                  const SizedBox(height: 10),
                  _cardUnderTiers(),
                  const SizedBox(height: 22),
                ],
                _cryptoPane(),
                const SizedBox(height: 26),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _hero() {
    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [HaloColors.amber, HaloColors.amberDeep],
            ),
            boxShadow: [
              BoxShadow(
                color: HaloColors.amber.withValues(alpha: 0.5),
                blurRadius: 36,
                spreadRadius: -6,
              ),
            ],
          ),
          alignment: Alignment.center,
          child: TierMark(
            tier: SupporterTier.guardian,
            color: HaloColors.onAmber,
            size: 38,
          ),
        ),
        const SizedBox(height: 14),
        Text.rich(
          TextSpan(
            children: markedSpans(
              l10n.donateKeepKryfo,
              HaloType.serif(
                size: 25,
                italic: true,
                color: HaloColors.amberText,
              ),
            ),
          ),
          textAlign: TextAlign.center,
          style: HaloType.serif(size: 25, color: HaloColors.text),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.donateNoAdsNoInvestors,
          textAlign: TextAlign.center,
          style: HaloType.sans(size: 13, color: HaloColors.text, height: 1.5),
        ),
        if (kBadgeTiersShown) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: HaloColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: HaloColors.line),
            ),
            child: Text.rich(
              TextSpan(
                children: markedSpans(
                  l10n.donateBackItAnonymouslyBadge,
                  HaloType.mono(size: 11, color: HaloColors.amberText),
                ),
              ),
              textAlign: TextAlign.center,
              style: HaloType.mono(size: 11, color: HaloColors.text),
            ),
          ),
        ],
      ],
    );
  }

  // opened like the wallet link: handed to the browser, nothing added
  Future<void> _openAudit() async {
    if (await openOutside(Uri.parse(kAuditUrl))) return;
    // no browser took it: the link goes on the clipboard instead
    await Clipboard.setData(const ClipboardData(text: kAuditUrl));
    if (mounted) showHaloToast(context, l10n.settingsLinkCopied);
  }

  Widget _auditRow() {
    return MergeSemantics(
      child: Semantics(
        link: true,
        child: PressScale(
          key: const ValueKey('donate-audit'),
          scale: 0.98,
          onTap: _openAudit,
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: HaloColors.surface,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: HaloColors.line),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: HaloColors.amberSoft,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.shield_outlined,
                    size: 17,
                    color: HaloColors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.donateAuditTitle,
                        style: HaloType.sans(
                          size: 14,
                          weight: FontWeight.w600,
                          color: HaloColors.text,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        l10n.donateAuditLine,
                        style: HaloType.sans(
                          size: 12.5,
                          color: HaloColors.text,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.open_in_new, size: 16, color: HaloColors.amber),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // card right where the amounts are, so nobody has to find it at the end
  // of the coins. the same page and the same browser step as the card choice
  Widget _cardUnderTiers() {
    return Container(
      key: const ValueKey('donate-card-tiers'),
      decoration: BoxDecoration(
        color: HaloColors.surface,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: HaloColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            link: true,
            child: PressScale(
              label: l10n.donateNoBitcoinCard,
              scale: 0.98,
              onTap: _openCard,
              child: Container(
                constraints: const BoxConstraints(minHeight: 52),
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: HaloColors.amberSoft,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.credit_card_rounded,
                        size: 17,
                        color: HaloColors.amber,
                      ),
                    ),
                    const SizedBox(width: 12),
                    // the button's label says it once
                    Expanded(
                      child: ExcludeSemantics(
                        child: Text(
                          l10n.donateNoBitcoinCard,
                          style: HaloType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: HaloColors.text,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.open_in_new, size: 16, color: HaloColors.amber),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(56, 0, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.donateCardMarios,
                  style: HaloType.sans(
                    size: 12.5,
                    color: HaloColors.text,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.donateCardNoBadge,
                  style: HaloType.mono(
                    size: 10.5,
                    color: HaloColors.text,
                  ).copyWith(height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tiers() {
    return Row(
      children: [
        _tierCard(SupporterTier.supporter),
        const SizedBox(width: 8),
        _tierCard(SupporterTier.patron),
        const SizedBox(width: 8),
        _tierCard(SupporterTier.guardian),
      ],
    );
  }

  Widget _tierCard(SupporterTier tier) {
    final amt = _usdOf(tier);
    final name = tierLabel(tier);
    final (:grad, :fg) = _look(tier);
    final sel = _amount == amt && _customCtl.text.isEmpty;
    final still = MediaQuery.disableAnimationsOf(context);
    return Expanded(
      // the chosen tier grows a touch and gets its amber ring, like a face
      // picked on the introduce sheet. its orb pops as it is picked
      child: PressScale(
        onTap: () {
          HapticFeedback.selectionClick();
          _pickTier(amt);
          // an amount picked for bitcoin: the same head start
          if (_coin == 'btc') _warmBitcoin();
        },
        child: AnimatedScale(
          scale: sel && !still ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: still ? Duration.zero : const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 6),
            decoration: BoxDecoration(
              color: sel ? HaloColors.amberSoft : HaloColors.surface,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: sel ? HaloColors.amber : HaloColors.line,
                width: sel ? 1.4 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: HaloColors.amber.withValues(alpha: sel ? 0.25 : 0),
                  blurRadius: 14,
                ),
              ],
            ),
            child: Column(
              children: [
                AnimatedScale(
                  scale: sel || still ? 1 : 0.86,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: grad),
                    ),
                    alignment: Alignment.center,
                    child: TierMark(tier: tier, color: fg, size: 13),
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedDefaultTextStyle(
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 220),
                  style: HaloType.mono(
                    size: 16,
                    weight: FontWeight.w600,
                    color: sel ? HaloColors.amberText : HaloColors.text,
                    letter: 0,
                  ),
                  child: Text(dollars(amt)),
                ),
                const SizedBox(height: 2),
                AnimatedDefaultTextStyle(
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 220),
                  style: HaloType.mono(
                    size: 10.5,
                    color: sel ? HaloColors.amberText : HaloColors.text,
                  ),
                  // one word, shrunk rather than broken mid-word
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(name, maxLines: 1, textAlign: TextAlign.center),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cryptoPane() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            _coinCard(_coins[0]),
            const SizedBox(width: 8),
            _coinCard(_coins[1]),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _coinCard(_coins[2]),
            const SizedBox(width: 8),
            _coinCard(_coins[3]),
          ],
        ),
        const SizedBox(height: 8),
        // a coin tile's width, centred under them, so it wraps and stands
        // as tall as they do
        Row(
          children: [
            const Spacer(),
            const SizedBox(width: 4),
            _coinCard(_card, flex: 2),
            const SizedBox(width: 4),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 10),
        // coins have addresses of different lengths: the box eases to its
        // new height instead of the page jumping
        EaseSize(
          child: AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeIn,
            layoutBuilder: (top, gone) => Stack(
              alignment: Alignment.topCenter,
              children: [
                // the one going keeps its own height, clipped as the box
                // eases to the new one
                for (final g in gone)
                  Positioned(top: 0, left: 0, right: 0, child: g),
                ?top,
              ],
            ),
            child: KeyedSubtree(
              key: ValueKey(_coin),
              child: _coin == 'card' ? _cardBox() : _addressBox(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _coinCard(_Coin c, {int flex = 1}) {
    final sel = _coin == c.key;
    final still = MediaQuery.disableAnimationsOf(context);
    return Expanded(
      flex: flex,
      child: PressScale(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _coin = c.key);
          if (c.key == 'btc') _warmBitcoin();
        },
        child: AnimatedContainer(
          duration: still ? Duration.zero : const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: sel
                ? Color.alphaBlend(
                    c.tint.withValues(alpha: 0.08),
                    HaloColors.surface,
                  )
                : HaloColors.surface,
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: sel ? HaloColors.amber : HaloColors.line),
          ),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: c.tint.withValues(alpha: 0.16),
                ),
                alignment: Alignment.center,
                child: c.icon != null
                    ? Icon(c.icon, size: 15, color: c.tint)
                    // mono has the coin signs our sans lacks
                    : Text(
                        c.sym,
                        style: TextStyle(
                          fontFamily: 'JetBrains Mono',
                          color: c.tint,
                          fontSize: 12,
                        ),
                      ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.name,
                      style: HaloType.sans(size: 12, color: HaloColors.text),
                    ),
                    if (c.note.isNotEmpty)
                      Text(
                        c.note,
                        style: HaloType.mono(size: 10, color: HaloColors.text),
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

  // the badge is granted only when a signed receipt checks out in
  // _InvoiceScreen, never on a tap. the service is an onion: off onion mode
  // a plain client would ask the local resolver for its name, the one
  // hostname this app must never leak. so no request unless on onion.
  bool get _onOnion => appState.sendMode == 'private';

  Future<void> _openBitcoinInvoice() async {
    if (!_onOnion) return;
    final tier = _tierFor(_amount);
    // under twenty there is no tier, so there is no invoice to make
    if (tier == SupporterTier.none) return;
    final key = tierKey(tier);
    HapticFeedback.mediumImpact();
    deskPush(
      context,
      haloRoute(
        _InvoiceScreen(
          tier: tier,
          tierKey: key,
          fallbackAddress: _addrs['btc'] ?? '',
        ),
      ),
    );
  }

  Future<void> _openCard() => _openCardPage(context);

  Widget _cardBox() {
    Widget line(String text, {Color? color}) => Text(
      text,
      style: HaloType.sans(
        size: 13,
        color: color ?? HaloColors.text,
        height: 1.45,
      ),
    );
    return Container(
      key: const ValueKey('donate-card'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: HaloColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          line(l10n.donateCardOneTime),
          const SizedBox(height: 8),
          line(l10n.donateCardMarios),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: HaloColors.ink,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: HaloColors.line),
            ),
            child: Text(
              l10n.donateCardSeesName,
              style: HaloType.mono(
                size: 11,
                color: HaloColors.text,
              ).copyWith(height: 1.45),
            ),
          ),
          const SizedBox(height: 12),
          Semantics(
            link: true,
            child: PressScale(
              label: l10n.donateCardPay,
              onTap: _openCard,
              child: Container(
                constraints: const BoxConstraints(minHeight: 46),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: HaloColors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // large text wraps instead of running off the button
                    Flexible(
                      child: ExcludeSemantics(
                        child: Text(
                          l10n.donateCardPay,
                          textAlign: TextAlign.center,
                          style: HaloType.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: HaloColors.onAmber,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.open_in_new,
                      size: 16,
                      color: HaloColors.onAmber,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addressBox() {
    final coin = _coins.firstWhere((c) => c.key == _coin);
    final addr = _addrs[_coin] ?? '';
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: HaloColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // the qr leads: a scan cannot be swapped by a clipboard hijacker
          Center(child: _QrCard(data: addr, size: 168)),
          const SizedBox(height: 12),
          Text(
            l10n.donateAddressCheckItAgainst(coin.name),
            style: HaloType.mono(size: 10, color: HaloColors.text),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: HaloColors.ink,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: HaloColors.line),
            ),
            child: Text(
              chunkAddress(addr),
              style: HaloType.mono(
                size: 11.5,
                color: HaloColors.amberText,
              ).copyWith(height: 1.6),
            ),
          ),
          const SizedBox(height: 10),
          PressScale(
            onTap: () {
              HapticFeedback.mediumImpact();
              copySensitive(addr);
              setState(() => _copies++);
              showHaloToast(context, l10n.donateAddressCopiedClearsIn);
            },
            child: _CopyButton(label: l10n.donateCopyAddress, copies: _copies),
          ),
          // the notes and the invoice steps are about badges
          if (kBadgeTiersShown) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
              decoration: BoxDecoration(
                color: HaloColors.ink,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: HaloColors.line),
              ),
              child: Text(
                _coin == 'btc'
                    ? l10n.donateBitcoinIsVerifiedBy
                    : l10n.donateWeCanTVerify,
                style: HaloType.mono(
                  size: 11,
                  color: HaloColors.text,
                ).copyWith(height: 1.45),
              ),
            ),
            // only bitcoin has a next step: our node watches for it. the other
            // coins end here, since a button anyone can press proves nothing.
            if (_coin == 'btc' && !_onOnion) ...[
              const SizedBox(height: 10),
              Text(
                l10n.donateBitcoinBadgesNeedOnion,
                textAlign: TextAlign.center,
                style: HaloType.sans(size: 13, color: HaloColors.text),
              ),
              const SizedBox(height: 8),
              PressScale(
                onTap: () async {
                  HapticFeedback.selectionClick();
                  await deskPush(context, haloRoute(const ModesScreen()));
                  if (mounted) setState(() {});
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: HaloColors.line),
                  ),
                  child: Text(
                    l10n.donateSwitchToOnion,
                    style: HaloType.sans(
                      size: 13,
                      weight: FontWeight.w600,
                      color: HaloColors.text,
                    ),
                  ),
                ),
              ),
            ] else if (_coin == 'btc') ...[
              const SizedBox(height: 10),
              Builder(
                builder: (_) {
                  final can = _tierFor(_amount) != SupporterTier.none;
                  return PressScale(
                    onTap: can ? _openBitcoinInvoice : null,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: can ? HaloColors.amber : HaloColors.line,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        can
                            ? l10n.donatePayWithBitcoin
                            : l10n.donateBadgesStartAt20,
                        style: HaloType.sans(
                          size: 13,
                          weight: FontWeight.w600,
                          color: can ? HaloColors.amberText : HaloColors.text3,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ],
      ),
    );
  }
}

// ---- live bitcoin invoice ----

// review comes first: the tier, the amount and what the badge gives. no
// address is made until "Show the address" is tapped
enum _Phase {
  needsOnion,
  review,
  loading,
  busy,
  unreachable,
  invoice,
  confirmed,
  expired,
}

class _InvoiceScreen extends StatefulWidget {
  final SupporterTier tier;
  final String tierKey;
  final String fallbackAddress;
  const _InvoiceScreen({
    required this.tier,
    required this.tierKey,
    required this.fallbackAddress,
  });
  @override
  State<_InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<_InvoiceScreen>
    with TickerProviderStateMixin {
  late _Phase _phase = _onOnion ? _Phase.review : _Phase.needsOnion;
  BadgeInvoice? _inv;
  // the service handed back the invoice this phone opened earlier
  bool _again = false;
  // the badge the phone wears once the receipt is in, and whether it was
  // already higher than what this payment proves
  SupporterTier _paid = SupporterTier.none;
  bool _kept = false;
  Timer? _poll;
  Timer? _tick;
  int _secsLeft = 0;
  int _lateChecks = 0;
  late final AnimationController _pulse;
  // the wait for the invoice, in seconds, so the screen can show it is
  // alive. each ask has a number: one the person walked away from must not
  // flip the screen when it finally answers.
  int _waited = 0;
  Timer? _waitTick;
  int _ask = 0;
  bool _gaveUp = false;
  // why the last ask brought no invoice
  InvoiceFailure? _failure;
  // the receipt ask on its way: a tap and a poll share it
  Future<void>? _asking;
  // the person asked: the button says it is looking
  bool _checkingNow = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      duration: const Duration(milliseconds: 1600),
      vsync: this,
    );
  }

  bool get _onOnion => appState.sendMode == 'private';

  // the dots pulse only while something is being waited for: the service
  // answering, or the chain. every other page rests
  void _breathe() {
    final waiting = _phase == _Phase.loading || _phase == _Phase.invoice;
    final still = MediaQuery.disableAnimationsOf(context);
    if (waiting && !still) {
      if (!_pulse.isAnimating) _pulse.repeat(reverse: true);
    } else if (_pulse.isAnimating || _pulse.value != 1) {
      _pulse.stop();
      _pulse.value = 1;
    }
  }

  @override
  void dispose() {
    _poll?.cancel();
    _tick?.cancel();
    _waitTick?.cancel();
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    // never touch the service off onion mode: no request, no lookup
    if (!_onOnion) {
      setState(() => _phase = _Phase.needsOnion);
      return;
    }
    final ask = ++_ask;
    setState(() {
      _phase = _Phase.loading;
      _waited = 0;
      _gaveUp = false;
      _failure = null;
    });
    _waitTick?.cancel();
    _waitTick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _phase == _Phase.loading) setState(() => _waited++);
    });
    // this phone's invoice for the tier, if one is still open: handed back,
    // so coming back within the hour costs no new address
    final again = await reusableInvoice(widget.tier, session.container);
    if (!mounted || ask != _ask) return;
    final got = await createInvoice(
      widget.tierKey,
      wanted: () => mounted && ask == _ask,
      again: again,
    );
    if (!mounted || ask != _ask) return;
    _waitTick?.cancel();
    final inv = got.invoice;
    if (inv == null) {
      // tor or the service is unreachable: the static address still takes a
      // donation, with no badge. a busy service points to the card
      setState(() {
        _failure = got.failure;
        _phase = got.failure == InvoiceFailure.busy
            ? _Phase.busy
            : _Phase.unreachable;
      });
      return;
    }
    setState(() {
      _inv = inv;
      _again = again != null && inv.id == again;
      _secsLeft = inv.secondsLeft;
      _phase = _Phase.invoice;
    });
    await saveOpenInvoice(
      inv.id,
      widget.tier,
      session.container,
      DateTime.now().add(Duration(seconds: inv.secondsLeft)),
    );
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      // never override a payment that already confirmed
      if (_phase != _Phase.invoice) {
        _tick?.cancel();
        return;
      }
      setState(() {
        _secsLeft--;
        if (_secsLeft <= 0) {
          _tick?.cancel();
          _poll?.cancel();
          _phase = _Phase.expired;
          // our clock ran out, not necessarily the service's. keep asking,
          // slowly, for another quarter hour: a payment made at the edge
          // can still be honoured, and money must never vanish quietly.
          _lateChecks = 0;
          _poll = Timer.periodic(const Duration(seconds: 60), (t) {
            if (!mounted || _phase != _Phase.expired || _lateChecks++ >= 15) {
              t.cancel();
              return;
            }
            _check();
          });
          _check();
        }
      });
    });
    _poll = Timer.periodic(const Duration(seconds: 6), (_) => _check());
    _check();
  }

  // one ask at a time: over a slow circuit a check can outlast the six
  // seconds to the next
  Future<void> _check() =>
      _asking ??= _ask1().whenComplete(() => _asking = null);

  // a check the person asked for: it shows it is looking, and says so when
  // the chain has nothing yet
  Future<void> _checkNow() async {
    if (_checkingNow) return;
    setState(() => _checkingNow = true);
    try {
      await _check();
    } catch (e) {
      // read as not seen yet: the button comes back either way
      dlog('donate: check (${e.runtimeType})');
    } finally {
      if (mounted) setState(() => _checkingNow = false);
    }
    if (!mounted) return;
    if (_phase != _Phase.confirmed) {
      showHaloToast(context, l10n.donateNotSeenYet);
    }
  }

  Future<void> _ask1() async {
    final inv = _inv;
    if (inv == null) return;
    final r = await fetchReceipt(inv.id);
    if (!mounted) return;
    switch (r.state) {
      case ReceiptState.paid:
        _poll?.cancel();
        _tick?.cancel();
        await clearOpenInvoice(session.container, inv.id);
        // signature and id already checked inside fetchReceipt. the tier
        // granted is the one the receipt proves, kept so the badge stays
        // provable without the network
        final t = await grantReceipt(r, session.container);
        if (!mounted) return;
        setState(() {
          _paid = t;
          _kept = t != tierOf(r.tier);
          _phase = _Phase.confirmed;
        });
        break;
      case ReceiptState.expired:
        // the service itself says so: nothing left to wait for
        _poll?.cancel();
        await clearOpenInvoice(session.container, inv.id);
        if (mounted) setState(() => _phase = _Phase.expired);
        break;
      default:
        break; // pending: keep polling
    }
  }

  @override
  Widget build(BuildContext context) {
    _breathe();
    return Scaffold(
      backgroundColor: HaloColors.ink,
      appBar: AppBar(
        backgroundColor: HaloColors.ink,
        elevation: 0,
        iconTheme: IconThemeData(color: HaloColors.text2),
        title: Text(
          l10n.donateBitcoin,
          style: HaloType.serif(size: 18, italic: true, color: HaloColors.text),
        ),
      ),
      body: DeskPage(
        child: SafeArea(
          // reduced motion: a new phase without animation
          child: AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, 0.02),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            ),
            child: _body(),
          ),
        ),
      ),
    );
  }

  Widget _body() {
    switch (_phase) {
      case _Phase.needsOnion:
        return _needsOnionView();
      case _Phase.review:
        return _reviewView();
      case _Phase.loading:
        return _loadingView();
      case _Phase.busy:
        return _busyView();
      case _Phase.unreachable:
        return _unreachableView();
      case _Phase.invoice:
        return _invoiceView();
      case _Phase.confirmed:
        return _ConfirmedView(tier: _paid, kept: _kept);
      case _Phase.expired:
        return _expiredView();
    }
  }

  // ---- loading ----
  String _fmtLeft() {
    final m = _secsLeft ~/ 60;
    final sec = _secsLeft % 60;
    return '${whole(m)}:${twoDigits(sec)}';
  }

  Widget _loadingView() {
    return Center(
      key: const ValueKey('load'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _pulse,
            builder: (_, _) => Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                final t = (_pulse.value + i * 0.25) % 1.0;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: HaloColors.amber.withValues(alpha: 0.3 + t * 0.6),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.donateReachingThePaymentService,
            style: HaloType.mono(size: 11, color: HaloColors.text),
          ),
          const SizedBox(height: 8),
          Text(
            _waited < 5
                ? l10n.donateThisCanTakeUp
                : l10n.donateSThisCanTake(whole(_waited)),
            style: HaloType.mono(size: 10.5, color: HaloColors.text),
          ),
          // held back until the wait is long enough to doubt
          if (_waited >= 20 && widget.fallbackAddress.isNotEmpty) ...[
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 56),
              child: _ghostButton(l10n.donateUseTheAddressInstead, () {
                _ask++;
                _waitTick?.cancel();
                setState(() {
                  _gaveUp = true;
                  _phase = _Phase.unreachable;
                });
              }),
            ),
          ],
        ],
      ),
    );
  }

  // ---- off onion: nothing was asked ----
  Widget _needsOnionView() {
    return Center(
      key: const ValueKey('onion'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.donateBitcoinBadgesNeedOnion,
              textAlign: TextAlign.center,
              style: HaloType.serif(size: 22, color: HaloColors.text),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.donateThePaymentServiceIs,
              textAlign: TextAlign.center,
              style: HaloType.sans(
                size: 13,
                color: HaloColors.text,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            _fillButton(l10n.donateSwitchToOnion, () async {
              await deskPush(context, haloRoute(const ModesScreen()));
              // back on onion: the review, and still no address until asked
              if (mounted && _onOnion) setState(() => _phase = _Phase.review);
            }),
          ],
        ),
      ),
    );
  }

  // ---- review: nothing asked yet ----
  void _showAddress() {
    HapticFeedback.mediumImpact();
    _start();
  }

  Widget _reviewView() {
    final t = widget.tier;
    final (:grad, :fg) = _look(t);
    final still = motionStill(context);
    Widget gives(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 17, color: HaloColors.amber),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: HaloType.sans(
                size: 13,
                color: HaloColors.text,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
    return FitColumn(
      key: const ValueKey('review'),
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // the orb settles in once, the way a picked tier's does
        Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: still ? 1 : 0.86, end: 1),
            duration: still ? Duration.zero : const Duration(milliseconds: 420),
            curve: Curves.easeOutBack,
            builder: (_, k, child) => Transform.scale(scale: k, child: child),
            child: ExcludeSemantics(
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: grad),
                  boxShadow: [
                    BoxShadow(
                      color: grad.last.withValues(alpha: 0.4),
                      blurRadius: 28,
                      spreadRadius: -6,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: TierMark(tier: t, color: fg, size: 24),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          tierLabel(t),
          textAlign: TextAlign.center,
          style: HaloType.serif(size: 26, color: HaloColors.text),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.donateReviewAmount(dollars(_usdOf(t))),
          textAlign: TextAlign.center,
          style: HaloType.mono(size: 13, color: HaloColors.amberText),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
          decoration: BoxDecoration(
            color: HaloColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: HaloColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.donateWhatTheBadgeGives,
                  style: HaloType.sans(
                    size: 14,
                    weight: FontWeight.w600,
                    color: HaloColors.text,
                  ),
                ),
              ),
              gives(Icons.auto_awesome_outlined, l10n.donateGivesMark),
              gives(Icons.verified_outlined, l10n.donateGivesReceiptShown),
              gives(Icons.lock_open_rounded, l10n.donateGivesFree),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.donateAddressOnTap,
          textAlign: TextAlign.center,
          style: HaloType.sans(size: 12.5, color: HaloColors.text, height: 1.5),
        ),
        const Spacer(),
        const SizedBox(height: 24),
        _fillButton(l10n.donateShowTheAddress, _showAddress),
      ],
    );
  }

  // ---- busy: the service holds new invoices for now ----
  // the badge waits, the donation does not: the fixed address is right
  // here, and it makes no new address
  Widget _busyView() {
    final addr = widget.fallbackAddress;
    // scrolls rather than fits: the qr measures itself by layout, which an
    // intrinsic height cannot ask
    return SingleChildScrollView(
      key: const ValueKey('busy'),
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: HaloColors.amberSoft,
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.hourglass_empty_rounded,
                size: 22,
                color: HaloColors.amber,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.donateBitcoinBusy,
              textAlign: TextAlign.center,
              style: HaloType.serif(
                size: 19,
                color: HaloColors.text,
              ).copyWith(height: 1.35),
            ),
          ),
          if (addr.isNotEmpty) ...[
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: HaloColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: HaloColors.line),
              ),
              child: Text(
                l10n.donateBusyPlainAddress,
                style: HaloType.sans(
                  size: 12.5,
                  color: HaloColors.text,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _StaticAddress(address: addr),
          ],
          const SizedBox(height: 20),
          HaloPrimaryButton(
            key: const ValueKey('busy-card'),
            label: l10n.donateCardPay,
            onTap: () => _openCardPage(context),
          ),
          const SizedBox(height: 10),
          _ghostButton(l10n.commonTryAgain, _start),
        ],
      ),
    );
  }

  // ---- unreachable: the static address ----
  Widget _unreachableView() {
    final addr = widget.fallbackAddress;
    return SingleChildScrollView(
      key: const ValueKey('unreach'),
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: HaloColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: HaloColors.line),
            ),
            child: Text(
              _gaveUp || _failure == InvoiceFailure.slow
                  ? l10n.donateTorWasSlowTo
                  : l10n.donateThePaymentServiceIsHavingTrouble,
              style: HaloType.sans(
                size: 12.5,
                color: HaloColors.text,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (addr.isNotEmpty) _StaticAddress(address: addr),
          const SizedBox(height: 14),
          _ghostButton(l10n.commonTryAgain, _start),
        ],
      ),
    );
  }

  // ---- live invoice ----
  Widget _invoiceView() {
    final inv = _inv!;
    return SingleChildScrollView(
      key: const ValueKey('inv'),
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              l10n.donateBtc(inv.btc),
              style: HaloType.serif(size: 26, color: HaloColors.text),
            ),
          ),
          const SizedBox(height: 2),
          Center(
            child: Text(
              l10n.donateSendExactlyThisAmount(_fmtLeft()),
              style: HaloType.mono(size: 10, color: HaloColors.text),
            ),
          ),
          const SizedBox(height: 16),
          Center(child: _QrCard(data: inv.uri, size: 190)),
          const SizedBox(height: 16),
          _copyRow(l10n.donateAddress, inv.address),
          const SizedBox(height: 14),
          // a donor who sent and came back must not think it failed
          if (_again) ...[
            Container(
              key: const ValueKey('same-address'),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: HaloColors.amberSoft,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: HaloColors.amber),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 17,
                    color: HaloColors.amber,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.donateSameAddressAgain,
                      style: HaloType.sans(
                        size: 13,
                        color: HaloColors.text,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
          _watchingPill(),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _fillButton(l10n.donateOpenWallet, () async {
                  final uri = Uri.parse(inv.uri);
                  final opened = await openOutside(uri);
                  // no wallet takes the link: the address still works
                  if (!opened && mounted) {
                    showHaloToast(context, l10n.donateNoWallet);
                  }
                }),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ghostButton(l10n.donateCopy, () => _copy(inv.address)),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              l10n.donateThisScreenUpdatesItself,
              textAlign: TextAlign.center,
              style: HaloType.mono(size: 10.5, color: HaloColors.text),
            ),
          ),
        ],
      ),
    );
  }

  Widget _watchingPill() {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (_, _) => Container(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14),
        decoration: BoxDecoration(
          color: HaloColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: HaloColors.line),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: HaloColors.amber.withValues(
                  alpha: 0.35 + _pulse.value * 0.55,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              l10n.donateWatchingTheChainFor,
              style: HaloType.mono(size: 11, color: HaloColors.text),
            ),
          ],
        ),
      ),
    );
  }

  // ---- expired ----
  Widget _expiredView() {
    return Center(
      key: const ValueKey('exp'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.donateThisInvoiceExpired,
              style: HaloType.serif(size: 22, color: HaloColors.text),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.donateInvoicesTimeOutIf,
              textAlign: TextAlign.center,
              style: HaloType.sans(
                size: 13,
                color: HaloColors.text,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            _fillButton(l10n.donateNewInvoice, _start),
            const SizedBox(height: 10),
            _ghostButton(
              _checkingNow ? l10n.donateChecking : l10n.donateIPaidCheckAgain,
              _checkingNow ? null : _checkNow,
            ),
          ],
        ),
      ),
    );
  }

  // ---- shared bits ----
  Widget _copyRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: HaloColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: HaloType.mono(size: 10, color: HaloColors.text)),
          const SizedBox(height: 6),
          Text(
            chunkAddress(value),
            style: HaloType.mono(
              size: 11.5,
              color: HaloColors.amberText,
            ).copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }

  void _copy(String v) {
    HapticFeedback.mediumImpact();
    copySensitive(v);
    showHaloToast(context, l10n.donateAddressCopiedClearsIn);
  }

  Widget _fillButton(String label, VoidCallback onTap) =>
      HaloPrimaryButton(label: label, onTap: onTap);

  Widget _ghostButton(String label, VoidCallback? onTap) =>
      HaloGhostButton(label: label, onTap: onTap);
}

// static copy-address block reused by the unreachable fallback.
class _StaticAddress extends StatelessWidget {
  final String address;
  const _StaticAddress({required this.address});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: HaloColors.surface2,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: HaloColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(child: _QrCard(data: address, size: 168)),
          const SizedBox(height: 10),
          Text(
            chunkAddress(address),
            style: HaloType.mono(
              size: 11.5,
              color: HaloColors.amberText,
            ).copyWith(height: 1.6),
          ),
          const SizedBox(height: 10),
          _StaticCopy(address: address),
        ],
      ),
    );
  }
}

// confirmed: animated check that draws itself, then rolls into badge opt-in.
class _ConfirmedView extends StatefulWidget {
  final SupporterTier tier;
  // a higher badge was already here and stays
  final bool kept;
  const _ConfirmedView({required this.tier, this.kept = false});
  @override
  State<_ConfirmedView> createState() => _ConfirmedViewState();
}

class _ConfirmedViewState extends State<_ConfirmedView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  bool _showBadge = false;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) {
        setState(() => _showBadge = true);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.isAnimating || _c.isCompleted) return;
    // reduced motion: the check without animation
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _choose(bool show) async {
    if (show) await saveShowBadgeSelf(true, session.container);
    if (!mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tier;
    return Center(
      key: const ValueKey('ok'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 96,
              height: 96,
              child: AnimatedBuilder(
                animation: _c,
                builder: (_, _) => CustomPaint(
                  painter: _CheckPainter(_c.value, HaloColors.amber),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.donatePaymentConfirmed,
              textAlign: TextAlign.center,
              style: HaloType.serif(size: 24, color: HaloColors.text),
            ),
            const SizedBox(height: 10),
            Text(
              t == SupporterTier.none
                  ? l10n.donateThankYouForKeeping
                  : widget.kept
                  ? l10n.donateVerifiedBadgeStays(tierKey(t))
                  : l10n.donateVerifiedOnChainYou(tierKey(t)),
              textAlign: TextAlign.center,
              style: HaloType.sans(
                size: 13.5,
                color: HaloColors.text,
                height: 1.55,
              ),
            ),
            // the badge it gave draws itself once, right after the check
            if (t != SupporterTier.none) ...[
              const SizedBox(height: 16),
              SupporterChip(
                tier: t,
                label: tierLabel(t),
                reveal: !widget.kept,
                delay: _c.duration! + const Duration(milliseconds: 60),
              ),
            ],
            const SizedBox(height: 32),
            AnimatedOpacity(
              opacity: _showBadge ? 1 : 0,
              duration: const Duration(milliseconds: 280),
              child: t == SupporterTier.none
                  ? _fill(l10n.donateDone, () => _choose(false))
                  : Column(
                      children: [
                        _fill(l10n.donateWearMyBadge, () => _choose(true)),
                        const SizedBox(height: 10),
                        PressScale(
                          onTap: () => _choose(false),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            alignment: Alignment.center,
                            child: Text(
                              l10n.donateJustGladToHelp,
                              style: HaloType.sans(
                                size: 14,
                                color: HaloColors.text,
                              ),
                            ),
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

  Widget _fill(String label, VoidCallback onTap) {
    return PressScale(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: HaloColors.amber,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: HaloType.sans(
            size: 14,
            weight: FontWeight.w600,
            color: HaloColors.onAmber,
          ),
        ),
      ),
    );
  }
}

// a checkmark that draws its circle then its tick as t goes 0..1.
class _CheckPainter extends CustomPainter {
  final double t;
  final Color color;
  _CheckPainter(this.t, this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 - 3;
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = color;
    final circleT = (t / 0.6).clamp(0.0, 1.0);
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      -1.5708,
      6.2832 * circleT,
      false,
      ring,
    );
    if (t > 0.6) {
      final tickT = ((t - 0.6) / 0.4).clamp(0.0, 1.0);
      final p1 = Offset(size.width * 0.30, size.height * 0.52);
      final p2 = Offset(size.width * 0.44, size.height * 0.66);
      final p3 = Offset(size.width * 0.72, size.height * 0.36);
      final path = Path()..moveTo(p1.dx, p1.dy);
      if (tickT < 0.5) {
        final k = tickT / 0.5;
        path.lineTo(p1.dx + (p2.dx - p1.dx) * k, p1.dy + (p2.dy - p1.dy) * k);
      } else {
        path.lineTo(p2.dx, p2.dy);
        final k = (tickT - 0.5) / 0.5;
        path.lineTo(p2.dx + (p3.dx - p2.dx) * k, p2.dy + (p3.dy - p2.dy) * k);
      }
      canvas.drawPath(path, ring);
    }
  }

  @override
  bool shouldRepaint(_CheckPainter old) => old.t != t;
}

// a qr on the light card. the code assembles corner to corner once the
// card is there, the way the my kryfo one does
class _QrCard extends StatelessWidget {
  final String data;
  final double size;
  const _QrCard({required this.data, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: HaloColors.qrPaper,
        borderRadius: BorderRadius.circular(12),
      ),
      child: QrWipe(
        child: QrImageView(
          data: data,
          version: QrVersions.auto,
          size: size,
          backgroundColor: HaloColors.qrPaper,
          eyeStyle: QrEyeStyle(
            eyeShape: QrEyeShape.square,
            color: HaloColors.qrInk,
          ),
          dataModuleStyle: QrDataModuleStyle(
            dataModuleShape: QrDataModuleShape.square,
            color: HaloColors.qrInk,
          ),
        ),
      ),
    );
  }
}

// the amber copy button: its glyph turns into a tick for a moment after
// each copy
class _CopyButton extends StatelessWidget {
  final String label;
  final int copies;
  const _CopyButton({required this.label, required this.copies});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: HaloColors.amber,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          CopiedMark(
            copies: copies,
            color: HaloColors.onAmber,
            done: HaloColors.onAmber,
          ),
          const SizedBox(width: 6),
          // large text wraps under itself instead of running off the button
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: HaloType.mono(size: 12, color: HaloColors.onAmber),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaticCopy extends StatefulWidget {
  final String address;
  const _StaticCopy({required this.address});
  @override
  State<_StaticCopy> createState() => _StaticCopyState();
}

class _StaticCopyState extends State<_StaticCopy> {
  int _copies = 0;
  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () {
        HapticFeedback.mediumImpact();
        copySensitive(widget.address);
        setState(() => _copies++);
        showHaloToast(context, l10n.donateAddressCopiedClearsIn);
      },
      child: _CopyButton(label: l10n.donateCopyAddress, copies: _copies),
    );
  }
}
