import 'package:the_coach/Widgets/widgets.dart';

import 'helpers.dart';

void main() {
  group("StatisticsText", () {
    testWidgets(
      "renders [title] and [number]",
      (tester) async {
        const StatisticsText statisticsText = StatisticsText(
          title: "title",
          number: "number",
        );
        await tester.pumpWidgetEnv(statisticsText);
        expect(find.text("title"), findsOneWidget);
        expect(find.text("number"), findsOneWidget);
        expect(find.byType(Column), findsNothing);
        expect(find.byType(Row), findsOneWidget);
      },
    );
    testWidgets(
      "registers [onPressed]",
      (tester) async {
        bool isPressed = false;
        StatisticsText statisticsText = StatisticsText(
          title: "title",
          number: "number",
          onPressed: () {
            isPressed = true;
          },
        );
        await tester.pumpWidgetEnv(statisticsText);
        await tester.tap(find.byType(StatisticsText));
        expect(isPressed, isTrue);
      },
    );
  });
}
