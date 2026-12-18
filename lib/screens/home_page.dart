import 'package:flutter/material.dart';

import '../services/event_service.dart';
import '../widgets/home_header.dart';
import '../widgets/search_bar.dart';
import '../widgets/stat_card.dart';
import '../widgets/event_categories.dart';
import '../widgets/music_events.dart';
import '../widgets/trending_events.dart';

class HomePage extends StatelessWidget {
  final EventService? eventService;

  const HomePage({super.key, this.eventService});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            // Profile icon and location
            const HomeHeader(),

            const SizedBox(height: 12),

            // Search bar and city statistics
            Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CitySearchBar(),

                  SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          count: '2307',
                          label: 'Users in City',
                          color: Color(0xFFFFDD78),
                        ),
                      ),

                      SizedBox(width: 24),

                      Expanded(
                        child: StatCard(
                          count: '642',
                          label: 'Events in City',
                          color: Color(0xFFC9AFFF),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 24),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Explore categories section
            const EventCategories(),

            const SizedBox(height: 22),

            // Music events section
            MusicEvents(eventService: eventService),

            const SizedBox(height: 22),

            // Trending events section
            const TrendingEvents(),
          ],
        ),
      ),
    );
  }
}
