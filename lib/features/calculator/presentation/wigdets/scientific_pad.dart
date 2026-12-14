import 'package:flutter/material.dart';
import '../../../../core/theme/app_palette.dart';
import 'calc_key_button.dart';

class ScientificPad extends StatelessWidget {
  final AppPalette palette;
  final ValueChanged<String> onKeyTap;

  const ScientificPad({
    super.key,
    required this.palette,
    required this.onKeyTap,
  });

  static const _sciRows = [
    ['sin', 'cos', 'tan', 'ln', 'log'],
    ['√', 'x²', 'xʸ', '(', ')'],
    ['π', 'e', '!', '⌫', 'AC'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _sciRows.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Row(
            children: row.asMap().entries.map((entry) {
              final idx = entry.key;
              final keyLabel = entry.value;
              final isClear = keyLabel == 'AC';
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: idx < row.length - 1 ? 5 : 0),
                  child: CalcKeyButton(
                    label: keyLabel,
                    height: 35,
                    fontSize: 13,
                    borderRadius: 11,
                    backgroundColor: isClear
                        ? palette.errorColor.withValues(alpha: 0.14)
                        : palette.functionSurface,
                    textColor: isClear ? palette.errorColor : palette.deepText,
                    borderColor: palette.subtleBorder,
                    onTap: () => onKeyTap(keyLabel),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}