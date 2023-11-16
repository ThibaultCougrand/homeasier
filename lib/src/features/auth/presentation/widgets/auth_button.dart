import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.primaryColor,
    this.isColorReverse = false,
    this.isLoading = false,
    this.icon,
  });

  final void Function() onPressed;
  final String text;
  final Color primaryColor;
  final bool isColorReverse;
  final bool isLoading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            foregroundColor: isColorReverse ? primaryColor : Colors.white,
            shadowColor: Colors.transparent,
            splashFactory: null,
            elevation: 0,
            backgroundColor: isColorReverse ? Colors.transparent : primaryColor,
            fixedSize: const Size.fromHeight(48),
            side: BorderSide(color: primaryColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              !isLoading
                  ? Icon(
                      icon,
                      color: isColorReverse ? primaryColor : Colors.white,
                    )
                  : const Icon(null),
              !isLoading
                  ? Text(
                      text,
                      style: GoogleFonts.nunito(
                        color: isColorReverse ? primaryColor : Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : CircularProgressIndicator(
                      color: isColorReverse ? primaryColor : Colors.white,
                    ),
              const Icon(null)
            ],
          ),
        ),
      ),
    );
  }
}
