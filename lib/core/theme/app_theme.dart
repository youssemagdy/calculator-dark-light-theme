import 'package:flutter/material.dart';
import 'app_palette.dart';

class AppThemes {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppPalette.light.background,
    colorScheme: ColorScheme.light(
      primary: AppPalette.light.primarySage,
      surface: AppPalette.light.surface,
      error: AppPalette.light.errorColor,
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppPalette.dark.background,
    colorScheme: ColorScheme.dark(
      primary: AppPalette.dark.primarySage,
      surface: AppPalette.dark.surface,
      error: AppPalette.dark.errorColor,
    ),
  );
}