import 'package:flutter/material.dart';
import 'package:homeasier/src/localization/app_localization_context.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(context.loc.title404),
      ),
    );
  }
}
