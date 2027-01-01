import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghost_mark/features/preview/presentation/navigable_markdown.dart';

Widget _app(Widget child) => MaterialApp(
      home: Scaffold(body: SizedBox(height: 240, child: child)),
    );

Iterable<TextSpan> _textSpans(InlineSpan span) sync* {
  if (span is! TextSpan) return;
  yield span;
  for (final child in span.children ?? const <InlineSpan>[]) {
    yield* _textSpans(child);
  }
}

void main() {
  testWidgets('remote images require a tap by default', (tester) async {
    final launched = <Uri>[];
    await tester.pumpWidget(
      _app(NavigableMarkdown(
        data: '![Chart](https://example.invalid/chart.png)\n\n'
            '![](http://example.invalid/photo.png)',
        launchExternalLink: (uri) async {
          launched.add(uri);
          return true;
        },
      )),
    );

    expect(find.byType(Image), findsNothing);
    expect(launched, isEmpty);
    await tester.tap(find.text('Open image · Chart'));
    await tester.pump();
    expect(launched, [Uri.parse('https://example.invalid/chart.png')]);
    expect(find.text('Open image'), findsOneWidget);
  });

  testWidgets('unsupported image schemes cannot launch a browser',
      (tester) async {
    await tester.pumpWidget(
      _app(const NavigableMarkdown(data: '![Unsafe](javascript:alert(1))')),
    );
    expect(find.byType(TextButton), findsNothing);
    expect(find.text('Unsafe'), findsOneWidget);
  });

  testWidgets('image preference updates the same preview in place',
      (tester) async {
    const data = '# Heading\n\n![Chart](https://example.invalid/chart.png)';
    for (final enabled in [false, true, false]) {
      await tester.pumpWidget(
        _app(NavigableMarkdown(data: data, loadRemoteImages: enabled)),
      );
      await tester.pumpAndSettle();
      expect(find.text('Heading'), findsOneWidget);
      if (enabled) {
        expect(tester.widget<Image>(find.byType(Image)).image,
            isA<NetworkImage>());
      } else {
        expect(find.byType(Image), findsNothing);
        expect(find.text('Open image · Chart'), findsOneWidget);
      }
    }
  });

  testWidgets('embedded images still render with remote loading disabled', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(const NavigableMarkdown(
        data: '![Pixel](data:image/png;base64,'
            'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8'
            '/x8AAwMCAO+jRZkAAAAASUVORK5CYII=)',
      )),
    );
    expect(tester.widget<Image>(find.byType(Image)).image, isA<MemoryImage>());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('malformed local image paths do not break preview',
      (tester) async {
    await tester.pumpWidget(
      _app(const NavigableMarkdown(data: '![Bad path](file:///a%2Fb.png)')),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Bad path'), findsOneWidget);
  });

  testWidgets('preview is selectable', (tester) async {
    await tester.pumpWidget(_app(const NavigableMarkdown(data: '# Select me')));

    expect(find.byType(SelectionArea), findsOneWidget);
    expect(find.text('Select me'), findsOneWidget);
  });

  testWidgets('preserves inline formatting inside headings', (tester) async {
    await tester.pumpWidget(
      _app(const NavigableMarkdown(data: '# Heading with **bold** text')),
    );

    final spans = tester.widgetList<Text>(find.byType(Text)).expand(
          (widget) => widget.textSpan == null
              ? const <TextSpan>[]
              : _textSpans(widget.textSpan!),
        );

    expect(
      spans.any(
        (span) =>
            span.text == 'bold' && span.style?.fontWeight == FontWeight.bold,
      ),
      isTrue,
    );
  });

  testWidgets('launches a safe external web link', (tester) async {
    Uri? launched;
    await tester.pumpWidget(
      _app(
        NavigableMarkdown(
          data: '[Website](https://example.com/docs)',
          launchExternalLink: (uri) async {
            launched = uri;
            return true;
          },
        ),
      ),
    );

    await tester.tap(find.text('Website'));
    await tester.pump();

    expect(launched, Uri.parse('https://example.com/docs'));
  });

  testWidgets('rejects unsupported link schemes', (tester) async {
    var launchCalls = 0;
    await tester.pumpWidget(
      _app(
        NavigableMarkdown(
          data: '[Unsafe](javascript:alert(1))',
          launchExternalLink: (uri) async {
            launchCalls++;
            return true;
          },
        ),
      ),
    );

    await tester.tap(find.text('Unsafe'));
    await tester.pump();

    expect(launchCalls, 0);
    expect(find.text('Only web links are supported.'), findsOneWidget);
  });

  testWidgets('scrolls to an internal heading anchor', (tester) async {
    final controller = ScrollController();
    final filler = List.generate(
      30,
      (index) => 'Paragraph $index',
    ).join('\n\n');
    await tester.pumpWidget(
      _app(
        NavigableMarkdown(
          controller: controller,
          data: '[Jump](#destination)\n\n$filler\n\n# Destination',
        ),
      ),
    );

    expect(controller.offset, 0);
    await tester.tap(find.text('Jump'));
    await tester.pumpAndSettle();

    expect(controller.offset, greaterThan(0));
  });

  testWidgets('supports duplicate heading IDs', (tester) async {
    final controller = ScrollController();
    final filler = List.generate(25, (index) => 'Line $index').join('\n\n');
    await tester.pumpWidget(
      _app(
        NavigableMarkdown(
          controller: controller,
          data: '[Second](#section-2)\n\n# Section\n\n$filler\n\n# Section',
        ),
      ),
    );

    await tester.tap(find.text('Second'));
    await tester.pumpAndSettle();

    expect(controller.offset, greaterThan(0));
  });
}
