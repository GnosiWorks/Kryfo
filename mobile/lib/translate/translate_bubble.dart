// SPDX-License-Identifier: GPL-3.0-or-later
// a bubble's words with a translate line under them, and the translation
// in their place once made, marked as one. the line is there only for a
// message in a language the person does not read, guessed with confidence,
// with a few words to it, or one the menu translated. no chat handed in, no
// change
import '../desktop/desktop_mode.dart' show onDesktop;
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../theme.dart';
import '../widgets/ease_size.dart';
import '../widgets/motion.dart' show kHouseCurve, kHouseTime, motionStill;
import 'catalog.dart' show LangBundle;
import 'chat_translation.dart';
import 'downloads.dart' show DlPhase;
import 'foreign.dart' show Offer, baseLang;
import 'lang_names.dart';
import 'pack_sheet.dart';
import 'translate_menu.dart';

// a tap on translate, from the bubble or the menu: the translation, or the
// sheet for what it needs, then the translation once that is there
Future<void> askTranslate(
  BuildContext context,
  ChatTranslation chat,
  String key,
  String text, {
  // the menu's, for a message that offers nothing by itself
  Offer? asked,
}) async {
  final need = await chat.toggle(key, text, asked: asked);
  if (need == null || !context.mounted) return;
  await showPackSheet(
    context,
    hub: chat.hub,
    language: langName(need.offer.seen),
    missing: need.missing,
    why: need.why,
  );
  if (!context.mounted) return;
  // the pack came while the sheet was up: the message the tap was for
  if (await chat.hub.blockFor(need.offer) == null) {
    await chat.toggle(key, text, asked: need.offer);
  }
}

// what the menu's Translate says when nothing reads the message: its
// language when the app has a name for it
String notTranslated(String? lang) {
  final name = lang == null ? null : langName(lang);
  return name == null || name == lang
      ? l10n.translateFailed
      : l10n.translateNotAvailable(name);
}

class TranslatedBody extends StatefulWidget {
  final ChatTranslation? chat;
  // what the chat knows the message by
  final String msgKey;
  final String text;
  // when it came: the download offer shows only under the newest message
  // in its language. none, and every one offers
  final int? came;
  // false for a sticker, a search: the words as they are
  final bool enabled;
  // false for our own: a line only once the menu translated it
  final bool offers;
  // the line drawn for our own amber bubble
  final bool onAmber;
  final Widget original;
  final Widget Function(String translated) translated;
  const TranslatedBody({
    super.key,
    required this.chat,
    required this.msgKey,
    required this.text,
    this.came,
    required this.original,
    required this.translated,
    this.enabled = true,
    this.offers = true,
    this.onAmber = false,
  });

  @override
  State<TranslatedBody> createState() => _TranslatedBodyState();
}

class _TranslatedBodyState extends State<TranslatedBody> {
  // once a line was shown it folds away when it goes, never jumps
  bool _hadFoot = false;

  @override
  Widget build(BuildContext context) {
    final chat = widget.enabled ? widget.chat : null;
    if (chat == null) return widget.original;
    return ListenableBuilder(
      listenable: chat,
      builder: (context, _) {
        final key = widget.msgKey, text = widget.text;
        final m = chat.of(key, text);
        final now = chat.offerAt(key, text, offers: widget.offers);
        final o = now == null ? null : (m.offer ?? now);
        // no pack for its language yet: said under the newest one only
        final later = o == null && widget.offers ? chat.notYet(text) : null;
        final came = widget.came;
        final laterHere =
            later != null &&
            (came == null || chat.offerHere(baseLang(later), key, came));
        if (o == null && !laterHere && !_hadFoot) return widget.original;
        _hadFoot = true;
        if (o != null &&
            widget.offers &&
            m.phase == MsgPhase.idle &&
            chat.autoOn(o)) {
          scheduleMicrotask(() => chat.autoFor(key, text));
        }
        final shown = o != null && m.phase == MsgPhase.shown && m.text != null;
        // two models, through english: said under it, as it may read less well
        final via =
            o != null && chat.hub.catalog.route(o.from, o.to)?.length == 2;
        final still = motionStill(context);
        void tap() {
          HapticFeedback.selectionClick();
          unawaited(askTranslate(context, chat, key, text));
        }

        void menu() {
          if (o != null) unawaited(showTranslateMenu(context, chat, o));
        }

        // a pack not on the phone: its size, fetched only from the sheet
        final missing = o == null || m.text != null || chat.hasLib == false
            ? const <LangBundle>[]
            : chat.hub.missing(o);
        final size = missing.fold<int>(0, (n, b) => n + b.gz);
        final got = missing.isEmpty
            ? null
            : chat.hub.downloads.ofMany(
                [for (final b in missing) b.id],
                [for (final b in missing) b.gz],
              );
        // the language whose pack is missing: through english with a chosen
        // language that is the target's, not the message's
        final packLangs = {for (final b in missing) ...b.langs};
        final name = o == null
            ? ''
            : packLangs.length == 1 && packLangs.first != baseLang(o.seen)
            ? langName(packLangs.first)
            : langName(o.seen);
        // a pack to fetch first: said once per language, not per message
        final here =
            o == null ||
            size == 0 ||
            m.phase != MsgPhase.idle ||
            came == null ||
            chat.offerHere(o.from, key, came);
        final Widget? foot = o == null
            ? (laterHere
                  ? _Foot(
                      key: const ValueKey('tr-not-yet'),
                      icon: true,
                      lead: l10n.translateLineNotYet(langName(later)),
                    )
                  : null)
            : switch (m.phase) {
                MsgPhase.shown => _Foot(
                  onAmber: widget.onAmber,
                  key: const ValueKey('tr-shown'),
                  icon: true,
                  lead: l10n.translateFrom(langName(o.seen)),
                  note: via ? l10n.translateViaEnglish : null,
                  action: l10n.translateShowOriginal,
                  onTap: tap,
                  onMenu: menu,
                ),
                MsgPhase.working => _Foot(
                  onAmber: widget.onAmber,
                  key: const ValueKey('tr-working'),
                  lead: l10n.translateWorking,
                ),
                MsgPhase.failed => _Foot(
                  onAmber: widget.onAmber,
                  key: const ValueKey('tr-failed'),
                  lead: l10n.translateFailed,
                  action: l10n.commonTryAgain,
                  onTap: tap,
                  onMenu: menu,
                ),
                MsgPhase.idle when !here => null,
                // the packs it needs are coming, or wait for wi-fi
                MsgPhase.idle when got != null && got.busy => _Foot(
                  onAmber: widget.onAmber,
                  key: const ValueKey('tr-getting'),
                  icon: true,
                  lead: l10n.translateLineDownloading(name),
                  onTap: tap,
                  onMenu: menu,
                ),
                MsgPhase.idle when got?.phase == DlPhase.wifiNeeded => _Foot(
                  onAmber: widget.onAmber,
                  key: const ValueKey('tr-wifi'),
                  icon: true,
                  lead: l10n.translateLineWaitsWifi(name),
                  onTap: tap,
                  onMenu: menu,
                ),
                // packs to fetch first: the offer says what and how much
                MsgPhase.idle when size > 0 => _Foot(
                  onAmber: widget.onAmber,
                  key: const ValueKey('tr-offer'),
                  icon: true,
                  action: l10n.translateOfferDownload(name, packSize(size)),
                  onTap: tap,
                  onMenu: menu,
                  // the x: never offered for this language again
                  onClose: () {
                    HapticFeedback.selectionClick();
                    unawaited(neverOffer(context, chat.hub, o));
                  },
                  closeLabel: l10n.translateBarNever(langName(o.seen)),
                ),
                MsgPhase.idle => _Foot(
                  onAmber: widget.onAmber,
                  key: const ValueKey('tr-idle'),
                  icon: true,
                  action: l10n.translateAction,
                  onTap: tap,
                  onMenu: menu,
                ),
              };
        // the translation reads as one to a screen reader too
        final words = KeyedSubtree(
          key: ValueKey(shown),
          child: shown
              ? Semantics(
                  container: true,
                  label: [
                    l10n.translateFrom(langName(o.seen)),
                    if (via) l10n.translateViaEnglish,
                  ].join(', '),
                  child: widget.translated(m.text!),
                )
              : widget.original,
        );
        return EaseSize(
          duration: kHouseTime,
          alignment: AlignmentDirectional.topStart,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (still)
                words
              else
                AnimatedSwitcher(
                  duration: kHouseTime,
                  switchInCurve: kHouseCurve,
                  switchOutCurve: kHouseCurve,
                  layoutBuilder: (cur, prev) => Stack(
                    alignment: AlignmentDirectional.topStart,
                    children: [...prev, ?cur],
                  ),
                  child: words,
                ),
              if (still)
                ?foot
              else
                AnimatedSwitcher(
                  duration: kHouseTime,
                  switchInCurve: kHouseCurve,
                  switchOutCurve: kHouseCurve,
                  layoutBuilder: (cur, prev) => Stack(
                    alignment: AlignmentDirectional.topStart,
                    children: [...prev, ?cur],
                  ),
                  child: foot ?? const SizedBox(key: ValueKey('tr-none')),
                ),
            ],
          ),
        );
      },
    );
  }
}

// the line under the words: what happened, what a tap does, and its menu
class _Foot extends StatelessWidget {
  final String? lead;
  // a second line under it, in the same quiet words
  final String? note;
  final String? action;
  final bool icon;
  final VoidCallback? onTap;
  final VoidCallback? onMenu;
  final VoidCallback? onClose;
  final String? closeLabel;
  // on our own amber bubble
  final bool onAmber;
  const _Foot({
    super.key,
    this.onAmber = false,
    this.lead,
    this.note,
    this.action,
    this.icon = false,
    this.onTap,
    this.onMenu,
    this.onClose,
    this.closeLabel,
  });

  @override
  Widget build(BuildContext context) {
    final tint = onAmber ? HaloColors.onAmber : HaloColors.amberText;
    final quiet = HaloType.sans(
      size: 11.5,
      color: onAmber ? HaloColors.onAmber : HaloColors.text,
      height: 1.3,
    );
    final act = HaloType.sans(
      size: 11.5,
      weight: FontWeight.w600,
      color: tint,
      height: 1.3,
    );
    final row = Text.rich(
      TextSpan(
        children: [
          if (icon)
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 4),
                child: Icon(Icons.translate_rounded, size: 13, color: tint),
              ),
            ),
          if (lead != null) TextSpan(text: lead, style: quiet),
          if (lead != null && action != null)
            TextSpan(text: ' · ', style: quiet),
          if (action != null) TextSpan(text: action, style: act),
        ],
      ),
    );
    final padded = Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 1),
      child: note == null
          ? row
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                row,
                Text(
                  note!,
                  key: const ValueKey('tr-via'),
                  style: quiet,
                ),
              ],
            ),
    );
    if (onTap == null) return padded;
    // the menu: a long press, or a screen reader's own action. no glyph of
    // its own, so a foreign message is no taller
    final menu = onMenu;
    final line = Semantics(
      button: true,
      label: [?lead, ?note, ?action].join(', '),
      excludeSemantics: true,
      onTap: onTap,
      onLongPress: menu,
      customSemanticsActions: menu == null
          ? null
          : {CustomSemanticsAction(label: l10n.translateBarMore): menu},
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onLongPress: menu,
        // a computer's right click is the phone's long press
        onSecondaryTap: onDesktop ? menu : null,
        child: padded,
      ),
    );
    final close = onClose;
    if (close == null) return line;
    // a small x beside the line, its touch area wider than it looks
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: line),
        Semantics(
          button: true,
          label: closeLabel,
          excludeSemantics: true,
          onTap: close,
          child: GestureDetector(
            key: const ValueKey('tr-offer-close'),
            behavior: HitTestBehavior.opaque,
            onTap: close,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(10, 5, 6, 1),
              child: Icon(Icons.close_rounded, size: 14, color: tint),
            ),
          ),
        ),
      ],
    );
  }
}
