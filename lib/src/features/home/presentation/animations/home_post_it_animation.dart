import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_post_it_animation.freezed.dart';
part 'home_post_it_animation.g.dart';

@riverpod
class HomePostItAnimation extends _$HomePostItAnimation {
  @override
  HomePostItAnimationValue build() {
    return HomePostItAnimationValue(isOpen: false, height: 50, width: 50);
  }

  void toogleAnim(double openH, double openW, Duration duration) {
    if (state.isOpen) {
      state = state.copyWith(isOpen: false, height: 50, width: 50);
    } else {
      state = state.copyWith(height: openH, width: openW);
      Timer(duration, () {
        state = state.copyWith(isOpen: true);
      });
    }
  }
}

@freezed
class HomePostItAnimationValue with _$HomePostItAnimationValue {
  factory HomePostItAnimationValue({
    required bool isOpen,
    required double height,
    required double width,
  }) = _HomePostItAnimationValue;
}
