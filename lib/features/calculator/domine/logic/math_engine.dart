import 'dart:math' as math;

class MathEngine {
  static double evaluate(String raw) {
    final cleaned = raw
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('−', '-')
        .replaceAll(' ', '');

    if (cleaned.isEmpty) return 0.0;
    final parser = _Parser(cleaned);
    final result = parser.parseExpression();
    if (parser.pos < parser.input.length) {
      throw const FormatException('Unexpected token');
    }
    return result;
  }
}

class _Parser {
  final String input;
  int pos = 0;

  _Parser(this.input);

  double parseExpression() {
    double left = parseTerm();
    while (pos < input.length) {
      final ch = input[pos];
      if (ch == '+') {
        pos++;
        left += parseTerm();
      } else if (ch == '-') {
        pos++;
        left -= parseTerm();
      } else {
        break;
      }
    }
    return left;
  }

  double parseTerm() {
    double left = parsePower();
    while (pos < input.length) {
      final ch = input[pos];
      if (ch == '*') {
        pos++;
        left *= parsePower();
      } else if (ch == '/') {
        pos++;
        final divisor = parsePower();
        if (divisor == 0) return double.nan;
        left /= divisor;
      } else {
        break;
      }
    }
    return left;
  }

  double parsePower() {
    double base = parseUnary();
    if (pos < input.length && input[pos] == '^') {
      pos++;
      final exp = parsePower();
      base = math.pow(base, exp).toDouble();
    }
    return base;
  }

  double parseUnary() {
    if (pos < input.length && input[pos] == '-') {
      pos++;
      return -parseUnary();
    }
    if (pos < input.length && input[pos] == '+') {
      pos++;
      return parseUnary();
    }
    return parsePostfix();
  }

  double parsePostfix() {
    double val = parsePrimary();
    while (pos < input.length) {
      if (input[pos] == '!') {
        pos++;
        val = _factorial(val);
      } else if (input[pos] == '%') {
        pos++;
        val = val / 100.0;
      } else {
        break;
      }
    }
    return val;
  }

  double parsePrimary() {
    if (pos >= input.length) {
      throw const FormatException('Unexpected end');
    }

    if (input[pos] == '(') {
      pos++;
      final val = parseExpression();
      if (pos >= input.length || input[pos] != ')') {
        throw const FormatException('Missing closing parenthesis');
      }
      pos++;
      return val;
    }

    if (input[pos] == 'π') {
      pos++;
      return math.pi;
    }

    if (input[pos] == 'e') {
      pos++;
      return math.e;
    }

    const funcs = ['sin', 'cos', 'tan', 'ln', 'log', '√'];
    for (final fn in funcs) {
      if (input.startsWith(fn, pos)) {
        pos += fn.length;
        final arg = parsePrimary();
        switch (fn) {
          case 'sin':
            return math.sin(arg);
          case 'cos':
            return math.cos(arg);
          case 'tan':
            return math.tan(arg);
          case 'ln':
            return arg <= 0 ? double.nan : math.log(arg);
          case 'log':
            return arg <= 0 ? double.nan : math.log(arg) / math.ln10;
          case '√':
            return arg < 0 ? double.nan : math.sqrt(arg);
        }
      }
    }

    final start = pos;
    while (pos < input.length && RegExp(r'[0-9.]').hasMatch(input[pos])) {
      pos++;
    }
    if (start == pos) {
      throw FormatException('Invalid character at $pos');
    }
    return double.parse(input.substring(start, pos));
  }

  double _factorial(double n) {
    if (n < 0 || n != n.roundToDouble() || n > 170) {
      return double.nan;
    }
    double res = 1;
    for (int i = 2; i <= n.toInt(); i++) {
      res *= i;
    }
    return res;
  }
}