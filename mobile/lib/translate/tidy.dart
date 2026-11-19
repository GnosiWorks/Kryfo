// SPDX-License-Identifier: GPL-3.0-or-later
// what a model makes of a run of the same few letters can go on far past
// the run it was given (哈哈哈哈 into "hahaha" a dozen times over). a run
// in the answer keeps at most as many repeats as the longest in the source,
// and an answer far longer than its source is cut at a word.

// a run of up to this many repeats is never touched, whatever the source
const kRepeatFloor = 3;

// the longest unit a run is looked for in, in characters
const _maxUnit = 20;

// an answer may be this many characters per source character, and at
// least kLengthFloor: chinese into english takes about four
const kLengthPer = 6;
const kLengthFloor = 80;

final _digit = RegExp(r'\p{N}', unicode: true);
final _blank = RegExp(r'^\s+$');

// whether repeats of [unit] are left as they are: numbers, and spacing
bool _leave(String unit) => _digit.hasMatch(unit) || _blank.hasMatch(unit);

// the repeats of one unit starting at [i], and the unit's length, for the
// shortest unit that repeats more than [over] times. null when none does
(int, int)? _runAt(List<int> r, int i, int over) {
  for (
    var len = 1;
    len <= _maxUnit && i + len * (over + 1) <= r.length;
    len++
  ) {
    var k = 1;
    while (i + (k + 1) * len <= r.length && _same(r, i, i + k * len, len)) {
      k++;
    }
    if (k > over && !_leave(String.fromCharCodes(r, i, i + len))) {
      return (len, k);
    }
  }
  return null;
}

bool _same(List<int> r, int a, int b, int len) {
  for (var j = 0; j < len; j++) {
    if (r[a + j] != r[b + j]) return false;
  }
  return true;
}

// the most times one unit repeats in a row in [s], numbers and spacing
// aside
int longestRun(String s) {
  final r = s.runes.toList();
  var most = 1;
  for (var i = 0; i < r.length; i++) {
    final run = _runAt(r, i, most);
    if (run != null) most = run.$2;
  }
  return most;
}

// [out] with no run longer than [source]'s own, or kRepeatFloor
String collapseRepeats(String source, String out) {
  final keep = longestRun(source) < kRepeatFloor
      ? kRepeatFloor
      : longestRun(source);
  final r = out.runes.toList();
  final b = StringBuffer();
  var i = 0;
  var cut = false;
  while (i < r.length) {
    final run = _runAt(r, i, keep);
    if (run == null) {
      b.writeCharCode(r[i]);
      i++;
      continue;
    }
    final (len, k) = run;
    for (var n = 0; n < keep; n++) {
      b.write(String.fromCharCodes(r, i, i + len));
    }
    i += len * k;
    cut = true;
  }
  return cut ? b.toString() : out;
}

// [out] no longer than its share of [source], cut after a word when there
// is one in the second half
String capLength(String source, String out) {
  final cap = source.runes.length * kLengthPer < kLengthFloor
      ? kLengthFloor
      : source.runes.length * kLengthPer;
  final r = out.runes.toList();
  if (r.length <= cap) return out;
  var end = cap;
  for (var i = cap; i > cap ~/ 2; i--) {
    if (r[i] == 0x20 || r[i] == 0x0a) {
      end = i;
      break;
    }
  }
  return '${String.fromCharCodes(r, 0, end).trimRight()}…';
}

// a model's answer to [source], runaway repeats and length taken out
String tidyAnswer(String source, String out) =>
    capLength(source, collapseRepeats(source, out));
