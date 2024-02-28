import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'take_photo_shopping_use_case.g.dart';

class TakePhotoShoppingUseCase {
  TakePhotoShoppingUseCase(this.ref);

  final Ref ref;

  Future<void> execute() async {}
}

@riverpod
TakePhotoShoppingUseCase takePhotoShoppingUseCase(
    TakePhotoShoppingUseCaseRef ref) {
  return TakePhotoShoppingUseCase(ref);
}
