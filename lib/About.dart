import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Expense Tracker",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "This app helps you track daily expenses, manage budgets, and analyze spending habits efficiently.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Version: 1.0.0"),
          ],
        ),
      ),
    );
  }
}
