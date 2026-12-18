import 'package:flutter/material.dart';

import '../screens/category_events_page.dart';
import 'category_card.dart';

class _CategoryItem {
  final IconData icon;
  final String label;
  final Color color;
  final String? filterCategory;

  const _CategoryItem({
    required this.icon,
    required this.label,
    required this.color,
    this.filterCategory,
  });
}

class EventCategories extends StatelessWidget {
  const EventCategories({super.key});

  static const List<_CategoryItem> _categories = [
    _CategoryItem(
      icon: Icons.music_note,
      label: 'Music',
      color: Color(0xFFE5D5FF),
      filterCategory: 'Music',
    ),
    _CategoryItem(
      icon: Icons.mic,
      label: 'Comedy',
      color: Color(0xFFFFE4A3),
      filterCategory: 'Comedy',
    ),
    _CategoryItem(
      icon: Icons.sports_soccer,
      label: 'Sports',
      color: Color(0xFFC9E9D5),
      filterCategory: 'Sports',
    ),
    _CategoryItem(
      icon: Icons.palette,
      label: 'Art',
      color: Color(0xFFFFD5E0),
      filterCategory: 'Art',
    ),
    _CategoryItem(
      icon: Icons.restaurant,
      label: 'Food',
      color: Color(0xFFFFDCC0),
      filterCategory: 'Food',
    ),
    _CategoryItem(
      icon: Icons.computer,
      label: 'Tech',
      color: Color(0xFFCFDFFF),
      filterCategory: 'Tech',
    ),
    _CategoryItem(
      icon: Icons.celebration,
      label: 'Parties',
      color: Color(0xFFE7D0F4),
      filterCategory: 'Parties',
    ),
    _CategoryItem(
      icon: Icons.grid_view,
      label: 'More',
      color: Color(0xFFE9E9E9),
    ),
  ];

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
                children: _categories
                    .map(
                      (item) => CategoryCard(
                        icon: item.icon,
                        label: item.label,
                        color: item.color,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CategoryEventsPage(
                                category: item.filterCategory,
                              ),
                            ),
                          );
                        },
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
