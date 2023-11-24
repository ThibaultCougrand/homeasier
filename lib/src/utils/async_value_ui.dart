import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/widgets/alert_dialogs.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

extension AsyncValueUI on AsyncValue {
  void showAlertDialogOnError(BuildContext context, Color color) {
    if (!isLoading && hasError && error != null) {
      if (error is IAppException) {
        final appError = error as IAppException;
        showExceptionAlertDialog(
          context: context,
          title: 'Erreur'.hardcoded,
          exception: appError.message,
          color: color,
        );
      } else {
        showExceptionAlertDialog(
          context: context,
          title: 'Erreur'.hardcoded,
          exception: error,
          color: color,
        );
      }
    }
  }
}
