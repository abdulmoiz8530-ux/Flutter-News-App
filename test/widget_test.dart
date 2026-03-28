import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/main.dart';

void main() {
  testWidgets('News App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(NewsApp());

    // Verify that the app title is present.
    // We use find.byWidgetPredicate or look for text in the AppBar.
    expect(find.text('News App'), findsAtLeast(1));

    // Verify that the loading indicator is shown initially
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
