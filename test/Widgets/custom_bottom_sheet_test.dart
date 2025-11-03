import 'package:the_coach/Widgets/widgets.dart';

import 'helpers.dart';

const _sizedBox = const Key("place_holder_box");
const _preBuiltTitleText = const Key("pre_built_title");
const _list = const Key("list");

class _MyApp extends StatelessWidget {
  const _MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        CustomBottomSheet(
          delegate: BottomSheetDelegate(),
        ).show(context);
      },
      icon: Icon(Icons.search),
    );
  }
}

void main() {
  group("showCustomBottomSheet", () {
    testWidgets(
      "renders [CustomButtomSheet] when calling [showCustomBottomSheet]",
      (tester) async {
        await tester.pumpWidgetEnv(_MyApp());
        await tester.tap(find.byIcon(Icons.search));
        await tester.pumpAndSettle();
        expect(find.byType(CustomBottomSheet), findsOneWidget);
      },
    );
  });

  group('CustomButtomSheet', () {
    testWidgets(
      "renders [title] with [titleStyle]",
      (tester) async {
        final sheetTitle = "sheet_title";
        final sheetTitleStyle = TextStyle(
          fontSize: 20,
          color: Colors.black,
        );
        await tester.pumpWidgetEnv(CustomBottomSheet(
          delegate: BottomSheetDelegate(
            title: sheetTitle,
            titleStyle: sheetTitleStyle,
          ),
        ));

        final finder = find.text("sheet_title");
        expect(finder, findsOneWidget);

        final titleText = tester.widget<Text>(finder);
        expect(
          titleText.style,
          isA<TextStyle>()
              .having((style) => style.fontSize, "fontSize", 20)
              .having((style) => style.color, "color", Colors.black),
        );
      },
    );

    testWidgets(
      "renders [header] when [title] is not null",
      (tester) async {
        final headerText = "this_is_header";
        await tester.pumpWidgetEnv(CustomBottomSheet(
          delegate: BottomSheetDelegate(
            header: Text(headerText),
          ),
        ));
        expect(find.byKey(_preBuiltTitleText), findsNothing);
        expect(find.text("this_is_header"), findsOneWidget);
      },
    );

    testWidgets(
      "renders placeholder [SizedBox] as body when [body] "
      "and [listDelegate] are null",
      (tester) async {
        await tester.pumpWidgetEnv(CustomBottomSheet(
          delegate: BottomSheetDelegate(),
        ));
        expect(find.byKey(_sizedBox), findsOneWidget);
      },
    );

    group(
      "using body",
      () {
        testWidgets(
          "renders [body]",
          (tester) async {
            await tester.pumpWidgetEnv(CustomBottomSheet(
              delegate: BottomSheetDelegate(
                body: Container(key: Key("body")),
              ),
            ));
            expect(find.byKey(Key("body")), findsOneWidget);
            expect(find.byKey(_sizedBox), findsNothing);
          },
        );

        testWidgets(
          "renders [body] when [listDelegate] is not null",
          (tester) async {
            await tester.pumpWidgetEnv(CustomBottomSheet(
              delegate: BottomSheetDelegate(
                body: Container(key: Key("body")),
                listDelegate: ListDelegate(
                  itemCount: 5,
                  builder: (c, i) => const Icon(Icons.ac_unit),
                ),
              ),
            ));
            expect(find.byKey(Key("body")), findsOneWidget);
            expect(find.byIcon(Icons.ac_unit), findsNothing);
          },
        );
      },
    );

    group(
      "using listDelegate",
      () {
        testWidgets(
          "renders [listDelegate] when [body] is null",
          (tester) async {
            await tester.pumpWidgetEnv(CustomBottomSheet(
              delegate: BottomSheetDelegate(
                listDelegate: ListDelegate(
                  itemCount: 5,
                  builder: (c, i) => const Icon(Icons.add_call),
                ),
              ),
            ));

            expect(find.byIcon(Icons.add_call), findsNWidgets(5));
          },
        );
        testWidgets(
          "renders [padding] in [listDelegate]",
          (tester) async {
            await tester.pumpWidgetEnv(CustomBottomSheet(
              delegate: BottomSheetDelegate(
                listDelegate: ListDelegate(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  itemCount: 1,
                  builder: (c, i) => const Icon(Icons.person),
                  separatorBuilder: (c, i) => const Icon(Icons.sailing),
                ),
              ),
            ));

            final list = tester.widget<ListView>(find.byKey(_list));
            expect(list.padding!.vertical, equals(12.0));
          },
        );

        testWidgets(
          "renders [separatorBuilder] in [listDelegate]",
          (tester) async {
            await tester.pumpWidgetEnv(CustomBottomSheet(
              delegate: BottomSheetDelegate(
                listDelegate: ListDelegate(
                  itemCount: 5,
                  builder: (c, i) => const Icon(Icons.person),
                  separatorBuilder: (c, i) => const Icon(Icons.sailing),
                ),
              ),
            ));

            expect(find.byIcon(Icons.person), findsNWidgets(5));
            expect(find.byIcon(Icons.sailing), findsNWidgets(4));
          },
        );
      },
    );
  });
}
