import 'package:flutter/material.dart';

import 'aura_colors.dart';
import 'aura_typography.dart';

class AuraTheme {
  AuraTheme._();

  static final ThemeData dark = ThemeData(
    useMaterial3: true,

    brightness: Brightness.dark,

    fontFamily: AuraTypography.fontFamily,

    scaffoldBackgroundColor: AuraColors.background,

    colorScheme: const ColorScheme.dark(
      primary: AuraColors.primary,
      surface: AuraColors.surface,
    ),

    textTheme: const TextTheme(
      displayLarge: AuraTypography.displayLarge,
      displayMedium: AuraTypography.displayMedium,
      headlineLarge: AuraTypography.headingLarge,
      headlineMedium: AuraTypography.headingMedium,
      titleLarge: AuraTypography.title,
      bodyLarge: AuraTypography.bodyLarge,
      bodyMedium: AuraTypography.bodyMedium,
      labelMedium: AuraTypography.label,
    ),
  );
}