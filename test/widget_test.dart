import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:baitaptongket/main.dart';

void main() {
  testWidgets('Exercise Summary Page loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the Exercise Summary Page title is displayed
    expect(find.text('Tổng Kết Bài Tập'), findsOneWidget);

    // Verify that some section headers are present
    expect(find.text('Bài Tập Cơ Bản'), findsOneWidget);
    expect(find.text('Form & Validation'), findsOneWidget);

    // Verify that at least one exercise card exists
    expect(find.text('Counter App'), findsOneWidget);
    expect(find.text('Countdown Timer'), findsOneWidget);
  });

  testWidgets('Can navigate to Counter App', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Find and tap the Counter App card
    await tester.tap(find.text('Counter App'));
    await tester.pumpAndSettle(); // Wait for navigation animation

    // Verify that we're now on the Counter App page
    expect(find.text('Counter App'), findsOneWidget);
    expect(find.text('Bạn đã nhấn nút:'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('Counter increments and decrements', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const MyApp());

    // Navigate to Counter App
    await tester.tap(find.text('Counter App'));
    await tester.pumpAndSettle();

    // Verify counter starts at 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the increment button (green +)
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify counter is now 1
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);

    // Tap the increment button again
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify counter is now 2
    expect(find.text('2'), findsOneWidget);

    // Tap the decrement button (red -)
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    // Verify counter is back to 1
    expect(find.text('1'), findsOneWidget);

    // Tap the reset button
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();

    // Verify counter is back to 0
    expect(find.text('0'), findsOneWidget);
  });
}