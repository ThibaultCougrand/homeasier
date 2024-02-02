import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_category_animation.freezed.dart';
part 'shopping_list_category_animation.g.dart';

@riverpod
class ShoppingListCategoryAnimation extends _$ShoppingListCategoryAnimation {
  @override
  ShoppingListCategoryAnimationValue build(ProductCategory category) {
    return ShoppingListCategoryAnimationValue(
      isOpened: false,
      opacity: 0,
      openDuration: const Duration(milliseconds: 300),
      opacityDuration: const Duration(milliseconds: 150),
    );
  }

  void toggleAnim() {
    if (!state.isOpened) {
      state = state.copyWith(isOpened: true);
      Timer(state.openDuration, () => state = state.copyWith(opacity: 1));
    } else {
      state = state.copyWith(opacity: 0);
      Timer(
        const Duration(milliseconds: 120),
        () => state = state.copyWith(isOpened: false),
      );
    }
  }
}

@freezed
class ShoppingListCategoryAnimationValue
    with _$ShoppingListCategoryAnimationValue {
  factory ShoppingListCategoryAnimationValue({
    required bool isOpened,
    required double opacity,
    required Duration openDuration,
    required Duration opacityDuration,
  }) = _ShoppingListCategoryAnimationValue;
}
