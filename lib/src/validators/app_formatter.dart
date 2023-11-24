import 'package:flutter/services.dart';
import 'package:homeasier/src/validators/app_validator.dart';

/// Formateur de champ de text se basant sur un validator pour corriger en temps
/// réel
class ValidatorInputFormatter implements TextInputFormatter {
  ValidatorInputFormatter({required this.validator});
  final StringValidator validator;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final String? oldValueValid = validator.validate(oldValue.text);
    final String? newValueValid = validator.validate(newValue.text);
    if (oldValueValid == null && newValueValid != null) {
      return oldValue;
    }
    return newValue;
  }
}