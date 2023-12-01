import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_post_it_animation.dart';
import 'package:homeasier/src/widgets/custom_icons_icons.dart';

class HomePostItContent extends ConsumerWidget {
  const HomePostItContent({
    super.key,
    required this.openH,
    required this.openW,
    required this.animationDuration,
  });

  final double openH;
  final double openW;
  final Duration animationDuration;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationController = ref.read(homePostItAnimationProvider.notifier);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.add_rounded),
            ),
            IconButton(
              onPressed: () => animationController.toogleAnim(
                openH,
                openW,
                animationDuration,
              ),
              icon: Icon(CustomIcons.postit),
            ),
          ],
        ),
      ],
    );
  }
}
