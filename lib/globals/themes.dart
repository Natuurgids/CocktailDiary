import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFB45309),
    primary: const Color(0xFFB45309),
    primaryContainer: const Color(0xFFFEF3C7),
    onPrimaryContainer: const Color(0xFF451A03),
    secondary: const Color(0xFF78350F),
    secondaryContainer: const Color(0xFFFDE68A),
    surface: const Color(0xFFFFFBEB),
    surfaceContainerLowest: const Color(0xFFFFFDF5),
    surfaceContainerHighest: const Color(0xFFF5E6CA),
    outline: const Color(0xFF92400E),
    outlineVariant: const Color(0xFFD97706),
    brightness: Brightness.light,
  ),
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFFFFDF5),
);

@NowaGenerated()
final ThemeData darkTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFD97706),
    primary: const Color(0xFFF59E0B),
    primaryContainer: const Color(0xFF78350F),
    onPrimaryContainer: const Color(0xFFFEF3C7),
    secondary: const Color(0xFFD97706),
    surface: const Color(0xFF1C130D),
    surfaceContainerLowest: const Color(0xFF140D08),
    brightness: Brightness.dark,
  ),
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFF140D08),
);
