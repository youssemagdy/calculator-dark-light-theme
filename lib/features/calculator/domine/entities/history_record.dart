class HistoryRecord {
  final String expression;
  final String result;
  final DateTime timestamp;

  HistoryRecord({
    required this.expression,
    required this.result,
    required this.timestamp,
  });
}