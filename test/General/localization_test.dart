import 'package:easy_localization/easy_localization.dart';
import 'package:easy_localization/src/localization.dart';
import 'package:easy_logger/easy_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:the_coach/generated/codegen_loader.g.dart';
import 'package:the_coach/generated/locale_keys.g.dart';

const _kLocalizationPath = "assets/translations/";
const _kArablicPath = _kLocalizationPath + "ar-EG.json";
const _kEnglishPath = _kLocalizationPath + "en-US.json";

late BuildContext _context;

class _MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      home: _MyWidget(),
    );
  }
}

class _MyWidget extends StatelessWidget {
  @override
  Widget build(context) {
    _context = context;
    return Scaffold(
      body: Column(
        children: <Widget>[
          Text('test').tr(),
          Text('day').plural(1),
        ],
      ),
    );
  }
}

void main() async {
  SharedPreferences.setMockInitialValues({});

  EasyLocalization.logger.enableLevels = <LevelMessages>[
    LevelMessages.error,
  ];

  await EasyLocalization.ensureInitialized();

  Widget setupWidgetEnvironment({required Widget child}) {
    return EasyLocalization(
      supportedLocales: [
        Locale('ar', 'EG'),
        Locale('en', 'US'),
      ],
      path: 'assets/translations',
      fallbackLocale: Locale('ar', 'EG'),
      startLocale: Locale('ar', 'EG'),
      assetLoader: CodegenLoader(),
      child: child,
    );
  }

  group("Localization Tests", () {
    test("Check if the Localization files exist", () {
      expect(rootBundle.loadString(_kArablicPath), completion(isA<String>()));
      expect(rootBundle.loadString(_kEnglishPath), completion(isA<String>()));
    });

    testWidgets("Test current locale and set locale", (tester) async {
      await tester.pumpWidget(setupWidgetEnvironment(child: _MyApp()));

      await tester.pump();

      expect(_context, isNotNull);

      expect(_context.supportedLocales, [Locale('ar', 'EG'), Locale('en', 'US')]);
      expect(_context.locale, Locale('ar', 'EG'));
      expect(_context.fallbackLocale, Locale('ar', 'EG'));

      var en = Locale('en', 'US');
      await _context.setLocale(en);
      expect(_context.locale, en);
    });

    test("Test [LocaleKeys] {Arabic}", () {
      expect(Localization.instance.tr(LocaleKeys.TEST_ONLY_happy), "سعيد");
      expect(Localization.instance.tr(LocaleKeys.TEST_ONLY_computer95), "حاسوب95");
      expect(Localization.instance.tr(LocaleKeys.TEST_ONLY_name, namedArgs: {"name": "احمد"}), "اسمي احمد");
      expect(Localization.instance.tr(LocaleKeys.TEST_ONLY_age, args: ["25"]), "عمري 25");
    });
  });
}
