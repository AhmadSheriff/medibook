import 'package:flutter/material.dart';

ThemeData buildTheme() {
  const teal = Color(0xFF00897B);
  const pageGrey = Color(0xFFF5F5F5);
  const textGrey = Color(0xFF757575);
  const errorRed = Color(0xFFD32F2F);

  final roundedShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8),
  );

  final colorScheme = ColorScheme.fromSeed(
    seedColor: teal,
    primary: teal,
    onPrimary: Colors.white,
    // CircleAvatar uses the primaryContainer pair by default.
    primaryContainer: teal,
    onPrimaryContainer: Colors.white,
    surface: Colors.white,
    error: errorRed,
    onError: Colors.white,
  );

  // Minimum width stays small so buttons also work inside a Row.
  // Standard density keeps the 48dp height on web and desktop.
  const buttonMinimumSize = Size(64, 48);

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: pageGrey,
    appBarTheme: const AppBarTheme(
      backgroundColor: teal,
      foregroundColor: Colors.white,
      // Stops Material 3 tinting the bar when content scrolls under it.
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      // Screens control the 8dp spacing between cards.
      margin: EdgeInsets.zero,
      shape: roundedShape,
    ),
    textTheme: const TextTheme(
      // Names.
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      // Secondary text.
      bodyMedium: TextStyle(fontSize: 14, color: textGrey),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: teal,
        foregroundColor: Colors.white,
        minimumSize: buttonMinimumSize,
        visualDensity: VisualDensity.standard,
        shape: roundedShape,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: teal,
        foregroundColor: Colors.white,
        minimumSize: buttonMinimumSize,
        visualDensity: VisualDensity.standard,
        shape: roundedShape,
      ),
    ),
  );
}
