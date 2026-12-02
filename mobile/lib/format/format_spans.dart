// SPDX-License-Identifier: GPL-3.0-or-later
// formatting as ranges over a message's plain text. the text on the wire
// stays clean, so an older kryfo shows the words with no stars or bars; the
// ranges ride beside it under 'fm' and only a kryfo that knows them draws
// them. offsets are utf-16 code units of the plain text.

/// what a range does. inline ones style words, block ones whole lines
abstract final class Fmt {
  static const bold = 'b';
  static const italic = 'i';
  static const underline = 'u';
  static const strike = 's';
  static const spoiler = 'sp';
  static const code = 'c';
  static const link = 'a';
  static const codeBlock = 'cb';
  static const quote = 'q';
  static const list = 'l';

  static const inline = {bold, italic, underline, strike, spoiler, code, link};
  static const block = {codeBlock, quote, list};
  static const all = {...inline, ...block};
}

/// the wire key
const kFormatWire = 'fm';

/// at most this many ranges in one message: more is dropped whole
const kFormatMost = 256;

/// a link's address, at most
const kFormatUrlMost = 2048;

/// what a list line starts with, in the text itself: an older kryfo shows
/// the bullet as it is
const kListMark = '• ';

class FormatSpan {
  final String type;
  final int start;
  final int end;
  // a link's address
  final String? url;
  const FormatSpan(this.type, this.start, this.end, {this.url});

  int get length => end - start;
  bool get isBlock => Fmt.block.contains(type);

  FormatSpan moved(int start, int end) =>
      FormatSpan(type, start, end, url: url);

  List<Object> toWire() => [type, start, end - start, ?url];

  @override
  bool operator ==(Object other) =>
      other is FormatSpan &&
      other.type == type &&
      other.start == start &&
      other.end == end &&
      other.url == url;

  @override
  int get hashCode => Object.hash(type, start, end, url);

  @override
  String toString() => '$type[$start,$end${url == null ? '' : ' $url'}]';
}

/// whose ranges they are: a message's uid, its chat (a peer's id, or
/// 'group:' and the group's) and who wrote it ('' for ours). a uid alone is
/// not enough: another sender can send one that is already here
typedef FormatKey = ({String uid, String chat, String from});

/// the key of a message drawn in [chat]; null without a uid
FormatKey? formatKey(String? uid, String chat, {required String from}) =>
    uid == null || uid.isEmpty ? null : (uid: uid, chat: chat, from: from);

/// the chat a row sits in, as a key names it
String formatChatOf(String peer, String? group) =>
    group == null ? peer : 'group:$group';

/// the key of a messages row (msg_uid, peer_id, group_id, direction)
FormatKey? formatKeyOfRow(Map<String, Object?> r) {
  final uid = r['msg_uid'], peer = r['peer_id'];
  if (uid is! String || uid.isEmpty || peer is! String) return null;
  return (
    uid: uid,
    chat: formatChatOf(peer, r['group_id'] as String?),
    from: r['direction'] == 'out' ? '' : peer,
  );
}

/// what stands for a spoiler's words where they cannot be drawn hidden: a
/// notification, a chat's line on home, a quote, a search hit. the same
/// length for any words, so it does not tell how long they were
const kSpoilerMask = '\u2592\u2592\u2592\u2592';

bool _lowAt(String t, int i) =>
    i > 0 &&
    i < t.length &&
    (t.codeUnitAt(i) & 0xFC00) == 0xDC00 &&
    (t.codeUnitAt(i - 1) & 0xFC00) == 0xD800;

/// [text] with each of its spoilers' words swapped for kSpoilerMask. an edge
/// inside an emoji's pair moves out, so no half of one shows
String maskSpoilers(String text, List<FormatSpan> spans) {
  final hidden = [
    for (final s in spans)
      if (s.type == Fmt.spoiler && s.start < text.length) s,
  ]..sort((a, b) => a.start.compareTo(b.start));
  if (hidden.isEmpty) return text;
  final out = StringBuffer();
  var at = 0;
  for (final s in hidden) {
    var a = s.start, b = s.end > text.length ? text.length : s.end;
    if (_lowAt(text, a)) a--;
    if (_lowAt(text, b)) b++;
    if (a < at) {
      if (b > at) at = b;
      continue;
    }
    out
      ..write(text.substring(at, a))
      ..write(kSpoilerMask);
    at = b;
  }
  out.write(text.substring(at));
  return out.toString();
}

/// an address a link may carry: http or https with a host, nothing else
String? linkUrlOk(String raw) {
  final s = raw.trim();
  if (s.isEmpty || s.length > kFormatUrlMost) return null;
  final u = Uri.tryParse(s);
  if (u == null || !(u.scheme == 'http' || u.scheme == 'https')) return null;
  if (u.host.isEmpty || !u.host.contains('.')) return null;
  return s;
}

/// what the user typed into a link field, made into an address
String? linkUrlTyped(String raw) {
  var s = raw.trim();
  if (s.isEmpty) return null;
  if (!RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*://').hasMatch(s)) s = 'https://$s';
  return linkUrlOk(s);
}

List<Object>? spansToWire(List<FormatSpan> spans) {
  if (spans.isEmpty) return null;
  return [for (final s in spans.take(kFormatMost)) s.toWire()];
}

/// the ranges a frame carried, checked against its text. anything out of
/// bounds, unknown or malformed is left out; too many and none are kept
List<FormatSpan> spansFromWire(Object? raw, String text) =>
    spansWhole(spansFromWireLen(raw, text.length), text);

/// [spans] with no edge inside an emoji's surrogate pair: an edge between
/// its halves moves out, so a range never draws half of one
List<FormatSpan> spansWhole(List<FormatSpan> spans, String text) {
  var moved = false;
  final out = [
    for (final s in spans)
      if (_lowAt(text, s.start) || _lowAt(text, s.end))
        () {
          moved = true;
          return s.moved(
            _lowAt(text, s.start) ? s.start - 1 : s.start,
            _lowAt(text, s.end) ? s.end + 1 : s.end,
          );
        }()
      else
        s,
  ];
  return moved ? normalizeSpans(out, text.length) : spans;
}

/// the same, for a text of [length] code units
List<FormatSpan> spansFromWireLen(Object? raw, int length) {
  if (raw is! List || raw.length > kFormatMost) return const [];
  final out = <FormatSpan>[];
  for (final e in raw) {
    if (e is! List || e.length < 3) continue;
    final t = e[0], s = e[1], n = e[2];
    if (t is! String || s is! int || n is! int) continue;
    if (!Fmt.all.contains(t)) continue;
    if (s < 0 || n <= 0 || s + n > length) continue;
    String? url;
    if (t == Fmt.link) {
      url = e.length > 3 && e[3] is String ? linkUrlOk(e[3] as String) : null;
      if (url == null) continue;
    }
    out.add(FormatSpan(t, s, s + n, url: url));
  }
  return normalizeSpans(out, length);
}

/// the ranges for [clean], when the frame's text was [raw] and the reader
/// took code units out of it (direction controls): each offset moves back by
/// what went before it
List<FormatSpan> spansAfterRemoval(
  List<FormatSpan> spans,
  String raw,
  String clean,
) {
  if (raw.length == clean.length || spans.isEmpty) return spans;
  // kept[i]: how many of raw's first i units are still in clean
  final kept = List<int>.filled(raw.length + 1, 0);
  var j = 0;
  for (var i = 0; i < raw.length; i++) {
    if (j < clean.length && raw.codeUnitAt(i) == clean.codeUnitAt(j)) j++;
    kept[i + 1] = j;
  }
  if (j != clean.length) return const [];
  final out = <FormatSpan>[];
  for (final s in spans) {
    if (s.end > raw.length) continue;
    final a = kept[s.start], b = kept[s.end];
    if (b > a) out.add(s.moved(a, b));
  }
  return normalizeSpans(out, clean.length);
}

/// sorted, inside the text, none empty; a block range widened to whole
/// lines; overlapping ranges of one kind joined
List<FormatSpan> normalizeSpans(List<FormatSpan> spans, int length) {
  final clipped = <FormatSpan>[];
  for (final s in spans) {
    final a = s.start.clamp(0, length), b = s.end.clamp(0, length);
    if (b > a) clipped.add(s.moved(a, b));
  }
  clipped.sort((x, y) {
    final c = x.start.compareTo(y.start);
    if (c != 0) return c;
    final d = x.type.compareTo(y.type);
    return d != 0 ? d : x.end.compareTo(y.end);
  });
  final out = <FormatSpan>[];
  for (final s in clipped) {
    // links never join: two addresses side by side stay two
    final i = s.type == Fmt.link
        ? -1
        : out.lastIndexWhere((o) => o.type == s.type && o.end >= s.start);
    if (i >= 0) {
      final o = out[i];
      if (s.end > o.end) out[i] = o.moved(o.start, s.end);
      continue;
    }
    out.add(s);
  }
  return out;
}

/// the ranges kept when the text changed from [before] to [after] in one
/// edit: what sits after the change moves with it, a range the change falls
/// inside grows or shrinks, one wholly removed goes
List<FormatSpan> spansAfterEdit(
  List<FormatSpan> spans,
  String before,
  String after,
) {
  if (spans.isEmpty || before == after) return spans;
  var p = 0;
  final most = before.length < after.length ? before.length : after.length;
  while (p < most && before.codeUnitAt(p) == after.codeUnitAt(p)) {
    p++;
  }
  var sb = before.length, sa = after.length;
  while (sb > p &&
      sa > p &&
      before.codeUnitAt(sb - 1) == after.codeUnitAt(sa - 1)) {
    sb--;
    sa--;
  }
  // [p, sb) in before became [p, sa) in after. typing at a range's end
  // does not carry it on: the style stops where it was put
  final delta = sa - sb;
  final out = <FormatSpan>[];
  for (final s in spans) {
    int a = s.start, b = s.end;
    if (b <= p) {
      // wholly before the change
    } else if (a >= sb) {
      // wholly after it: moves
      a += delta;
      b += delta;
    } else if (a >= p && b <= sb) {
      // all of it was replaced
      continue;
    } else {
      a = a < p ? a : sa;
      b = b >= sb ? b + delta : p + (b - p < sa - p ? b - p : sa - p);
    }
    if (b > a) out.add(s.moved(a, b));
  }
  return spansWhole(normalizeSpans(out, after.length), after);
}

/// the ranges for a part of the text, [from] to [to], measured from [from]
List<FormatSpan> spansWithin(List<FormatSpan> spans, int from, int to) {
  final out = <FormatSpan>[];
  for (final s in spans) {
    final a = s.start < from ? from : s.start;
    final b = s.end > to ? to : s.end;
    if (b > a) out.add(s.moved(a - from, b - from));
  }
  return out;
}

/// whole lines around [start, end): from the start of the first to the end
/// of the last, without its newline
(int, int) lineBounds(String text, int start, int end) {
  var a = start.clamp(0, text.length);
  while (a > 0 && text.codeUnitAt(a - 1) != 0x0A) {
    a--;
  }
  var b = end.clamp(a, text.length);
  if (b > a && b <= text.length && text.codeUnitAt(b - 1) == 0x0A) b--;
  while (b < text.length && text.codeUnitAt(b) != 0x0A) {
    b++;
  }
  return (a, b);
}

/// text and ranges ready to go: the edges trimmed as the send trims them,
/// list bullets kept in the words, a range on the trimmed edges cut
({String text, List<FormatSpan> spans}) spansForSend(
  String typed,
  List<FormatSpan> spans,
) {
  final text = typed.trim();
  if (text.isEmpty) return (text: text, spans: const []);
  final from = typed.indexOf(text);
  final kept = normalizeSpans(
    spansWithin(spans, from, from + text.length),
    text.length,
  );
  return (text: text, spans: kept);
}

/// block ranges widened to the whole lines they touch
List<FormatSpan> widenBlocks(List<FormatSpan> spans, String text) {
  if (!spans.any((s) => s.isBlock)) return spans;
  return normalizeSpans([
    for (final s in spans)
      if (!s.isBlock)
        s
      else
        () {
          final (a, b) = lineBounds(text, s.start, s.end);
          return s.moved(a, b);
        }(),
  ], text.length);
}
