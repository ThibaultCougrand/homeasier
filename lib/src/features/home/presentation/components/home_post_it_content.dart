import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/features/home/application/providers/post_it_list_provider.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_post_it_animation.dart';
import 'package:homeasier/src/features/home/presentation/components/home_post_it_item.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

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
    final animationController =
        ref.read(homePostItContainerAnimationProvider.notifier);
    final postItList = ref.watch(postItListProvider);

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
                onPressed: () {
                  if (postItList.hasValue) {
                    showDialog(
                      context: context,
                      builder: (context) => const HomeBigPostItItem(
                        isNew: true,
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.add_rounded),
                label: postItList.isLoading
                    ? const CircularProgressIndicator(color: AppColors.home)
                    : Text("Nouveau Post-it".hardcoded),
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
              child: postItList.when(
                data: (data) => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 10),
                  itemCount: data.length,
                  itemBuilder: (context, index) =>
                      HomePostItItem(postIt: data[index]),
                ),
                // TODO : erreur custom
                error: (error, stackTrace) => Container(),
                loading: () => const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                ),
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
