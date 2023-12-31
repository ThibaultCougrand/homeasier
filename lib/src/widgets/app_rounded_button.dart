import 'package:flutter/material.dart';
import 'package:homeasier/src/widgets/app_text.dart';

/// Bouton principal
class AppRoundedButton extends StatelessWidget {
  const AppRoundedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.textIsBold = false,
    required this.primaryColor,
    this.isColorReverse = false,
    this.isLoading = false,
    this.icon,
    this.iconIsLeftStick = false,
  });

  final void Function() onPressed;
  final String text;
  final bool textIsBold;
  final Color primaryColor;
  final bool isColorReverse;
  final bool isLoading;
  final IconData? icon;
  final bool iconIsLeftStick;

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
            mainAxisAlignment: iconIsLeftStick
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.center,
            children: [
              !isLoading
                  ? Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Icon(
                        icon,
                        color: isColorReverse ? primaryColor : Colors.white,
                      ),
                    )
                  : const Icon(null),
              !isLoading
                  ? BodyText(
                      text,
                      color: isColorReverse ? primaryColor : Colors.white,
                      size: 20,
                      isBold: textIsBold,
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
