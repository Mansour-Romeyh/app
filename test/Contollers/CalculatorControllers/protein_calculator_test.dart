import 'package:mocktail/mocktail.dart';
import 'package:the_coach/Modules/Utilities/utilities_module.dart';
import 'package:authentication/authentication.dart';
import '../../Widgets/helpers.dart';
import '../helpers.dart';

class MockSpec extends Mock implements Specs {}

void main() {
  group("ProteinCalculator", () {
    late ProteinCalculator calc;
    late Specs specs;
    setUp(() {
      calc = ProteinCalculator();
      specs = MockSpec();

      when(() => specs.noExercise).thenReturn(.8);
      when(() => specs.lowLevelTraining).thenReturn(.9);
      when(() => specs.activeLevelTraining).thenReturn(1.2);
      when(() => specs.sports).thenReturn(1.8);
      when(() => specs.weightTrainingMuscleGain).thenReturn(2.2);
    });

    group("getProtein()", () {
      Gender gender = Gender.male;
      test("return [male] average with [FitnessLevel.NO_EXERCISE]", () {
        expect(
          calc.getProtein(gender, FitnessLevel.NO_EXERCISE, specs),
          equals(.8),
        );
        verify(() => specs.noExercise).called(1);
      });
      test("return [male] average with [FitnessLevel.LOW_LEVEL_TRAINING]", () {
        expect(
          calc.getProtein(gender, FitnessLevel.LOW_LEVEL_TRAINING, specs),
          equals(.9),
        );
        verify(() => specs.lowLevelTraining).called(1);
      });
      test("return [male] average with [FitnessLevel.ACTIVE_LEVEL_TRAINING]", () {
        expect(
          calc.getProtein(gender, FitnessLevel.ACTIVE_LEVEL_TRAINING, specs),
          equals(1.2),
        );
        verify(() => specs.activeLevelTraining).called(1);
      });
      test("return [male] average with [FitnessLevel.SPORTS]", () {
        expect(
          calc.getProtein(gender, FitnessLevel.SPORTS, specs),
          equals(1.8),
        );
        verify(() => specs.sports).called(1);
      });
      test("return [male] average with [FitnessLevel.WEIGHT_TRAINING]", () {
        expect(
          calc.getProtein(gender, FitnessLevel.WEIGHT_TRAINING, specs),
          equals(2.2),
        );
        verify(() => specs.weightTrainingMuscleGain).called(1);
      });
    });

    group("calculate()", () {
      group("Gender [Male]", () {
        Gender gender = Gender.male;
        test("returns correct protine intake with [FitnessLevel.NO_EXERCISE]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.NO_EXERCISE,
                )
                .toFixedPlace(0),
            equals(40),
          );
        });
        test("returns correct protine intake with [FitnessLevel.LOW_LEVEL_TRAINING]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.LOW_LEVEL_TRAINING,
                )
                .toFixedPlace(0),
            equals(45),
          );
        });
        test("returns correct protine intake with [FitnessLevel.ACTIVE_LEVEL_TRAINING]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.ACTIVE_LEVEL_TRAINING,
                )
                .toFixedPlace(),
            equals(60),
          );
        });
        test("returns correct protine intake with [FitnessLevel.SPORTS]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.SPORTS,
                )
                .toFixedPlace(),
            equals(90),
          );
        });
        test("returns correct protine intake with [FitnessLevel.WEIGHT_TRAINING]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.WEIGHT_TRAINING,
                )
                .toFixedPlace(),
            equals(110),
          );
        });
      });

      group("Gender [Female]", () {
        Gender gender = Gender.female;
        test("returns correct protine intake with [FitnessLevel.NO_EXERCISE]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.NO_EXERCISE,
                )
                .toFixedPlace(0),
            equals(40),
          );
        });
        test("returns correct protine intake with [FitnessLevel.LOW_LEVEL_TRAINING]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.LOW_LEVEL_TRAINING,
                )
                .toFixedPlace(0),
            equals(45),
          );
        });
        test("returns correct protine intake with [FitnessLevel.ACTIVE_LEVEL_TRAINING]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.ACTIVE_LEVEL_TRAINING,
                )
                .toFixedPlace(),
            equals(60),
          );
        });
        test("returns correct protine intake with [FitnessLevel.SPORTS]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.SPORTS,
                )
                .toFixedPlace(),
            equals(70),
          );
        });
        test("returns correct protine intake with [FitnessLevel.WEIGHT_TRAINING]", () {
          calc.clearResult();
          expect(
            calc
                .calculate(
                  weight: 50,
                  gender: gender,
                  level: FitnessLevel.WEIGHT_TRAINING,
                )
                .toFixedPlace(),
            equals(90),
          );
        });
      });
    });
  });
}
