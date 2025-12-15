import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/function_calculator.dart';


void main() {
  group('FunctionCalculator - Test Function y = x^3 - x^2 - x', () {
    final calculator = FunctionCalculator();

    test('calculate(0) should return 0.0', () {
      expect(calculator.calculate(0), 0.0);
    });

    test('calculate(1) should return -1.0', () {
      expect(calculator.calculate(1), -1.0);
    });

    test('calculate(2) should return 2.0', () {
      expect(calculator.calculate(2), 2.0);
    });

    test('calculate(-2) should return -10.0', () {
      expect(calculator.calculate(-2), -10.0);
    });

    test('calculate(0.5) should return -0.625', () {
      expect(calculator.calculate(0.5), closeTo(-0.625, 0.0001));
    });
  });
}