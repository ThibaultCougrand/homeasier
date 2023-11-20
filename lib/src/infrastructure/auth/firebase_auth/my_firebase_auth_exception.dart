import 'package:firebase_auth/firebase_auth.dart';
import 'package:homeasier/src/exceptions/auth_exception.dart';

extension MyFirebaseAuthException on FirebaseAuthException {
  AuthException toAuthError() {
    switch (code) {
      case 'email-already-in-use':
        return AuthException.emailAlreadyInUse();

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
        return AuthException.unknownError();

      case 'invalid-credential':
        return AuthException.unknownError();

      default:
        return AuthException.unknownError();
    }
  }
}
