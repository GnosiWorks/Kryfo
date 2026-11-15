// SPDX-License-Identifier: GPL-3.0-or-later
// what a document clean says: the list of what came off, in a fixed order,
// and the line on the question when a file cannot be cleaned
import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';
import '../widgets/confirm_sheet.dart' show showConfirmSheet;
import 'doc_kinds.dart';

String docTraceWord(DocTrace t) => switch (t) {
  DocTrace.names => l10n.docTraceNames,
  DocTrace.dates => l10n.docTraceDates,
  DocTrace.app => l10n.docTraceApp,
  DocTrace.history => l10n.docTraceHistory,
  DocTrace.paths => l10n.docTracePaths,
  DocTrace.preview => l10n.docTracePreview,
  DocTrace.tags => l10n.docTraceTags,
  DocTrace.photoDetails => l10n.docTracePhotoDetails,
  DocTrace.other => l10n.docTraceOther,
};

/// the toast after a clean; null when nothing came off
String? docCleanedLine(Set<DocTrace> removed) {
  if (removed.isEmpty) return null;
  final words = [
    for (final t in DocTrace.values)
      if (removed.contains(t)) docTraceWord(t),
  ];
  return l10n.docCleanedLine(words.join(l10n.docListSep));
}

/// the line under "Send it as it is?"; [photo]: a picture
String docCantCleanLine(DocFail? why, {bool photo = false}) => switch (why) {
  _ when photo => l10n.docCantCleanPhoto,
  DocFail.locked => l10n.docCantCleanLocked,
  DocFail.signed => l10n.docCantCleanSigned,
  _ => l10n.docCantCleanLine,
};

/// the question before a document, a song or a picture that could not be
/// cleaned goes as it is. true: send it unchanged
Future<bool> askSendAsItIs(
  BuildContext context,
  DocFail? why, {
  bool photo = false,
}) => showConfirmSheet(
  context,
  title: l10n.docSendAsItIsTitle,
  line: docCantCleanLine(why, photo: photo),
  yes: l10n.docSendAsItIs,
  keep: l10n.commonCancel,
  rose: false,
);
