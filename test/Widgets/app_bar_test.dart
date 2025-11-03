import 'package:the_coach/Widgets/widgets.dart';
import 'package:utilities/utilities.dart';

import 'helpers.dart';

const _appbar = const Key("global_appbar");
const _sliverAppbar = const Key("global_sliver_appbar");

class _MyApp extends StatelessWidget {
  final PreferredSizeWidget? appbar;
  final Widget? sliver;
  const _MyApp({
    Key? key,
    this.appbar,
    this.sliver,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: NavigationService.navigatorKey,
      home: Scaffold(
        appBar: appbar,
        body: CustomScrollView(
          slivers: [
            sliver ?? const SliverToBoxAdapter(),
          ],
        ),
      ),
    );
  }
}

main() {
  group("CAppBar", () {
    testWidgets(
      "renders [Appbar] by default",
      (tester) async {
        await tester.pumpWidget(
          _MyApp(
            appbar: CAppBar(),
          ),
        );
        await tester.ensureVisible(find.byKey(_appbar));
        expect(find.byKey(_sliverAppbar), findsNothing);
      },
    );
    testWidgets(
      "renders [SliverAppBar] when supplying a [sliverStyle]",
      (tester) async {
        await tester.pumpWidget(
          _MyApp(
            sliver: CAppBar(
              sliverStyle: SliverStyle(),
            ),
          ),
        );
        await tester.ensureVisible(find.byKey(_sliverAppbar));
        expect(find.byKey(_appbar), findsNothing);
      },
    );

    testWidgets(
      "renders [Sliver Appbar] with [sliverStyle]",
      (tester) async {
        await tester.pumpWidget(
          _MyApp(
            sliver: CAppBar(
              sliverStyle: SliverStyle(
                floating: false,
                pinned: true,
                snap: false,
              ),
            ),
          ),
        );
        var sliverAppBarFinder = find.byKey(_sliverAppbar);
        await tester.ensureVisible(sliverAppBarFinder);

        final sliverAppBar = tester.widget<SliverAppBar>(sliverAppBarFinder);
        expect(sliverAppBar.floating, isFalse);
        expect(sliverAppBar.pinned, isTrue);
        expect(sliverAppBar.snap, isFalse);
      },
    );
  });
}
