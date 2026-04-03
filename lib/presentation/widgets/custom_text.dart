import 'package:flutter/material.dart';

class CustomTextQty extends StatelessWidget {
  final String text;
  const CustomTextQty({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    );
  }
}

class CustomTextPrice {
  static Widget textPrice(String value) {
    return Text(
      value,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.red,
      ),
    );
  }
}

class CustomTextTitle {
  static Widget textTite(String value) {
    return Text(
      value,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
