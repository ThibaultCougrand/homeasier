import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.placeholder,
    required this.primaryColor,
  });

  final String placeholder;
  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: TextField(
        cursorColor: primaryColor,
        decoration: InputDecoration(
            focusColor: primaryColor,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: primaryColor),
              borderRadius: const BorderRadius.all(Radius.circular(30)),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: primaryColor),
              borderRadius: const BorderRadius.all(Radius.circular(30)),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: primaryColor, width: 3),
              borderRadius: const BorderRadius.all(Radius.circular(30)),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
            hintText: placeholder,
            hintStyle: GoogleFonts.nunito(color: Colors.grey.shade600)),
      ),
    );
  }
}
