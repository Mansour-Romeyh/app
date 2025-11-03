import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:the_coach/Widgets/helpers/MediaController/media_controller.dart';
import 'package:utilities/utilities.dart';

import '../../helpers.dart';

class MockMediaPicker extends Mock implements MediaPicker {}

class MockFile extends Mock implements File {}

main() {
  test(
    "throws [NullMediaController] exception "
    "when not calling [init()]",
    () {
      expect(() => MediaController.instance, throwsA(isA<AppException>()));
    },
  );
  group("MediaController", () {
    late MediaPicker mediaPicker;
    final imageSource = ImageSource.gallery;
    final maxImages = 5;

    setUp(() {
      mediaPicker = MockMediaPicker();
      MediaController.init(mediaPicker);
    });

    tearDown(() {
      MediaController.disposeInstance();
    });

    test("returns null when user cancels single image", () {
      when(() => mediaPicker.pickImage(source: imageSource)).thenAnswer((_) => Future.value());

      expect(MediaController.instance.pickImage(), completion(isNull));
      verify(() => mediaPicker.pickImage(source: imageSource)).called(1);
    });

    test("picks a single image by default", () async {
      when(() => mediaPicker.pickImage(source: imageSource)).thenAnswer((_) => Future.value());
      await MediaController.instance.pickImage();

      verify(() => mediaPicker.pickImage(source: imageSource)).called(1);
      verifyNever(() => mediaPicker.pickImages(maxImages: 5));
    });
    test("throws when picking single image fails", () async {
      final exception = Exception("Oopsy");
      when(() => mediaPicker.pickImage(source: imageSource)).thenThrow(exception);

      expect(
        () async => await MediaController.instance.pickImage(),
        throwsA(exception),
      );
    });
    test("returns a single file when picked successfuly", () async {
      final file = MockFile();
      final filePath = "path/to/file";
      when(() => file.path).thenReturn(filePath);
      when(() => mediaPicker.pickImage(source: imageSource)).thenAnswer((_) async => file);

      var pickedFiles = await MediaController.instance.pickImage();
      expect(pickedFiles, isA<List<File>>());
      expect(pickedFiles!.length, equals(1));
      expect(pickedFiles.first, isA<File>().having((file) => file.path, "path", filePath));
    });

    //#####################   ################

    test("throws an Exception when user pick multiImage", () {
      final exception = Exception("Oops");
      when(() => mediaPicker.pickImages(maxImages: any(named: "maxImages"))).thenThrow(exception);

      expect(
        () async => await MediaController.instance.pickImage(imagesLimit: maxImages),
        throwsA(exception),
      );
    });

    test("returns null when user cancels multiImage", () {
      when(() => mediaPicker.pickImages(maxImages: any(named: "maxImages"))).thenAnswer((_) => Future.value());

      expect(MediaController.instance.pickImage(imagesLimit: maxImages), completion(isNull));
      verify(() => mediaPicker.pickImages(maxImages: maxImages)).called(1);
    });

    test("returns files list when pick successfuly", () async {
      final files = List.generate(maxImages, (index) => File("path/to/$index"));
      when(() => mediaPicker.pickImages(maxImages: any(named: "maxImages"))).thenAnswer((_) async => files);

      var pickedFiles = await MediaController.instance.pickImage(imagesLimit: maxImages);
      expect(pickedFiles, isNotNull);
      expect(pickedFiles, files);
    });
  });
}
