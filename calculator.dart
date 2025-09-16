import 'operand.dart';
import 'operator.dart';

class Calculator {
  double calculate(List<dynamic> tokens) {
    if (tokens.isEmpty) throw Exception('Порожній вираз');

    double result;
    if (tokens.first is Operand) {
      result = (tokens.first as Operand).value;
    } else {
      throw Exception('Вираз має починатися з числа');
    }

    for (int i = 1; i < tokens.length; i += 2) {
      if (tokens[i] is Operator && tokens[i + 1] is Operand) {
        var op = tokens[i] as Operator;
        var num = (tokens[i + 1] as Operand).value;
        result = op.apply(result, num);
      } else {
        throw Exception('Невірний формат виразу');
      }
    }

    return result;
  }
}
