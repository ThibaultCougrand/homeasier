import 'package:homeasier/src/infrastructure/auth/google_sign_in/google_credential.dart';

abstract class IGoogleAuth {
  Future<GoogleCredential> signInWithGoogle();
}
