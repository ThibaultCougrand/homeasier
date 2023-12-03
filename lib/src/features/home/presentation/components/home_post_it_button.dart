import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_post_it_animation.dart';
import 'package:homeasier/src/features/home/presentation/components/home_post_it_content.dart';
import 'package:homeasier/src/widgets/custom_icons_icons.dart';

class HomePostItButton extends ConsumerWidget {
  const HomePostItButton({super.key, required this.openH, required this.openW});

  final double openH;
  final double openW;
  final animationDuration = const Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationController = ref.read(homePostItContainerAnimationProvider.notifier);
    final animationValue = ref.watch(homePostItContainerAnimationProvider);

    return AnimatedContainer(
      height: animationValue.height,
      width: animationValue.width,
      duration: animationDuration,
      curve: Curves.decelerate,
      decoration: BoxDecoration(
        color: AppColors.home,
        borderRadius: BorderRadius.circular(15),
      ),
      child: SizedBox(
        height: 50,
        width: 50,
        child: animationValue.onTransit
            ? null
            : animationValue.isOpen
                ? HomePostItContent(
                    openH: openH,
                    openW: openW,
                    animationDuration: animationDuration,
                  )
                : IconButton(
                    onPressed: () => animationController.toogleAnim(
                      openH,
                      openW,
                      animationDuration,
                    ),
                    icon: const Icon(CustomIcons.postit, color: Colors.white),
                  ),
      ),
    );
  }
}
