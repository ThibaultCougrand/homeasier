import 'dart:io';

import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/image_picker_exception.dart';
import 'package:homeasier/src/infrastructure/image_picker/dtos/image_picked.dart';
import 'package:homeasier/src/infrastructure/image_picker/i_image_picker.dart';
import 'package:image_picker/image_picker.dart';

class MyImagePicker implements IImagePicker {
  @override
  Future<ImagePicked> getImageToGalery() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 50,
      );
      if (image == null) {
        throw ImagePickerException.noPhotoPicked();
      }
      final imageBytes = await image.readAsBytes();
      return ImagePicked(
        file: File(image.path),
        fileBytes: imageBytes,
        extention: image.path.split(".").last,
      );
    } on ImagePickerException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }

  @override
  Future<ImagePicked> takeNewImage() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 50,
      );
      if (image == null) {
        throw ImagePickerException.noPhotoTaken();
      }
      final imageBytes = await image.readAsBytes();
      return ImagePicked(
        file: File(image.path),
        fileBytes: imageBytes,
        extention: image.path.split(".").last,
      );
    } on ImagePickerException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}
