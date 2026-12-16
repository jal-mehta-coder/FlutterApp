import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const CircleAvatar(
          radius: 19,
          backgroundColor: Color(0xFFE0E0E0),
          child: Icon(Icons.account_circle, color: Colors.black, size: 27),
        ),

        Container(
          width: 165,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            children: [
              Icon(Icons.location_on, color: Colors.black, size: 20),
              SizedBox(width: 12),
              Text('Mumbai', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}
