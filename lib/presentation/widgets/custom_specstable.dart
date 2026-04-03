import 'package:flutter/material.dart';
import 'package:frontend_project/data/models/product.dart';

class CustomSpecstable extends StatelessWidget {
  final Specs specs;
  const CustomSpecstable({super.key,required this.specs});

  @override
  Widget build(BuildContext context) {
    final rows = [
      {"label": "CPU", "value": specs.cpu, "icon": Icons.memory},
      {"label": "RAM", "value": specs.ram, "icon": Icons.storage},
      {"label": "Storage", "value": specs.storage, "icon": Icons.save},
      {"label": "Display", "value": specs.display, "icon": Icons.monitor},
      {"label": "GPU", "value": specs.gpu, "icon": Icons.videogame_asset},
      {"label": "Battery", "value": specs.battery, "icon": Icons.battery_full},
    ];

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: rows.asMap().entries.map((entry) {
          final isLast = entry.key == rows.length - 1;
          final row = entry.value;
          return Container(
            decoration: BoxDecoration(
              border: isLast
                  ? null
                  : Border(bottom: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Icon(
                    row["icon"] as IconData,
                    size: 18,
                    color: Colors.grey[500],
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 80,
                    child: Text(
                      row["label"] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      row["value"] as String,
                      style: const TextStyle(fontWeight: FontWeight.w400),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
