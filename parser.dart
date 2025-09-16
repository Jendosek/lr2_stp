import 'operand.dart';
import 'operator.dart';

class ExpressionParser {
  final Map<String, Operator> _operators = {
    '+': Addition(),
    '-': Subtraction(),
    '*': Multiplication(),
    '/': Division(),
    '%': Percentage(),
  };

  List<dynamic> parse(String input) {
    final parts = input.trim().split(' ');
    final result = <dynamic>[];

    for (var part in parts) {
      if (_operators.containsKey(part)) {
        result.add(_operators[part]!);
      } else {
        final numValue = double.tryParse(part);
        if (numValue != null) {
          result.add(Operand(numValue));
        } else {
          throw Exception('Невідомий символ: $part');
        }
      }
    }

    return result;
  }
}
