import 'package:flutter/widgets.dart';
import 'package:homeasier/src/widgets/app_text.dart';

/// Titre des page de l'Auth
class AuthTitle extends StatelessWidget {
  const AuthTitle({
    super.key,
    required this.text,
    required this.bigText,
    required this.color,
  });

  final String text;
  final String bigText;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Heading1(text, isCenter: true),
        BigHeading(bigText, isCenter: true, color: color),
      ],
    );
  }
}
