import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_input_animation.freezed.dart';
part 'shopping_list_input_animation.g.dart';

@riverpod
class ShoppingListInputAnimation extends _$ShoppingListInputAnimation {
  @override
  ShoppingListInputAnimationValue build() {
    return ShoppingListInputAnimationValue(
      isOpened: false,
      overlayColor: Colors.transparent,
      overlaySize: 0,
    );
  }

  void toggleAnim() {
    if (!state.isOpened) {
      state = state.copyWith(
        isOpened: true,
        overlaySize: double.maxFinite,
        overlayColor: Colors.grey.withOpacity(0.7),
      );
    } else {
      state = state.copyWith(
        isOpened: false,
        overlaySize: 0,
        overlayColor: Colors.transparent,
      );
    }
  }
}

@freezed
class ShoppingListInputAnimationValue with _$ShoppingListInputAnimationValue {
  factory ShoppingListInputAnimationValue({
    required bool isOpened,
    @Default(Duration(milliseconds: 500)) Duration duration,
    required Color overlayColor,
    required double overlaySize,
  }) = _ShoppingListInputAnimationValue;
}
