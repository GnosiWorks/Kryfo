// SPDX-License-Identifier: GPL-3.0-or-later
// the first-contact proof of work, ground without waste: sha256 over the
// seed's whole blocks once, then per nonce only the last one or two blocks,
// in place, with nothing allocated. the old grind hashed the whole seed
// again for every nonce and made two strings and a list each time: about a
// million times for 20 bits, on a worker isolate, which is the hot thread a
// locked phone showed. same bytes hashed, so the same nonce comes out

import 'dart:convert';
import 'dart:typed_data';

const List<int> _k = [
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, //
  0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3,
  0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786,
  0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147,
  0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13,
  0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b,
  0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a,
  0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
  0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
];

const List<int> _h0 = [
  0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, //
  0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
];

int _rotr(int x, int n) => ((x >> n) | (x << (32 - n))) & 0xffffffff;

// one block of 64 bytes at [off] into the state [h]
void _compress(Uint32List h, Uint8List b, int off, Uint32List w) {
  for (var i = 0; i < 16; i++) {
    final j = off + i * 4;
    w[i] = (b[j] << 24) | (b[j + 1] << 16) | (b[j + 2] << 8) | b[j + 3];
  }
  for (var i = 16; i < 64; i++) {
    final x = w[i - 15], y = w[i - 2];
    final s0 = _rotr(x, 7) ^ _rotr(x, 18) ^ (x >> 3);
    final s1 = _rotr(y, 17) ^ _rotr(y, 19) ^ (y >> 10);
    w[i] = (w[i - 16] + s0 + w[i - 7] + s1) & 0xffffffff;
  }
  var a = h[0], bb = h[1], c = h[2], d = h[3];
  var e = h[4], f = h[5], g = h[6], hh = h[7];
  for (var i = 0; i < 64; i++) {
    final s1 = _rotr(e, 6) ^ _rotr(e, 11) ^ _rotr(e, 25);
    final ch = (e & f) ^ (~e & 0xffffffff & g);
    final t1 = (hh + s1 + ch + _k[i] + w[i]) & 0xffffffff;
    final s0 = _rotr(a, 2) ^ _rotr(a, 13) ^ _rotr(a, 22);
    final maj = (a & bb) ^ (a & c) ^ (bb & c);
    final t2 = (s0 + maj) & 0xffffffff;
    hh = g;
    g = f;
    f = e;
    e = (d + t1) & 0xffffffff;
    d = c;
    c = bb;
    bb = a;
    a = (t1 + t2) & 0xffffffff;
  }
  h[0] = (h[0] + a) & 0xffffffff;
  h[1] = (h[1] + bb) & 0xffffffff;
  h[2] = (h[2] + c) & 0xffffffff;
  h[3] = (h[3] + d) & 0xffffffff;
  h[4] = (h[4] + e) & 0xffffffff;
  h[5] = (h[5] + f) & 0xffffffff;
  h[6] = (h[6] + g) & 0xffffffff;
  h[7] = (h[7] + hh) & 0xffffffff;
}

// leading zero bits of the digest in [h]
int _zeros(Uint32List h) {
  var n = 0;
  for (final v in h) {
    if (v == 0) {
      n += 32;
      continue;
    }
    var x = v;
    while (x & 0x80000000 == 0) {
      n++;
      x <<= 1;
    }
    break;
  }
  return n;
}

/// the first nonce from 0 whose sha256(seed + decimal nonce) starts with
/// [bits] zero bits: what grindPow always returned
int grindPowFast(String seed, int bits) {
  final s = utf8.encode(seed);
  final full = s.length - s.length % 64;
  final mid = Uint32List.fromList(_h0);
  final w = Uint32List(64);
  for (var off = 0; off < full; off += 64) {
    _compress(mid, s, off, w);
  }
  final rest = s.length - full;
  // the tail, a nonce of up to 20 digits, 0x80 and the length: two blocks
  final tail = Uint8List(128);
  tail.setRange(0, rest, s, full);
  final h = Uint32List(8);
  final digits = Uint8List(20);
  for (var nonce = 0; ; nonce++) {
    var nd = 0;
    var v = nonce;
    do {
      digits[nd++] = 0x30 + v % 10;
      v ~/= 10;
    } while (v > 0);
    var p = rest;
    for (var i = nd - 1; i >= 0; i--) {
      tail[p++] = digits[i];
    }
    tail[p++] = 0x80;
    final blocks = p + 8 <= 64 ? 1 : 2;
    final end = blocks * 64;
    for (var i = p; i < end - 8; i++) {
      tail[i] = 0;
    }
    final bitLen = (s.length + nd) * 8;
    for (var i = 0; i < 8; i++) {
      tail[end - 1 - i] = (bitLen >> (8 * i)) & 0xff;
    }
    h.setAll(0, mid);
    _compress(h, tail, 0, w);
    if (blocks == 2) _compress(h, tail, 64, w);
    if (_zeros(h) >= bits) return nonce;
  }
}
