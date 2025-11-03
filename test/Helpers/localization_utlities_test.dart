import '../Widgets/helpers.dart';
import 'package:utilities/utilities.dart';

void main() {
  group("CheckCurrentLanguage", () {
    test(
      "checks the current locale if it is [Arabic]",
      () {
        expect(Locale("ar", "EG").isArabic, isTrue);
        expect(Locale("ar").isArabic, isTrue);
        expect(Locale("AR", "EG").isArabic, isTrue);
        expect(Locale("ar", "SA").isArabic, isTrue);
        expect(Locale("nb").isArabic, isFalse);
      },
    );
    test(
      "checks the current locale if it is [English]",
      () {
        expect(Locale("en", "US").isEnglish, isTrue);
        expect(Locale("en").isEnglish, isTrue);
        expect(Locale("EN", "US").isEnglish, isTrue);
        expect(Locale("en", "UK").isEnglish, isTrue);
        expect(Locale("nb").isEnglish, isFalse);
      },
    );
  });
}
