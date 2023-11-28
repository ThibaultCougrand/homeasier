import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeButton extends StatelessWidget {
  const HomeButton({
    super.key,
    required this.title,
    this.onPressed,
    required this.color,
    required this.icon,
  });

  final String title;
  final void Function()? onPressed;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GridTile(
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18.0),
        ),
        child: Material(
          borderRadius: BorderRadius.circular(18),
          shadowColor: Colors.transparent,
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onPressed,
            splashColor: Colors.white.withOpacity(0.3),
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                Positioned(
                  right: -25,
                  child: Icon(
                    icon,
                    color: Colors.white.withOpacity(0.3),
                    size: 90,
                  ),
                ),
                Positioned(
                  left: 20,
                  child: Text(
                    title,
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
