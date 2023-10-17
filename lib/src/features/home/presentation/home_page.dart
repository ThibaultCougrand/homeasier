import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/home/presentation/widgets/home_button.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/routing/app_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: Sizes.p12,
          mainAxisSpacing: Sizes.p12,
          padding: const EdgeInsets.all(Sizes.p12),
          childAspectRatio: 1.5,
          children: [
            HomeButton(
              title: 'Liste de courses'.hardcoded,
              onPressed: () => context.pushNamed(AppRoute.home.name),
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}
