import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/features/shopping/domain/product_category/product_category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_category_animation.freezed.dart';
part 'shopping_list_category_animation.g.dart';

@Riverpod(keepAlive: true)
class ShoppingListCategoryAnimation extends _$ShoppingListCategoryAnimation {
  @override
  ShoppingListCategoryAnimationValue build(ProductCategory category) {
    return ShoppingListCategoryAnimationValue(
      isOpened: false,
      isAnimated: false,
      opacity: 0,
      openDuration: const Duration(milliseconds: 300),
      elasticDuration: const Duration(milliseconds: 1500),
      opacityDuration: const Duration(milliseconds: 150),
    );
  }

  static const Duration delay = Duration(milliseconds: 20);

  void toggleAnim() {
    if (!state.isOpened) {
      state = state.copyWith(isOpened: true, isAnimated: true);
      Timer(state.openDuration, () => state = state.copyWith(opacity: 1));
      Timer(
        state.openDuration + state.opacityDuration,
        () => state = state.copyWith(isAnimated: false),
      );
    } else {
      state = state.copyWith(opacity: 0, isAnimated: true);
      Timer(
        const Duration(milliseconds: 120),
        () => state = state.copyWith(isOpened: false),
      );
      Timer(
        state.openDuration + delay,
        () => state = state.copyWith(isAnimated: false),
      );
    }
  }
}

@freezed
class ShoppingListCategoryAnimationValue
    with _$ShoppingListCategoryAnimationValue {
  factory ShoppingListCategoryAnimationValue({
    required bool isOpened,
    required bool isAnimated,
    required double opacity,
    required Duration openDuration,
    required Duration elasticDuration,
    required Duration opacityDuration,
  }) = _ShoppingListCategoryAnimationValue;
}
