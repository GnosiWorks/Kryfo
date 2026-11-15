// SPDX-License-Identifier: GPL-3.0-or-later
// board 03 in a bubble: styles, a spoiler under dots that a tap opens, a
// code block whose Copy says Copied for 1.6 s, a quote, a list, and a link
// whose words hide its address asking first with the address shown
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kryfo/format/format_spans.dart';
import 'package:kryfo/format/formatted_text.dart';
import 'package:kryfo/format/link_sheet.dart';
import 'package:kryfo/l10n/l10n.dart';
import 'package:kryfo/lock_guard.dart';
import 'package:kryfo/open_outside.dart';
import 'package:kryfo/theme.dart';

Widget _app(Widget child, {bool still = false}) => MaterialApp(
  theme: buildHaloTheme(),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Builder(
    builder: (c) => MediaQuery(
      data: MediaQuery.of(c).copyWith(disableAnimations: still),
      child: Scaffold(
        body: Center(child: SizedBox(width: 300, child: child)),
      ),
    ),
  ),
);

Widget _text(String text, List<FormatSpan> spans) => FormattedText(
  text: text,
  spans: spans,
  style: const TextStyle(fontSize: 15, color: Colors.white),
  onAmber: false,
  linkColor: Colors.orange,
  revealKey: 'k',
);

TextSpan? _spanOf(WidgetTester t, String words) {
  for (final rt in t.widgetList<RichText>(find.byType(RichText))) {
    TextSpan? hit;
    rt.text.visitChildren((s) {
      if (s is TextSpan && s.text == words) hit = s;
      return hit == null;
    });
    if (hit != null) return hit;
  }
  return null;
}

void main() {
  final copied = <String>[];
  setUp(() {
    linkGuardForTest = LockGuard(isLocked: () => false);
    setL10nLocale(const Locale('en'));
    closeAllSpoilers();
    copied.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        });
  });

  testWidgets('bold, italic, underline, strike and code', (t) async {
    await t.pumpWidget(
      _app(
        _text('a b c d e', const [
          FormatSpan(Fmt.bold, 0, 1),
          FormatSpan(Fmt.italic, 2, 3),
          FormatSpan(Fmt.underline, 4, 5),
          FormatSpan(Fmt.strike, 6, 7),
          FormatSpan(Fmt.code, 8, 9),
        ]),
      ),
    );
    expect(_spanOf(t, 'a')!.style!.fontWeight, FontWeight.w700);
    expect(_spanOf(t, 'b')!.style!.fontStyle, FontStyle.italic);
    expect(_spanOf(t, 'c')!.style!.decoration, TextDecoration.underline);
    expect(_spanOf(t, 'd')!.style!.decoration, TextDecoration.lineThrough);
    expect(_spanOf(t, 'e')!.style!.fontFamily, HaloType.monoFamily);
    expect(_spanOf(t, 'e')!.style!.backgroundColor, isNotNull);
  });

  testWidgets('a spoiler hides its words until tapped', (t) async {
    await t.pumpWidget(
      _app(_text('the surprise', const [FormatSpan(Fmt.spoiler, 4, 12)])),
    );
    final hidden = _spanOf(t, 'surprise')!;
    expect(hidden.style!.color!.a, 0);
    expect(hidden.semanticsLabel, 'Hidden words, tap to show');
    expect(find.byType(CustomPaint), findsWidgets);
    (hidden.recognizer! as dynamic).onTapUp(
      TapUpDetails(kind: PointerDeviceKind.touch, localPosition: Offset.zero),
    );
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    final open = _spanOf(t, 'surprise')!;
    expect(open.style!.color!.a, greaterThan(0.9));
    expect(open.semanticsLabel, isNull);
  });

  testWidgets('a code block copies and says so for 1.6 s', (t) async {
    await t.pumpWidget(
      _app(_text('wifi\npass 4471', const [FormatSpan(Fmt.codeBlock, 5, 14)])),
    );
    expect(find.text('Code'), findsOneWidget);
    expect(find.text('pass 4471'), findsOneWidget);
    await t.tap(find.bySemanticsLabel('Copy code'));
    await t.pump();
    expect(copied, ['pass 4471']);
    expect(find.text('Copied'), findsOneWidget);
    await t.pump(const Duration(milliseconds: 1700));
    await t.pumpAndSettle();
    expect(find.text('Copied'), findsNothing);
    expect(find.text('Copy'), findsOneWidget);
  });

  testWidgets('a quote and a list are blocks of their own', (t) async {
    await t.pumpWidget(
      _app(
        _text('said\n${kListMark}tripod', const [
          FormatSpan(Fmt.quote, 0, 4),
          FormatSpan(Fmt.list, 5, 13),
        ]),
      ),
    );
    expect(find.text('•'), findsOneWidget);
    final quote = t.widget<Container>(
      find
          .ancestor(of: find.text('said'), matching: find.byType(Container))
          .first,
    );
    expect(
      (quote.decoration! as BoxDecoration).border,
      isA<BorderDirectional>(),
    );
  });

  testWidgets('a link whose words hide it asks first, domain in bold', (
    t,
  ) async {
    final opened = <Uri>[];
    openOutsideForTest = (u) async {
      opened.add(u);
      return true;
    };
    addTearDown(() => openOutsideForTest = null);
    await t.pumpWidget(
      _app(
        _text('map to the spot', const [
          FormatSpan(Fmt.link, 7, 15, url: 'https://www.openstreetmap.org/x'),
        ]),
      ),
    );
    (_spanOf(t, 'the spot')!.recognizer! as TapGestureRecognizer).onTap!();
    await t.pumpAndSettle();
    expect(find.text('Open this link?'), findsOneWidget);
    final addr = t.widget<Text>(
      find.descendant(
        of: find.byType(LinkAddress),
        matching: find.byType(Text),
      ),
    );
    final host = (addr.textSpan! as TextSpan).children![1] as TextSpan;
    expect(host.text, 'www.openstreetmap.org');
    expect(host.style!.fontWeight, FontWeight.w700);
    expect(opened, isEmpty);
    await t.tap(find.text('Open'));
    await t.pumpAndSettle();
    expect(opened, [Uri.parse('https://www.openstreetmap.org/x')]);
  });

  testWidgets('a link whose words are its address opens straight', (t) async {
    final opened = <Uri>[];
    openOutsideForTest = (u) async {
      opened.add(u);
      return true;
    };
    addTearDown(() => openOutsideForTest = null);
    await t.pumpWidget(
      _app(
        _text('osm.org/x', const [
          FormatSpan(Fmt.link, 0, 9, url: 'https://osm.org/x'),
        ]),
      ),
    );
    (_spanOf(t, 'osm.org/x')!.recognizer! as TapGestureRecognizer).onTap!();
    await t.pumpAndSettle();
    expect(find.text('Open this link?'), findsNothing);
    expect(opened, [Uri.parse('https://osm.org/x')]);
  });

  test('words that are the address, with or without the scheme', () {
    expect(linkWordsAreAddress('osm.org', 'https://osm.org/'), isTrue);
    expect(linkWordsAreAddress('the spot', 'https://osm.org'), isFalse);
    expect(linkWordsAreAddress('bank.com', 'https://evil.example'), isFalse);
  });

  testWidgets('a very long one draws plain, its spoilers masked', (t) async {
    final lines = [for (var i = 0; i < 300; i++) '• line $i'];
    final text = lines.join('\n');
    final spans = [
      for (var i = 0, at = 0; i < lines.length; at += lines[i].length + 1, i++)
        FormatSpan(Fmt.list, at, at + lines[i].length),
      const FormatSpan(Fmt.spoiler, 2, 8),
    ];
    await t.pumpWidget(_app(SingleChildScrollView(child: _text(text, spans))));
    expect(find.byType(InlineFormatted), findsNothing);
    expect(find.textContaining('line 0'), findsNothing);
    expect(find.textContaining('• $kSpoilerMask'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('many spoilers draw at most kSpoilerDotsMost dots a frame', (
    t,
  ) async {
    final text = List.filled(200, 'hidden words here').join(' ');
    final spans = [
      for (var i = 0; i < 200; i++)
        FormatSpan(Fmt.spoiler, i * 18, i * 18 + 17),
    ];
    await t.pumpWidget(_app(SingleChildScrollView(child: _text(text, spans))));
    await t.pump(const Duration(milliseconds: 50));
    final painter = t
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((c) => c.foregroundPainter)
        .whereType<SpoilerDots>()
        .single;
    expect(painter.boxes.dots, greaterThan(0));
    expect(painter.boxes.dots, lessThanOrEqualTo(kSpoilerDotsMost));
    // the next frames of drift ask the paragraph for nothing new
    await t.pump(const Duration(milliseconds: 50));
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('a link over a very long text keeps Open on the sheet', (
    t,
  ) async {
    final words = List.filled(400, 'long words').join(' ');
    await t.pumpWidget(
      _app(
        _text(words, [
          FormatSpan(
            Fmt.link,
            0,
            words.length,
            url: 'https://www.openstreetmap.org/x',
          ),
        ]),
      ),
    );
    (_spanOf(t, words)!.recognizer! as TapGestureRecognizer).onTap!();
    await t.pumpAndSettle();
    // the sheet's line, beside the bubble's own words
    final lines = t
        .widgetList<Text>(find.textContaining('long words long'))
        .where((x) => x.maxLines == 3);
    expect(lines, hasLength(1));
    expect(find.text('Open'), findsOneWidget);
    expect(t.getRect(find.text('Open')).bottom, lessThanOrEqualTo(600));
    expect(t.takeException(), isNull);
  });

  testWidgets('spoilers on many lines share one budget, or draw plain', (
    t,
  ) async {
    List<FormatSpan> listWith(List<String> lines) => [
      for (
        var i = 0, at = 0;
        i < lines.length;
        at += lines[i].length + 1, i++
      ) ...[
        FormatSpan(Fmt.list, at, at + lines[i].length),
        FormatSpan(Fmt.spoiler, at + 2, at + lines[i].length),
      ],
    ];
    // six lines: dots on each, all of them within one bubble's budget
    final six = [for (var i = 0; i < 6; i++) '• ${'secret ' * 20}$i'];
    await t.pumpWidget(
      _app(SingleChildScrollView(child: _text(six.join('\n'), listWith(six)))),
    );
    await t.pump(const Duration(milliseconds: 50));
    final painters = t
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((c) => c.foregroundPainter)
        .whereType<SpoilerDots>()
        .toList();
    expect(painters, hasLength(6));
    final dots = painters.fold<int>(0, (n, p) => n + p.boxes.dots);
    expect(dots, greaterThan(0));
    expect(dots, lessThanOrEqualTo(kSpoilerDotsMost));
    // 150 lines: no dots at all, the words masked
    final many = [for (var i = 0; i < 150; i++) '• hidden $i'];
    await t.pumpWidget(
      _app(
        SingleChildScrollView(child: _text(many.join('\n'), listWith(many))),
      ),
    );
    await t.pump(const Duration(milliseconds: 50));
    expect(find.byType(InlineFormatted), findsNothing);
    expect(find.textContaining('hidden'), findsNothing);
    expect(find.textContaining(kSpoilerMask), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });
}
