import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/app_dialog.dart';

extension AsyncValueUI on AsyncValue {
  void showAlertDialogOnError(BuildContext context, Color color) {
    if (!isLoading && hasError) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AppDialog(
          title: "Erreur".hardcoded,
          subTitle: error.toString(),
          cancelButtonText: "OK".hardcoded,
          cancelButtonColor: color,
        ),
      );
    }
  }
}
