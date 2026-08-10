import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE11D48),
    primary: const Color(0xFFE11D48),
    primaryContainer: const Color(0xFFFFE4E6),
    onPrimaryContainer: const Color(0xFF881337),
    secondary: const Color(0xFFBE185D),
    secondaryContainer: const Color(0xFFFCE7F3),
    surface: const Color(0xFFFFF1F2),
    surfaceContainerLowest: const Color(0xFFFFFFFF),
    surfaceContainerHighest: const Color(0xFFFEE2E2),
    outline: const Color(0xFF9F1239),
    outlineVariant: const Color(0xFFFDA4AF),
    brightness: Brightness.light,
  ),
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFFFF5F6),
);

@NowaGenerated()
final ThemeData darkTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFF43F5E),
    primary: const Color(0xFFFB7185),
    primaryContainer: const Color(0xFF881337),
    onPrimaryContainer: const Color(0xFFFFE4E6),
    secondary: const Color(0xFFF472B6),
    surface: const Color(0xFF1F0910),
    surfaceContainerLowest: const Color(0xFF14050A),
    brightness: Brightness.dark,
  ),
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFF14050A),
);
