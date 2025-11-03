import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:the_coach/Widgets/widgets.dart';

class _MyApp extends StatelessWidget {
  final Widget child;
  const _MyApp({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) => MaterialApp(home: child);
}

class _DummyScreen extends StatefulWidget {
  final ValueChanged<bool> onFavChanged;
  const _DummyScreen({
    Key? key,
    required this.onFavChanged,
  }) : super(key: key);
  @override
  State<_DummyScreen> createState() => _DummyScreenState();
}

class _DummyScreenState extends State<_DummyScreen> {
  bool _isFav = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FavoriteTextButton(
          isFav: _isFav,
          key: Key("favorite_button"),
          title: "button_title",
          onPressed: (fav) {
            setState(() => _isFav = fav);
            widget.onFavChanged.call(_isFav);
          },
        ),
      ),
    );
  }
}

void main() {
  testWidgets("Test [FavoriteTextButton]", (WidgetTester tester) async {
    Key _buttonKey = Key("favorite_button");

    bool isFavorite = false;

    await tester.pumpWidget(_MyApp(
        child: _DummyScreen(
      onFavChanged: (value) => isFavorite = value,
    )));

    expect(find.byKey(_buttonKey), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border_sharp), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    //Tap button
    await tester.tap(find.byKey(_buttonKey));
    await tester.pump();

    expect(isFavorite, isTrue);

    expect(find.byIcon(Icons.favorite_border_sharp), findsNothing);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}
