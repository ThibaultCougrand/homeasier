import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/features/shopping/application/providers/shopping_providers.dart';
import 'package:homeasier/src/infrastructure/image_picker/i_image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pick_photo_shopping_use_case.g.dart';

class PickPhotoShoppingUseCase {
  PickPhotoShoppingUseCase(this.ref);

  final Ref ref;

  Future<void> execute() async {
    try {
      final photo = await ref.read(imagePickerProvider).getImageToGalery();
      ref.read(tempProductPhotoProvider.notifier).addPhoto(photo);
    } on IAppException {
      rethrow;
    } catch (e) {
      throw AppException.unknownError();
    }
  }
}

@riverpod
PickPhotoShoppingUseCase pickPhotoShoppingUseCase(
    PickPhotoShoppingUseCaseRef ref) {
  return PickPhotoShoppingUseCase(ref);
}
