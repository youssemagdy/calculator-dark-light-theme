import 'package:flutter/material.dart';
import '../../../../core/theme/app_palette.dart';

class CalculatorDisplayArea extends StatelessWidget {
  final AppPalette palette;
  final String expression;
  final String result;
  final bool isError;
  final bool isScientific;
  final VoidCallback onBackspace;

  const CalculatorDisplayArea({
    super.key,
    required this.palette,
    required this.expression,
    required this.result,
    required this.isError,
    required this.isScientific,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              children: [
                if (expression.isNotEmpty)
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: onBackspace,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        Icons.backspace_outlined,
                        size: 19,
                        color: palette.mutedText,
                      ),
                    ),
                  ),
                const Spacer(),
                Expanded(
                  flex: 8,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      expression.isEmpty ? ' ' : expression,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: palette.mutedText,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: isScientific ? 50 : 62,
              width: double.infinity,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  result,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: isScientific ? 42 : 52,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -1.0,
                    color: isError ? palette.errorColor : palette.deepText,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}