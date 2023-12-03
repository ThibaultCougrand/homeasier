import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_post_it_animation.dart';
import 'package:homeasier/src/features/home/presentation/components/home_post_it_item.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

class HomePostItContent extends ConsumerWidget {
  HomePostItContent({
    super.key,
    required this.openH,
    required this.openW,
    required this.animationDuration,
  });

  final double openH;
  final double openW;
  final Duration animationDuration;

  final postitList = [
    "je suis un post-it",
    "et moi un autre post-it",
    "taratata",
    "pooooooost-iiiiiit",
    "j'ai plus de vannes",
    "Je suis un trèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèès long post-it"
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationController =
        ref.read(homePostItContainerAnimationProvider.notifier);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const IconButton(
                onPressed: null,
                icon: Icon(Icons.abc),
                color: Colors.transparent,
              ),
              ElevatedButton.icon(
                onPressed: () => showDialog(
                  context: context,
                  builder: (context) => const HomeBigPostItItem(
                    text: "",
                    isNew: true,
                  ),
                ),
                icon: const Icon(Icons.add_rounded),
                label: Text("Nouveau Post-it".hardcoded),
              ),
              IconButton(
                onPressed: () => animationController.toogleAnim(
                  openH,
                  openW,
                  animationDuration,
                ),
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 10),
                itemCount: postitList.length,
                itemBuilder: (context, index) =>
                    HomePostItItem(text: postitList[index]),
              ),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.group_rounded,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
