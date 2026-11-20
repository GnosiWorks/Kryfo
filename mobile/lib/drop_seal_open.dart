// SPDX-License-Identifier: GPL-3.0-or-later
// a hidden chat's file comes in sealed and stays so: the engine fetches the
// sender's sealed chunks blind into fetch/<name>.part, and here each chunk
// is opened in memory and written straight through the app's seal into
// got/. the plain file never lies in the fetch folder, so a stop at any
// point leaves only sealed bytes (engine/drop_open.go)
import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:crypto/crypto.dart' show Digest, sha256;
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

import 'file_drop.dart' show DropFrame, kDropChunk;
import 'native_libs.dart' show haloLibrary;
import 'shred.dart';

/// a chunk sealed: its plain length and the tag (engine/filedrop.go)
const kDropSealed = kDropChunk + 16;

/// the file key held by the engine, a chunk at a time
abstract class DropOpener {
  /// a handle for [keyHex], 0 when it is no key
  int key(String keyHex);

  /// chunk [i] of [chunks] opened, null when it does not
  Uint8List? open(int h, int chunks, int i, Uint8List sealed);

  void drop(int h);
}

typedef _DropKeyC = Int64 Function(Pointer<Utf8>);
typedef _DropKey = int Function(Pointer<Utf8>);
typedef _DropOpenC =
    Int32 Function(Int64, Int32, Int32, Pointer<Uint8>, Int32, Pointer<Uint8>);
typedef _DropOpen =
    int Function(int, int, int, Pointer<Uint8>, int, Pointer<Uint8>);
typedef _DropLetC = Void Function(Int64);
typedef _DropLet = void Function(int);

class EngineDropOpener implements DropOpener {
  EngineDropOpener([DynamicLibrary? lib]) : _lib = lib ?? haloLibrary();
  final DynamicLibrary _lib;
  late final _key = _lib.lookupFunction<_DropKeyC, _DropKey>('HaloDropKeyOpen');
  late final _open = _lib.lookupFunction<_DropOpenC, _DropOpen>('HaloDropOpenChunk');
  late final _drop = _lib.lookupFunction<_DropLetC, _DropLet>('HaloChunkKeyDrop');

  @override
  int key(String keyHex) {
    final k = keyHex.toNativeUtf8();
    try {
      return _key(k);
    } finally {
      k.cast<Uint8>().asTypedList(keyHex.length).fillRange(0, keyHex.length, 0);
      malloc.free(k);
    }
  }

  @override
  Uint8List? open(int h, int chunks, int i, Uint8List sealed) {
    final inp = calloc<Uint8>(kDropSealed), out = calloc<Uint8>(kDropSealed);
    try {
      inp.asTypedList(kDropSealed).setAll(0, sealed);
      final n = _open(h, chunks, i, inp, sealed.length, out);
      if (n != kDropChunk) return null;
      return Uint8List.fromList(out.asTypedList(n));
    } finally {
      out.asTypedList(kDropSealed).fillRange(0, kDropSealed, 0);
      calloc.free(inp);
      calloc.free(out);
    }
  }

  @override
  void drop(int h) => _drop(h);
}

/// the opener the app uses; tests put their own
@visibleForTesting
DropOpener? dropOpenerForTest;

DropOpener? _engineOpener;
DropOpener get dropOpener =>
    dropOpenerForTest ?? (_engineOpener ??= EngineDropOpener());

/// how [openHeldInto] ended: in, a chunk that does not open (from it the
/// sealed bytes go again), not the sender's file, or not written
sealed class HeldOpen {
  const HeldOpen();
}

class HeldIn extends HeldOpen {
  const HeldIn();
}

class HeldBadChunk extends HeldOpen {
  const HeldBadChunk(this.index);
  final int index;
}

class HeldNotTheFile extends HeldOpen {
  const HeldNotTheFile();
}

class HeldNotWritten extends HeldOpen {
  const HeldNotWritten();
}

/// the whole sealed [part] of [frame]'s file opened into [to] through the
/// seal: written beside it and moved over once whole and its hash is the
/// sender's, so [to] is only ever the whole file
Future<HeldOpen> openHeldInto(
  String part,
  String to,
  DropFrame frame, {
  DropOpener? opener,
}) async {
  final o = opener ?? dropOpener;
  final chunks = frame.chunks;
  final h = o.key(frame.key);
  if (h <= 0) return const HeldNotTheFile();
  final fresh = '$to.new';
  RandomAccessFile? src, dst;
  var done = false;
  try {
    src = await File(part).open();
    if (await src.length() < chunks * kDropSealed) {
      return const HeldBadChunk(0);
    }
    await Directory(File(to).parent.path).create(recursive: true);
    dst = File(fresh).openSync(mode: FileMode.write);
    final hashed = _Hashed();
    final sum = sha256.startChunkedConversion(hashed);
    for (var i = 0; i < chunks; i++) {
      final sealed = await src.read(kDropSealed);
      final plain = sealed.length == kDropSealed
          ? o.open(h, chunks, i, sealed)
          : null;
      if (plain == null) return HeldBadChunk(i);
      try {
        final off = i * kDropChunk;
        final n = off >= frame.size
            ? 0
            : (frame.size - off).clamp(0, kDropChunk);
        // past the end the sender sealed zeros, and nothing else
        for (var j = n; j < plain.length; j++) {
          if (plain[j] != 0) return const HeldNotTheFile();
        }
        if (n > 0) {
          final part = Uint8List.sublistView(plain, 0, n);
          sum.add(part);
          dst.writeFromSync(part);
        }
      } finally {
        plain.fillRange(0, plain.length, 0);
      }
      // a large file leaves the screen room between chunks
      if (i % 16 == 15) await Future<void>.delayed(Duration.zero);
    }
    sum.close();
    dst.closeSync();
    dst = null;
    if (hashed.value.toString() != frame.sum.toLowerCase()) {
      return const HeldNotTheFile();
    }
    await File(fresh).rename(to);
    done = true;
    return const HeldIn();
  } on FileSystemException {
    return const HeldNotWritten();
  } catch (_) {
    // the seal without its key: the hidden chats shut that moment
    return const HeldNotWritten();
  } finally {
    o.drop(h);
    await src?.close();
    try {
      dst?.closeSync();
    } catch (_) {}
    if (!done) {
      try {
        await shredFile(fresh);
      } catch (_) {
        // shredFile logs its own failure
      }
    }
  }
}

class _Hashed implements Sink<Digest> {
  late Digest value;
  @override
  void add(Digest d) => value = d;
  @override
  void close() {}
}
