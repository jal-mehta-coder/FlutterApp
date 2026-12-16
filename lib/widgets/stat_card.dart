import 'package:material_ui/material_ui.dart';

class StatCard extends StatelessWidget {
  final String count;
  final String label;
  final Color color;

  const StatCard({
    super.key,
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFFE0E0E0),
            child: Icon(Icons.account_circle, color: Colors.black, size: 23),
          ),

          const SizedBox(height: 6),

          Text(
            count,
            style: const TextStyle(fontSize: 22, color: Colors.black),
          ),

          Text(
            label,
            style: const TextStyle(fontSize: 15, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
