import 'package:flutter/material.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

class AuthTextButton extends StatelessWidget {
  const AuthTextButton(
      {super.key, this.onPressed, this.color, required this.text});

  final void Function()? onPressed;
  final Color? color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(foregroundColor: color),
      child: BodyText(text, center: true, color: color),
    );
  }
}
