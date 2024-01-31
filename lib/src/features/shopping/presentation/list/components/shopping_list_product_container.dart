import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/shopping/domain/product/product.dart';
import 'package:homeasier/src/features/shopping/presentation/list/components/shopping_list_update_product_form.dart';
import 'package:homeasier/src/widgets/app_bottom_sheet.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class ShoppingListProductContainer extends ConsumerStatefulWidget {
  const ShoppingListProductContainer({
    super.key,
    required this.isChecked,
    required this.product,
  });

  final bool isChecked;
  final Product product;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShoppingListProductContainerState();
}

class _ShoppingListProductContainerState
    extends ConsumerState<ShoppingListProductContainer> {
  late bool _isChecked;

  void toggleChecked({bool? value}) {
    if (value == null) {
      setState(() => _isChecked = !_isChecked);
    } else {
      setState(() => _isChecked = value);
    }
  }

  @override
  void initState() {
    super.initState();
    _isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: AppSizes.p12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.shopping, width: 1),
        color: _isChecked ? AppColors.shopping : Colors.white,
      ),
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () => toggleChecked(),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.p4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Padding(
                padding: EdgeInsets.all(AppSizes.p4),
                child: Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: AppSizes.p32,
                ),
              ),
              Flexible(
                child: Heading2(
                  widget.product.name,
                  color: _isChecked ? Colors.white : null,
                  size: AppSizes.p16,
                  overflow: TextOverflow.clip,
                ),
              ),
              InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () {
                  AppBottomSheet.showModal(
                    context: context,
                    padding: const EdgeInsets.only(
                        top: 10, left: 30, right: 30, bottom: 30),
                    children: [
                      ShoppingListUpdateProductForm(
                        product: widget.product,
                      ),
                    ],
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(AppSizes.p4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: _isChecked ? Colors.white : AppColors.shopping,
                  ),
                  child: Icon(
                    Icons.more_horiz_rounded,
                    color: _isChecked ? AppColors.shopping : Colors.white,
                    size: AppSizes.p32,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
