import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
import 'package:expense_tracker_app/expenses.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 84, 56, 212),
  brightness: Brightness.light,
);

var kDarkColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 84, 56, 212),
  brightness: Brightness.dark,
);

ThemeData buildLightTheme(ColorScheme scheme) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2A3EB1), 
      foregroundColor: Colors.white,     
    ),
    cardTheme: CardThemeData(
      color: scheme.secondaryContainer,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
    ),
    textTheme: ThemeData().textTheme.copyWith(
      titleLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: scheme.onSecondaryContainer,
        fontSize: 20,
      ),
    ),
  );
}

ThemeData buildDarkTheme(ColorScheme scheme) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.primaryContainer,
      foregroundColor: scheme.onPrimaryContainer, 
    ),
    cardTheme: CardThemeData(
      color: scheme.secondaryContainer,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
      ),
    ),
  );
}

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  // ]).then((fn) {

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(kColorScheme),      
      darkTheme: buildDarkTheme(kDarkColorScheme), 
      themeMode: ThemeMode.system,
      home: const Expenses(),
    ),
  );
  // });
}
