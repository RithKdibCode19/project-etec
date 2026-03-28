import 'package:flutter/material.dart';
import 'package:frontend_project/presentation/widgets/custom_textfield.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Code Com"), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextfield(
              controller: searchController,
              iconData: Icons.search,
              textLabel: "Search",
            ),
          ],
        ),
      ),
    );
  }
}
