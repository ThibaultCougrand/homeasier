import 'package:flutter/material.dart';

/// Image header pour les pages de login
class ImageHeader extends StatelessWidget {
  const ImageHeader({super.key, required this.height, required this.image});

  final double height;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      color: Theme.of(context).scaffoldBackgroundColor,
      constraints: BoxConstraints(maxHeight: height),
      child: Image.asset(
        image,
        alignment: Alignment.bottomCenter,
      ),
    );
  }
}
