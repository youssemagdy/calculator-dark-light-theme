import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_palette.dart';
import '../../domine/entities/history_record.dart';
import '../../domine/logic/math_engine.dart';
import '../wigdets/display_area.dart';
import '../wigdets/history_sheet.dart';
import '../wigdets/scientific_pad.dart';
import '../wigdets/standard_keypad.dart';
import '../wigdets/top_bar.dart';

class CalculatorPage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const CalculatorPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _expression = '';
  String _result = '0';
  bool _isScientific = false;
  bool _isError = false;
  bool _justEvaluated = false;
  final List<HistoryRecord> _history = [];

  AppPalette get _palette =>
      widget.isDarkMode ? AppPalette.dark : AppPalette.light;

  void _onKeyTap(String label) {
    HapticFeedback.lightImpact();

    setState(() {
      if (_isError && label != 'AC') {
        _expression = '';
        _result = '0';
        _isError = false;
      }

      switch (label) {
        case 'AC':
          _expression = '';
          _result = '0';
          _isError = false;
          _justEvaluated = false;
          break;

        case '⌫':
          if (_justEvaluated) {
            _expression = '';
            _justEvaluated = false;
            return;
          }
          if (_expression.isNotEmpty) {
            const multiTokens = [
              'sin(',
              'cos(',
              'tan(',
              'ln(',
              'log(',
              '√(',
            ];
            bool removedToken = false;
            for (final token in multiTokens) {
              if (_expression.endsWith(token)) {
                _expression =
                    _expression.substring(0, _expression.length - token.length);
                removedToken = true;
                break;
              }
            }
            if (!removedToken) {
              _expression = _expression.substring(0, _expression.length - 1);
            }
          }
          _livePreview();
          break;

        case '=':
          _evaluateFinal();
          break;

        case '±':
          _toggleSign();
          break;

        case '%':
          _appendOperator('%');
          break;

        case '+':
        case '−':
        case '×':
        case '÷':
        case '^':
          _appendOperator(label);
          break;

        case 'x²':
          if (_justEvaluated) {
            _expression = _result;
            _justEvaluated = false;
          }
          if (_expression.isNotEmpty && _canCloseOrSuffix(_expression)) {
            _expression += '^2';
            _livePreview();
          }
          break;

        case 'xʸ':
          _appendOperator('^');
          break;

        case 'sin':
        case 'cos':
        case 'tan':
        case 'ln':
        case 'log':
        case '√':
          _appendFunction('$label(');
          break;

        case 'π':
        case 'e':
          _appendConstant(label);
          break;

        case '!':
          if (_justEvaluated) {
            _expression = _result;
            _justEvaluated = false;
          }
          if (_expression.isNotEmpty && _canCloseOrSuffix(_expression)) {
            _expression += '!';
            _livePreview();
          }
          break;

        case '(':
        case ')':
          _appendParenthesis(label);
          break;

        case '.':
          _appendDecimal();
          break;

        default:
          _appendDigit(label);
          break;
      }
    });
  }

  bool _isOperatorChar(String ch) {
    return ch == '+' || ch == '−' || ch == '×' || ch == '÷' || ch == '^';
  }

  bool _canCloseOrSuffix(String exp) {
    if (exp.isEmpty) return false;
    final last = exp[exp.length - 1];
    return RegExp(r'[0-9πe\)!%]').hasMatch(last);
  }

  void _appendDigit(String digit) {
    if (_justEvaluated) {
      _expression = '';
      _justEvaluated = false;
    }
    if (_expression.isNotEmpty) {
      final last = _expression[_expression.length - 1];
      if (last == ')' ||
          last == 'π' ||
          last == 'e' ||
          last == '!' ||
          last == '%') {
        _expression += '×';
      }
    }
    _expression += digit;
    _livePreview();
  }

  void _appendDecimal() {
    if (_justEvaluated) {
      _expression = '0.';
      _justEvaluated = false;
      _livePreview();
      return;
    }
    final match = RegExp(r'([0-9.]+)$').firstMatch(_expression);
    if (match != null) {
      if (match.group(0)!.contains('.')) return;
      _expression += '.';
    } else {
      if (_expression.isNotEmpty &&
          (_expression.endsWith(')') ||
              _expression.endsWith('π') ||
              _expression.endsWith('e'))) {
        _expression += '×0.';
      } else {
        _expression += '0.';
      }
    }
    _livePreview();
  }

  void _appendOperator(String op) {
    if (_justEvaluated) {
      _expression = _result;
      _justEvaluated = false;
    }
    if (_expression.isEmpty) {
      if (op == '−') {
        _expression = '−';
      } else if (_result != '0' && !_isError) {
        _expression = '$_result$op';
      }
      return;
    }

    final last = _expression[_expression.length - 1];
    if (_isOperatorChar(last)) {
      _expression = _expression.substring(0, _expression.length - 1) + op;
    } else if (last == '(' && op == '−') {
      _expression += '−';
    } else if (last != '(' && last != '.') {
      _expression += op;
    }
  }

  void _appendFunction(String func) {
    if (_justEvaluated) {
      _expression = '';
      _justEvaluated = false;
    }
    if (_expression.isNotEmpty && _canCloseOrSuffix(_expression)) {
      _expression += '×';
    }
    _expression += func;
  }

  void _appendConstant(String constant) {
    if (_justEvaluated) {
      _expression = '';
      _justEvaluated = false;
    }
    if (_expression.isNotEmpty && _canCloseOrSuffix(_expression)) {
      _expression += '×';
    }
    _expression += constant;
    _livePreview();
  }

  void _appendParenthesis(String paren) {
    if (_justEvaluated) {
      _expression = '';
      _justEvaluated = false;
    }
    if (paren == '(') {
      if (_expression.isNotEmpty && _canCloseOrSuffix(_expression)) {
        _expression += '×(';
      } else {
        _expression += '(';
      }
    } else {
      final openCount = '('.allMatches(_expression).length;
      final closeCount = ')'.allMatches(_expression).length;
      if (openCount > closeCount && _canCloseOrSuffix(_expression)) {
        _expression += ')';
        _livePreview();
      }
    }
  }

  void _toggleSign() {
    if (_justEvaluated && _result != '0' && !_isError) {
      if (_result.startsWith('-')) {
        _result = _result.substring(1);
      } else {
        _result = '-$_result';
      }
      _expression = _result.replaceAll('-', '−');
      return;
    }
    if (_expression.isEmpty) {
      _expression = '−';
      return;
    }
    if (_expression.startsWith('−')) {
      _expression = _expression.substring(1);
    } else {
      _expression = '−$_expression';
    }
    _livePreview();
  }

  void _livePreview() {
    if (_expression.isEmpty) {
      _result = '0';
      return;
    }
    try {
      final balanced = _autoCloseParentheses(_expression);
      final val = MathEngine.evaluate(balanced);
      if (val.isNaN || val.isInfinite) return;
      _result = _formatNumber(val);
    } catch (_) {}
  }

  void _evaluateFinal() {
    if (_expression.isEmpty) return;
    try {
      final balanced = _autoCloseParentheses(_expression);
      final val = MathEngine.evaluate(balanced);
      if (val.isNaN || val.isInfinite) {
        _isError = true;
        _result = 'Cannot divide by 0';
        _justEvaluated = true;
        return;
      }
      final formatted = _formatNumber(val);
      _history.insert(
        0,
        HistoryRecord(
          expression: balanced,
          result: formatted,
          timestamp: DateTime.now(),
        ),
      );
      _expression = balanced;
      _result = formatted;
      _isError = false;
      _justEvaluated = true;
    } catch (_) {
      _isError = true;
      _result = 'Invalid format';
      _justEvaluated = true;
    }
  }

  String _autoCloseParentheses(String exp) {
    final openCount = '('.allMatches(exp).length;
    final closeCount = ')'.allMatches(exp).length;
    if (openCount > closeCount) {
      return exp + (')' * (openCount - closeCount));
    }
    return exp;
  }

  String _formatNumber(double value) {
    if (value == 0) return '0';
    if (value.abs() >= 1e12 || (value.abs() < 1e-7 && value.abs() > 0)) {
      return value
          .toStringAsExponential(6)
          .replaceAll(RegExp(r'\.?0+e'), 'e');
    }
    String fixed = value.toStringAsFixed(10);
    fixed = fixed.replaceAll(RegExp(r'0+$'), '');
    fixed = fixed.replaceAll(RegExp(r'\.$'), '');
    return fixed == '-0' ? '0' : fixed;
  }

  void _openHistorySheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: _palette.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => HistoryBottomSheet(
        palette: _palette,
        history: _history,
        onClearAll: () => setState(() => _history.clear()),
        onSelectResult: (selected) {
          setState(() {
            _expression = selected;
            _result = selected;
            _isError = false;
            _justEvaluated = true;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _palette.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              child: Column(
                children: [
                  CalculatorTopBar(
                    palette: _palette,
                    isDarkMode: widget.isDarkMode,
                    isScientific: _isScientific,
                    onModeChanged: (val) => setState(() => _isScientific = val),
                    onOpenHistory: _openHistorySheet,
                    onToggleTheme: widget.onToggleTheme,
                  ),
                  const SizedBox(height: 10),
                  CalculatorDisplayArea(
                    palette: _palette,
                    expression: _expression,
                    result: _result,
                    isError: _isError,
                    isScientific: _isScientific,
                    onBackspace: () => _onKeyTap('⌫'),
                  ),
                  const SizedBox(height: 14),
                  if (_isScientific) ...[
                    ScientificPad(
                      palette: _palette,
                      onKeyTap: _onKeyTap,
                    ),
                    const SizedBox(height: 8),
                  ],
                  Expanded(
                    flex: _isScientific ? 5 : 6,
                    child: StandardKeypad(
                      palette: _palette,
                      onKeyTap: _onKeyTap,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}