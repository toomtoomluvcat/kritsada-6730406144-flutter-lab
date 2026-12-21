// Smoke test for the Custom Font app (Lab 3, Problem 2).
// Uses the custom font app because it needs no network images.
// Run with: flutter test

import 'package:flutter_test/flutter_test.dart';

import 'package:lab_3/main_custom_font.dart';

void main() {
  testWidgets('CustomFontApp shows my Thai name', (WidgetTester tester) async {
    await tester.pumpWidget(const CustomFontApp());

    expect(find.text('กฤษฎา แบบทอง'), findsOneWidget);
    expect(find.text('Custom Font'), findsOneWidget);
  });
}
