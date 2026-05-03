// test/calculator_test.dart
// LAB 2 — Test all scenarios required in Step 6 of the lab spec

import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_app/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Helper: create a testable CalculatorScreen
Widget buildApp() => const MaterialApp(home: CalculatorScreen());

void main() {
  // ─── Test 1: Basic operations ──────────────────────────────
  group('Test 1 – Basic Operations', () {
    testWidgets('5 + 3 = 8', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '5'));
      await tester.tap(find.widgetWithText(_CalcButton, '+'));
      await tester.tap(find.widgetWithText(_CalcButton, '3'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('8'), findsOneWidget);
    });

    testWidgets('9 - 4 = 5', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '9'));
      await tester.tap(find.widgetWithText(_CalcButton, '−'));
      await tester.tap(find.widgetWithText(_CalcButton, '4'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('6 × 7 = 42', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '6'));
      await tester.tap(find.widgetWithText(_CalcButton, '×'));
      await tester.tap(find.widgetWithText(_CalcButton, '7'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('42'), findsOneWidget);
    });

    testWidgets('8 ÷ 4 = 2', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '8'));
      await tester.tap(find.widgetWithText(_CalcButton, '÷'));
      await tester.tap(find.widgetWithText(_CalcButton, '4'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('2'), findsOneWidget);
    });
  });

  // ─── Test 2: Decimal operations ────────────────────────────
  group('Test 2 – Decimal Operations', () {
    testWidgets('3.5 × 2 = 7', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '3'));
      await tester.tap(find.widgetWithText(_CalcButton, '.'));
      await tester.tap(find.widgetWithText(_CalcButton, '5'));
      await tester.tap(find.widgetWithText(_CalcButton, '×'));
      await tester.tap(find.widgetWithText(_CalcButton, '2'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('7'), findsOneWidget);
    });
  });

  // ─── Test 3: Negative numbers ──────────────────────────────
  group('Test 3 – Negative Numbers', () {
    testWidgets('-5 + 3 = -2', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '5'));
      await tester.tap(find.widgetWithText(_CalcButton, '±'));
      await tester.pump();
      expect(find.text('-5'), findsOneWidget);
      await tester.tap(find.widgetWithText(_CalcButton, '+'));
      await tester.tap(find.widgetWithText(_CalcButton, '3'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('-2'), findsOneWidget);
    });
  });

  // ─── Test 4: Division by zero ──────────────────────────────
  group('Test 4 – Division by Zero', () {
    testWidgets('5 ÷ 0 shows Error', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '5'));
      await tester.tap(find.widgetWithText(_CalcButton, '÷'));
      await tester.tap(find.widgetWithText(_CalcButton, '0'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('Error'), findsOneWidget);
    });
  });

  // ─── Test 5: Clear (C) ─────────────────────────────────────
  group('Test 5 – Clear Functionality', () {
    testWidgets('C resets display to 0', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '9'));
      await tester.tap(find.widgetWithText(_CalcButton, '9'));
      await tester.pump();
      expect(find.text('99'), findsOneWidget);
      await tester.tap(find.widgetWithText(_CalcButton, 'C'));
      await tester.pump();
      expect(find.text('0'), findsOneWidget);
    });
  });

  // ─── Test 6: Clear Entry (CE) ──────────────────────────────
  group('Test 6 – CE Functionality', () {
    testWidgets('CE removes last digit', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '1'));
      await tester.tap(find.widgetWithText(_CalcButton, '2'));
      await tester.tap(find.widgetWithText(_CalcButton, '3'));
      await tester.pump();
      expect(find.text('123'), findsOneWidget);
      await tester.tap(find.widgetWithText(_CalcButton, 'CE'));
      await tester.pump();
      expect(find.text('12'), findsOneWidget);
    });

    testWidgets('CE on single digit shows 0', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '7'));
      await tester.tap(find.widgetWithText(_CalcButton, 'CE'));
      await tester.pump();
      expect(find.text('0'), findsOneWidget);
    });
  });

  // ─── Test 7: Chain operations ──────────────────────────────
  group('Test 7 – Chain Operations', () {
    // 5 + 3 × 2: pressing = after each op
    // Chain means: 5+3=8, then ×2=16
    testWidgets('5 + 3 = 8 then × 2 = 16', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '5'));
      await tester.tap(find.widgetWithText(_CalcButton, '+'));
      await tester.tap(find.widgetWithText(_CalcButton, '3'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('8'), findsOneWidget);
      // Continue with ×2
      await tester.tap(find.widgetWithText(_CalcButton, '×'));
      await tester.tap(find.widgetWithText(_CalcButton, '2'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('16'), findsOneWidget);
    });
  });

  // ─── Extra Edge Cases ──────────────────────────────────────
  group('Extra – Edge Cases', () {
    testWidgets('Consecutive operations: 2 + + 3 = 5', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '2'));
      await tester.tap(find.widgetWithText(_CalcButton, '+'));
      await tester.tap(find.widgetWithText(_CalcButton, '+'));
      await tester.tap(find.widgetWithText(_CalcButton, '3'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('Percent: 50% = 0.5', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '5'));
      await tester.tap(find.widgetWithText(_CalcButton, '0'));
      await tester.tap(find.widgetWithText(_CalcButton, '%'));
      await tester.pump();
      expect(find.text('0.5'), findsOneWidget);
    });

    testWidgets('No double decimal: 1..5 becomes 1.5', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '1'));
      await tester.tap(find.widgetWithText(_CalcButton, '.'));
      await tester.tap(find.widgetWithText(_CalcButton, '.'));
      await tester.tap(find.widgetWithText(_CalcButton, '5'));
      await tester.pump();
      expect(find.text('1.5'), findsOneWidget);
    });

    testWidgets('Equals with no operator does nothing', (tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.widgetWithText(_CalcButton, '7'));
      await tester.tap(find.widgetWithText(_CalcButton, '='));
      await tester.pump();
      expect(find.text('7'), findsOneWidget);
    });
  });
}
