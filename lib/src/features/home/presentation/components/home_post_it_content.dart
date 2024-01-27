import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/home/application/providers/post_it_list_provider.dart';
import 'package:homeasier/src/features/home/presentation/animations/home_post_it_animation.dart';
import 'package:homeasier/src/features/home/presentation/components/home_post_it_item.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class HomePostItContent extends ConsumerWidget {
  const HomePostItContent({
    super.key,
    required this.openH,
    required this.openW,
  });

  final double openH;
  final double openW;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final animationController =
        ref.read(homePostItContainerAnimationProvider.notifier);
    final postItList = ref.watch(postItListProvider);
    final postItListNotifier = ref.read(postItListProvider.notifier);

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
                error: (error, stackTrace) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Center(child: BodyText(error.toString(), size: 16)),
                      gapH12,
                      AppRoundedButton(
                        onPressed: () => postItListNotifier.build(),
                        text: "Recharger".hardcoded,
                        primaryColor: AppColors.home,
                        isColorReverse: true,
                        icon: Icons.refresh_rounded,
                      ),
                    ],
                  ),
                ),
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
