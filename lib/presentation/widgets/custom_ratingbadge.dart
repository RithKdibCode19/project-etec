import 'package:flutter/material.dart';

class CustomRatingbadge extends StatelessWidget {
  final double rate;
  final int count;
  const CustomRatingbadge({super.key,required this.rate, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.amber[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber[300]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, color: Colors.amber[700], size: 18),
          const SizedBox(width: 4),
          Text(
            "$rate  ($count reviews)",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.amber[900],
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}