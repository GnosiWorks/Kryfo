// SPDX-License-Identifier: GPL-3.0-or-later
// "Open with" on a computer: a plain copy goes to Downloads/Kryfo, where the
// person can see it and delete it, and the system's default app opens it
// (windows' ShellExecute, linux's xdg-open). a visible folder, not a temp
// one: the copy outlives kryfo either way (the other app holds it), so it
// sits where the person knows to look, as the one-time note says. only
// kinds that open as documents, pictures, sounds, videos or archives go:
// nothing that runs (a program, a script, a shortcut, a web page) is ever
// handed to the default app; those are saved instead. on windows the copy
// carries the mark of a file from the internet, so office and the system
// treat it as one
import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart' as pp;

import 'desktop_posix.dart' show syncFolder;

/// the kinds the default app is handed: they open, they do not run
const kOpenOutsideExts = {
  // documents
  'pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx', 'odt', 'ods', 'odp',
  'rtf', 'epub',
  // words
  'txt', 'md', 'csv', 'tsv', 'log', 'json', 'srt', 'vtt',
  // pictures
  'jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp', 'heic', 'heif', 'avif', 'tif',
  'tiff',
  // sounds
  'mp3', 'm4a', 'm4b', 'aac', 'ogg', 'oga', 'opus', 'wav', 'flac', 'amr',
  // videos
  'mp4', 'm4v', 'mov', '3gp', '3g2', 'mkv', 'webm', 'avi',
  // archives, which open as a folder to look into
  'zip', '7z', 'rar', 'gz', 'tgz', 'tar',
};

/// whether a file under [name] may go to the default app
bool openableOutside(String name) {
  final dot = name.lastIndexOf('.');
  if (dot <= 0 || dot == name.length - 1) return false;
  return kOpenOutsideExts.contains(name.substring(dot + 1).toLowerCase());
}

const _reserved = {
  'con', 'prn', 'aux', 'nul', //
  'com1', 'com2', 'com3', 'com4', 'com5', 'com6', 'com7', 'com8', 'com9',
  'lpt1', 'lpt2', 'lpt3', 'lpt4', 'lpt5', 'lpt6', 'lpt7', 'lpt8', 'lpt9',
};

/// [name] fit for a file on any computer: no folder in it, no character
/// windows refuses, no device name, no dots or spaces at its end
@visibleForTesting
String outsideName(String name) {
  var n = p.basename(name.replaceAll('\\', '/'));
  n = n.replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1F]'), '_');
  n = n.replaceAll(RegExp(r'[. ]+$'), '');
  if (n.isEmpty) n = 'file';
  final stem = n.split('.').first.toLowerCase();
  if (_reserved.contains(stem)) n = '_$n';
  return n;
}

/// a path in [dir] for [name] that is not taken: "a.pdf", "a (2).pdf"
@visibleForTesting
String freePath(String dir, String name) {
  final ext = p.extension(name);
  final stem = p.basenameWithoutExtension(name);
  var to = p.join(dir, name);
  for (var i = 2; File(to).existsSync() || File('$to.part').existsSync(); i++) {
    to = p.join(dir, '$stem ($i)$ext');
  }
  return to;
}

/// the folder the copies go to: Downloads/Kryfo
Future<String?> _downloadsKryfo() async {
  String? base;
  try {
    base = (await pp.getDownloadsDirectory())?.path;
  } catch (_) {
    base = null;
  }
  if (base == null || base.isEmpty) {
    final home =
        Platform.environment['USERPROFILE'] ?? Platform.environment['HOME'];
    if (home == null) return null;
    base = p.join(home, 'Downloads');
  }
  return p.join(base, 'Kryfo');
}

typedef _ShellExecC =
    IntPtr Function(
      IntPtr,
      Pointer<Utf16>,
      Pointer<Utf16>,
      Pointer<Utf16>,
      Pointer<Utf16>,
      Int32,
    );
typedef _ShellExecD =
    int Function(
      int,
      Pointer<Utf16>,
      Pointer<Utf16>,
      Pointer<Utf16>,
      Pointer<Utf16>,
      int,
    );

/// the default app for [path] opens it. true when the system says it did
Future<bool> _launch(String path) async {
  if (Platform.isWindows) {
    // ShellExecuteW: the path is one argument, never a command line
    final verb = 'open'.toNativeUtf16();
    final file = path.toNativeUtf16();
    try {
      final shell = DynamicLibrary.open(
        'shell32.dll',
      ).lookupFunction<_ShellExecC, _ShellExecD>('ShellExecuteW');
      // SW_SHOWNORMAL; above 32 is success
      return shell(0, verb, file, nullptr, nullptr, 1) > 32;
    } catch (_) {
      return false;
    } finally {
      calloc.free(verb);
      calloc.free(file);
    }
  }
  if (Platform.isLinux) {
    // no shell: the path is xdg-open's one argument
    return xdgOpened(() => Process.run('xdg-open', [path]));
  }
  return false;
}

/// what xdg-open's run says: it opened the file. without a desktop of its
/// own it runs the app itself and returns only when that app closes, so
/// one still running past [limit] has opened it, and its copy stays
@visibleForTesting
Future<bool> xdgOpened(
  Future<ProcessResult> Function() run, {
  Duration limit = const Duration(seconds: 15),
}) async {
  try {
    final r = await run().timeout(limit);
    return r.exitCode == 0;
  } on TimeoutException {
    return true;
  } catch (_) {
    return false;
  }
}

// windows' mark of a file from the internet: office opens it in protected
// view and the system warns before anything in it runs
void _markFromOutside(String path) {
  if (!Platform.isWindows) return;
  try {
    File(
      '$path:Zone.Identifier',
    ).writeAsStringSync('[ZoneTransfer]\r\nZoneId=3\r\n', flush: true);
  } catch (_) {
    // a disk without streams (fat32): no mark, the copy still opens
  }
}

class DesktopOpen {
  DesktopOpen({
    Future<String?> Function()? folder,
    Future<bool> Function(String path)? launch,
    void Function(String path)? mark,
  }) : _folder = folder ?? _downloadsKryfo,
       _launchIt = launch ?? _launch,
       _mark = mark ?? _markFromOutside;

  final Future<String?> Function() _folder;
  final Future<bool> Function(String path) _launchIt;
  final void Function(String path) _mark;

  /// the phone's openFile answers: true when the default app has it,
  /// 'refused' when it goes to a save instead (a kind that runs, no folder,
  /// a copy or an open that failed: the copy is taken away again)
  Future<Object?> open(String from, String name) async {
    final shown = outsideName(name);
    if (!openableOutside(shown)) return 'refused';
    final dir = await _folder();
    if (dir == null) return 'refused';
    String? to;
    File? part;
    try {
      Directory(dir).createSync(recursive: true);
      to = freePath(dir, shown);
      part = File('$to.part');
      // read as the app reads it: the plain words of a sealed file
      final src = File(from).openSync();
      final dst = part.openSync(mode: FileMode.writeOnly);
      try {
        while (true) {
          final b = src.readSync(1 << 20);
          if (b.isEmpty) break;
          dst.writeFromSync(b);
          await Future<void>.delayed(Duration.zero);
        }
        dst.flushSync();
      } finally {
        dst.closeSync();
        src.closeSync();
      }
      if (part.lengthSync() != File(from).lengthSync()) {
        throw const FileSystemException('short copy');
      }
      part.renameSync(to);
      syncFolder(dir);
    } catch (_) {
      _drop(part);
      return 'refused';
    }
    _mark(to);
    if (await _launchIt(to)) return true;
    // nothing opened it: no copy stays behind that nobody asked for
    _drop(File(to));
    return 'refused';
  }

  void _drop(File? f) {
    if (f == null) return;
    try {
      f.deleteSync();
    } catch (_) {}
  }
}

/// the one the app uses
final deskOpener = DesktopOpen();
