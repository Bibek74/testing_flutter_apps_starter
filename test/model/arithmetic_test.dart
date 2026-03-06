import 'package:flutter_test/flutter_test.dart';
import 'package:testing_flutter_apps/model/arithmetic.dart';

void main() {
  group("Arithmetic Test", () {
    test('add two numbers', () {
      final arithmetic = Arithmetic();
      int expectedValue = 7;
      arithmetic.first = 3;
      arithmetic.second = 4;
      int? actualValue = arithmetic.add();

      expect(expectedValue, actualValue);
    });

    test('substract two numbers', () {
      final arithmetic = Arithmetic();
      int expectedValue = -1;
      arithmetic.first = 3;
      arithmetic.second = 4;
      int? actualValue = arithmetic.subtract();

      expect(expectedValue, actualValue);
    });
  });

  group("Multiply Divide Test", () {
    test('multiply two numbers', () {
      final arithmetic = Arithmetic();
      int expectedValue = 12;
      arithmetic.first = 3;
      arithmetic.second = 4;
      int? actualValue = arithmetic.multiply();

      expect(expectedValue, actualValue);
    });

    test('divide two numbers', () {
      final arithmetic = Arithmetic();
      int expectedValue = 2;
      arithmetic.first = 8;
      arithmetic.second = 4;
      int? actualValue = arithmetic.divide();

      expect(expectedValue, actualValue);
    });
  });
}