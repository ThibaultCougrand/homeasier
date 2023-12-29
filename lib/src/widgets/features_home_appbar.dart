import 'package:flutter/material.dart';
import 'package:homeasier/src/widgets/app_text.dart';

class FeaturesHomeAppbar extends StatelessWidget {
  const FeaturesHomeAppbar({
    super.key,
    required this.title,
    required this.color,
    required this.foregroundColor,
    required this.imagePath,
  });

  final String title;
  final Color color;
  final Color foregroundColor;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: Heading1(title),
      centerTitle: true,
      pinned: true,
      expandedHeight: 250,
      backgroundColor: color,
      foregroundColor: foregroundColor,
      flexibleSpace: FlexibleSpaceBar(
        background: Image.asset(
          imagePath,
          alignment: Alignment.bottomCenter,
        ),
      ),
    );
  }
}
