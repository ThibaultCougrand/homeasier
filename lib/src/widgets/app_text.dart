import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeasier/src/constants/app_sizes.dart';

abstract class AppText extends StatelessWidget {
  const AppText(
    this.value, {
    super.key,
    this.color,
    required this.size,
    this.overflow,
    this.fontStyle,
    required this.isCenter,
    required this.isBold,
  });

  final String value;
  final Color? color;
  final double size;
  final TextOverflow? overflow;
  final TextStyle? fontStyle;
  final bool isCenter;
  final bool isBold;

  TextStyle getTextStyle() {
    final baseStyle = fontStyle ?? GoogleFonts.nunito();
    return baseStyle.copyWith(
      fontSize: size,
      color: color,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      value,
      textAlign: isCenter ? TextAlign.center : TextAlign.start,
      style: getTextStyle(),
      overflow: overflow,
    );
  }
}

/// Titre H1
class Heading1 extends AppText {
  const Heading1(
    super.value, {
    super.key,
    super.color,
    super.size = AppSizes.p24,
    super.overflow,
    super.isCenter = false,
  }) : super(
          isBold: true,
        );
}

/// Titre H2
class Heading2 extends AppText {
  const Heading2(
    super.value, {
    super.key,
    super.color,
    super.size = AppSizes.p20,
    super.overflow,
    super.isCenter = false,
    super.isBold = true,
  });
}

/// Gros titre coloré
class BigHeading extends AppText {
  const BigHeading(
    super.value, {
    super.key,
    super.color,
    super.overflow,
    super.isCenter = false,
  }) : super(
          size: AppSizes.p32,
          isBold: true,
        );
}

/// Texte principal
class BodyText extends AppText {
  const BodyText(
    super.value, {
    super.key,
    super.color,
    super.size = 16,
    super.overflow,
    super.isCenter = false,
    super.isBold = false,
  });
}
