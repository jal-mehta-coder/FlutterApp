import 'package:flutter/material.dart';

import 'category_card.dart';

class EventCategories extends StatelessWidget {
  const EventCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Explore Categories',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 16),

          LayoutBuilder(
            builder: (context, constraints) {
              final columns = ((constraints.maxWidth + 8) / 72).floor().clamp(
                1,
                4,
              );
              final labelHeight =
                  MediaQuery.textScalerOf(context).scale(12) * 1.4;
              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 8,
                mainAxisSpacing: 12,
                mainAxisExtent: 55 + 6 + labelHeight + 12,
                children: const [
                  CategoryCard(
                    icon: Icons.music_note,
                    label: 'Music',
                    color: Color(0xFFE5D5FF),
                  ),
                  CategoryCard(
                    icon: Icons.mic,
                    label: 'Comedy',
                    color: Color(0xFFFFE4A3),
                  ),
                  CategoryCard(
                    icon: Icons.sports_soccer,
                    label: 'Sports',
                    color: Color(0xFFC9E9D5),
                  ),
                  CategoryCard(
                    icon: Icons.palette,
                    label: 'Art',
                    color: Color(0xFFFFD5E0),
                  ),
                  CategoryCard(
                    icon: Icons.restaurant,
                    label: 'Food',
                    color: Color(0xFFFFDCC0),
                  ),
                  CategoryCard(
                    icon: Icons.computer,
                    label: 'Tech',
                    color: Color(0xFFCFDFFF),
                  ),
                  CategoryCard(
                    icon: Icons.celebration,
                    label: 'Parties',
                    color: Color(0xFFE7D0F4),
                  ),
                  CategoryCard(
                    icon: Icons.grid_view,
                    label: 'More',
                    color: Color(0xFFE9E9E9),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
