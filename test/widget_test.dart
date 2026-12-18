import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:my_app/screens/home_page.dart';
import 'package:my_app/services/event_service.dart';

void main() {
  testWidgets('HomePage displays Music Events from EventService', (
    WidgetTester tester,
  ) async {
    final mockClient = MockClient((request) async {
      expect(request.url.path, '/events');
      expect(request.url.queryParameters['category'], 'Music');
      return http.Response(
        jsonEncode([
          {
            'id': 1,
            'name': 'Mumbai Music Festival',
            'category': 'Music',
            'city': 'Mumbai',
            'price': 999,
            'image_url': '',
            'short_description': 'Live music evening.',
            'description': 'Full description',
            'date': '2027-01-15',
            'time': '18:00:00',
            'venue': 'Bandra, Mumbai',
          },
        ]),
        200,
      );
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          backgroundColor: const Color(0xFF100E20),
          body: HomePage(
            eventService: EventService(
              client: mockClient,
              baseUrl: 'http://localhost:8000',
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Explore Categories'), findsOneWidget);
    expect(find.text('Music Events'), findsOneWidget);
    expect(find.text('Mumbai Music Festival'), findsOneWidget);
    expect(find.text('Trending Events'), findsOneWidget);
  });
}
