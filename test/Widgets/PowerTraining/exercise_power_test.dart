import 'package:the_coach/Widgets/widgets.dart';
import '../helpers.dart';

const _dummyImagePath =
    "https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Fpixy.org%2Fsrc%2F480%2F4800346.jpg&f=1&nofb=1";

void main() {
  group("ExerciseListTile", () {
    testWidgets("renders [title]", (tester) async {
      ExerciseListTile _item = const ExerciseListTile(
        title: "title",
        imagePath: _dummyImagePath,
      );
      await tester.pumpWidgetEnv(_item);

      expect(find.text("title"), findsOneWidget);
    });
    testWidgets("registers [onTap] callback", (tester) async {
      bool isTapped = false;
      ExerciseListTile _item = ExerciseListTile(
        title: "title",
        imagePath: _dummyImagePath,
        onTap: () {
          isTapped = true;
        },
      );
      await tester.pumpWidgetEnv(_item);
      await tester.tap(find.byType(ExerciseListTile));

      expect(isTapped, isTrue);
    });
  }, skip: true);
  group("ExercisePower", () {
    testWidgets(
      "renders [title]",
      (tester) async {
        final ExercisePower _exercisePower = const ExercisePower(title: "title");
        await tester.pumpWidgetEnv(_exercisePower);
        expect(find.text("title"), findsOneWidget);
      },
    );
    testWidgets(
      "renders 2 [amber] color bolts and [Icons.bolt_sharp] "
      "when power level is 2",
      (tester) async {
        final ExercisePower _exercisePower = const ExercisePower(
          title: "title",
          powerLevel: 2,
        );
        await tester.pumpWidgetEnv(_exercisePower);
        expect(find.byIcon(Icons.bolt_sharp), findsNWidgets(2));
        expect(find.byIcon(Icons.bolt), findsNWidgets(1));
      },
    );
    testWidgets(
      "renders 1 [amber] color bolts and [Icons.bolt_sharp] "
      "when power level is 1",
      (tester) async {
        final ExercisePower _exercisePower = const ExercisePower(
          title: "title",
          powerLevel: 1,
        );
        await tester.pumpWidgetEnv(_exercisePower);
        expect(find.byIcon(Icons.bolt_sharp), findsNWidgets(1));
        expect(find.byIcon(Icons.bolt), findsNWidgets(2));
      },
    );
  });
}
