import 'package:flutter/material.dart';

class CustomAddressbadage extends StatelessWidget {
  final String title;
  final String phone;
  final String address;
  final VoidCallback? onTap;
  const CustomAddressbadage({
    super.key,
    required this.title,
    required this.phone,
    required this.address,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              phone,
              style: TextStyle(fontSize: 14, color: colorScheme.secondary),
            ),
            SizedBox(height: 4),
            Text(
              address,
              style: TextStyle(fontSize: 14, color: colorScheme.secondary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
