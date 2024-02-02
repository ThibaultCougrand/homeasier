import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnimatedChevronDown extends StatefulWidget {
  const AnimatedChevronDown({super.key, required this.size});

  final double size;

  @override
  _AnimatedChevronDownState createState() => _AnimatedChevronDownState();
}

class _AnimatedChevronDownState extends State<AnimatedChevronDown>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> angleAnimation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    angleAnimation = Tween<double>(begin: 0, end: math.pi / 4).animate(
      CurvedAnimation(parent: controller, curve: Curves.elasticOut),
    );

    controller.addListener(() {
      setState(() {});
    });

    // Start the animation
    Timer(const Duration(milliseconds: 150), () => controller.forward());
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(widget.size, widget.size),
      painter: AnimatedChevronDownPainter(
        angleAnimation.value,
      ),
    );
  }
}

// CustomPainter qui dessine une icône animée entre une barre horizontale et une flèche vers le bas.
class AnimatedChevronDownPainter extends CustomPainter {
  AnimatedChevronDownPainter(this.angle);

  final double angle;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = size.width / 12
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final length = size.width / 2;

    // Calculate the end points of the chevron arms
    final leftEndPoint = Offset(
      center.dx - length / 2 * math.cos(angle),
      center.dy - length / 2 * math.sin(angle), // Change the sign here for Y
    );
    final rightEndPoint = Offset(
      center.dx + length / 2 * math.cos(angle),
      center.dy - length / 2 * math.sin(angle), // Change the sign here for Y
    );

    // Draw the chevron arms
    paint.color = paint.color;
    canvas.drawLine(center, leftEndPoint, paint);
    canvas.drawLine(center, rightEndPoint, paint);
  }

  @override
  bool shouldRepaint(AnimatedChevronDownPainter oldDelegate) {
    return oldDelegate.angle != angle;
  }
}
