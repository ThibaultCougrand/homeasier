import 'package:flutter/services.dart';
import 'package:homeasier/src/validators/string_validator.dart';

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

class SpaceEscapeValidator implements StringValidator {
  @override
  String? validate(String? value) {
    if (value != null && value.isNotEmpty && value.contains(' ')) {
      return 'Le texte ne doit pas contenir d\'espaces';
    }
    return null;
  }
}