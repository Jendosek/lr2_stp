import 'dart:io';
import 'parser.dart';
import 'calculator.dart';

void main() {
  final parser = ExpressionParser(); 
  final calculator = Calculator();

  stdout.write('Введіть вираз: ');
  final input = stdin.readLineSync();

  if (input != null && input.trim().isNotEmpty) {
    try {
      final tokens = parser.parse(input);
      final result = calculator.calculate(tokens);
      print('Результат: $result');
    } catch (e) {
      print('Помилка: $e');
    }
  } else {
    print('Введено порожній рядок.');
  }
}
