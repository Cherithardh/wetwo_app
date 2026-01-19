import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wetwo_app/Screens/home%20screen%20flow/home_screen.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
