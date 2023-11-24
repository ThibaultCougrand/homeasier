import 'package:flutter/material.dart';

/// Scrollbar custom pour les pages login
class AuthScrollbar extends StatelessWidget {
  const AuthScrollbar({
    super.key,
    this.color,
    this.controller,
    required this.child,
  });

  final Widget child;
  final Color? color;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return RawScrollbar(
      thumbColor: color,
      radius: const Radius.circular(15),
      trackColor: color?.withOpacity(0.3),
      trackRadius: const Radius.circular(15),
      trackBorderColor: Colors.transparent,
      trackVisibility: true,
      interactive: true,
      thickness: 12,
      thumbVisibility: true,
      controller: controller,
      child: child,
    );
  }
}
