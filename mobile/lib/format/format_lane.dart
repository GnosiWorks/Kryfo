// SPDX-License-Identifier: GPL-3.0-or-later
// what the chat screens take from formatting, in one import
import 'dart:async';

import 'package:flutter/widgets.dart';

import 'format_controller.dart';
import 'format_spans.dart';
import 'format_store.dart';

export 'format_controller.dart' show FormatController;
export 'format_store.dart' show formatCache;
export 'format_spans.dart' show FormatKey, formatChatOf;
export 'format_toolbar.dart' show FormatBarAnchor;
export 'formatted_text.dart' show FormattedBody;

/// the composer's formatting, kept for the message [uid] it is sent as.
/// only when the composer still holds [sent], trimmed: the words a send
/// took from elsewhere carry none
void keepComposerFormat(
  String chatId,
  String uid,
  String sent,
  FormatController c,
) {
  keepFormat(chatId, uid, sent, c.forSend());
}

/// the key a bubble in [chat] reads its ranges by: [from] is the sender's
/// id, or empty for ours. [group] names a group's chat
FormatKey? bubbleFormatKey(
  String? uid,
  String chat, {
  required bool out,
  required String from,
  bool group = false,
}) => formatKey(
  uid,
  group ? formatChatOf('', chat) : chat,
  from: out ? '' : from,
);

/// the same, with what the composer held taken before it was cleared
void keepFormat(
  String chatId,
  String uid,
  String sent,
  ({String text, List<FormatSpan> spans}) f, {
  bool group = false,
}) {
  if (f.text != sent || f.spans.isEmpty) return;
  final chat = group ? formatChatOf('', chatId) : chatId;
  unawaited(keepSentFormat(chatId, chat, uid, f.text, f.spans));
}

/// what [build] draws with the words of [k] a translation is made from:
/// [text] with its spoilers hidden, so none goes through the translator and
/// comes back in the open. null while they are not read yet
Widget spoilerFree(
  FormatKey? k,
  String text,
  Widget Function(String? source) build,
) => ListenableBuilder(
  listenable: formatCache,
  builder: (context, _) => build(formatCache.masked(k, text)),
);
