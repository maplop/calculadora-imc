import 'package:flutter_test/flutter_test.dart';
import 'package:imc_calculator/core/utils/imc_calculator.dart';

void main() {
  group("Imc calculator", () {
    test('Devuelve Bajo Peso cuando BMI < 18.5', () {
      final result = calculateImc(180, 55);

      expect(result.category, "Bajo Peso");
      expect(result.bmi, closeTo(17.0, 0.1));
      expect(result.message, contains('bajo peso'));
    });

    test('Devuelve Saludable cuando BMI entre 18.5 y 24.9', () {
      final result = calculateImc(170, 65);

      expect(result.category, 'Saludable');
      expect(result.bmi, closeTo(22.5, 0.1));
      expect(result.message, contains('rango saludable'));
    });

    test("Devuelve Sobrepeso cuando BMI entre 25 - 29.9", () {
      final result = calculateImc(170, 80); // BMI ≈ 27.7

      expect(result.category, 'Sobrepeso');
      expect(result.bmi, closeTo(27.7, 0.1));
      expect(result.message, contains('sobrepeso'));
    });

    test("Devuelve Obesidad I cuando BMI entre 30 - 34.9", () {
      final result = calculateImc(165, 90); // BMI ≈ 33.1

      expect(result.category, 'Obesidad I');
      expect(result.bmi, closeTo(33.1, 0.1));
      expect(result.message, contains('Obesidad grado I'));
    });

    test("Devuelve Obesidad II cuando BMI entre 35 - 39.9", () {
      final result = calculateImc(165, 100); // BMI ≈ 36.7

      expect(result.category, 'Obesidad II');
      expect(result.bmi, closeTo(36.7, 0.1));
      expect(result.message, contains('Obesidad grado II'));
    });

    test('Devuelve Obesidad III cuando BMI >= 40', () {
      final result = calculateImc(160, 110); // BMI ≈ 43.0

      expect(result.category, 'Obesidad III');
      expect(result.bmi, closeTo(43.0, 0.1));
      expect(result.message, contains('atención médica urgente'));
    });
  });
}
