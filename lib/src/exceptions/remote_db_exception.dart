import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'remote_db_exception.freezed.dart';

/// Exceptions spécifiques à l'authentification
@freezed
class RemoteDbException extends IAppException with _$RemoteDbException {
  RemoteDbException._();

  factory RemoteDbException.permissionDenied() = _PermissionDenied;

  factory RemoteDbException.unauthenticated() = _Unauthenticated;

  /// Récupère le message associé à l'erreur
  @override
  String get message {
    return when(
      permissionDenied: () =>
          "L'action que vous avez tentée n'est pas autorisée par nos règles de sécurité. Si vous pensez que cela ne devrait pas être le cas, veuillez contacter le support pour assistance."
              .hardcoded,
      unauthenticated: () =>
          "Vous devez être connecté pour effectuer cette action. Veuillez vous authentifier pour continuer. Si vous rencontrez des difficultés pour vous connecter, contactez le support."
              .hardcoded,
    );
  }
}
