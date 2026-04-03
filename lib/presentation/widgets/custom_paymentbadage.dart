import 'package:flutter/material.dart';

class CustomPaymentbadage extends StatelessWidget {
  final String imageUri;
  final String title;
  final bool isSelected;
  final IconData iconData;
  final VoidCallback? onPressed;
  final VoidCallback? onTap;
  const CustomPaymentbadage({
    super.key,
    required this.imageUri,
    required this.title,
    required this.isSelected,
    required this.iconData,
    this.onPressed,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: colorScheme.onInverseSurface,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(imageUri, width: 60),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 180,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            IconButton(
              icon: Icon(
                isSelected ? iconData : iconData,
                color: colorScheme.primary,
              ),
              onPressed: onPressed,
            ),
          ],
        ),
      ),
    );
  }
}
