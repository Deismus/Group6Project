import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_buddy_finder/pages/login.dart';

void main() {
  testWidgets('Criterion 4: login page shows a "Forgot password?" link',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Forgot password?'), findsOneWidget);
  });

  testWidgets('Criterion 4: tapping the link shows reset instructions',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Reset your password'), findsOneWidget);
  });
}
