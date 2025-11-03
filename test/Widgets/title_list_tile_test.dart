import 'package:the_coach/Widgets/widgets.dart';

import 'helpers.dart';

const _title = const Key("title_section");

void main() {
  group("TitleListTile", () {
    testWidgets("renders [title] widget with [style]", (tester) async {
      await tester.pumpWidgetEnv(TitleListTile(
        title: "tile_title",
        style: TextStyle(
          fontSize: 22,
          color: Colors.white,
          fontWeight: FontWeight.w300,
        ),
      ));

      final titleFinder = find.byKey(_title);
      expect(titleFinder, findsOneWidget);

      final textWidget = tester.widget<Text>(titleFinder);
      expect(
        textWidget.style,
        isA<TextStyle>()
            .having((style) => style.fontSize, "fontSize", equals(22))
            .having((style) => style.color, "color", equals(Colors.white))
            .having((style) => style.fontWeight, "fontWeight", equals(FontWeight.w300)),
      );
    });

    testWidgets("renders [leading] widget", (tester) async {
      await tester.pumpWidgetEnv(TitleListTile(
        leading: Icon(Icons.access_alarm),
      ));

      expect(find.byIcon(Icons.access_alarm), findsOneWidget);
    });

    //TODO: reconfigure test this when testing `icon_directional.dart`
    testWidgets("renders [Icons.chevron_left] icon when [trailing] is null", (tester) async {
      await tester.pumpWidgetEnv(TitleListTile());
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets("renders [contentPadding]", (tester) async {
      await tester.pumpWidgetEnv(TitleListTile(
        contentPadding: EdgeInsets.only(bottom: 52),
      ));
      final paddingFinder = find.byType(Padding);
      expect(paddingFinder, findsOneWidget);
      final padding = tester.widget<Padding>(paddingFinder);
      expect(
        padding.padding,
        isA<EdgeInsets>().having((padding) => padding.bottom, "padding.bottom", equals(52)),
      );
    });
    testWidgets("registers [onTap] callback", (tester) async {
      bool isTapped = false;
      await tester.pumpWidgetEnv(TitleListTile(
        onTap: () {
          isTapped = true;
        },
      ));

      await tester.tap(find.byType(TitleListTile));

      expect(isTapped, isTrue);
    });
  });
}
