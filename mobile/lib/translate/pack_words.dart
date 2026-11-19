// SPDX-License-Identifier: GPL-3.0-or-later
// how a pack travels decides what the pack lines say: over tor on private,
// straight from our server on any other mode (engine translate_ffi.go)
import '../l10n/l10n.dart';
import '../main.dart' show appState, AppStateRoute;

bool packsFastFor(String sendMode) => sendMode != 'private';

bool get packsFast => packsFastFor(appState.sendMode);

String packLineFor(bool fast, Object language, Object size) => fast
    ? l10n.translatePackLineFastShown(language, size)
    : l10n.translatePackLineShown(language, size);

String packLineTwoFor(bool fast, Object language, Object other, Object size) =>
    fast
    ? l10n.translatePackLineTwoFastShown(language, other, size)
    : l10n.translatePackLineTwoShown(language, other, size);

String packDownloadingFor(bool fast) =>
    fast ? l10n.translateDownloadingFast : l10n.translateDownloading;

String packPrivacyNoteFor(bool fast) =>
    fast ? l10n.translatePrivacyNoteFastShown : l10n.translatePrivacyNoteShown;
