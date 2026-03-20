// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_2/main.dart';

void main() {
  testWidgets('Animation showcase renders both assignment widgets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AnimationShowcaseApp());

    expect(find.text('Explicit & Implicit Animations'), findsOneWidget);
    expect(
      find.text('1) Explicit Animation (AnimationController)'),
      findsOneWidget,
    );
    expect(
      find.text('2) Implicit Animation (AnimatedContainer)'),
      findsOneWidget,
    );
    expect(find.text('Toggle Fade'), findsOneWidget);
    expect(find.text('Animate Container'), findsOneWidget);
    expect(find.byType(FlutterLogo), findsNWidgets(2));
  });
}
