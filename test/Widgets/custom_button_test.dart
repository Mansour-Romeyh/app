import 'package:flutter/cupertino.dart';
import 'package:the_coach/Widgets/widgets.dart';

import 'helpers.dart';

const _overlay = Key("CustomButton_overlay");

class _MyApp extends StatefulWidget {
  const _MyApp({Key? key}) : super(key: key);

  @override
  __MyAppState createState() => __MyAppState();
}

class __MyAppState extends State<_MyApp> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          CustomButton(
            onPressed: null,
            isLoading: isLoading,
            child: Text("button_title"),
          ),
          IconButton(
            onPressed: () {
              setState(() => isLoading = !isLoading);
            },
            icon: Icon(Icons.ac_unit),
          ),
        ],
      ),
    );
  }
}

void main() {
  group("CustomButton", () {
    testWidgets(
      "renders [child]",
      (tester) async {
        const CustomButton _button = const CustomButton(
          child: const Text("hello_world"),
          onPressed: null,
        );
        await tester.pumpWidgetEnv(_button);
        expect(find.text("hello_world"), findsOneWidget);
      },
    );
    testWidgets(
      "registers [onTap] callback",
      (tester) async {
        bool isTapped = false;
        CustomButton _button = CustomButton(
          child: const Text("hello_world"),
          onPressed: () => isTapped = true,
        );
        await tester.pumpWidgetEnv(_button);
        await tester.tap(find.byType(CustomButton));

        expect(isTapped, isTrue);
      },
    );

    testWidgets(
      "doesn't register [onTap] callback when [isLoading] is True",
      (tester) async {
        bool isTapped = false;
        CustomButton _button = CustomButton(
          isLoading: true,
          child: const Text("hello_world"),
          onPressed: () => isTapped = true,
        );
        await tester.pumpWidgetEnv(_button);
        await tester.tap(find.byType(CustomButton));

        expect(isTapped, isFalse);
      },
    );

    testWidgets(
      "renders default loading indicator [CircularProgressIndicator] "
      "when [isLoading] is True",
      (tester) async {
        const CustomButton _button = const CustomButton(
          isLoading: true,
          child: const Text("hello_world"),
          onPressed: null,
        );
        await tester.pumpWidgetEnv(_button);

        final loadingIndicatorFinder = find.byType(CircularProgressIndicator);

        await tester.ensureVisible(loadingIndicatorFinder);
        expect(loadingIndicatorFinder, findsOneWidget);
      },
    );

    testWidgets(
      "doesn't render default loading indicator [CircularProgressIndicator] "
      "when [isLoading] is False",
      (tester) async {
        const CustomButton _button = const CustomButton(
          isLoading: false,
          child: const Text("hello_world"),
          onPressed: null,
        );
        await tester.pumpWidgetEnv(_button);
        expect(find.byType(CircularProgressIndicator), findsNothing);
      },
    );

    testWidgets(
      "renders [progressIndicator] "
      "when [isLoading] is True",
      (tester) async {
        const CustomButton _button = const CustomButton(
          isLoading: true,
          child: const Text("hello_world"),
          onPressed: null,
          progressIndicator: CupertinoActivityIndicator(),
        );
        await tester.pumpWidgetEnv(_button);
        expect(find.byType(CircularProgressIndicator), findsNothing);
        expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
      },
    );

    testWidgets(
      "changes loading state when changing [isLoading] to True "
      "and trigger [didUpdateWidget]",
      (tester) async {
        await tester.pumpWidgetEnv(_MyApp());
        expect(find.byType(CircularProgressIndicator), findsNothing);

        await tester.tap(find.byIcon(Icons.ac_unit));
        await tester.pump();

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets(
      "refueses any user taps or long press when"
      "when [enabled] is False",
      (tester) async {
        bool isTapped = false;
        CustomButton _button = CustomButton(
          enabled: false,
          child: const Text("hello_world"),
          onPressed: () {
            isTapped = true;
          },
        );
        await tester.pumpWidgetEnv(_button);

        await tester.tap(find.byType(CustomButton));

        expect(isTapped, isFalse);

        expect(find.byKey(_overlay), findsOneWidget);
      },
    );
  });
}
