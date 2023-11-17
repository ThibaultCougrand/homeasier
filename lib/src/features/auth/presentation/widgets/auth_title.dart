import 'package:flutter/widgets.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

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
        Heading1(text, center: true),
        BigHeading(bigText, center: true, color: color),
      ],
    );
  }
}
