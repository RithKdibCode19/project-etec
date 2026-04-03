import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData iconData;
  final  Color? color;
  final  Color? colorBorder;
  const CustomIcon({super.key, this.onPressed, required this.iconData,this.color,this.colorBorder});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: colorBorder ?? colorScheme.primary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        icon: Icon(iconData, color: color ?? colorScheme.primary),
        onPressed: onPressed,
      ),
    );
  }
}

class CustomIconQuantity {
  static Widget icon(
    BuildContext context,
    IconData iconData,
    VoidCallback? onPressed,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return IconButton(
      icon: Icon(iconData, color: colorScheme.primary),
      onPressed: onPressed,
    );
  }
}
