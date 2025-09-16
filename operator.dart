abstract class Operator {
  double apply(double a, double b);
}

class Addition extends Operator {
  @override
  double apply(double a, double b) => a + b;
}

class Subtraction extends Operator {
  @override
  double apply(double a, double b) => a - b;
}

class Multiplication extends Operator {
  @override
  double apply(double a, double b) => a * b;
}

class Division extends Operator {
  @override
  double apply(double a, double b) {
    return (b == 0) ? throw Exception('На ноль ділити не можна') : a / b;
  }
}

class Percentage extends Operator {
  @override
  double apply(double a, double b) => (a * b) / 100;
}
