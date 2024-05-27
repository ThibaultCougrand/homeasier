import 'package:homeasier/src/validators/app_validator.dart';

class DropdownProductCategoryValidator implements StringCompareValidator {
  @override
  String? validate(String? value, String patern) {
    if (value != null && value.trim() == patern) {
      return "Vous devez selectionner une catégorie";
    }
    return null;
  }
}
