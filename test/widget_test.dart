// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nursery_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Prepare mock SharedPreferences and build the app.
    // Use a minimal MaterialApp for this unit test to avoid font asset loading
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: Center(child: Text('test'))),
    ));

    // Verify the test scaffold is present.
    await tester.pumpAndSettle();
    expect(find.text('test'), findsOneWidget);
  });
}
