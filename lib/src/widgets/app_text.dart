import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeasier/src/constants/app_sizes.dart';

/// Titre H1
class Heading1 extends StatelessWidget {
  const Heading1(
    this.value, {
    super.key,
    this.color,
    this.isCenter = false,
    this.isBold = true,
  });

  final String value;
  final Color? color;
  final bool isCenter;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    return Text(
      value,
      textAlign: isCenter ? TextAlign.center : null,
      style: GoogleFonts.nunito(
        fontSize: AppSizes.p24,
        color: color,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}

/// Gros titre coloré
class BigHeading extends StatelessWidget {
  const BigHeading(this.value, {super.key, this.color, this.center = false});

  final String value;
  final Color? color;
  final bool center;

  @override
  Widget build(BuildContext context) {
    return Text(
      value,
      textAlign: center ? TextAlign.center : null,
      style: GoogleFonts.nunito(
        fontSize: AppSizes.p32,
        color: color,
      ),
    );
  }
}

/// Texte principal
class BodyText extends StatelessWidget {
  const BodyText(
    this.value, {
    Key? key,
    this.color,
    this.size = 16,
    this.isBold = false,
    this.center = false,
    this.overflow = false,
  }) : super(key: key);

  final String value;
  final Color? color;
  final double? size;
  final bool isBold;
  final bool center;
  final bool overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      value,
      overflow: overflow ? TextOverflow.ellipsis : null,
      textAlign: center ? TextAlign.center : null,
      style: GoogleFonts.nunito(
        fontSize: size,
        color: color,
        fontWeight: isBold ? FontWeight.bold : null,
      ),
    );
  }
}
