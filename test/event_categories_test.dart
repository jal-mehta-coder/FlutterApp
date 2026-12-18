import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/screens/category_events_page.dart';
import 'package:my_app/widgets/event_categories.dart';

void main() {
  for (final width in [280.0, 360.0, 600.0]) {
    testWidgets('categories fit at width $width', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(width: width, child: const EventCategories()),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Parties'), findsOneWidget);
    });
  }

  testWidgets('tapping Music opens CategoryEventsPage', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EventCategories(),
        ),
      ),
    );

    await tester.tap(find.text('Music'));
    await tester.pumpAndSettle();

    expect(find.byType(CategoryEventsPage), findsOneWidget);
    expect(find.text('Music Events'), findsOneWidget);
  });
}
