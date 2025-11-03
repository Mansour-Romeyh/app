import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:the_coach/Widgets/helpers/MediaController/media_controller.dart';
import 'package:utilities/utilities.dart';

import '../../helpers.dart';

const _mediaSourceText = const Key("localization_mediaSource");
const _cameraText = const Key("localization_camera");
const _libraryText = const Key("localization_library");

class MockMediaPicker extends Mock implements MediaPicker {}

class MockFile extends Mock implements File {}

extension on WidgetTester {
  Text get getMediaSourceText {
    return this.widget<Text>(find.byKey(_mediaSourceText));
  }

  Text get getCameraText {
    return this.widget<Text>(find.byKey(_cameraText));
  }

  Text get getLibraryText {
    return this.widget<Text>(find.byKey(_libraryText));
  }
}

main() {
  group("MediaController views", () {
    late MediaPicker mediaPicker;
    final imageSource = ImageSource.gallery;

    setUp(() {
      mediaPicker = MockMediaPicker();
      MediaController.init(mediaPicker);
    });

    tearDown(() {
      MediaController.disposeInstance();
    });

    testWidgets(
      "returns correct [imageSource] form picker sheet",
      (tester) async {
        final file = MockFile();
        when(() => mediaPicker.pickImage(source: imageSource)).thenAnswer((_) async => file);
        await tester.pumpWidgetEnv(
          FloatingActionButton(
            onPressed: () => MediaController.instance.openSheetAndPickImage(NavigationService.context!),
          ),
        );

        final buttonFinder = find.byType(FloatingActionButton);
        await tester.tap(buttonFinder);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(_libraryText));
        await tester.pumpAndSettle();

        verify(() => mediaPicker.pickImage(source: imageSource)).called(1);
      },
    );

    testWidgets(
      "renders default picker sheet labels in [English]",
      (tester) async {
        const english = const EnglishPickerLocale();
        await tester.pumpWidgetEnv(
          FloatingActionButton(
            onPressed: () {
              MediaController.instance.openSheetAndPickImage(NavigationService.context!);
            },
          ),
        );
        final buttonFinder = find.byType(FloatingActionButton);
        await tester.tap(buttonFinder);
        await tester.pumpAndSettle();

        expect(
          tester.getMediaSourceText,
          isA<Text>().having((text) => text.data, "mediaSource Text", english.mediaSource),
        );
        expect(
          tester.getLibraryText,
          isA<Text>().having((text) => text.data, "Library Text", english.library),
        );
        expect(
          tester.getCameraText,
          isA<Text>().having((text) => text.data, "Camera Text", english.camera),
        );
      },
    );

    testWidgets(
      "renders default picker sheet labels in [Arabic]",
      (tester) async {
        const arabic = const ArabicPickerLocale();
        await tester.pumpWidgetEnv(
          FloatingActionButton(
            onPressed: () {
              MediaController.instance.openSheetAndPickImage(NavigationService.context!);
            },
          ),
        );

        MediaController.instance.localization = arabic;
        final buttonFinder = find.byType(FloatingActionButton);
        await tester.tap(buttonFinder);
        await tester.pumpAndSettle();

        expect(
          tester.getMediaSourceText,
          isA<Text>().having((text) => text.data, "mediaSource Text", arabic.mediaSource),
        );
        expect(
          tester.getLibraryText,
          isA<Text>().having((text) => text.data, "Library Text", arabic.library),
        );
        expect(
          tester.getCameraText,
          isA<Text>().having((text) => text.data, "Camera Text", arabic.camera),
        );
      },
    );
  });
}
