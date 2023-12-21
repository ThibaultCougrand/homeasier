import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_post_it_animation.freezed.dart';
part 'home_post_it_animation.g.dart';

@riverpod
class HomePostItContainerAnimation extends _$HomePostItContainerAnimation {
  @override
  HomePostItContainerAnimationValue build() {
    return HomePostItContainerAnimationValue(
      onTransit: false,
      isOpen: false,
      height: 50,
      width: 50,
    );
  }

  void toogleAnim(double openH, double openW) {
    if (state.isOpen) {
      state = state.copyWith(onTransit: true, height: 50, width: 50);
      Timer(state.duration, () {
        state = state.copyWith(onTransit: false, isOpen: false);
      });
    } else {
      state = state.copyWith(onTransit: true, height: openH, width: openW);
      Timer(state.duration, () {
        state = state.copyWith(onTransit: false, isOpen: true);
      });
    }
  }
}

@freezed
class HomePostItContainerAnimationValue
    with _$HomePostItContainerAnimationValue {
  factory HomePostItContainerAnimationValue({
    required bool onTransit,
    required bool isOpen,
    required double height,
    required double width,
    @Default(Duration(milliseconds: 300)) Duration duration,
  }) = _HomePostItContainerAnimationValue;
}
