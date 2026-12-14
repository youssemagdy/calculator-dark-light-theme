import 'package:flutter/material.dart';
import '../../../../core/theme/app_palette.dart';

class CalculatorTopBar extends StatelessWidget {
  final AppPalette palette;
  final bool isDarkMode;
  final bool isScientific;
  final ValueChanged<bool> onModeChanged;
  final VoidCallback onOpenHistory;
  final VoidCallback onToggleTheme;

  const CalculatorTopBar({
    super.key,
    required this.palette,
    required this.isDarkMode,
    required this.isScientific,
    required this.onModeChanged,
    required this.onOpenHistory,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: palette.primarySage,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Calculator',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            color: palette.deepText,
          ),
        ),
        const Spacer(),
        _ModeSelector(
          palette: palette,
          isScientific: isScientific,
          onChanged: onModeChanged,
        ),
        const SizedBox(width: 6),
        _HeaderIconButton(
          icon: Icons.history_rounded,
          tooltip: 'History',
          palette: palette,
          onTap: onOpenHistory,
        ),
        const SizedBox(width: 6),
        _HeaderIconButton(
          icon: isDarkMode
              ? Icons.light_mode_rounded
              : Icons.dark_mode_outlined,
          tooltip: isDarkMode ? 'Light Mode' : 'Dark Mode',
          palette: palette,
          onTap: onToggleTheme,
        ),
      ],
    );
  }
}

class _ModeSelector extends StatelessWidget {
  final AppPalette palette;
  final bool isScientific;
  final ValueChanged<bool> onChanged;

  const _ModeSelector({
    required this.palette,
    required this.isScientific,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: palette.softSageSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ModePill(
            label: 'Std',
            selected: !isScientific,
            palette: palette,
            onTap: () => onChanged(false),
          ),
          _ModePill(
            label: 'Sci',
            selected: isScientific,
            palette: palette,
            onTap: () => onChanged(true),
          ),
        ],
      ),
    );
  }
}

class _ModePill extends StatelessWidget {
  final String label;
  final bool selected;
  final AppPalette palette;
  final VoidCallback onTap;

  const _ModePill({
    required this.label,
    required this.selected,
    required this.palette,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? palette.primarySage : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : palette.mutedText,
          ),
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final AppPalette palette;
  final VoidCallback onTap;

  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.palette,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: palette.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: palette.subtleBorder),
            ),
            child: Icon(icon, size: 19, color: palette.deepText),
          ),
        ),
      ),
    );
  }
}