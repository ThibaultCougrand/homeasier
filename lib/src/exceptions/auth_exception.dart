import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'auth_exception.freezed.dart';

@freezed
class AuthException extends AppException with _$AuthException {
  AuthException._();
  factory AuthException.emailAlreadyInUse() = _EmailAlreadyInUse;
  factory AuthException.invalidEmail() = _InvalidEmail;
  factory AuthException.userDisabled() = _UserDisabled;
  factory AuthException.userNotFound() = _UserNotFound;
  factory AuthException.wrongPassword() = _WrongPassword;
  factory AuthException.operationNotAllowed() = _OperationNotAllowed;
  factory AuthException.weakPassword() = _WeakPassword;
  factory AuthException.unknownError() = _UnknownError;

  @override
  String get message {
    return when(
      emailAlreadyInUse: () =>
          "Cet email est déjà utilisé par un autre compte. Veuillez essayer de vous connecter ou utiliser un autre email pour vous inscrire."
              .hardcoded,
      invalidEmail: () =>
          "L'adresse email saisie n'est pas valide. Veuillez vérifier votre email et essayer à nouveau."
              .hardcoded,
      userDisabled: () =>
          "Votre compte a été désactivé. Si vous pensez qu'il s'agit d'une erreur, veuillez contacter le support pour plus d'informations."
              .hardcoded,
      userNotFound: () =>
          "Aucun compte correspondant à ces informations n'a été trouvé. Vérifiez vos données et essayez à nouveau, ou créez un nouveau compte."
              .hardcoded,
      wrongPassword: () =>
          "Le mot de passe saisi est incorrect. Vérifiez votre mot de passe et essayez à nouveau. Si vous avez oublié votre mot de passe, cliquez sur \"Mot de passe oublié ?\"."
              .hardcoded,
      operationNotAllowed: () =>
          "Cette opération n'est pas autorisée. Si vous pensez qu'il s'agit d'une erreur, veuillez contacter le support."
              .hardcoded,
      weakPassword: () =>
          "Le mot de passe saisi est trop faible. Veuillez choisir un mot de passe plus fort, incluant une combinaison de lettres, chiffres et caractères spéciaux."
              .hardcoded,
      unknownError: () =>
          "Une erreur inconnue est survenue. Veuillez réessayer plus tard ou contacter le support si le problème persiste."
              .hardcoded,
    );
  }
}
