import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_slider_animation.dart';

class HomeBurger extends ConsumerStatefulWidget {
  const HomeBurger({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeBurgerState();
}

class _HomeBurgerState extends ConsumerState<HomeBurger>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animationController = ref.read(homeSliderAnimationProvider.notifier);
    final animationValue = ref.watch(homeSliderAnimationProvider);

    return FloatingActionButton.small(
      splashColor: AppColors.home.withOpacity(0.3),
      backgroundColor: Colors.white,
      child: AnimatedIcon(
        icon: AnimatedIcons.menu_close,
        progress: _controller,
        size: 30,
        color: AppColors.home,
      ),
      onPressed: () {
        if (animationValue.isOpen) {
          _controller.reverse();
        } else {
          _controller.forward();
        }
        animationController.toggleSlider();
      },
    );
  }
}
