// SPDX-License-Identifier: GPL-3.0-or-later
// every photo and video of an album saved in one go. each goes as a clean
// copy, as one saved alone does (file_save.dart). a phone puts them in its
// gallery with no window per photo; a computer asks for a folder once
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'clean_media.dart' show cleanedForSave;
import 'desktop/desktop_mode.dart' show onDesktop;
import 'desktop/desktop_save.dart' show DesktopSave;
import 'dlog.dart';
import 'file_kind.dart';
import 'l10n/l10n.dart';
import 'l10n/numbers.dart' show whole;
import 'lock_guard.dart' show LockDropped;
import 'lock_state.dart';
import 'open_file.dart' show nameSaysVideo;
import 'shred.dart';
import 'theme.dart' show showHaloToast;
import 'tools/tools_bridge.dart';

/// one photo or video to save: its file and the name it is saved under
typedef MediaOut = ({String path, String name});

/// a test's stand-in for the whole save
@visibleForTesting
Future<void> Function(List<MediaOut> items)? saveMediaSetForTest;

/// one clean copy put where it goes: true when it is there
typedef PutOne = Future<bool> Function(String clean, String name, String mime);

/// what a set's save did: how many went, and of which kind
class SetSaved {
  const SetSaved(this.photos, this.videos, this.total);
  final int photos;
  final int videos;
  final int total;
  int get saved => photos + videos;
}

/// each item in turn, never two at once: an old phone's save window takes
/// one at a time. a copy is shredded whether it went or not
Future<SetSaved> saveEach(
  List<MediaOut> items, {
  required PutOne put,
  required Directory stage,
  @visibleForTesting
  Future<({String? path, String? copy})> Function(
    String path,
    String name,
    Directory stage,
  )?
  clean,
}) async {
  var photos = 0;
  var videos = 0;
  for (final it in items) {
    String? copy;
    try {
      final out = await (clean ?? cleanedForSave)(it.path, it.name, stage);
      copy = out.copy;
      final from = out.path;
      if (from == null) continue;
      final video = nameSaysVideo(it.name);
      final named = await pictureNameByBytes(from, it.name);
      final facts = await readFileFacts(from, named);
      final mime =
          facts.mime ?? (video ? 'video/mp4' : pictureMimeOf(facts.ext));
      final name = safeFileName(named, facts: facts);
      if (!await put(from, name, mime)) continue;
      video ? videos++ : photos++;
    } on LockDropped {
      rethrow;
    } catch (e) {
      dlog('save set: ${e.runtimeType}');
    } finally {
      if (copy != null) await shredTree(copy);
    }
  }
  return SetSaved(photos, videos, items.length);
}

/// what is said once a set is saved
String setSavedLine(SetSaved s) {
  if (s.saved == 0) return l10n.fileNotSaved;
  if (s.saved < s.total) {
    return l10n.mediaSetSavedSome(whole(s.saved), whole(s.total));
  }
  if (s.videos == 0) return l10n.mediaSetPhotosSaved(s.photos, whole(s.photos));
  if (s.photos == 0) return l10n.mediaSetVideosSaved(s.videos, whole(s.videos));
  return l10n.mediaSetItemsSaved(s.saved, whole(s.saved));
}

/// a name not taken in [dir]: "name (2).jpg" and on
@visibleForTesting
String freeNameIn(String dir, String name) {
  var at = p.join(dir, name);
  if (!File(at).existsSync()) return at;
  final ext = p.extension(name);
  final stem = p.basenameWithoutExtension(name);
  for (var i = 2; i < 1000; i++) {
    at = p.join(dir, '$stem ($i)$ext');
    if (!File(at).existsSync()) return at;
  }
  return p.join(dir, '$stem (${DateTime.now().millisecondsSinceEpoch})$ext');
}

Future<SetSaved?> _saveOnDesk(List<MediaOut> items) async {
  final String? dir;
  try {
    dir = await lockState.hold(() => FilePicker.getDirectoryPath());
  } on LockDropped {
    rethrow;
  } catch (e) {
    dlog('save set: no folder (${e.runtimeType})');
    return SetSaved(0, 0, items.length);
  }
  // backed out of: nothing said
  if (dir == null) return null;
  return saveEach(
    items,
    stage: await getTemporaryDirectory(),
    put: (clean, name, _) async {
      final to = freeNameIn(dir!, name);
      final r = await DesktopSave(pick: (_) async => to).save(clean, name);
      return r['state'] == 'saved';
    },
  );
}

Future<SetSaved> _saveOnPhone(List<MediaOut> items) async {
  // the gallery takes only what sits in the tools' hand-out folder
  final cache = await getTemporaryDirectory();
  return saveEach(
    items,
    stage: Directory('${cache.path}/tools_out'),
    put: (clean, name, mime) async =>
        await ToolsBridge.instance.saveToGallery(clean, name, mime) == 'saved',
  );
}

/// the photos and videos of [items] saved, then one line about all of them
Future<void> saveMediaSet(BuildContext context, List<MediaOut> items) async {
  if (saveMediaSetForTest case final f?) return f(items);
  if (items.isEmpty) return;
  SetSaved? got;
  try {
    got = onDesktop ? await _saveOnDesk(items) : await _saveOnPhone(items);
  } on LockDropped {
    // the chat it was saved from is not on screen any more
    return;
  }
  if (got == null || !context.mounted) return;
  showHaloToast(context, setSavedLine(got));
}
