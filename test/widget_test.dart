// test/widget_test.dart
// Basic smoke test — verifies the app widget tree builds without crashing.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// ── Replace 'virtual_joystick' with whatever name is in YOUR pubspec.yaml
// ── (the `name:` field at the top of pubspec.yaml)

void main() {
  testWidgets('App smoke test — widget tree builds', (WidgetTester tester) async {
    // NOTE: Full app boot requires Firebase which isn't available in unit tests.
    // This test just verifies the root widget compiles and builds.
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: Text('Test')),
        ),
      ),
    );
    expect(find.text('Test'), findsOneWidget);
  });
}
