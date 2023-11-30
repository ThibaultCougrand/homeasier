import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_slider_animation.freezed.dart';
part 'home_slider_animation.g.dart';

@Riverpod(keepAlive: true)
class HomeSliderAnimation extends _$HomeSliderAnimation {
  @override
  HomeSliderAnimationValue build() {
    return HomeSliderAnimationValue(isOpen: false, rotation: 0.38, left: -100);
  }

  void toggleSlider() {
    if (state.isOpen) {
      state = state.copyWith(isOpen: false, rotation: 0.38, left: -100);
    } else {
      state = state.copyWith(isOpen: true, rotation: -0.02, left: 10);
    }
  }
}

@freezed
class HomeSliderAnimationValue with _$HomeSliderAnimationValue {
  factory HomeSliderAnimationValue({
    required bool isOpen,
    required double rotation,
    required double left,
  }) = _HomeSliderAnimationValue;
}
