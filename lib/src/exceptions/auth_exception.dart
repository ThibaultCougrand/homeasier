import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'auth_exception.freezed.dart';

/// Exceptions spécifiques à l'authentification
@freezed
class AuthException extends IAppException with _$AuthException {
  AuthException._();

  /// Email déjà utilisé
  factory AuthException.emailAlreadyInUse() = _EmailAlreadyInUse;

  /// Combinaison email mdp déjà utilisé
  factory AuthException.credentialAlreadyInUse() = _CredentialAlreadyInUse;

  /// Email invalide
  factory AuthException.invalidEmail() = _InvalidEmail;

  /// Utilisateur désactivé
  factory AuthException.userDisabled() = _UserDisabled;

  /// Utilisateur inconnu
  factory AuthException.userNotFound() = _UserNotFound;

  /// Mauvais mot de passe
  factory AuthException.wrongPassword() = _WrongPassword;

  /// Opération non authorisé
  factory AuthException.operationNotAllowed() = _OperationNotAllowed;

  /// Mdp trop faible
  factory AuthException.weakPassword() = _WeakPassword;

  /// Compte existant avec un autre fournisseur
  factory AuthException.accountExistsWithDifferentCredential() =
      _AccountExistsWithDifferentCredential;

  /// Identifiants invalides
  factory AuthException.invalidCredential() = _InvalidCredential;

  /// Trop de requêtes
  factory AuthException.tooManyRequests() = _TooManyRequests;

  /// Login Google interrompu
  factory AuthException.googleExit() = _GoogleExit;

  /// Erreur login Google
  factory AuthException.googleError() = _GoogleError;

  /// Erreur de supression de compte car dernoère connextion trop lointaine
  factory AuthException.requiresRecentLogin() = _RequiresRecentLogin;

  /// Erreur absolue lors de la suppression de l'utilisateur
  factory AuthException.errorDeleteUserWhenRegisterFaild() =
      _ErrorDeleteUserWhenRegisterFaild;

  factory AuthException.userDeletedWhenRegisterFaild() =
      _UserDeletedWhenRegisterFaild;

  /// Récupère le message associé à l'erreur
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
      requiresRecentLogin: () =>
          "Votre dernière connexion est trop ancienne pour effectuer cette action. Veuillez vous reconnecter pour continuer la suppression de votre compte."
              .hardcoded,
      errorDeleteUserWhenRegisterFaild: () =>
          "Une erreur s'est produite lors de votre inscription. Pour des raisons de sécurité, veuillez contacter le support technique pour débloquer ou supprimer le compte créé."
              .hardcoded,
      userDeletedWhenRegisterFaild: () =>
          "Votre tentative d'inscription a échoué. Veuillez vérifier votre connexion Internet et réessayer. Si le problème persiste, n'hésitez pas à nous contacter pour assistance."
              .hardcoded,
    );
  }
}
