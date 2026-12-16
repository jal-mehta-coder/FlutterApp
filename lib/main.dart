import 'package:flutter/material.dart';

import 'widgets/stat_card.dart';
import 'widgets/search_bar.dart';
import 'widgets/home_header.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF100E20),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              children: [
                const HomeHeader(),

                const SizedBox(height: 12),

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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
