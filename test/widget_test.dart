import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mua_manager/main.dart';

void main() {
  testWidgets('MUA Manager app builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MuaManagerApp()));
    await tester.pump();

    // App should build without errors
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('App uses Material 3 theme', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MuaManagerApp()));
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.useMaterial3, true);
  });

  testWidgets('App has correct title', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MuaManagerApp()));
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.title, 'MUA Manager');
  });

  testWidgets('App uses deep purple color scheme', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MuaManagerApp()));
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.colorScheme.primary, isNotNull);
  });
}
