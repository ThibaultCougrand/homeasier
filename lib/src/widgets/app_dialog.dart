import 'package:flutter/material.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/widgets/app_text.dart';

/// Générateur de popup
class AppDialog extends StatelessWidget {
  const AppDialog({
    Key? key,
    this.padding = const EdgeInsets.symmetric(vertical: 30, horizontal: 30),
    this.title,
    this.centeredTitle = true,
    this.subTitle,
    this.children,
    this.actionButtonText,
    this.actionButtonColor,
    this.actionButtonReverseColor,
    this.actionButtonClick,
    this.cancelButtonText,
    this.cancelButtonColor,
    this.cancelButtonReverseColor,
    this.cancelButtonClick,
  }) : super(key: key);

  final EdgeInsets padding;
  final String? title;
  final bool centeredTitle;
  final String? subTitle;
  final List<Widget>? children;
  final String? actionButtonText;
  final Color? actionButtonColor;
  final bool? actionButtonReverseColor;
  final void Function()? actionButtonClick;
  final String? cancelButtonText;
  final Color? cancelButtonColor;
  final bool? cancelButtonReverseColor;
  final void Function()? cancelButtonClick;

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      contentPadding: padding,
      children: [
        if (title != null) Heading1(title!, isCenter: centeredTitle),
        if (title != null && subTitle != null) gapH12,
        if (subTitle != null) BodyText(subTitle!),
        if (title != null || subTitle != null) gapH20,
        if (children != null) ...children!,
        if (actionButtonText != null || cancelButtonText != null)
          Column(
            children: [
              if (actionButtonText != null && children != null) gapH20,
              if (actionButtonText != null)
                AppRoundedButton(
                  onPressed: () {
                    actionButtonClick;
                    Navigator.pop(context, true);
                  },
                  text: actionButtonText!,
                  primaryColor: actionButtonColor ?? AppColors.home,
                ),
              if (cancelButtonText != null) gapH12,
              if (cancelButtonText != null)
                AppRoundedButton(
                  onPressed: () {
                    cancelButtonClick;
                    Navigator.pop(context, false);
                  },
                  text: cancelButtonText!,
                  primaryColor: cancelButtonColor ?? AppColors.home,
                  isColorReverse: cancelButtonReverseColor ?? false,
                ),
            ],
          ),
      ],
    );
  }
}
