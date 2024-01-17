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
    String value, {
    super.key,
    Color? color,
    double size = AppSizes.p24,
    TextOverflow? overflow,
    bool isCenter = false,
  }) : super(
          value,
          color: color,
          size: size,
          overflow: overflow,
          isCenter: isCenter,
          isBold: true,
        );
}

/// Titre H2
class Heading2 extends AppText {
  const Heading2(
    String value, {
    super.key,
    Color? color,
    double size = AppSizes.p20,
    TextOverflow? overflow,
    bool isCenter = false,
    bool isBold = true,
  }) : super(
          value,
          color: color,
          size: size,
          overflow: overflow,
          isCenter: isCenter,
          isBold: isBold,
        );
}

/// Gros titre coloré
class BigHeading extends AppText {
  const BigHeading(
    String value, {
    super.key,
    Color? color,
    TextOverflow? overflow,
    bool isCenter = false,
  }) : super(
          value,
          color: color,
          size: AppSizes.p32,
          overflow: overflow,
          isCenter: isCenter,
          isBold: true,
        );
}

/// Texte principal
class BodyText extends AppText {
  const BodyText(
    String value, {
    super.key,
    Color? color,
    double size = 16,
    TextOverflow? overflow,
    bool isCenter = false,
    bool isBold = false,
  }) : super(
          value,
          color: color,
          size: size,
          overflow: overflow,
          isCenter: isCenter,
          isBold: isBold,
        );
}
