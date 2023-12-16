import 'package:firebase_auth/firebase_auth.dart';

class MyGoogleAuthProvider {
  AuthCredential getCredential({
    required String accessToken,
    required String idToken,
  }) {
    return GoogleAuthProvider.credential(
        accessToken: accessToken, idToken: idToken);
  }
}
