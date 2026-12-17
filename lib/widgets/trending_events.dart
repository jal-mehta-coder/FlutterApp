import 'package:flutter/material.dart';
import 'event_card.dart';

class TrendingEvents extends StatelessWidget {
  const TrendingEvents({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trending Events',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 18),

          SizedBox(
            height: 350,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                EventCard(imagePath: 'assets/images/event1.jpg'),
                EventCard(imagePath: 'assets/images/event2.jpg'),
                EventCard(imagePath: 'assets/images/event3.jpg'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
