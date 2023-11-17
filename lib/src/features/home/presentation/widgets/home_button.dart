import 'package:flutter/material.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

class HomeButton extends StatelessWidget {
  const HomeButton({super.key, required this.title, required this.onPressed, required this.color});

  final String title;
  final void Function() onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(color),
      ),
      child: BodyText(title),
    );
  }
}
