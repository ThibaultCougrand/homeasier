import 'package:flutter/material.dart';

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(30),
  });

  final EdgeInsets padding;
  final Widget child;
  final double topHeight = 100;

  static showModal({
    required BuildContext context,
    EdgeInsets? padding,
    required Widget child,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      builder: (context) => padding == null
          ? AppBottomSheet(child: child)
          : AppBottomSheet(padding: padding, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  color: Colors.transparent,
                  height: topHeight,
                  width: double.infinity,
                  child: const Center(
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                      size: 80,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              constraints: BoxConstraints(maxHeight: height - topHeight),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom + 30,
                  ),
                  child: Padding(padding: padding, child: child),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
