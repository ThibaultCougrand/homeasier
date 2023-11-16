import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';

part 'auth_exception.freezed.dart';

@freezed
class AuthException extends AppException with _$AuthException {
  AuthException._();
  factory AuthException.emailAlreadyInUse() = _EmailAlreadyInUse;
  factory AuthException.invalidEmail() = _InvalidEmail;
  factory AuthException.operationNotAllowed() = _OperationNotAllowed;
  factory AuthException.weakPassword() = _WeakPassword;
  factory AuthException.unknownError() = _UnknownError;

  @override
  String get message {
    return when(
      emailAlreadyInUse: () => "emailAlreadyInUse".hardcoded,
      invalidEmail: () => "invalidEmail".hardcoded,
      operationNotAllowed: () => "operationNotAllowed".hardcoded,
      weakPassword: () => "weakPassword".hardcoded,
      unknownError: () => "unknownError".hardcoded,
    );
  }
}
