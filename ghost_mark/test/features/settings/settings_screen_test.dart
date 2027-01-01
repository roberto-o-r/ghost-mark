import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghost_mark/features/editor/application/document_notifier.dart';
import 'package:ghost_mark/features/settings/remote_images.dart';
import 'package:ghost_mark/features/settings/settings_screen.dart';
import 'package:ghost_mark/main.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const draft = '![Chart](https://example.invalid/chart.png)';
  final networkImage = find.byWidgetPredicate(
    (widget) => widget is Image && widget.image is NetworkImage,
  );

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> openSettings(WidgetTester tester) async {
    await tap(tester, find.byTooltip('More options'));
    await tap(tester, find.text('Settings'));
  }

  Future<void> restart(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(const ProviderScope(child: MainApp()));
    await tester.pumpAndSettle();
  }

  testWidgets('settings work from both tabs and persist across restarts', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      documentPrefsKey: jsonEncode({'content': draft}),
    });
    await restart(tester);
    await openSettings(tester);
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isFalse);
    await tap(tester, find.byTooltip('Back'));
    await tap(tester, find.text('View'));
    expect(networkImage, findsNothing);
    expect(find.text('Open image · Chart'), findsOneWidget);

    await openSettings(tester);
    await tap(tester, find.byType(Switch));
    await tap(tester, find.byTooltip('Back'));
    expect(networkImage, findsOneWidget);

    await restart(tester);
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text,
        draft);
    await tap(tester, find.text('View'));
    expect(networkImage, findsOneWidget);
    await openSettings(tester);
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isTrue);
    await tap(tester, find.byType(Switch));
    await tap(tester, find.byTooltip('Back'));
    expect(networkImage, findsNothing);
    await restart(tester);
    await tap(tester, find.text('View'));
    expect(networkImage, findsNothing);
    expect(find.text('Open image · Chart'), findsOneWidget);
  });

  testWidgets('settings fit a narrow phone with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: const SettingsScreen(),
      ),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tap(tester, find.byType(Switch));
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isTrue);
  });

  test('fresh installations default to disabled', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(await container.read(remoteImagesProvider.future), isFalse);
  });
}
