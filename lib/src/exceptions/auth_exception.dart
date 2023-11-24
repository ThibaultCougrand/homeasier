import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'auth_exception.freezed.dart';

@freezed
class AuthException extends IAppException with _$AuthException {
  AuthException._();
  factory AuthException.emailAlreadyInUse() = _EmailAlreadyInUse;
  factory AuthException.credentialAlreadyInUse() = _CredentialAlreadyInUse;
  factory AuthException.invalidEmail() = _InvalidEmail;
  factory AuthException.userDisabled() = _UserDisabled;
  factory AuthException.userNotFound() = _UserNotFound;
  factory AuthException.wrongPassword() = _WrongPassword;
  factory AuthException.operationNotAllowed() = _OperationNotAllowed;
  factory AuthException.weakPassword() = _WeakPassword;
  factory AuthException.accountExistsWithDifferentCredential() =
      _AccountExistsWithDifferentCredential;
  factory AuthException.invalidCredential() = _InvalidCredential;
  factory AuthException.tooManyRequests() = _TooManyRequests;
  factory AuthException.googleExit() = _GoogleExit;
  factory AuthException.googleError() = _GoogleError;

  @override
  String get message {
    return when(
      emailAlreadyInUse: () =>
          "Cet email est déjà utilisé par un autre compte. Veuillez essayer de vous connecter ou utiliser un autre email pour vous inscrire."
              .hardcoded,
      credentialAlreadyInUse: () =>
          "Les informations de connexion fournies sont déjà associées à un autre compte. Si vous pensez qu'il s'agit d'une erreur, veuillez contacter le support ou essayer une méthode de connexion différente."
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
      accountExistsWithDifferentCredential: () =>
          "Un compte utilisant cette adresse e-mail existe déjà, mais avec une méthode de connexion différente. Veuillez utiliser la méthode de connexion associée à cette adresse e-mail."
              .hardcoded,
      invalidCredential: () =>
          "Les informations de connexion fournies sont invalides ou ont expiré. Veuillez vérifier vos informations et réessayer."
              .hardcoded,
      tooManyRequests: () =>
          "Trop de tentatives de connexion ont été effectuées en peu de temps. Veuillez attendre un moment avant de réessayer."
              .hardcoded,
      googleExit: () =>
          "Authentification interrompue. Veuillez réessayer ou utiliser une autre méthode d'authentification. Si le problème persiste, contactez le support."
              .hardcoded,
      googleError: () =>
          "Échec de la récupération des informations d'authentification depuis Google. Veuillez vérifier votre connexion réseau et réessayer. Si le problème persiste, assurez-vous que les autorisations de connexion Google sont correctement configurées."
              .hardcoded,
    );
  }
}
