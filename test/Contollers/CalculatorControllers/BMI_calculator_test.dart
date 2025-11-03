import 'package:flutter_test/flutter_test.dart';
import 'package:the_coach/Modules/Utilities/utilities_module.dart';

import '../helpers.dart';

main() {
  group("BMICalculator", () {
    late BMICalculator calc;

    setUp(() {
      calc = BMICalculator();
    });

    test("calculate BMI value", () {
      expect(
        calc.calculate(height: 155, weight: 90).toFixedPlace(1),
        equals(37.5),
      );
      expect(
        calc.calculate(height: 173, weight: 80).toFixedPlace(1),
        equals(26.7),
      );
    });

    test("returns correct [BMIValue.SEVERELY_UNDERWEIGHT]", () {
      calc.clearResult();
      final resultValue = calc.calculate(height: 181, weight: 50).toFixedPlace(1);
      expect(resultValue, equals(15.3));
      final result = calc.result();
      expect(result, equals(BMIValue.SEVERELY_UNDERWEIGHT));
    });

    test("returns correct [BMIValue.UNDERWEIGHT]", () {
      calc.clearResult();
      final resultValue = calc.calculate(height: 185, weight: 60).toFixedPlace(1);
      expect(resultValue, equals(17.5));
      final result = calc.result();
      expect(result, equals(BMIValue.UNDERWEIGHT));
    });

    test("returns correct [BMIValue.NORMAL]", () {
      calc.clearResult();
      final resultValue = calc.calculate(height: 180, weight: 80).toFixedPlace(1);
      expect(resultValue, equals(24.7));
      final result = calc.result();
      expect(result, equals(BMIValue.NORMAL));
    });
    test("returns correct [BMIValue.OVERWEIGHT]", () {
      calc.clearResult();
      final resultValue = calc.calculate(height: 171, weight: 80).toFixedPlace(1);
      expect(resultValue, equals(27.4));
      final result = calc.result();
      expect(result, equals(BMIValue.OVERWEIGHT));
    });

    test("returns correct [BMIValue.OBESE_CLASS]", () {
      calc.clearResult();
      final resultValue = calc.calculate(height: 180, weight: 120).toFixedPlace(1);
      expect(resultValue, equals(37.0));
      final result = calc.result();
      expect(result, equals(BMIValue.OBESE_CLASS));
    });

    test("returns correct [BMIValue.UNKNOWN]", () {
      calc.clearResult();
      final result = calc.result();
      expect(result, equals(BMIValue.UNKNOWN));
    });

    test("returns correct [resultString]", () {
      calc.clearResult();
      calc.calculate(height: 180, weight: 100).toFixedPlace(1);
      expect(calc.resultString, equals("30.9"));
    });
  });
}
