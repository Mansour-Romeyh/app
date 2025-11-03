import 'package:the_coach/Widgets/widgets.dart';

import '../helpers.dart';

void main() {
  group("separatorSliverChildDelegate()", () {
    testWidgets(
      "renders separatore widgets using the [separatorBuilder] method",
      (tester) async {
        await tester.pumpWidgetEnv(CustomScrollView(
          slivers: [
            SliverList(
              delegate: separatorSliverChildDelegate(
                childCount: 5,
                separatorBuilder: (context, index) => Icon(Icons.person),
                itemBuilder: (context, index) => const SizedBox(),
              ),
            )
          ],
        ));

        expect(find.byType(SliverList), findsOneWidget);
        expect(find.byIcon(Icons.person), findsNWidgets(4));
      },
    );
    testWidgets(
      "renders widgets using the [itemBuilder] method",
      (tester) async {
        await tester.pumpWidgetEnv(CustomScrollView(
          slivers: [
            SliverList(
              delegate: separatorSliverChildDelegate(
                childCount: 8,
                separatorBuilder: (context, index) => const SizedBox(),
                itemBuilder: (context, index) => SizedBox(height: 50, child: Icon(Icons.access_alarm)),
              ),
            )
          ],
        ));
        expect(find.byIcon(Icons.access_alarm), findsNWidgets(8));
      },
    );
  });
}
