// SPDX-License-Identifier: GPL-3.0-or-later
// what the chat screens take from formatting, in one import
import 'dart:async';

import 'format_controller.dart';
import 'format_spans.dart';
import 'format_store.dart';

export 'format_controller.dart' show FormatController;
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

/// the same, with what the composer held taken before it was cleared
void keepFormat(
  String chatId,
  String uid,
  String sent,
  ({String text, List<FormatSpan> spans}) f,
) {
  if (f.text != sent || f.spans.isEmpty) return;
  unawaited(keepSentFormat(chatId, uid, f.text, f.spans));
}
