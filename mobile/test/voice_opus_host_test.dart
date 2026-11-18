// SPDX-License-Identifier: GPL-3.0-or-later
// the engine's own encode, as the chat screens ask for it: with a stop
// that holds the screen, which no isolate can be handed
import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/voice_opus.dart';

import 'host_engine.dart';

// [secs] of a tone, 16 khz mono 16 bit, as the mic writes it
Uint8List _tone(int secs) {
  final frames = 16000 * secs;
  final b = ByteData(44 + frames * 2);
  void tag(int at, String s) {
    for (var i = 0; i < 4; i++) {
      b.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  tag(0, 'RIFF');
  b.setUint32(4, 36 + frames * 2, Endian.little);
  tag(8, 'WAVE');
  tag(12, 'fmt ');
  b.setUint32(16, 16, Endian.little);
  b.setUint16(20, 1, Endian.little);
  b.setUint16(22, 1, Endian.little);
  b.setUint32(24, 16000, Endian.little);
  b.setUint32(28, 32000, Endian.little);
  b.setUint16(32, 2, Endian.little);
  b.setUint16(34, 16, Endian.little);
  tag(36, 'data');
  b.setUint32(40, frames * 2, Endian.little);
  for (var i = 0; i < frames; i++) {
    final v = (sin(2 * pi * 440 * i / 16000) * 8000).round();
    b.setInt16(44 + i * 2, v, Endian.little);
  }
  return b.buffer.asUint8List();
}

void main() {
  final engine = loadHostEngine();
  late Directory tmp;
  setUp(() => tmp = Directory.systemTemp.createTempSync('voice_host'));
  tearDown(() => tmp.deleteSync(recursive: true));

  test(
    'a note from a chat goes as opus, its stop holding the screen',
    () async {
      if (!engine) return markTestSkipped('no host engine');
      final wav = '${tmp.path}/vn_h1.wav';
      File(wav).writeAsBytesSync(_tone(3));
      // what a screen holds: nothing an isolate can be sent
      final port = ReceivePort();
      addTearDown(port.close);
      final (path, name) = await voiceForWire(
        wav,
        opus: true,
        stop: () => port.hashCode == 0,
      );
      expect(name, 'voice.ogg');
      expect(path, '${tmp.path}/vn_h1.ogg');
      final ogg = File(path).readAsBytesSync();
      expect(String.fromCharCodes(ogg.sublist(0, 4)), 'OggS');
      expect(ogg.length, lessThan(File(wav).lengthSync() ~/ 4));
    },
  );

  test('without a stop it goes as opus too', () async {
    if (!engine) return markTestSkipped('no host engine');
    final wav = '${tmp.path}/vn_h2.wav';
    File(wav).writeAsBytesSync(_tone(2));
    final (_, name) = await voiceForWire(wav, opus: true);
    expect(name, 'voice.ogg');
  });
}
