import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeasier/src/exceptions/app_exception.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';
import 'package:homeasier/src/exceptions/i_app_exception.dart';

extension MyFirebaseAuthException on FirebaseAuthException {
  /// Méthode pour convertir une Exception FirebaseAuth en AppException
  IAppException toAuthException() {
    switch (code) {
      case 'INVALID_LOGIN_CREDENTIALS':
        return AuthException.invalidCredential();

      case 'email-already-in-use':
        return AuthException.emailAlreadyInUse();

      case 'credential-already-in-use':
        return AuthException.credentialAlreadyInUse();

      case 'invalid-email':
        return AuthException.invalidEmail();

      case 'user-disabled':
        return AuthException.userDisabled();

      case 'user-not-found':
        return AuthException.userNotFound();

      case 'wrong-password':
        return AuthException.wrongPassword();

      case 'operation-not-allowed':
        return AuthException.operationNotAllowed();

      case 'weak-password':
        return AuthException.weakPassword();

      case 'account-exists-with-different-credential':
        return AuthException.accountExistsWithDifferentCredential();

      case 'invalid-credential':
        return AuthException.invalidCredential();

      case 'too-many-requests':
        return AuthException.tooManyRequests();

      case 'requires-recent-login':
        return AuthException.requiresRecentLogin();

      default:
        return AppException.unknownError();
    }
  }
}
