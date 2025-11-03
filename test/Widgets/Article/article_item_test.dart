import 'package:the_coach/Widgets/widgets.dart';
import '../helpers.dart';

const _dummyImagePath =
    "https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Fpixy.org%2Fsrc%2F480%2F4800346.jpg&f=1&nofb=1";

void main() {
  group("ArticleItem", () {
    testWidgets("renders [title]", (tester) async {
      ArticleItem _item = const ArticleItem(
        title: "title",
        imagePath: _dummyImagePath,
      );
      await tester.pumpWidgetEnv(_item);

      expect(find.text("title"), findsOneWidget);
    });
    testWidgets("registers [onTap] callback", (tester) async {
      bool isTapped = false;
      ArticleItem _item = ArticleItem(
        title: "title",
        imagePath: _dummyImagePath,
        onTap: () {
          isTapped = true;
        },
      );
      await tester.pumpWidgetEnv(_item);
      await tester.tap(find.byType(ArticleItem));

      expect(isTapped, isTrue);
    });
  }, skip: true);
}
