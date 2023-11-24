import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Champs input pour les formulaires d'Auth
class AuthTextField extends StatefulWidget {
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
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: TextFormField(
        controller: widget.controller,
        cursorColor: widget.primaryColor,
        //autovalidateMode: AutovalidateMode.onUserInteraction,
        autocorrect: false,
        keyboardType: widget.keyboardType,
        onEditingComplete: widget.onEditingComplete,
        validator: widget.validator,
        inputFormatters: widget.inputFormatters,
        obscureText: (widget.isPassword && !isVisible),
        decoration: InputDecoration(
          enabled: !widget.isLoading,
          focusColor: widget.primaryColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: widget.primaryColor),
            borderRadius: const BorderRadius.all(Radius.circular(30)),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: widget.primaryColor),
            borderRadius: const BorderRadius.all(Radius.circular(30)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: widget.primaryColor, width: 3),
            borderRadius: const BorderRadius.all(Radius.circular(30)),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
          hintText: widget.placeholder,
          hintStyle: GoogleFonts.nunito(color: Colors.grey.shade600),
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    isVisible ? Icons.visibility : Icons.visibility_off,
                    color: widget.primaryColor,
                  ),
                  onPressed: () => setState(() => isVisible = !isVisible),
                )
              : null,
        ),
      ),
    );
  }
}
