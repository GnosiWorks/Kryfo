// SPDX-License-Identifier: GPL-3.0-or-later
// a closure handed to another isolate takes its maker's whole scope along.
// one written in an instance member can take `this` (a state, a notifier,
// a port) as soon as anything in that member reads a field, and the send
// fails. so such a closure is only ever written in a top-level function or
// a static member. a plain scan of the source, no analyzer
import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';

// what hands a closure to another isolate, directly or by passing it on
const _entries = [
  'Isolate.run',
  'Isolate.spawn',
  'compute',
  'runIsolated',
  'runSealed',
  'runSealedFor',
  'offThread',
  'inIsolateAtMost',
  '_offUi',
  '_bytesTwo',
  '_twoIsolated',
];

final _call = RegExp(
  r'(?<![\w.$])(' +
      _entries.map(RegExp.escape).join('|') +
      r')\s*(<[^()]*>)?\s*\(',
);

// [src] with comments and string bodies blanked, offsets and lines kept
String codeOnly(String src) {
  final out = StringBuffer();
  var i = 0;
  final n = src.length;

  void blank(int to) {
    for (; i < to && i < n; i++) {
      out.write(src[i] == '\n' ? '\n' : ' ');
    }
  }

  late void Function(int depthStop) code;

  void string() {
    var raw = false;
    if (src[i] == 'r') {
      raw = true;
      out.write(' ');
      i++;
    }
    final q = src[i];
    final triple = src.startsWith('$q$q$q', i);
    final end = triple ? '$q$q$q' : q;
    out.write(q);
    if (triple) out.write('$q$q');
    i += end.length;
    while (i < n) {
      if (src.startsWith(end, i)) {
        out.write(end);
        i += end.length;
        return;
      }
      final c = src[i];
      if (!raw && c == r'\') {
        blank(i + 2);
        continue;
      }
      if (!raw && c == r'$' && i + 1 < n && src[i + 1] == '{') {
        blank(i + 2);
        code(1);
        continue;
      }
      blank(i + 1);
    }
  }

  // code until the brace that closes [depthStop] levels in; 0 runs to the end
  code = (int depthStop) {
    var depth = depthStop;
    while (i < n) {
      final c = src[i];
      if (src.startsWith('//', i)) {
        final e = src.indexOf('\n', i);
        blank(e < 0 ? n : e);
        continue;
      }
      if (src.startsWith('/*', i)) {
        var d = 0;
        while (i < n) {
          if (src.startsWith('/*', i)) {
            d++;
            blank(i + 2);
          } else if (src.startsWith('*/', i)) {
            d--;
            blank(i + 2);
            if (d == 0) break;
          } else {
            blank(i + 1);
          }
        }
        continue;
      }
      final rawStart =
          c == 'r' &&
          i + 1 < n &&
          (src[i + 1] == "'" || src[i + 1] == '"') &&
          (i == 0 || !RegExp(r'[\w$]').hasMatch(src[i - 1]));
      if (c == "'" || c == '"' || rawStart) {
        string();
        continue;
      }
      if (depthStop > 0) {
        if (c == '{') depth++;
        if (c == '}') {
          depth--;
          if (depth == 0) {
            blank(i + 1);
            return;
          }
        }
        blank(i + 1);
        continue;
      }
      out.write(c);
      i++;
    }
  };

  code(0);
  return out.toString();
}

class _Open {
  _Open(this.char, this.at, this.segment);
  final String char;
  final int at;
  // where the declaration this bracket belongs to starts
  final int segment;
}

/// closures written in instance members and handed to an isolate entry:
/// "line: entry", one per closure
List<String> isolateClosuresInInstanceMembers(String src) {
  final code = codeOnly(src);
  final calls = <int, String>{
    for (final m in _call.allMatches(code)) m.end - 1: m.group(1)!,
  };
  final found = <String>[];
  final stack = <_Open>[];
  final segment = <int>[0];
  for (var i = 0; i < code.length; i++) {
    final c = code[i];
    final entry = calls[i];
    if (entry != null) {
      final args = _argsAt(code, i);
      if (args.any(_isClosure) && !_staticOrTopLevel(code, stack, segment, i)) {
        found.add('${_lineOf(code, i)}: $entry');
      }
    }
    if (c == '{' || c == '(' || c == '[') {
      stack.add(_Open(c, i, segment.last));
      segment.add(i + 1);
    } else if (c == '}' || c == ')' || c == ']') {
      if (stack.isNotEmpty) stack.removeLast();
      if (segment.length > 1) segment.removeLast();
      if (c == '}') segment[segment.length - 1] = i + 1;
    } else if (c == ';') {
      segment[segment.length - 1] = i + 1;
    }
  }
  return found;
}

bool _staticOrTopLevel(
  String code,
  List<_Open> stack,
  List<int> segment,
  int at,
) {
  final body = stack.lastIndexWhere(
    (o) =>
        o.char == '{' &&
        RegExp(
          r'\b(class|mixin|extension|enum)\b',
        ).hasMatch(code.substring(o.segment, o.at)),
  );
  if (body < 0) return true;
  final String head;
  if (body + 1 < stack.length) {
    final m = stack[body + 1];
    head = code.substring(m.segment, m.at);
  } else {
    // an arrow member: its head runs up to the call
    head = code.substring(segment[body + 1], at);
  }
  return RegExp(r'\bstatic\b').hasMatch(head);
}

// the arguments of the call whose '(' is at [open], split at its commas
List<String> _argsAt(String code, int open) {
  final args = <String>[];
  var depth = 0, from = open + 1;
  for (var i = open; i < code.length; i++) {
    final c = code[i];
    if (c == '(' || c == '[' || c == '{') {
      depth++;
    } else if (c == ')' || c == ']' || c == '}') {
      depth--;
      if (depth == 0) {
        args.add(code.substring(from, i));
        return args;
      }
    } else if (c == ',' && depth == 1) {
      args.add(code.substring(from, i));
      from = i + 1;
    }
  }
  return args;
}

// a function literal: (params) => or (params) {, maybe async
bool _isClosure(String arg) {
  final a = arg.trimLeft();
  if (!a.startsWith('(')) return false;
  var depth = 0;
  for (var i = 0; i < a.length; i++) {
    if (a[i] == '(') depth++;
    if (a[i] == ')') {
      depth--;
      if (depth == 0) {
        final rest = a.substring(i + 1).trimLeft();
        return RegExp(r'^(async\*?\s*|sync\*\s*)?(=>|\{)').hasMatch(rest);
      }
    }
  }
  return false;
}

int _lineOf(String code, int at) =>
    '\n'.allMatches(code.substring(0, at)).length + 1;

// what the rule keeps out: a member whose other closure reads a field
class _Holder {
  final port = ReceivePort();
  int n = 1;

  Future<int> inMember(int x) {
    final read = () => n;
    read();
    return Isolate.run(() => x + 1);
  }

  Future<int> throughStatic(int x) {
    final read = () => n;
    read();
    return _plusOne(x);
  }

  static Future<int> _plusOne(int x) => Isolate.run(() => x + 1);
}

void main() {
  test(
    'a closure beside one that reads a field takes the holder along',
    () async {
      final h = _Holder();
      addTearDown(h.port.close);
      await expectLater(h.inMember(1), throwsArgumentError);
      expect(await h.throughStatic(1), 2);
    },
  );

  group('the scan', () {
    test('a closure in an instance member is found', () {
      const src = '''
class A {
  final p = 1;
  Future<int> f(int x) => Isolate.run(() => x + 1);
  Future<int> g(int x, {int y = 0}) async {
    return await Isolate.run(() {
      return x;
    });
  }
  Future<int> h(String s) => compute((v) => v.length, s);
}
''';
      expect(isolateClosuresInInstanceMembers(src), [
        '3: Isolate.run',
        '5: Isolate.run',
        '9: compute',
      ]);
    });

    test('top level, static and tear-offs pass', () {
      const src = r'''
Future<int> f(int x) => Isolate.run(() => x + 1);
class A {
  static Future<int> g(int x) => Isolate.run(() => x);
  static Future<int> h(int x) async {
    final s = '${x}}{';
    return Isolate.run(() => x);
  }
  Future<int> i(String s) => compute(_len, s);
  Future<int> j(int x) => Isolate.run(_one);
  Future<int> k(int x) => _k(x);
  static Future<int> _k(int x) => Isolate.run(() => x);
}
''';
      expect(isolateClosuresInInstanceMembers(src), isEmpty);
    });

    test('strings and comments are not code', () {
      const src = """
class A {
  // Isolate.run(() => this)
  /* Isolate.run(() => this) /* nested */ */
  String a() => 'Isolate.run(() => x)';
  String b() => r'Isolate.run(() => x)';
  String c() => '''Isolate.run(() {
  })''';
  String d() => "{{{";
}
""";
      expect(isolateClosuresInInstanceMembers(src), isEmpty);
    });

    test('a member after a member with braces in a string is still seen', () {
      const src = r"""
class A {
  String a() => '}}';
  Future<int> b(int x) => Isolate.run(() => x);
}
""";
      expect(isolateClosuresInInstanceMembers(src), ['3: Isolate.run']);
    });
  });

  test('no closure handed to an isolate is written in an instance member', () {
    final hits = <String>[];
    var seen = 0;
    final names = RegExp(_entries.map(RegExp.escape).join('|'));
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final src = f.readAsStringSync();
      if (!names.hasMatch(src)) continue;
      seen += _call.allMatches(codeOnly(src)).length;
      for (final h in isolateClosuresInInstanceMembers(src)) {
        hits.add('${f.path}:$h');
      }
    }
    // the scan has to see the calls, or it passes on nothing
    expect(seen, greaterThan(60));
    expect(
      hits,
      isEmpty,
      reason:
          'write the closure in a top-level function or a static member '
          'that takes only sendable values',
    );
  });
}
