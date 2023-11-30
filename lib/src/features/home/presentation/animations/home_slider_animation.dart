import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_slider_animation.g.dart';

@Riverpod(keepAlive: true)
class HomeSliderAnimation extends _$HomeSliderAnimation {
  @override
  HomeSliderAnimationValue build() {
    return HomeSliderAnimationValue(isOpen: false, rotation: 0.38, left: -100);
  }

  void toggleSlider() {
    if (state.isOpen) {
      state = HomeSliderAnimationValue(isOpen: false, rotation: 0.38, left: -100);
    } else {
      state = HomeSliderAnimationValue(isOpen: true, rotation: -0.02, left: 10);
    }
  }
}

class HomeSliderAnimationValue {
  HomeSliderAnimationValue(
      {required this.isOpen, required this.rotation, required this.left});

  final bool isOpen;
  final double rotation;
  final double left;
}
