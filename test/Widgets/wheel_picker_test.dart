import 'package:the_coach/Widgets/widgets.dart';
import 'package:utilities/utilities.dart';

import 'helpers.dart';

main() {
  //TODO: fix this test
  group("WheelPicker", () {
    testWidgets(
      "renders [delegate.builder] widgets",
      (tester) async {
        final wheelPicker = WheelPicker(
          delegate: ListDelegate(
            itemCount: 8,
            builder: (context, index) {
              return Icon(Icons.ac_unit);
            },
          ),
        );
        await tester.pumpWidgetEnv(
          FloatingActionButton(
            onPressed: () {
              wheelPicker.show(NavigationService.context!);
            },
          ),
        );

        final buttonFinder = find.byType(FloatingActionButton);
        await tester.tap(buttonFinder);
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.byType(WheelPicker));

        //there is four icons visiable at once. not 8
        expect(find.byIcon(Icons.ac_unit), findsNWidgets(4));
      },
    );
  }, skip: true);
}
