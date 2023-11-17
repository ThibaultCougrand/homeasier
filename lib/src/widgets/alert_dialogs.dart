import 'package:flutter/material.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

const kDialogDefaultKey = Key('dialog-default-key');

Future<bool?> showAlertDialog({
  required BuildContext context,
  required String title,
  required Color color,
  String? content,
  String? cancelActionText,
  String defaultActionText = 'OK',
}) async {
  return showDialog(
    context: context,
    barrierDismissible: cancelActionText != null,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      title: Heading1(title, center: true),
      content: content != null ? BodyText(content) : null,
      actions: [
        AuthButton(
            onPressed: () => Navigator.of(context).pop(),
            text: "OK".hardcoded,
            primaryColor: color)
      ],
    ),
  );
}

Future<void> showExceptionAlertDialog({
  required BuildContext context,
  required String title,
  required dynamic exception,
  required Color color,
}) =>
    showAlertDialog(
      context: context,
      title: title,
      color: color,
      content: exception.toString(),
      defaultActionText: 'OK'.hardcoded,
    );
