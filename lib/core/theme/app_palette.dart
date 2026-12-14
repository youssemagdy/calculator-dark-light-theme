import 'package:flutter/material.dart';

class AppPalette {
  final Color background;
  final Color surface;
  final Color primarySage;
  final Color deepText;
  final Color softSageSurface;
  final Color mutedText;
  final Color subtleBorder;
  final Color errorColor;
  final Color functionSurface;

  const AppPalette({
    required this.background,
    required this.surface,
    required this.primarySage,
    required this.deepText,
    required this.softSageSurface,
    required this.mutedText,
    required this.subtleBorder,
    required this.errorColor,
    required this.functionSurface,
  });

  static const light = AppPalette(
    background: Color(0xFFF5F7F2),
    surface: Color(0xFFFFFFFF),
    primarySage: Color(0xFF718C78),
    deepText: Color(0xFF26352C),
    softSageSurface: Color(0xFFE8EFE8),
    mutedText: Color(0xFF7A877E),
    subtleBorder: Color(0xFFE3E9E2),
    errorColor: Color(0xFFB9655B),
    functionSurface: Color(0xFFEEF3EE),
  );

  static const dark = AppPalette(
    background: Color(0xFF141916),
    surface: Color(0xFF1E2521),
    primarySage: Color(0xFF7D9B85),
    deepText: Color(0xFFEAF0EC),
    softSageSurface: Color(0xFF28342D),
    mutedText: Color(0xFF93A197),
    subtleBorder: Color(0xFF2C3730),
    errorColor: Color(0xFFD67A6F),
    functionSurface: Color(0xFF222B26),
  );
}