import 'package:homeasier/src/localization/string_hardcoded.dart';

/// Validator de base
abstract class StringValidator {
  String? validate(String? value);
}

/// Implémentation de validator qui refuse les espaces
class SpaceEscapeValidator implements StringValidator {
  @override
  String? validate(String? value) {
    if (value != null && value.isNotEmpty && value.contains(' ')) {
      return "Le texte ne doit pas contenir d'espaces".hardcoded;
    }
    return null;
  }
}
