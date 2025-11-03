import 'package:the_coach/Widgets/widgets.dart';

import 'helpers.dart';

void main() {
  group("FavoriteIcon", () {
    testWidgets("renders [Icons.favorite] when [isFav] equals true", (tester) async {
      FavoriteIcon _item = const FavoriteIcon(
        isFav: true,
      );
      await tester.pumpWidgetEnv(_item);

      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.byIcon(Icons.favorite_border_sharp), findsNothing);
    });
    testWidgets("renders [Icons.favorite_border_sharp] when [isFav] equals false", (tester) async {
      FavoriteIcon _item = const FavoriteIcon(isFav: false);
      await tester.pumpWidgetEnv(_item);

      expect(find.byIcon(Icons.favorite), findsNothing);
      expect(find.byIcon(Icons.favorite_border_sharp), findsOneWidget);
    });
  });
}
