import 'package:homeasier/src/infrastructure/auth/google_sign_in/google_credential.dart';

/// Abstraction du service de Google signin
abstract class IGoogleAuth {
  Future<GoogleCredential> signInWithGoogle();
}
