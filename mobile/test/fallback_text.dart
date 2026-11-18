// SPDX-License-Identifier: GPL-3.0-or-later
// text drawn with no material or DefaultTextStyle above it gets flutter's
// fallback style: red, a yellow double underline. this finds every such run
// in what is laid out now, overlays and raw routes included
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

bool isFallback(TextStyle? s) =>
    s != null &&
    ((s.decoration?.contains(TextDecoration.underline) ?? false) &&
            s.decorationStyle == TextDecorationStyle.double &&
            s.decorationColor == const Color(0xFFFFFF00) ||
        (s.debugLabel?.contains('fallback style') ?? false));

/// the words of every run of text on screen drawn in the fallback style
List<String> fallbackText() {
  final out = <String>[];
  void span(InlineSpan s, TextStyle? up) {
    final style = up?.merge(s.style) ?? s.style;
    if (s is TextSpan) {
      if (isFallback(style) && (s.text?.trim().isNotEmpty ?? false)) {
        out.add(s.text!);
      }
      for (final c in s.children ?? const <InlineSpan>[]) {
        span(c, style);
      }
    }
  }

  void walk(RenderObject r) {
    if (r is RenderParagraph) span(r.text, null);
    if (r is RenderEditable) {
      final t = r.text;
      if (t != null) span(t, null);
    }
    r.visitChildren(walk);
  }

  for (final v in TestWidgetsFlutterBinding.instance.renderViews) {
    walk(v);
  }
  return out;
}

/// fails with the words that fell back, and where
void expectHouseText(String where) =>
    expect(fallbackText(), isEmpty, reason: '$where: text with no style');
