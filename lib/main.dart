import 'package:expensetracker/dashboard.dart';
import 'package:expensetracker/startup.dart';
import 'package:flutter/material.dart';
import 'package:expensetracker/themes.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Expense Tracker App",
      theme: lightMode,
      darkTheme: darkMode,
     home:ExpenseIntroPage(),
     // home: ExpenseDashboard(),
    );
  }
}
