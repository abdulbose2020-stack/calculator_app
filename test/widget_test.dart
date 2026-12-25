import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculator_app/main.dart';

void main() {
  Future<void> pumpCalculator(WidgetTester tester) async {
    await tester.view.setPhysicalSize(const Size(400, 900));
    await tester.view.setDevicePixelRatio(1);
    await tester.pumpWidget(const MyApp());
  }

  Future<void> tapKey(WidgetTester tester, String key) async {
    await tester.tap(find.widgetWithText(ElevatedButton, key));
    await tester.pump();
  }

  tearDown(() {
    // Each test gets a fresh tester view; reset the custom viewport explicitly.
  });

  testWidgets('starts at zero and enters multi-digit numbers', (tester) async {
    await pumpCalculator(tester);

    expect(find.text('0'), findsOneWidget);
    await tapKey(tester, '4');
    await tapKey(tester, '2');

    expect(find.text('42'), findsOneWidget);
  });

  testWidgets('adds two numbers and displays the result', (tester) async {
    await pumpCalculator(tester);

    await tapKey(tester, '8');
    await tapKey(tester, '+');
    await tapKey(tester, '5');
    await tapKey(tester, '=');

    expect(find.text('13'), findsOneWidget);
  });

  testWidgets('supports subtraction, multiplication and division', (tester) async {
    await pumpCalculator(tester);

    await tapKey(tester, '9');
    await tapKey(tester, '-');
    await tapKey(tester, '4');
    await tapKey(tester, '=');
    expect(find.text('5'), findsOneWidget);

    await tapKey(tester, '3');
    await tapKey(tester, '*');
    await tapKey(tester, '4');
    await tapKey(tester, '=');
    expect(find.text('12'), findsOneWidget);

    await tapKey(tester, '8');
    await tapKey(tester, '/');
    await tapKey(tester, '2');
    await tapKey(tester, '=');
    expect(find.text('4'), findsOneWidget);
  });

  testWidgets('prevents duplicate decimal points in the current number', (tester) async {
    await pumpCalculator(tester);

    await tapKey(tester, '1');
    await tapKey(tester, '.');
    await tapKey(tester, '5');
    await tapKey(tester, '.');

    expect(find.text('1.5'), findsOneWidget);
  });

  testWidgets('backspace removes the last entered character', (tester) async {
    await pumpCalculator(tester);

    await tapKey(tester, '1');
    await tapKey(tester, '2');
    await tapKey(tester, '3');
    await tapKey(tester, '⌫');

    expect(find.text('12'), findsOneWidget);
  });

  testWidgets('clear resets the display to zero', (tester) async {
    await pumpCalculator(tester);

    await tapKey(tester, '7');
    await tapKey(tester, 'C');

    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('division by zero displays an error', (tester) async {
    await pumpCalculator(tester);

    await tapKey(tester, '8');
    await tapKey(tester, '/');
    await tapKey(tester, '0');
    await tapKey(tester, '=');

    expect(find.text('Error'), findsOneWidget);
  });

  testWidgets('entering a number after a result starts a new calculation', (tester) async {
    await pumpCalculator(tester);

    await tapKey(tester, '2');
    await tapKey(tester, '+');
    await tapKey(tester, '3');
    await tapKey(tester, '=');
    expect(find.text('5'), findsOneWidget);

    await tapKey(tester, '7');
    expect(find.text('7'), findsOneWidget);
  });
}
