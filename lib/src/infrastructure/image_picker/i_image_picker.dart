import 'package:homeasier/src/infrastructure/image_picker/dtos/image_picked.dart';
import 'package:homeasier/src/infrastructure/image_picker/image_picker/my_image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'i_image_picker.g.dart';

abstract class IImagePicker {
  Future<ImagePicked> getImageToGalery();
  Future<ImagePicked> takeNewImage();
}

@Riverpod(keepAlive: true)
IImagePicker imagePicker(ImagePickerRef ref) {
  return MyImagePicker();
}
