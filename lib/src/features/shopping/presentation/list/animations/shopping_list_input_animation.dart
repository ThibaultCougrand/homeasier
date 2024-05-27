import 'dart:async';

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shopping_list_input_animation.freezed.dart';
part 'shopping_list_input_animation.g.dart';

@riverpod
class ShoppingListInputAnimation extends _$ShoppingListInputAnimation {
  static double switchHeight = 60;
  static double inputHeight = 0;
  static double dropdownHeight = 100;

  @override
  ShoppingListInputAnimationValue build() {
    return ShoppingListInputAnimationValue(
      isOpened: false,
      openDuration: const Duration(milliseconds: 250),
      overlayColor: Colors.transparent,
      overlaySize: 0,
      containerHeight: 50,
      containerPadding: EdgeInsets.zero,
      opacityDuration: const Duration(milliseconds: 150),
      isAnimated: false,
      switchOpacity: 0,
      switchHeight: 0,
      switchPadding: EdgeInsets.zero,
      dropdownOpacity: 0,
      dropdownHeight: 0,
      dropdownPadding: EdgeInsets.zero,
      isProduct: true,
    );
  }

  static const Duration delay = Duration(milliseconds: 20);

  void toggleAnim() {
    if (!state.isOpened) {
      state = state.copyWith(
        isOpened: true,
        isAnimated: true,
        overlaySize: double.maxFinite,
        overlayColor: Colors.grey.withOpacity(0.7),
        containerHeight: 250,
        containerPadding: const EdgeInsets.all(AppSizes.p12),
      );
      Timer(state.opacityDuration, () {
        state = state.copyWith(
          switchHeight: switchHeight,
          switchPadding: const EdgeInsets.symmetric(vertical: AppSizes.p16),
          dropdownHeight: state.isProduct ? dropdownHeight : 0,
          dropdownPadding: state.isProduct
              ? const EdgeInsets.all(AppSizes.p20)
              : EdgeInsets.zero,
        );
      });
      Timer(state.openDuration, () {
        state = state.copyWith(
          switchOpacity: 1,
          dropdownOpacity: state.isProduct ? 1 : 0,
        );
      });
      Timer(
        state.openDuration + state.opacityDuration,
        () => state = state.copyWith(isAnimated: false),
      );
      if (!state.isProduct) {
        toCategory();
      }
    } else {
      state = state.copyWith(
        isAnimated: true,
        overlaySize: 0,
        overlayColor: Colors.transparent,
        containerHeight: 50,
        containerPadding: EdgeInsets.zero,
        switchOpacity: 0,
        switchHeight: 0,
        switchPadding: EdgeInsets.zero,
        dropdownOpacity: 0,
        dropdownHeight: 0,
        dropdownPadding: EdgeInsets.zero,
      );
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

  void closeContainer() {
    state = state.copyWith(
      isAnimated: true,
      overlaySize: 0,
      overlayColor: Colors.transparent,
      containerHeight: 50,
      containerPadding: EdgeInsets.zero,
      switchOpacity: 0,
      switchHeight: 0,
      switchPadding: EdgeInsets.zero,
      dropdownOpacity: 0,
      dropdownHeight: 0,
      dropdownPadding: EdgeInsets.zero,
    );
    Timer(
      const Duration(milliseconds: 120),
      () => state = state.copyWith(isOpened: false),
    );
    Timer(
      state.openDuration + delay,
      () => state = state.copyWith(isAnimated: false),
    );
  }

  void toProduct() {
    state = state.copyWith(
      isProduct: true,
      containerHeight: 250,
      dropdownOpacity: 1,
      dropdownHeight: dropdownHeight,
      dropdownPadding: const EdgeInsets.all(AppSizes.p20),
    );
  }

  void toCategory() {
    state = state.copyWith(
      isProduct: false,
      containerHeight: 250 - 80,
      dropdownOpacity: 0,
      dropdownHeight: 0,
      dropdownPadding: EdgeInsets.zero,
    );
  }

  void toggleProductCategory() {
    if (state.isProduct) {
      toCategory();
    } else {
      toProduct();
    }
  }
}

@freezed
class ShoppingListInputAnimationValue with _$ShoppingListInputAnimationValue {
  factory ShoppingListInputAnimationValue({
    required bool isOpened,
    @Default(Duration(milliseconds: 500)) Duration openDuration,
    required Color overlayColor,
    required double overlaySize,
    required double containerHeight,
    required EdgeInsets containerPadding,
    required Duration opacityDuration,
    required bool isAnimated,
    required double switchOpacity,
    required double switchHeight,
    required EdgeInsets switchPadding,
    required double dropdownOpacity,
    required double dropdownHeight,
    required EdgeInsets dropdownPadding,
    required bool isProduct,
  }) = _ShoppingListInputAnimationValue;
}
