import 'package:flutter/material.dart';
import 'package:expense_tracker_app/expenses.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 235, 55, 248)), 
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 8, 9, 9),
          foregroundColor: Colors.white, 
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black87),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 59, 62, 64),
            foregroundColor: const Color.fromARGB(255, 246, 244, 244),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
      ),
      home: const Expenses(),
    ),
  );
}
