import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Champs input pour les formulaires d'Auth
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    required this.placeholder,
    required this.primaryColor,
    this.keyboardType,
    this.isLongText = false,
    this.onEditingComplete,
    this.validator,
    this.inputFormatters,
    this.isPassword = false,
    this.isLoading = false,
    this.onChanged,
    this.hasButton = false,
    this.iconButton,
    this.iconButtonColor = Colors.white,
    this.buttonClick,
    this.focusNode,
    this.hasError = true,
  });

  final TextEditingController? controller;
  final String placeholder;
  final Color primaryColor;
  final TextInputType? keyboardType;
  final bool isLongText;
  final void Function()? onEditingComplete;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final bool isPassword;
  final bool isLoading;
  final void Function(String)? onChanged;
  final bool hasButton;
  final IconData? iconButton;
  final Color iconButtonColor;
  final void Function()? buttonClick;
  final FocusNode? focusNode;
  final bool hasError;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool isVisible = false;
  late double radius;

  @override
  void initState() {
    super.initState();
    radius = widget.isLongText ? 20 : 30;
  }

  @override
  Widget build(BuildContext context) {
    assert(
      (widget.hasButton == true && widget.iconButton != null) ||
          (widget.hasButton == false && widget.iconButton == null),
      "Si un bouton est présent, vous devez ajouter une iconData",
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Stack(
        children: [
          TextFormField(
            controller: widget.controller,
            cursorColor: widget.primaryColor,
            //autovalidateMode: AutovalidateMode.onUserInteraction,
            autocorrect: false,
            keyboardType: widget.keyboardType,
            onEditingComplete: widget.onEditingComplete,
            validator: widget.validator,
            inputFormatters: widget.inputFormatters,
            obscureText: (widget.isPassword && !isVisible),
            onChanged: widget.onChanged,
            maxLines: widget.isLongText ? 5 : 1,
            focusNode: widget.focusNode,

            decoration: InputDecoration(
              errorStyle: widget.hasError ? null : const TextStyle(fontSize: 0),
              enabled: !widget.isLoading,
              focusColor: widget.primaryColor,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: widget.primaryColor),
                borderRadius: BorderRadius.all(Radius.circular(radius)),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: widget.primaryColor),
                borderRadius: BorderRadius.all(Radius.circular(radius)),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: widget.primaryColor, width: 3),
                borderRadius: BorderRadius.all(Radius.circular(radius)),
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
          if (widget.hasButton)
            Positioned(
              top: 4,
              right: 4,
              child: InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: widget.buttonClick,
                child: Container(
                  height: 40,
                  width: 50,
                  decoration: BoxDecoration(
                    color: widget.primaryColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(5),
                      bottomLeft: Radius.circular(5),
                      topRight: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    ),
                  ),
                  child: Icon(widget.iconButton, color: widget.iconButtonColor),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
