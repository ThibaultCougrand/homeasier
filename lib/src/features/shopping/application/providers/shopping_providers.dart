import 'package:homeasier/src/infrastructure/image_picker/dtos/image_picked.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_providers.g.dart';

@Riverpod(keepAlive: true)
class ShoppingListOpenedId extends _$ShoppingListOpenedId {
  @override
  String build() {
    throw UnimplementedError();
  }

  void change(String newValue) {
    state = newValue;
  }
}

@riverpod
class TempProductPhoto extends _$TempProductPhoto {
  @override
  ImagePicked? build() {
    return null;
  }

  void addPhoto(ImagePicked photo) {
    state = photo;
  }
}
