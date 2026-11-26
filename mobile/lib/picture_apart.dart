// SPDX-License-Identifier: GPL-3.0-or-later
// a heic or an avif shown inside kryfo without a decoder in the app: the
// phone's own decoder runs in the parse process (ParseService.kt, isolated:
// no keys, no files of ours, no network), the file goes over as memory
// (phone_seal.dart plainViewOf) and comes back as plain pixels, which the
// app takes as they are: no codec here ever sees the file's bytes. only
// when the person taps it, never on its own. a file that takes the parse
// process down is not handed over again this run. where the parse process
// cannot draw it (a computer, an older android, a decoder it may not reach
// from there), the viewer says so and offers another app
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';

import 'desktop/desktop_mode.dart' show onDesktop;
import 'dlog.dart';
import 'file_kind.dart';
import 'image_strip.dart' show PictureKind, pictureKind;
import 'phone_seal.dart' show PlainView, plainViewOfLater;
import 'picture_gate.dart' show pictureHeadOf;
import 'picture_lock.dart' show picturesShut;

const _channel = MethodChannel('kryfo/pdf');

/// the extensions drawn apart
const kApartExts = {'heic', 'heif', 'avif'};

/// the most a picture file may be to be drawn apart
const kApartMostBytes = 64 << 20;

/// what draws them: the phone's parse process, or a test's stand-in
abstract class PictureApartBackend {
  /// its pixels at most [edge] on the long side, or null when it cannot be
  /// drawn. throws [PictureApartDied] when the parse process went down
  Future<({int w, int h, Uint8List rgba})?> draw(String path, int edge);
}

class PictureApartDied implements Exception {
  const PictureApartDied();
}

class _PhoneBackend implements PictureApartBackend {
  @override
  Future<({int w, int h, Uint8List rgba})?> draw(String path, int edge) async {
    final m = await _channel.invokeMapMethod<String, Object?>('picture', {
      'path': path,
      'edge': edge,
    });
    if (m?['error'] == 'died') throw const PictureApartDied();
    final b = m?['rgba'];
    final w = m?['w'], h = m?['h'];
    if (b is! Uint8List || w is! int || h is! int) return null;
    if (w <= 0 || h <= 0 || w > edge || h > edge || b.length != w * h * 4) {
      return null;
    }
    // the channel's bytes are read-only: a copy that can be zeroed after
    return (w: w, h: h, rgba: Uint8List.fromList(b));
  }
}

PictureApartBackend _backend = _PhoneBackend();

@visibleForTesting
set pictureApartBackendForTest(PictureApartBackend? b) =>
    _backend = b ?? _PhoneBackend();

/// off until the security review and a device round: a heic or an avif of
/// theirs stays a card with "Open with…", as before. on, the parse process
/// draws them on android phones
const kApartOn = false;

/// tests turn it on
@visibleForTesting
bool? pictureApartHereForTest;
bool get pictureApartHere =>
    pictureApartHereForTest ?? (kApartOn && Platform.isAndroid && !onDesktop);

/// whether [facts] are a picture drawn apart here
bool apartViewable(FileFacts facts) =>
    pictureApartHere &&
    facts.kind == FileKind.picture &&
    kApartExts.contains(facts.ext);

/// whether the file at [path] is a heic or an avif by its bytes
Future<bool> bytesSayApart(String path) async {
  if (!pictureApartHere) return false;
  try {
    return pictureKind(await pictureHeadOf(path)) == PictureKind.heif;
  } catch (_) {
    return false;
  }
}

// files that took the parse process down this run
final Set<String> _struck = {};

@visibleForTesting
void resetPictureApartForTest() => _struck.clear();

/// [path] drawn apart, [edge] pixels on its long side at most. null when it
/// cannot be, or the lock went up
Future<ui.Image?> drawPictureApart(String path, int edge) async {
  if (picturesShut.value || _struck.contains(path) || edge <= 0) return null;
  // by its bytes, never its name: only a heic or an avif goes over
  if (!await bytesSayApart(path)) return null;
  PlainView? view;
  ({int w, int h, Uint8List rgba})? px;
  try {
    view = await plainViewOfLater(
      path,
      most: kApartMostBytes,
      stop: () => picturesShut.value,
    );
    px = await _backend.draw(view.path, edge);
  } on PictureApartDied {
    dlog('picture apart: the parse process went down');
    _struck.add(path);
    return null;
  } catch (e) {
    dlog('picture apart: ${e.runtimeType}');
    return null;
  } finally {
    view?.close();
  }
  if (px == null) return null;
  final rgba = px.rgba;
  if (picturesShut.value) {
    rgba.fillRange(0, rgba.length, 0);
    return null;
  }
  final done = Completer<ui.Image>();
  ui.decodeImageFromPixels(
    rgba,
    px.w,
    px.h,
    ui.PixelFormat.rgba8888,
    done.complete,
  );
  try {
    return await done.future;
  } finally {
    rgba.fillRange(0, rgba.length, 0);
  }
}
