import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_slider_animation.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class HomeSlider extends ConsumerWidget {
  const HomeSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationValue = ref.watch(homeSliderAnimationProvider);

    return AnimatedPositioned(
      top: 10,
      left: animationValue.left,
      duration: const Duration(milliseconds: 300),
      child: AnimatedRotation(
        turns: animationValue.rotation,
        alignment: const Alignment(-0.75, -0.7),
        duration: const Duration(milliseconds: 300),
        curve: Curves.decelerate,
        child: Container(
          height: 210,
          width: 260,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                offset: const Offset(0, 0),
                blurRadius: 10,
              )
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 70),
              ListTile(
                leading: const Icon(
                  Icons.account_circle_rounded,
                  color: AppColors.home,
                ),
                title: Text(
                  "Mon compte".hardcoded,
                  style: const TextStyle(color: AppColors.home),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.settings_rounded,
                  color: AppColors.home,
                ),
                title: Text(
                  "Paramètres".hardcoded,
                  style: const TextStyle(color: AppColors.home),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
