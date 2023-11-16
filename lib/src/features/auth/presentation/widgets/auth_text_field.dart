import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeasier/src/validators/auth_formatter.dart';
import 'package:homeasier/src/validators/string_validator.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    this.controller,
    required this.placeholder,
    required this.primaryColor,
    this.keyboardType,
    this.onEditingComplete,
    this.validator,
    this.inputFormatters,
    this.isPassword = false,
    this.isLoading = false,
  });

  final TextEditingController? controller;
  final String placeholder;
  final Color primaryColor;
  final TextInputType? keyboardType;
  final void Function()? onEditingComplete;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final bool isPassword;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: TextFormField(
        controller: controller,
        cursorColor: primaryColor,
        //autovalidateMode: AutovalidateMode.onUserInteraction,
        autocorrect: false,
        keyboardType: keyboardType,
        onEditingComplete: onEditingComplete,
        validator: validator,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          enabled: !isLoading,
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
              const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
          hintText: placeholder,
          hintStyle: GoogleFonts.nunito(color: Colors.grey.shade600),
        ),
      ),
    );
  }
}
