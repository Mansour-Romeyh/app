import 'package:the_coach/Widgets/joker_list_tile.dart';
import 'helpers.dart';

void main() {
  group("JokerListTile", () {
    testWidgets(
      "renders [JokerListTile]",
      (WidgetTester tester) async {
        Widget jokerListTile = JokerListTile();

        await tester.pumpWidgetEnv(jokerListTile);

        expect(find.byType(JokerListTile), findsOneWidget);
      },
    );
    testWidgets(
      "renders [leading], [trailing] and [title] widgets",
      (WidgetTester tester) async {
        Widget jokerListTile = JokerListTile(
          titleText: "tile_title",
          leading: Icon(Icons.arrow_back),
          trailing: Icon(Icons.arrow_forward),
        );

        await tester.pumpWidgetEnv(jokerListTile);

        expect(find.text("tile_title"), findsOneWidget);

        expect(find.byIcon(Icons.arrow_back), findsOneWidget);

        expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
      },
    );
    testWidgets(
      "registers [onTap] callback",
      (WidgetTester tester) async {
        bool isTapped = false;
        Widget jokerListTile = JokerListTile(
          onTap: () {
            isTapped = true;
          },
        );

        await tester.pumpWidgetEnv(jokerListTile);

        await tester.tap(find.byType(JokerListTile));

        expect(isTapped, isTrue);
      },
    );
  });
}
