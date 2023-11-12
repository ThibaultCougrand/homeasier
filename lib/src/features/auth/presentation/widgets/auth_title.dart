import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeasier/src/constants/app_sizes.dart';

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
        Text(
          text,
          style: GoogleFonts.nunito(fontSize: AppSizes.p24),
        ),
        Text(
          bigText,
          style: GoogleFonts.nunito(color: color, fontSize: AppSizes.p32),
        ),
      ],
    );
  }
}
