import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/market.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingHomeItemList extends StatelessWidget {
  const ShoppingHomeItemList({super.key, required this.market});

  final Market market;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppSizes.p8),
      padding: const EdgeInsets.all(AppSizes.p8),
      decoration: BoxDecoration(
        color: AppColors.shopping,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: AppSizes.p12),
            child: BodyText(
              market.name,
              color: Colors.white,
              size: 20,
              isBold: true,
            ),
          ),
          Container(
            height: 60,
            width: 110,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(
                  Icons.group_rounded,
                  size: 35,
                  color: AppColors.shopping,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
