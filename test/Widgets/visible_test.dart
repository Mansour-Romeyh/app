import 'package:the_coach/Widgets/widgets.dart';

import 'helpers.dart';

void main() {
  group("Visible", () {
    testWidgets(
      "renders only [child] when [predicate] return true",
      (tester) async {
        final valueListenable = ValueNotifier<String>("hello");
        await tester.pumpWidgetEnv(
          Visible<String>(
            valueListenable: valueListenable,
            child: Icon(Icons.person),
            replacement: Icon(Icons.star_outline),
            predicate: (context, value) {
              return value.length > 4;
            },
          ),
        );

        expect(find.byIcon(Icons.person), findsOneWidget);
        expect(find.byIcon(Icons.star_outline), findsNothing);
      },
    );
    testWidgets(
      "renders only [replacment] when [predicate] return false",
      (tester) async {
        final valueListenable = ValueNotifier<String>("hello");
        await tester.pumpWidgetEnv(
          Visible<String>(
            valueListenable: valueListenable,
            child: Icon(Icons.person),
            replacement: Icon(Icons.star_outline),
            predicate: (context, value) {
              return value.length < 4;
            },
          ),
        );

        expect(find.byIcon(Icons.person), findsNothing);
        expect(find.byIcon(Icons.star_outline), findsOneWidget);
      },
    );

    testWidgets(
      "listens to [valueListenable] and render the correct widget",
      (tester) async {
        final valueListenable = ValueNotifier<String>("world");

        await tester.pumpWidgetEnv(
          Visible<String>(
            valueListenable: valueListenable,
            child: Icon(Icons.person),
            replacement: Icon(Icons.star_outline),
            predicate: (context, value) {
              return value.length > 4;
            },
          ),
        );

        expect(find.byIcon(Icons.person), findsOneWidget);
        expect(find.byIcon(Icons.star_outline), findsNothing);

        valueListenable.value = "wor";

        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.person), findsNothing);
        expect(find.byIcon(Icons.star_outline), findsOneWidget);
      },
    );

    testWidgets(
      "renders ony [child] when [enable] is false",
      (tester) async {
        final valueListenable = ValueNotifier<String>("world");

        await tester.pumpWidgetEnv(
          Visible<String>(
            enable: false,
            valueListenable: valueListenable,
            child: Icon(Icons.person),
            replacement: Icon(Icons.star_outline),
            predicate: (context, value) {
              return value.length > 4;
            },
          ),
        );

        expect(find.byIcon(Icons.person), findsOneWidget);
        expect(find.byIcon(Icons.star_outline), findsNothing);

        valueListenable.value = "wor";

        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.person), findsOneWidget);
        expect(find.byIcon(Icons.star_outline), findsNothing);
      },
    );
  });
}
