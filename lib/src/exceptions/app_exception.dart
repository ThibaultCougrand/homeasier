import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'app_exception.freezed.dart';

@freezed
class AppException extends IAppException with _$AppException {
  AppException._();
  factory AppException.unknownError() = _UnknownError;

  @override
  String get message {
    return when(
      unknownError: () =>
          "Une erreur inconnue est survenue. Veuillez réessayer plus tard ou contacter le support si le problème persiste."
              .hardcoded,
    );
  }
}
