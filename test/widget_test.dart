import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  const String expectedGroup = 'ІПЗ-31';
  const String expectedName = 'Max';
  const String expectedTitle = '$expectedGroup: $expectedName\'s last Flutter App';
  const int counterStep = 6;

  testWidgets('Finds the correct application title text', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text(expectedTitle), findsOneWidget);
  });

  testWidgets('Finds FloatingActionButton with Icons.pets', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final fabFinder = find.byType(FloatingActionButton);
    expect(fabFinder, findsOneWidget, reason: 'FloatingActionButton should be present');

    expect(find.byIcon(Icons.pets), findsOneWidget, reason: 'FAB should have Icons.pets');
  });

  testWidgets('Counter step is correct (increments by $counterStep)', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('$counterStep'), findsNothing);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('$counterStep'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('${counterStep * 2}'), findsOneWidget);
  });
}