# Flutter Calculator App

A clean, modular Flutter calculator app built with Light and Dark themes, Standard and Scientific modes, a custom expression parser, and a calculation history sheet.

## Features

- **Light & Dark Mode:** Instant theme switching with a calm sage-inspired color system.
- **Standard & Scientific Modes:** Supports basic operations (`+`, `−`, `×`, `÷`, `%`, `±`) plus scientific keys (`sin`, `cos`, `tan`, `ln`, `log`, `√`, `x²`, `xʸ`, `π`, `e`, `!`, parentheses).
- **Custom Math Engine:** Evaluates operator precedence, parentheses, factorials, and percentages cleanly.
- **Calculation History:** Browse past results in a bottom sheet, tap any result to reuse it, or clear history with confirmation.
- **Clean File Structure:** Separates theme tokens, domain logic/models, and UI widgets.

## Project Structure

```text
lib/
├── main.dart
├── core/
│   └── theme/
│       ├── app_palette.dart
│       └── app_themes.dart
└── features/
    └── calculator/
        ├── domain/
        │   ├── entities/
        │   │   └── history_record.dart
        │   └── logic/
        │       └── math_engine.dart
        └── presentation/
            ├── pages/
            │   └── calculator_page.dart
            └── widgets/
                ├── calc_key_button.dart
                ├── display_area.dart
                ├── history_sheet.dart
                ├── scientific_pad.dart
                ├── standard_keypad.dart
                └── top_bar.dart
