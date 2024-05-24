import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/app_validator.dart';

/// Validator pour les champs de texts de types Email
class EmailValidator implements StringValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return "L'e-mail ne peut pas être vide".hardcoded;
    }
    if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(value)) {
      return "Entrez une adresse e-mail valide".hardcoded;
    }
    return null;
  }
}

/// Validator pour les champs de texts de types mot de passe spécifiques à la
/// connexion
class PasswordSignInValidator implements StringValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return "Le mot de passe ne peut pas être vide".hardcoded;
    }
    if (value.length < 6) {
      return "Le mot de passe doit contenir au moins 6 caractères".hardcoded;
    }
    return null;
  }
}

/// Validator pour les champs de texts de types mot de passe spécifiques à
/// l'inscription
class PasswordSignUpValidator implements StringValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return "Le mot de passe ne peut pas être vide".hardcoded;
    }
    if (value.length < 8) {
      return "Le mot de passe doit contenir au moins 8 caractères".hardcoded;
    }
    if (!RegExp(r'\d').hasMatch(value)) {
      return "Le mot de passe doit contenir au moins un chiffre".hardcoded;
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Le mot de passe doit contenir au moins une lettre majuscule"
          .hardcoded;
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Le mot de passe doit contenir au moins une lettre minuscule"
          .hardcoded;
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return "Le mot de passe doit contenir au moins un caractère spécial"
          .hardcoded;
    }
    return null;
  }
}

/// Validator pour les champs de texts de types Pseudonymes
class UsernameValidator implements StringValidator {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return "Le pseudo ne peut pas être vide".hardcoded;
    }
    if (value.length < 3) {
      return "Le pseudo doit contenir au moins 3 caractères".hardcoded;
    }
    if (RegExp(r'[!@#$%^&*(),.?":{}|<> ]').hasMatch(value)) {
      return "Le pseudo ne peut pas contenir de caractères spéciaux".hardcoded;
    }
    return null;
  }
}
