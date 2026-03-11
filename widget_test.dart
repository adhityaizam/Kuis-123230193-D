import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_d/main.dart';

void main() {
  testWidgets('Login', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    expect(find.text('Login Page'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}