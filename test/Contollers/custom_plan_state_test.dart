import 'package:test/test.dart';
import 'package:the_coach/Modules/CustomPlans/custom_plans_module.dart';
import 'package:the_coach/Modules/Misc/models/image_asset.dart';
import 'package:the_coach/Modules/Plans/plans_module.dart';

void main() {
  final dummyPlans1 = List.generate(
    2,
    (index) => Plan(
      id: index,
      name: "name#1",
      description: "description",
      weeksCount: 0,
      assets: ImageAsset.empty(),
    ),
  );
  final dummyPlans2 = List.generate(
    2,
    (index) => Plan(
      id: index,
      name: "name#2",
      description: "description",
      weeksCount: 0,
      assets: ImageAsset.empty(),
    ),
  );
  final dummyPlan = Plan(
    id: 556,
    name: "name",
    description: "description",
    weeksCount: 0,
    assets: ImageAsset.empty(),
  );
  group('CustomPlansState', () {
    test("supports value comparison", () {
      expect(CustomPlansState(), CustomPlansState());
    });
    test("supports value comparison", () {
      expect(
        CustomPlansState(plans: dummyPlans1).copyWith(),
        CustomPlansState(plans: dummyPlans1).copyWith(),
      );
    });

    test("supports value comparison", () {
      expect(
        CustomPlansState(plans: dummyPlans1),
        isNot(CustomPlansState(plans: dummyPlans2)),
      );
    });

    test("supports value comparison", () {
      expect(
        CustomPlansState(state: CPlansState.created, plans: dummyPlans2),
        isNot(CustomPlansState(plans: dummyPlans2)),
      );
    });
    test("supports value comparison", () {
      expect(
        CustomPlansState(plans: dummyPlans2).copyWith(state: CPlansState.created),
        CustomPlansState(state: CPlansState.created, plans: dummyPlans2),
      );
    });

    test("supports value comparison", () {
      expect(
        CustomPlansState(state: CPlansState.created, plans: dummyPlans1).copyWith(plans: dummyPlans2),
        CustomPlansState(state: CPlansState.created, plans: dummyPlans2),
      );
    });
    test("supports value comparison", () {
      expect(
        CustomPlansState(
          state: CPlansState.created,
          plans: dummyPlans1,
          companion: dummyPlan,
        ),
        isNot(CustomPlansState(
          state: CPlansState.created,
          plans: dummyPlans1,
        )),
      );
    });
  });
}
