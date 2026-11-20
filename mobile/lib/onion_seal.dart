// SPDX-License-Identifier: GPL-3.0-or-later
// the phone's onion key, sealed under the keystore as the database key is,
// never a plain file: handed to the engine before every start, and a key
// the engine makes taken back out and sealed before its address is used.
// a plain docs/onion.key (an older version's, or a restore's) is sealed
// at the next start and shredded. the decoy keeps its own in its database
// and a computer seals its own (desktop/sealed_setup.dart)
import 'dart:async';
import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import 'desktop/desktop_mode.dart' show onDesktop;
import 'dlog.dart';
import 'engine_strings.dart' show engineTakeSecret;
import 'native_libs.dart' show haloLibrary;
import 'secure_store.dart';
import 'shred.dart';

/// the secure store's name for the everyday onion key, in hex
const kOnionKeyStore = 'halo.onion.key';

const _kKeyLen = 64;

/// the engine's side: the key held in its memory alone (engine/onion_mem.go)
abstract class OnionHold {
  /// the key in hex, or '' for none yet; false when it is no key
  bool put(String hex);

  /// the key held now, '' with none
  String take();
}

typedef _OnionInC = Int32 Function(Pointer<Utf8>);
typedef _OnionIn = int Function(Pointer<Utf8>);
typedef _OnionOutC = Pointer<Utf8> Function();

/// the engine's hold on the key, over ffi
class EngineOnionHold implements OnionHold {
  EngineOnionHold([DynamicLibrary? lib]) : _lib = lib ?? haloLibrary();
  final DynamicLibrary _lib;
  late final _in = _lib.lookupFunction<_OnionInC, _OnionIn>('HaloOnionKeyIn');
  late final _out = _lib.lookupFunction<_OnionOutC, _OnionOutC>('HaloOnionKeyOut');

  @override
  bool put(String hex) {
    final h = hex.toNativeUtf8();
    try {
      return _in(h) == 1;
    } finally {
      h.cast<Uint8>().asTypedList(hex.length).fillRange(0, hex.length, 0);
      malloc.free(h);
    }
  }

  @override
  String take() => engineTakeSecret(_out());
}

/// the secure store as the seal reads it
abstract class OnionStore {
  Future<String?> read();
  Future<void> write(String hex);
  Future<void> delete();
}

class _SecureOnionStore implements OnionStore {
  const _SecureOnionStore();
  @override
  Future<String?> read() =>
      keyStoreCall(() => secureStore.read(key: kOnionKeyStore));
  @override
  Future<void> write(String hex) =>
      keyStoreCall(() => secureStore.write(key: kOnionKeyStore, value: hex));
  @override
  Future<void> delete() =>
      keyStoreCall(() => secureStore.delete(key: kOnionKeyStore));
}

/// the store the app uses; tests put their own
@visibleForTesting
OnionStore onionStore = const _SecureOnionStore();

String _hexOf(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

Uint8List _bytesOf(String h) => Uint8List.fromList([
  for (var i = 0; i + 1 < h.length; i += 2)
    int.parse(h.substring(i, i + 2), radix: 16),
]);

bool _isKey(String? h) =>
    h != null && h.length == _kKeyLen * 2 && RegExp(r'^[0-9a-f]+$').hasMatch(h);

// one hand-in at a time. the run itself is not held: the engine keeps the
// key in its memory for the process, so a start after one that made a key
// reads that same key, sealed or not yet
Future<void> _turn = Future.value();

/// the engine started by [run] on [docs] with the sealed key in its memory.
/// a store that does not answer starts nothing: a start with no key makes
/// a new one, and the onion every contact holds would be gone
Future<String> startWithSealedOnion(
  String docs,
  OnionHold hold,
  Future<String> Function(String dir) run,
) async {
  final handed = Completer<String?>();
  final before = _turn;
  _turn = handed.future.then((_) {}, onError: (_) {});
  before.whenComplete(() async {
    try {
      handed.complete(await _handIn(docs, hold));
    } catch (e, s) {
      handed.completeError(e, s);
    }
  });
  final sealed = await handed.future;
  if (sealed == null) return 'error: key store';
  final r = await run(docs);
  // one the engine made is sealed before anyone is given its address
  if (sealed.isEmpty) {
    final made = hold.take();
    if (_isKey(made) && !await _seal(made)) {
      // it stays in the engine's memory for this run, and the next start
      // seals it
      dlog('onion: a new key not sealed yet');
    }
  }
  return r;
}

// the key handed to the engine: its hex, '' when none was sealed yet, or
// null when the store did not answer or the engine refused it
Future<String?> _handIn(String docs, OnionHold hold) async {
  String? sealed;
  try {
    sealed = await onionStore.read();
  } catch (e) {
    dlog('onion: key store not read (${e.runtimeType})');
    return null;
  }
  if (sealed != null && !_isKey(sealed)) {
    dlog('onion: the sealed key is no key');
    sealed = null;
  }
  // a plain one is newer than any sealed: a restore wrote it
  final plain = File(p.join(docs, 'onion.key'));
  if (await plain.exists()) {
    final b = await plain.readAsBytes();
    if (b.length == _kKeyLen) {
      final h = _hexOf(b);
      b.fillRange(0, b.length, 0);
      if (await _seal(h)) {
        await shredFile(plain.path);
      }
      sealed = h;
    } else {
      b.fillRange(0, b.length, 0);
    }
  }
  if (!hold.put(sealed ?? '')) {
    dlog('onion: the engine refused the key');
    return null;
  }
  return sealed ?? '';
}

// [h] sealed and read back whole
Future<bool> _seal(String h) async {
  try {
    await onionStore.write(h);
    return await onionStore.read() == h;
  } catch (e) {
    dlog('onion: key not sealed (${e.runtimeType})');
    return false;
  }
}

/// the everyday onion key's bytes for a backup: the plain file while one
/// is left, else the sealed one; null with none. the caller zeroes it
Future<Uint8List?> everydayOnionKey(String docs) async {
  final plain = File(p.join(docs, 'onion.key'));
  if (await plain.exists()) return plain.readAsBytes();
  // a computer seals its own as that file
  if (onDesktop) return null;
  final h = await onionStore.read();
  return _isKey(h) ? _bytesOf(h!) : null;
}

/// the sealed key let go: a linked device's tor never has an onion
Future<void> dropSealedOnion() async {
  try {
    await onionStore.delete();
  } catch (e) {
    dlog('onion: sealed key not dropped (${e.runtimeType})');
  }
}
