import 'package:flutter/material.dart';
import 'package:homeasier/src/widgets/app_text.dart';

/// Bouton des pages d'Auth pour passer de login à register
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
      child: BodyText(text, isCenter: true, color: color),
    );
  }
}
