import 'package:flutter/material.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

class CustomModal extends StatelessWidget {
  const CustomModal({
    Key? key,
    this.title,
    this.centeredTitle = true,
    this.subTitle,
    required this.children,
    required this.buttonText,
    required this.buttonColor,
    this.buttonAction,
  }) : super(key: key);

  final String? title;
  final bool centeredTitle;
  final String? subTitle;
  final List<Widget> children;
  final String buttonText;
  final Color buttonColor;
  final void Function()? buttonAction;

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      contentPadding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      children: [
        if (title != null) Heading1(title!, center: centeredTitle),
        if (title != null && subTitle != null) const SizedBox(height: 10),
        if (subTitle != null) BodyText(subTitle!),
        if (title != null || subTitle != null) const SizedBox(height: 20),
        ...children,
        Align(
          alignment: Alignment.bottomCenter,
          child: AuthButton(
            onPressed: () {
              buttonAction;
              Navigator.pop(context);
            },
            text: buttonText,
            primaryColor: buttonColor,
          ),
        ),
      ],
    );
  }
}
