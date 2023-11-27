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
      child: InkResponse(
        onTap: onPressed,
        splashColor: color.withOpacity(0.3),
        child: Container(
          margin: const EdgeInsets.only(top: 25, left: 10, right: 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(18.0),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: <Widget>[
              Align(
                alignment: Alignment.center,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                top: -25,
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
