// SPDX-License-Identifier: GPL-3.0-or-later
// what a file in a chat can do: be looked at here, in kryfo's own viewers,
// so no other app gets a decrypted copy; go to another chat; be saved; or,
// last and said plainly, be handed to another app
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';

import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

import '../desktop/desktop_mode.dart' show onDesktop;
import '../lock_guard.dart' show lockGuard;
import '../file_kind.dart';
import '../file_save.dart';
import '../l10n/l10n.dart';
import '../lock_state.dart';
import '../main.dart' show session;
import '../open_file.dart';
import '../picture_apart.dart' show apartViewable, bytesSayApart, kApartExts;
import '../picture_gate.dart' show arrivedHere, fileMayDecode;
import '../screens/dev_about_sheet.dart' show devForwardTarget;
import '../screens/forward_sheet.dart' show pickWordsChat;
import '../screens/share_files_sheet.dart' show landFiles;
import '../share_files.dart' show SharedCopy;
import '../sound_player.dart';
import '../theme.dart';
import '../voice_format.dart' show isVoiceName;
import 'apart_viewer.dart' show openApartFile;
import 'doc_viewer.dart' show kDocViewExts, openDocFile;
import 'confirm_sheet.dart' show showConfirmSheet;
import 'file_badge.dart';
import 'pdf_viewer.dart';
import 'photo_viewer.dart';
import 'sound_views.dart' show openSoundPlayer, soundsKept;
import 'svg_view.dart' show openSvgFile;
import 'table_viewer.dart' show kTableViewExts, openTableFile;
import 'text_viewer.dart';
import 'video_viewer.dart';

export 'file_viewer_parts.dart' show fileHeroTag;

/// kryfo's own viewers
// table: a csv or tsv. svg: drawn by kryfo's own reader. apart: a heic or
// an avif drawn in the parse process
enum FileView { picture, video, text, pdf, audio, doc, table, svg, apart }

/// the pdf viewer draws with the phone's own renderer, which only android
/// has. tests turn it on and off
@visibleForTesting
bool? pdfViewHereForTest;
bool get pdfViewHere =>
    pdfViewHereForTest ?? (Platform.isAndroid && !onDesktop);

/// a phone plays any sound file; a computer only what its own player reads
/// (ogg opus and wav, desktop_audio.dart)
@visibleForTesting
bool? audioViewHereForTest;
bool audioViewHere(FileFacts facts) =>
    audioViewHereForTest ??
    (onDesktop
        ? const {'ogg', 'opus', 'wav'}.contains(facts.ext)
        : Platform.isAndroid);

/// the facts read from the bytes, or by the name until they are
FileFacts fileFactsOrName(String path, String? name) =>
    fileFactsNow(path, name) ??
    FileFacts(kindOfName(name), extOf(safeFileName(name)));

/// the viewer that shows [facts] here, or null when none does. an app
/// installer never opens
FileView? fileViewOf(FileFacts facts) {
  if (facts.installer) return null;
  // a computer has no decoder for a heic or an avif: never a broken photo,
  // its card and the way out instead
  if (onDesktop && kApartExts.contains(facts.ext)) return null;
  if (fileShapeOf(facts) == FileShape.picture) return FileView.picture;
  if (fileShapeOf(facts) == FileShape.video) return FileView.video;
  if (facts.kind == FileKind.pdf) return pdfViewHere ? FileView.pdf : null;
  if (facts.kind == FileKind.audio) {
    return audioViewHere(facts) ? FileView.audio : null;
  }
  // a heic or an avif shown as a card: drawn apart when tapped
  if (apartViewable(facts)) return FileView.apart;
  if (facts.kind == FileKind.picture && facts.ext == 'svg') return FileView.svg;
  if (kTableViewExts.contains(facts.ext)) return FileView.table;
  if (textViewable(facts.ext)) return FileView.text;
  // a word document: its words and tables in kryfo's own reader
  if (kDocViewExts.contains(facts.ext)) return FileView.doc;
  return null;
}

/// the viewer for the file at [path]: a picture of theirs that no decoder
/// here may see (picture_gate.dart) has none, and goes to another app
FileView? fileViewAt(String path, FileFacts facts) {
  final v = fileViewOf(facts);
  if (v == FileView.picture &&
      arrivedHere(path) &&
      !const {'jpg', 'jpeg', 'png', 'gif'}.contains(facts.ext)) {
    // a heic of theirs: drawn apart, never by a decoder here
    return apartViewable(facts) ? FileView.apart : null;
  }
  return v;
}

/// the same, told by the file's first bytes: what a tap opens
Future<FileView?> fileViewFor(String path, FileFacts facts) async {
  final v = fileViewAt(path, facts);
  if (v == FileView.picture && !await fileMayDecode(path)) {
    // a heic under a photo's name: drawn apart, or not here at all
    return await bytesSayApart(path) ? FileView.apart : null;
  }
  return v;
}

/// opens [path] in kryfo's viewer for it. false when none shows it. [kept]:
/// theirs in a chat that blocks, shown with screenshots blocked
Future<bool> viewInKryfo(
  BuildContext context,
  String path,
  String? name, {
  bool kept = false,
  // who sent it, for the viewer's header
  String? from,
  // the bubble's tile, which flies to the viewer's head
  Object? heroTag,
  // a sound: what plays after it
  List<SoundItem> Function()? upNext,
}) async {
  final facts = await readFileFacts(path, name);
  final view = await fileViewFor(path, facts);
  if (!context.mounted) return false;
  switch (view) {
    case FileView.picture:
      await openPhoto(context, path, secure: kept);
    case FileView.video:
      await openVideo(context, path: path, fileName: name, kept: kept);
    case FileView.text:
      await openTextFile(
        context,
        path: path,
        name: name,
        facts: facts,
        kept: kept,
        from: from,
        heroTag: heroTag,
      );
    case FileView.pdf:
      int? size;
      try {
        size = await File(path).length();
      } catch (_) {}
      if (!context.mounted) return false;
      await openPdfFile(
        context,
        path: path,
        name: name,
        facts: facts,
        kept: kept,
        from: from,
        heroTag: heroTag,
        size: size,
      );
    case FileView.table:
      await openTableFile(
        context,
        path: path,
        name: name,
        facts: facts,
        kept: kept,
        from: from,
        heroTag: heroTag,
      );
    case FileView.svg:
      await openSvgFile(
        context,
        path: path,
        name: name,
        facts: facts,
        kept: kept,
        from: from,
        heroTag: heroTag,
      );
    case FileView.apart:
      await openApartFile(
        context,
        path: path,
        name: name,
        facts: facts,
        kept: kept,
        from: from,
        heroTag: heroTag,
      );
    case FileView.doc:
      await openDocFile(
        context,
        path: path,
        name: name,
        facts: facts,
        kept: kept,
        from: from,
        heroTag: heroTag,
      );
    case FileView.audio:
      final p = SoundPlayer.instance;
      final it = SoundItem(path, name: name, from: from, kept: kept);
      final next = upNext?.call() ?? const <SoundItem>[];
      if (!p.isOn(path)) unawaited(p.play(it, next: next));
      await openSoundPlayer(
        context,
        heroTag: heroTag,
        secure: soundsKept(it, next),
      );
    case null:
      return false;
  }
  return true;
}

/// where "Open with…" is offered. a phone: as it always was. a computer:
/// only for a file of the everyday chats (their own media folder), never
/// for a hidden chat's (its folder goes by number) and never while the
/// decoy is open: those save, and nothing else
bool openWithOffered(String? path) {
  if (!onDesktop) return true;
  if (path == null || lockState.inDecoy) return false;
  return p.basename(p.dirname(path)) == 'media';
}

/// the way out for a file's viewer or menu, or null where it is not offered
/// ([kept]: theirs in a chat that blocks, which goes to no other app)
VoidCallback? openWithTap(
  BuildContext context,
  String path,
  String? name, {
  required bool kept,
}) => kept || !openWithOffered(path)
    ? null
    : () => openFileOutside(context, path, name);

/// the computer's one-time note before the first copy goes outside
const kOpenOutsideNoteSeen = 'open_outside_note_seen';

/// a test's own answer in place of the note's sheet
@visibleForTesting
Future<bool> Function()? outsideNoteForTest;

// true once the person said yes to the note, now or before
Future<bool> _outsideNoteOk(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  if (prefs.getBool(kOpenOutsideNoteSeen) ?? false) return true;
  if (!context.mounted) return false;
  final ask = outsideNoteForTest;
  final bool ok;
  if (ask != null) {
    ok = await ask();
  } else {
    ok = await showConfirmSheet(
      context,
      title: l10n.fileOpenWith,
      line: l10n.fileCopyOutside,
      yes: l10n.commonContinue,
      keep: l10n.commonCancel,
      rose: false,
      shutOnLock: lockGuard,
    );
  }
  if (ok) await prefs.setBool(kOpenOutsideNoteSeen, true);
  return ok;
}

/// hands [path] to the app the person picks for its kind: never an app
/// installer, which is saved instead; the share sheet when nothing opens it.
/// a computer: a plain copy in Downloads/Kryfo opened by the default app,
/// after a one-time note, and only where it is offered (openWithOffered)
Future<void> openFileOutside(
  BuildContext context,
  String path,
  String? name,
) async {
  if (onDesktop) {
    if (!openWithOffered(path)) {
      await saveReceivedFile(context, path, name);
      return;
    }
    if (!await _outsideNoteOk(context) || !context.mounted) return;
  }
  final opened = await lockState.hold(
    () => openWithAnotherApp(path, name: name),
  );
  if (opened == OpenAnswer.opened || !context.mounted) return;
  if (opened == OpenAnswer.refused) {
    await saveReceivedFile(context, path, name);
    return;
  }
  showHaloToast(context, l10n.videoBubbleNothingHereOpensThat);
  await lockState.hold(() => shareFileOut(path, name: name));
}

/// whether a file of a chat goes on to another chat: not a voice note, not
/// an app installer, and nothing a chat that blocks keeps
bool canForwardFile(String? path, String? name, {required bool kept}) =>
    path != null &&
    name != null &&
    !kept &&
    !isVoiceName(name) &&
    !knownInstaller(path, name);

/// [path] to a chat the person picks, through that chat's own send: asked
/// about first, cleaned and sent as any file is. the file here is read,
/// never moved or shredded
Future<void> forwardFile(
  BuildContext context,
  String path,
  String? name,
) async {
  final id = await pickWordsChat(
    context,
    title: l10n.chatForwardTo,
    empty: l10n.chatNoContactsToForward,
    dev: devForwardTarget,
  );
  if (id == null || !context.mounted || lockState.locked) return;
  if (!await File(path).exists()) return;
  if (!context.mounted) return;
  final facts = await readFileFacts(path, name);
  if (!context.mounted) return;
  await landFiles(context, id, session.container.id, [
    SharedCopy(
      path,
      name: safeFileName(name, facts: facts),
      mime: facts.mime,
    ),
  ]);
}
