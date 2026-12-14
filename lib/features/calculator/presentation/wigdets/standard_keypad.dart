import 'package:flutter/material.dart';
import '../../../../core/theme/app_palette.dart';
import 'calc_key_button.dart';

class StandardKeypad extends StatelessWidget {
  final AppPalette palette;
  final ValueChanged<String> onKeyTap;

  const StandardKeypad({
    super.key,
    required this.palette,
    required this.onKeyTap,
  });

  static const _rows = [
    ['AC', '±', '%', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '−'],
    ['1', '2', '3', '+'],
    ['0', '.', '='],
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: _rows.asMap().entries.map((rowEntry) {
          final rIdx = rowEntry.key;
          final row = rowEntry.value;

          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: rIdx < _rows.length - 1 ? 7 : 0),
              child: Row(
                children: row.asMap().entries.map((cellEntry) {
                  final cIdx = cellEntry.key;
                  final label = cellEntry.value;
                  final isZero = label == '0';
                  final isEquals = label == '=';
                  final isOperator = label == '÷' ||
                      label == '×' ||
                      label == '−' ||
                      label == '+';
                  final isTopUtility =
                      label == 'AC' || label == '±' || label == '%';

                  Color bgColor = palette.surface;
                  Color fgColor = palette.deepText;
                  Color borderColor = palette.subtleBorder;

                  if (isEquals) {
                    bgColor = palette.primarySage;
                    fgColor = Colors.white;
                    borderColor = palette.primarySage;
                  } else if (isOperator) {
                    bgColor = palette.softSageSurface;
                    fgColor = palette.deepText;
                  } else if (isTopUtility) {
                    bgColor = palette.functionSurface;
                    fgColor =
                    label == 'AC' ? palette.errorColor : palette.deepText;
                  }

                  return Expanded(
                    flex: isZero ? 2 : 1,
                    child: Padding(
                      padding:
                      EdgeInsets.only(right: cIdx < row.length - 1 ? 7 : 0),
                      child: CalcKeyButton(
                        label: label,
                        fontSize: isOperator || isEquals ? 21 : 19,
                        fontWeight: isEquals || isOperator
                            ? FontWeight.w600
                            : FontWeight.w500,
                        borderRadius: 15,
                        backgroundColor: bgColor,
                        textColor: fgColor,
                        borderColor: borderColor,
                        onTap: () => onKeyTap(label),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}