import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_post_it_animation.dart';
import 'package:homeasier/src/widgets/custom_icons_icons.dart';

class HomePostIt extends ConsumerWidget {
  const HomePostIt({super.key, required this.openH, required this.openW});

  final double openH;
  final double openW;
  final animationDuration = const Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationController = ref.read(homePostItAnimationProvider.notifier);
    final animationValue = ref.watch(homePostItAnimationProvider);

    return AnimatedContainer(
      height: animationValue.height,
      width: animationValue.width,
      duration: animationDuration,
      decoration: BoxDecoration(
        color: AppColors.home,
        borderRadius: BorderRadius.circular(15),
      ),
      child: SizedBox(
        height: 50,
        width: 50,
        child: GestureDetector(
          onTap: () => animationController.toogleAnim(
            openH - 20,
            openW - 40,
            animationDuration,
          ),
          child: const Icon(
            CustomIcons.postit,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
